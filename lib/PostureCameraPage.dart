import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_tts/flutter_tts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class PostureCameraPage extends StatefulWidget {
  const PostureCameraPage({super.key});

  @override
  State<PostureCameraPage> createState() => _PostureCameraPageState();
}

class _PostureCameraPageState extends State<PostureCameraPage> {

  // ── Server config ─────────────────────────────────────────────────
  static const String _serverIp   = '10.152.109.149'; // ← Your PC IP
  static const int    _serverPort = 5000;
  String get _baseUrl => 'http://$_serverIp:$_serverPort';

  final String _sessionId =
      'flutter_${DateTime.now().millisecondsSinceEpoch}';

  // ── Camera ────────────────────────────────────────────────────────
  CameraController? _camera;
  bool _cameraReady = false;
  Timer? _frameTimer;

  // ── TTS ───────────────────────────────────────────────────────────
  final FlutterTts _tts = FlutterTts();
  List<String> _lastSpokenFeedback = [];
  Timer? _ttsDebounce;

  // ── State ─────────────────────────────────────────────────────────
  bool   _isAnalyzing    = false;
  bool   _serverOnline   = false;
  bool   _checkingServer = true;
  bool   _isSendingFrame = false;

  String _selectedExercise     = 'squat';
  String _selectedExerciseName = 'Squat';

  // ── Results ───────────────────────────────────────────────────────
  int    _totalReps     = 0;
  int    _correctReps   = 0;
  int    _partialReps   = 0;
  int    _incorrectReps = 0;
  double _avgSpeed      = 0.0;
  String _formStatus    = 'Select exercise and press Start';
  List<String> _feedback       = [];
  String _annotatedFrame       = '';

  // ── Exercises ─────────────────────────────────────────────────────
  final List<Map<String, String>> _exercises = [
    {'key': 'squat',          'name': 'Squat',          'icon': '🏋️'},
    {'key': 'pushup',         'name': 'Push-Up',        'icon': '💪'},
    {'key': 'bicep_curl',     'name': 'Bicep Curl',     'icon': '💪'},
    {'key': 'shoulder_press', 'name': 'Shoulder Press', 'icon': '🙆'},
    {'key': 'lunge',          'name': 'Lunge',          'icon': '🦵'},
    {'key': 'jumping_jack',   'name': 'Jumping Jack',   'icon': '⭐'},
  ];

  // ── Palette ───────────────────────────────────────────────────────
  static const Color _bgLight       = Color(0xFFF5F3FF);
  static const Color _bgMid         = Color(0xFFEDE9FE);
  static const Color _surfaceCard   = Color(0xFFFFFFFF);
  static const Color _surfaceBorder = Color(0xFFDDD6FE);
  static const Color _primaryPurple = Color(0xFF7C3AED);
  static const Color _brightPurple  = Color(0xFF9F6FF5);
  static const Color _deepViolet    = Color(0xFF5B21B6);
  static const Color _textDark      = Color(0xFF1E1B2E);
  static const Color _mutedLavender = Color(0xFF6D5FA6);
  static const Color _dimPurple     = Color(0xFFB8AEDD);
  static const Color _scoreGreen    = Color(0xFF059669);
  static const Color _scoreAmber    = Color(0xFFD97706);
  static const Color _scoreRed      = Color(0xFFDC2626);

  @override
  void initState() {
    super.initState();
    _initTts();
    _checkServer();
    _initCamera();
  }

  @override
  void dispose() {
    _stopAnalysis();
    _camera?.dispose();
    _endSession();
    _ttsDebounce?.cancel();
    _tts.stop();
    super.dispose();
  }

  // ── TTS ───────────────────────────────────────────────────────────

  Future<void> _initTts() async {
    await _tts.setLanguage('en-US');
    await _tts.setSpeechRate(0.45);   // slightly slow for clarity
    await _tts.setVolume(1.0);
    await _tts.setPitch(1.0);

    // Stop speaking when a new utterance comes in
    await _tts.awaitSpeakCompletion(false);
  }

  /// Cleans emoji/symbols from text before speaking
  String _cleanForSpeech(String text) {
    return text
        .replaceAll('✅', '')
        .replaceAll('⚠️', '')
        .replaceAll('⚠', '')
        .replaceAll('❌', '')
        .replaceAll('🏋️', '')
        .replaceAll('💪', '')
        .replaceAll('🙆', '')
        .replaceAll('🦵', '')
        .replaceAll('⭐', '')
        .trim();
  }

  /// Speaks feedback only when it changes, with debounce to avoid
  /// rapid-fire speech every 150ms frame
  void _speakFeedback(List<String> newFeedback) {
    if (newFeedback.isEmpty) return;
    if (newFeedback.toString() == _lastSpokenFeedback.toString()) return;

    _lastSpokenFeedback = List.from(newFeedback);

    // Debounce: wait 800ms before speaking to avoid interruptions
    _ttsDebounce?.cancel();
    _ttsDebounce = Timer(const Duration(milliseconds: 800), () async {
      // Speak only the first (most important) feedback line
      final textToSpeak = _cleanForSpeech(newFeedback.first);
      if (textToSpeak.isNotEmpty) {
        await _tts.stop();
        await _tts.speak(textToSpeak);
      }
    });
  }

  /// Speaks rep count milestones
  void _speakRepMilestone(int reps) {
    if (reps > 0 && reps % 5 == 0) {
      _tts.stop();
      _tts.speak('$reps reps done. Keep going!');
    }
  }

  // ── Server ────────────────────────────────────────────────────────

  Future<void> _checkServer() async {
    setState(() => _checkingServer = true);
    try {
      final res = await http
          .get(Uri.parse('$_baseUrl/ping'))
          .timeout(const Duration(seconds: 5));
      setState(() {
        _serverOnline  = res.statusCode == 200;
        _checkingServer = false;
      });
    } catch (_) {
      setState(() {
        _serverOnline  = false;
        _checkingServer = false;
      });
    }
  }

  Future<void> _initCamera() async {
    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) return;

      final camera = cameras.firstWhere(
            (c) => c.lensDirection == CameraLensDirection.front,
        orElse: () => cameras.first,
      );

      _camera = CameraController(
        camera,
        ResolutionPreset.medium,
        enableAudio: false,
        imageFormatGroup: ImageFormatGroup.jpeg,
      );

      await _camera!.initialize();
      if (mounted) setState(() => _cameraReady = true);
    } catch (e) {
      debugPrint('Camera error: $e');
    }
  }

  Future<void> _startAnalysis() async {
    if (!_serverOnline || !_cameraReady) return;

    try {
      await http.post(
        Uri.parse('$_baseUrl/session/start'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'session_id': _sessionId,
          'exercise':   _selectedExercise,
        }),
      ).timeout(const Duration(seconds: 5));
    } catch (_) {
      _showSnack('Could not connect to server', isError: true);
      return;
    }

    // Announce exercise start
    await _tts.speak('Starting $_selectedExerciseName analysis. Get ready!');

    setState(() {
      _isAnalyzing  = true;
      _totalReps    = 0;
      _correctReps  = 0;
      _partialReps  = 0;
      _incorrectReps= 0;
      _avgSpeed     = 0.0;
      _formStatus   = 'Analyzing...';
      _feedback     = [];
      _annotatedFrame = '';
    });

    _lastSpokenFeedback = [];

    // Send frames every 150ms
    _frameTimer = Timer.periodic(
        const Duration(milliseconds: 150), (_) => _captureAndSend());
  }

  void _stopAnalysis() {
    _frameTimer?.cancel();
    _frameTimer = null;
    _ttsDebounce?.cancel();
    if (mounted) {
      setState(() => _isAnalyzing = false);
      if (_totalReps > 0) {
        _tts.speak(
          'Workout stopped. You completed $_totalReps reps. '
              '$_correctReps correct, $_incorrectReps incorrect. Great job!',
        );
        // Save session to Firestore
        _saveSessionToFirestore();
      }
    }
  }

  // ── Save session to Firestore ─────────────────────────────────────

  Future<void> _saveSessionToFirestore() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null || _totalReps == 0) return;

    final now = DateTime.now();
    final monthKey =
        '${now.year}-${now.month.toString().padLeft(2, '0')}';
    final dayKey =
        '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';

    final db = FirebaseFirestore.instance;

    try {
      // Save AI session
      await db.collection('users').doc(uid)
          .collection('ai_sessions')
          .add({
        'exercise':      _selectedExercise,
        'exerciseName':  _selectedExerciseName,
        'totalReps':     _totalReps,
        'correctReps':   _correctReps,
        'partialReps':   _partialReps,
        'incorrectReps': _incorrectReps,
        'avgSpeed':      _avgSpeed,
        'completedAt':   FieldValue.serverTimestamp(),
        'monthKey':      monthKey,
        'dayKey':        dayKey,
        'source':        'ai_workout',
      });

      // Mark workout as completed in daily progress
      await db.collection('users').doc(uid)
          .collection('progress').doc(dayKey)
          .set({
        'workoutCompleted': true,
        'lastWorkout': _selectedExerciseName,
        'lastWorkoutAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));

      debugPrint('✅ Session saved to Firestore');
    } catch (e) {
      debugPrint('❌ Failed to save session: $e');
    }
  }

  Future<void> _captureAndSend() async {
    if (!_cameraReady || _camera == null ||
        !_camera!.value.isInitialized || _isSendingFrame) return;

    _isSendingFrame = true;
    try {
      final XFile file = await _camera!.takePicture();
      final bytes      = await file.readAsBytes();
      final b64        = base64Encode(bytes);

      final res = await http.post(
        Uri.parse('$_baseUrl/session/analyze'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'session_id':      _sessionId,
          'frame':           b64,
          'return_annotated': true,
        }),
      ).timeout(const Duration(seconds: 3));

      if (res.statusCode == 200 && mounted) {
        final data = jsonDecode(res.body);

        final newFeedback = List<String>.from(
            data['current_feedback'] ?? []);
        final newTotal = data['total_reps'] ?? 0;

        // ── Speak feedback if it changed ──────────────────────────
        _speakFeedback(newFeedback);

        // ── Speak rep milestones ──────────────────────────────────
        if (newTotal != _totalReps) {
          _speakRepMilestone(newTotal);
        }

        setState(() {
          _totalReps      = newTotal;
          _correctReps    = data['correct_reps']    ?? 0;
          _partialReps    = data['partial_reps']    ?? 0;
          _incorrectReps  = data['incorrect_reps']  ?? 0;
          _avgSpeed       = (data['avg_rep_speed']  ?? 0.0).toDouble();
          _formStatus     = data['form_status']     ?? '';
          _feedback       = newFeedback;
          if ((data['annotated_frame'] ?? '').isNotEmpty) {
            _annotatedFrame = data['annotated_frame'];
          }
        });
      }
    } catch (_) {
      // skip failed frames silently
    }
    _isSendingFrame = false;
  }

  Future<void> _resetSession() async {
    try {
      await http.post(
        Uri.parse('$_baseUrl/session/reset'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'session_id': _sessionId}),
      ).timeout(const Duration(seconds: 3));
    } catch (_) {}

    _tts.stop();
    _lastSpokenFeedback = [];

    setState(() {
      _totalReps     = 0;
      _correctReps   = 0;
      _partialReps   = 0;
      _incorrectReps = 0;
      _avgSpeed      = 0.0;
      _formStatus    = 'Reset — ready';
      _feedback      = [];
      _annotatedFrame= '';
    });

    await _tts.speak('Session reset. Ready to start.');
  }

  Future<void> _endSession() async {
    try {
      await http.post(
        Uri.parse('$_baseUrl/session/end'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'session_id': _sessionId}),
      ).timeout(const Duration(seconds: 3));
    } catch (_) {}
  }

  void _showSnack(String msg, {bool isError = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg),
      backgroundColor: isError ? _scoreRed : _primaryPurple,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12)),
    ));
  }

  // ── UI ────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgLight,
      appBar: AppBar(
        backgroundColor: _bgLight,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: _textDark),
          onPressed: () {
            _stopAnalysis();
            Navigator.pop(context);
          },
        ),
        title: const Text('AI Fitness Coach',
            style: TextStyle(
                color: _textDark, fontWeight: FontWeight.w800)),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded, color: _mutedLavender),
            onPressed: _checkServer,
            tooltip: 'Check server',
          ),
        ],
      ),
      body: Column(
        children: [
          // ── Server status bar ──────────────────────────────────
          _buildServerBar(),

          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: [
                  // ── Camera / annotated feed ──────────────────
                  _buildVideoFeed(),

                  // ── Exercise selector ────────────────────────
                  _buildExerciseSelector(),

                  // ── Stats ────────────────────────────────────
                  _buildStatsRow(),

                  // ── Form status ──────────────────────────────
                  _buildFormStatus(),

                  // ── Feedback ─────────────────────────────────
                  _buildFeedback(),

                  // ── Controls ─────────────────────────────────
                  _buildControls(),

                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Server bar ────────────────────────────────────────────────────

  Widget _buildServerBar() {
    if (_checkingServer) {
      return Container(
        color: _bgMid,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: const Row(
          children: [
            SizedBox(width: 14, height: 14,
                child: CircularProgressIndicator(
                    strokeWidth: 2, color: _primaryPurple)),
            SizedBox(width: 10),
            Text('Connecting to AI server...',
                style: TextStyle(color: _mutedLavender, fontSize: 12)),
          ],
        ),
      );
    }

    return Container(
      color: _serverOnline
          ? _scoreGreen.withOpacity(0.08)
          : _scoreRed.withOpacity(0.08),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Container(
            width: 7, height: 7,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _serverOnline ? _scoreGreen : _scoreRed,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              _serverOnline
                  ? 'AI Server connected — $_serverIp:$_serverPort'
                  : 'Server offline — run: python api_server.py on your PC',
              style: TextStyle(
                color: _serverOnline ? _scoreGreen : _scoreRed,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          if (!_serverOnline)
            GestureDetector(
              onTap: _checkServer,
              child: const Text('Retry',
                  style: TextStyle(
                      color: _primaryPurple,
                      fontSize: 12,
                      fontWeight: FontWeight.w700)),
            ),
        ],
      ),
    );
  }

  // ── Video feed ────────────────────────────────────────────────────

  Widget _buildVideoFeed() {
    return Container(
      margin: const EdgeInsets.all(16),
      height: 320,
      decoration: BoxDecoration(
        color: _textDark,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: _isAnalyzing ? _primaryPurple : _surfaceBorder,
          width: _isAnalyzing ? 2.5 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: _primaryPurple
                .withOpacity(_isAnalyzing ? 0.25 : 0.06),
            blurRadius: 20,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      clipBehavior: Clip.hardEdge,
      child: Stack(
        children: [
          // Annotated frame from server (with skeleton)
          if (_annotatedFrame.isNotEmpty)
            Positioned.fill(
              child: Image.memory(
                base64Decode(_annotatedFrame),
                fit: BoxFit.cover,
                gaplessPlayback: true,
              ),
            )
          // Live camera preview
          else if (_cameraReady && _camera != null)
            Positioned.fill(child: CameraPreview(_camera!))
          // Placeholder
          else
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.videocam_rounded,
                      size: 52,
                      color: _dimPurple.withOpacity(0.5)),
                  const SizedBox(height: 8),
                  const Text('Camera initializing...',
                      style: TextStyle(
                          color: _dimPurple, fontSize: 13)),
                ],
              ),
            ),

          // LIVE badge
          if (_isAnalyzing)
            Positioned(
              top: 12, left: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: _scoreRed,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.circle, color: Colors.white, size: 7),
                    SizedBox(width: 5),
                    Text('LIVE',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1)),
                  ],
                ),
              ),
            ),

          // Exercise name badge
          Positioned(
            top: 12, right: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.55),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(_selectedExerciseName,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w700)),
            ),
          ),

          // Rep counter overlay
          if (_totalReps > 0)
            Positioned(
              bottom: 12, left: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.65),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.repeat_rounded,
                        color: Colors.white, size: 16),
                    const SizedBox(width: 6),
                    Text('$_totalReps reps',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                        )),
                  ],
                ),
              ),
            ),

          // Form status overlay on video
          if (_formStatus.isNotEmpty && _isAnalyzing)
            Positioned(
              bottom: 12, right: 12,
              child: Container(
                constraints: const BoxConstraints(maxWidth: 180),
                padding: const EdgeInsets.symmetric(
                    horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.65),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  _formStatus,
                  style: TextStyle(
                    color: _formStatus.contains('✅')
                        ? const Color(0xFF4ADE80)
                        : _formStatus.contains('⚠')
                        ? const Color(0xFFFBBF24)
                        : Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
        ],
      ),
    );
  }

  // ── Exercise selector ─────────────────────────────────────────────

  Widget _buildExerciseSelector() {
    return SizedBox(
      height: 42,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _exercises.length,
        itemBuilder: (context, i) {
          final ex         = _exercises[i];
          final isSelected = ex['key'] == _selectedExercise;
          return GestureDetector(
            onTap: _isAnalyzing ? null : () => setState(() {
              _selectedExercise     = ex['key']!;
              _selectedExerciseName = ex['name']!;
            }),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(
                  horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? _primaryPurple : _surfaceCard,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(
                  color: isSelected ? _primaryPurple : _surfaceBorder,
                  width: 1.5,
                ),
                boxShadow: isSelected ? [
                  BoxShadow(
                    color: _primaryPurple.withOpacity(0.25),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ] : [],
              ),
              child: Text(
                '${ex['icon']} ${ex['name']}',
                style: TextStyle(
                  color: isSelected ? Colors.white : _mutedLavender,
                  fontSize: 12,
                  fontWeight: isSelected
                      ? FontWeight.w700
                      : FontWeight.w500,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // ── Stats row ─────────────────────────────────────────────────────

  Widget _buildStatsRow() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
      child: Row(
        children: [
          _statCard('Total',   '$_totalReps',   _primaryPurple),
          const SizedBox(width: 8),
          _statCard('Correct', '$_correctReps', _scoreGreen),
          const SizedBox(width: 8),
          _statCard('Partial', '$_partialReps', _scoreAmber),
          const SizedBox(width: 8),
          _statCard('Wrong',   '$_incorrectReps', _scoreRed),
          const SizedBox(width: 8),
          _statCard('Speed',
              _avgSpeed > 0 ? '${_avgSpeed.toStringAsFixed(1)}s' : '--',
              _brightPurple),
        ],
      ),
    );
  }

  Widget _statCard(String label, String value, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: _surfaceCard,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: _surfaceBorder),
          boxShadow: [
            BoxShadow(
              color: _primaryPurple.withOpacity(0.04),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            Text(value,
                style: TextStyle(
                  color: color,
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                )),
            const SizedBox(height: 2),
            Text(label,
                style: const TextStyle(
                    color: _mutedLavender, fontSize: 9)),
          ],
        ),
      ),
    );
  }

  // ── Form status ───────────────────────────────────────────────────

  Widget _buildFormStatus() {
    final isGood = _formStatus.contains('✅') ||
        _formStatus.contains('Good') ||
        _formStatus.contains('Great');
    final isWarn = _formStatus.contains('⚠');
    final color  = isGood ? _scoreGreen
        : isWarn ? _scoreAmber
        : _primaryPurple;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _surfaceCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withOpacity(0.3)),
        boxShadow: [
          BoxShadow(
            color: _primaryPurple.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(7),
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(9),
            ),
            child: Icon(
              isGood ? Icons.check_circle_rounded
                  : isWarn ? Icons.warning_rounded
                  : Icons.info_outline_rounded,
              color: color,
              size: 18,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              _formStatus.isEmpty ? 'Ready' : _formStatus,
              style: TextStyle(
                color: color,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Feedback ──────────────────────────────────────────────────────

  Widget _buildFeedback() {
    if (_feedback.isEmpty) return const SizedBox(height: 12);

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _surfaceCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _surfaceBorder, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: _primaryPurple.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text('Latest Feedback',
                  style: TextStyle(
                    color: _mutedLavender,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.8,
                  )),
              const Spacer(),
              // 🔊 Speaker icon to indicate TTS is active
              Icon(Icons.volume_up_rounded,
                  size: 14, color: _primaryPurple.withOpacity(0.6)),
            ],
          ),
          const SizedBox(height: 10),
          ..._feedback.map((line) {
            final isGood = line.startsWith('✅');
            final isWarn = line.startsWith('⚠');
            final isBad  = line.startsWith('❌');
            final color  = isGood ? _scoreGreen
                : isWarn ? _scoreAmber
                : isBad ? _scoreRed
                : _textDark;
            return Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 3,
                    height: 16,
                    margin: const EdgeInsets.only(top: 2, right: 8),
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  Expanded(
                    child: Text(line,
                        style: TextStyle(
                          color: color,
                          fontSize: 13,
                          height: 1.4,
                          fontWeight: FontWeight.w500,
                        )),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  // ── Controls ──────────────────────────────────────────────────────

  Widget _buildControls() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Row(
        children: [
          // Start / Stop
          Expanded(
            flex: 2,
            child: GestureDetector(
              onTap: () {
                if (!_serverOnline) {
                  _showSnack(
                    'Server offline — run api_server.py on your PC first',
                    isError: true,
                  );
                  return;
                }
                _isAnalyzing ? _stopAnalysis() : _startAnalysis();
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  gradient: _isAnalyzing
                      ? null
                      : const LinearGradient(
                    colors: [_primaryPurple, _deepViolet],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  color: _isAnalyzing ? _surfaceBorder : null,
                  borderRadius: BorderRadius.circular(16),
                  border: _isAnalyzing
                      ? Border.all(color: _surfaceBorder)
                      : null,
                  boxShadow: _isAnalyzing ? [] : [
                    BoxShadow(
                      color: _primaryPurple.withOpacity(0.35),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      _isAnalyzing
                          ? Icons.stop_rounded
                          : Icons.play_arrow_rounded,
                      color: _isAnalyzing ? _mutedLavender : Colors.white,
                      size: 22,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      _isAnalyzing ? 'Stop' : 'Start',
                      style: TextStyle(
                        color: _isAnalyzing
                            ? _mutedLavender
                            : Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),

          // Reset
          GestureDetector(
            onTap: _resetSession,
            child: Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 20, vertical: 16),
              decoration: BoxDecoration(
                color: _surfaceCard,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: _surfaceBorder, width: 1.5),
              ),
              child: const Row(
                children: [
                  Icon(Icons.refresh_rounded,
                      color: _mutedLavender, size: 20),
                  SizedBox(width: 6),
                  Text('Reset',
                      style: TextStyle(
                        color: _mutedLavender,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      )),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}