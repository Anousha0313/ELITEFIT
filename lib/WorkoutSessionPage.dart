import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'YoutubePlayerPage.dart';
import 'dart:async';

class WorkoutSessionPage extends StatefulWidget {
  final Map<String, dynamic> trainer;
  final String workoutId;
  final String workoutTitle;

  const WorkoutSessionPage({
    super.key,
    required this.trainer,
    required this.workoutId,
    required this.workoutTitle,
  });

  @override
  State<WorkoutSessionPage> createState() => _WorkoutSessionPageState();
}

class _WorkoutSessionPageState extends State<WorkoutSessionPage> {
  Timer? _timer;
  int _seconds = 0;
  bool _isRunning = false;
  bool _isPaused = false;
  bool _isCompleted = false;
  double _progressPercentage = 0.0;
  List<DocumentSnapshot> _exerciseVideos = [];
  bool _isLoadingVideos = true;
  bool _isSavingProgress = false;

  @override
  void initState() {
    super.initState();
    _loadExerciseVideos();
    _startWorkout();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _loadExerciseVideos() async {
    try {
      final videosSnapshot = await FirebaseFirestore.instance
          .collection('trainers')
          .doc(widget.trainer['trainerId'])
          .collection('exercises')
          .orderBy('title')
          .get();

      setState(() {
        _exerciseVideos = videosSnapshot.docs;
        _isLoadingVideos = false;
      });
    } catch (e) {
      setState(() {
        _isLoadingVideos = false;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to load exercise videos: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _startWorkout() {
    setState(() {
      _isRunning = true;
      _isPaused = false;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _seconds++;
      });
    });
  }

  void _pauseWorkout() {
    setState(() {
      _isPaused = true;
      _isRunning = false;
    });
    _timer?.cancel();
  }

  void _resumeWorkout() {
    setState(() {
      _isPaused = false;
      _isRunning = true;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _seconds++;
      });
    });
  }

  Future<void> _stopWorkout() async {
    _timer?.cancel();

    final targetDuration = 30 * 60; // 30 minutes in seconds
    _progressPercentage =
        (_seconds / targetDuration * 100).clamp(0.0, 100.0);

    setState(() {
      _isRunning   = false;
      _isPaused    = false;
      _isCompleted = true;
      _isSavingProgress = true;
    });

    // ── Write progress to Firestore ───────────────────────────────
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid != null) {
      final now      = DateTime.now();
      final todayKey =
          '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';

      try {
        // 1. Update today's progress document
        await FirebaseFirestore.instance
            .collection('users')
            .doc(uid)
            .collection('progress')
            .doc(todayKey)
            .set({
          'workoutCompleted': true,
          'workoutScore':     _progressPercentage.round(),
          'lastUpdated':      FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));

        // 2. Add entry to workout_logs
        await FirebaseFirestore.instance
            .collection('users')
            .doc(uid)
            .collection('workout_logs')
            .add({
          'workoutName':     widget.trainer['exercise'] ?? 'Workout Session',
          'trainerName':     widget.trainer['trainerName'] ?? '',
          'durationMinutes': (_seconds / 60).round(),
          'progressPercent': _progressPercentage.round(),
          'completedAt':     FieldValue.serverTimestamp(),
        });
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Could not save progress: $e'),
              backgroundColor: Colors.red,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
            ),
          );
        }
      }
    }

    setState(() => _isSavingProgress = false);
    _showWorkoutSummary();
  }

  void _showWorkoutSummary() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Row(
            children: [
              Icon(Icons.check_circle,
                  color: Color(0xFF10B981), size: 32),
              SizedBox(width: 12),
              Text('Workout Complete!'),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Great job! Here\'s your workout summary:',
                style:
                TextStyle(fontSize: 16, color: Color(0xFF9CA3AF)),
              ),
              const SizedBox(height: 16),
              _buildSummaryRow('Duration', _formatDuration(_seconds)),
              _buildSummaryRow('Progress',
                  '${_progressPercentage.toStringAsFixed(1)}%'),
              _buildSummaryRow(
                  'Exercise', widget.trainer['exercise'] ?? '--'),
              _buildSummaryRow(
                  'Trainer', widget.trainer['trainerName'] ?? '--'),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFECFDF5),
                  borderRadius: BorderRadius.circular(12),
                  border:
                  Border.all(color: const Color(0xFF6EE7B7)),
                ),
                child: Column(
                  children: [
                    Text(
                      'Progress: ${_progressPercentage.toStringAsFixed(1)}%',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF10B981),
                      ),
                    ),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(
                      value: _progressPercentage / 100,
                      backgroundColor: const Color(0xFFD1D5DB),
                      valueColor: const AlwaysStoppedAnimation<Color>(
                          Color(0xFF10B981)),
                      minHeight: 8,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              // ── Saved indicator ──────────────────────────────────
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                    horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: const Color(0xFFF0FDF4),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                      color: const Color(0xFF86EFAC)),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.check_circle_outline_rounded,
                        color: Color(0xFF16A34A), size: 16),
                    SizedBox(width: 8),
                    Text(
                      'Progress saved to your profile ✓',
                      style: TextStyle(
                          color: Color(0xFF16A34A),
                          fontSize: 12,
                          fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.of(context).pop();
              },
              child: const Text(
                'Done',
                style: TextStyle(color: Color(0xFF7C3AED)),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildSummaryRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: const TextStyle(
                  fontSize: 14, color: Color(0xFF9CA3AF))),
          Text(value,
              style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF374151))),
        ],
      ),
    );
  }

  String _formatDuration(int totalSeconds) {
    final hours   = totalSeconds ~/ 3600;
    final minutes = (totalSeconds % 3600) ~/ 60;
    final seconds = totalSeconds % 60;

    if (hours > 0) {
      return '${hours}h ${minutes}m ${seconds}s';
    } else if (minutes > 0) {
      return '${minutes}m ${seconds}s';
    } else {
      return '${seconds}s';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF4FF),
      appBar: AppBar(
        title: const Text('Workout Session'),
        backgroundColor: const Color(0xFFF3E8FF),
        foregroundColor: const Color(0xFF7C3AED),
        elevation: 0,
        actions: [
          if (!_isCompleted)
            IconButton(
              icon: const Icon(Icons.stop),
              onPressed: _stopWorkout,
              tooltip: 'Stop Workout',
            ),
        ],
      ),
      body: _isLoadingVideos
          ? const Center(
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(
              Color(0xFF7C3AED)),
        ),
      )
          : SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Timer Card ─────────────────────────────────
            Card(
              color: Colors.white,
              elevation: 1,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0xFFF3E8FF),
                      Color(0xFFE9D5FF),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Text(
                      _formatDuration(_seconds),
                      style: const TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF7C3AED),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _isSavingProgress
                          ? 'Saving progress...'
                          : _isRunning
                          ? 'Workout in Progress'
                          : _isPaused
                          ? 'Workout Paused'
                          : _isCompleted
                          ? 'Workout Completed ✓'
                          : 'Ready to Start',
                      style: const TextStyle(
                        fontSize: 16,
                        color: Color(0xFFA855F7),
                      ),
                    ),
                    if (_isSavingProgress) ...[
                      const SizedBox(height: 12),
                      const SizedBox(
                        width: 24, height: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          color: Color(0xFF7C3AED),
                        ),
                      ),
                    ],
                    if (_isCompleted && !_isSavingProgress) ...[
                      const SizedBox(height: 16),
                      Text(
                        'Progress: ${_progressPercentage.toStringAsFixed(1)}%',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF10B981),
                        ),
                      ),
                      const SizedBox(height: 8),
                      LinearProgressIndicator(
                        value: _progressPercentage / 100,
                        backgroundColor:
                        const Color(0xFFD1D5DB),
                        valueColor:
                        const AlwaysStoppedAnimation<Color>(
                            Color(0xFF10B981)),
                        minHeight: 6,
                      ),
                    ],
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // ── Control Buttons ────────────────────────────
            if (!_isCompleted) ...[
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: _isRunning
                          ? _pauseWorkout
                          : _resumeWorkout,
                      icon: Icon(_isRunning
                          ? Icons.pause
                          : Icons.play_arrow),
                      label: Text(_isRunning
                          ? 'Pause'
                          : _isPaused
                          ? 'Resume'
                          : 'Start'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _isRunning
                            ? const Color(0xFFF59E0B)
                            : const Color(0xFF10B981),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                            vertical: 16),
                        shape: RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.circular(12)),
                        elevation: 2,
                        textStyle: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed:
                      _isSavingProgress ? null : _stopWorkout,
                      icon: const Icon(Icons.stop),
                      label: const Text('Stop'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                        const Color(0xFFF87171),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                            vertical: 16),
                        shape: RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.circular(12)),
                        elevation: 2,
                        textStyle: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
            ],

            // ── Trainer Info Card ──────────────────────────
            Card(
              color: Colors.white,
              elevation: 1,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.person,
                            color: Color(0xFF7C3AED), size: 24),
                        SizedBox(width: 8),
                        Text(
                          'Trainer Information',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF374151),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _buildInfoRow(
                      icon: Icons.badge,
                      label: 'Trainer',
                      value: widget.trainer['trainerName'] ??
                          'Unknown',
                    ),
                    _buildInfoRow(
                      icon: Icons.fitness_center,
                      label: 'Exercise',
                      value: widget.trainer['exercise'] ??
                          'General',
                    ),
                    _buildInfoRow(
                      icon: Icons.location_on,
                      label: 'Gym',
                      value:
                      widget.trainer['gymName'] ?? 'Unknown',
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // ── Exercise Videos ────────────────────────────
            Row(
              children: [
                const Icon(Icons.play_circle_fill,
                    color: Color(0xFFEC4899), size: 28),
                const SizedBox(width: 8),
                Text(
                  'Exercise Videos',
                  style: Theme.of(context)
                      .textTheme
                      .headlineSmall
                      ?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF374151),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            if (_exerciseVideos.isEmpty)
              Card(
                color: Colors.white,
                elevation: 1,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    children: [
                      const Icon(Icons.video_library_outlined,
                          size: 48, color: Color(0xFFD1D5DB)),
                      const SizedBox(height: 16),
                      Text(
                        'No videos available',
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(
                            color: const Color(0xFF9CA3AF)),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Check back later for new exercise videos',
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(
                            color: const Color(0xFFD1D5DB)),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              )
            else
              ...(_exerciseVideos.map((video) {
                final videoData =
                video.data() as Map<String, dynamic>;
                return Card(
                  color: Colors.white,
                  elevation: 1,
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () {
                      final youtubeUrl = videoData['videoUrl'];
                      if (youtubeUrl == null ||
                          youtubeUrl.isEmpty) {
                        ScaffoldMessenger.of(context)
                            .showSnackBar(
                          const SnackBar(
                            content: Text(
                                'Video URL is not available'),
                            backgroundColor: Colors.red,
                          ),
                        );
                        return;
                      }
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => YouTubePlayerPage(
                              youtubeUrl: youtubeUrl),
                        ),
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Container(
                            width: 60, height: 60,
                            decoration: BoxDecoration(
                              color: const Color(0xFFFCE7F3),
                              borderRadius:
                              BorderRadius.circular(12),
                            ),
                            child: const Icon(
                                Icons.play_circle_fill,
                                color: Color(0xFFEC4899),
                                size: 32),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                Text(
                                  videoData['title'] ??
                                      'Untitled Video',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16,
                                    color: Color(0xFF374151),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                const Text(
                                  'Tap to play',
                                  style: TextStyle(
                                      color: Color(0xFF9CA3AF),
                                      fontSize: 14),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: const Color(0xFFEC4899),
                              borderRadius:
                              BorderRadius.circular(20),
                            ),
                            child: const Text(
                              'Play',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList()),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: const Color(0xFF9CA3AF)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF9CA3AF),
                        fontWeight: FontWeight.w500)),
                const SizedBox(height: 2),
                Text(value,
                    style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF374151))),
              ],
            ),
          ),
        ],
      ),
    );
  }
}