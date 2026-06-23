import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class TraineeDetailPage extends StatefulWidget {
  final String traineeId;

  TraineeDetailPage({required this.traineeId});

  @override
  _TraineeDetailPageState createState() => _TraineeDetailPageState();
}

class _TraineeDetailPageState extends State<TraineeDetailPage>
    with SingleTickerProviderStateMixin {

  final _exerciseController = TextEditingController();
  final _setsController     = TextEditingController();
  final _repsController     = TextEditingController();
  final _notesController    = TextEditingController();
  final _durationController = TextEditingController();

  bool _isSaving   = false;
  int  _activeTab  = 0; // 0 = Workouts, 1 = Progress

  static const Color bgPage        = Color(0xFFF7F5FF);
  static const Color bgMid         = Color(0xFFEFEBFF);
  static const Color surfaceCard   = Color(0xFFFFFFFF);
  static const Color borderColor   = Color(0xFFDDD6FE);
  static const Color primaryPurple = Color(0xFF7C3AED);
  static const Color brightPurple  = Color(0xFF9F6FF5);
  static const Color deepViolet    = Color(0xFF5B21B6);
  static const Color tealColor     = Color(0xFF00BCD4);
  static const Color textDark      = Color(0xFF1E1B2E);
  static const Color textMuted     = Color(0xFF7C6FAF);
  static const Color textDim       = Color(0xFF9E94CC);
  static const Color scoreGreen    = Color(0xFF059669);
  static const Color scoreAmber    = Color(0xFFD97706);
  static const Color scoreRed      = Color(0xFFDC2626);

  @override
  void dispose() {
    _exerciseController.dispose();
    _setsController.dispose();
    _repsController.dispose();
    _notesController.dispose();
    _durationController.dispose();
    super.dispose();
  }

  // ── Add workout plan ──────────────────────────────────────────────

  Future<void> _addWorkout() async {
    if (_exerciseController.text.trim().isEmpty) return;
    setState(() => _isSaving = true);

    final now      = DateTime.now();
    final monthKey = '${now.year}-${now.month.toString().padLeft(2,'0')}';
    final dayKey   = '${now.year}-${now.month.toString().padLeft(2,'0')}-${now.day.toString().padLeft(2,'0')}';
    final exercises = [_exerciseController.text.trim()];
    final duration  = int.tryParse(_durationController.text.trim()) ?? 0;

    // Save to workoutPlans collection
    await FirebaseFirestore.instance.collection('workoutPlans').add({
      'traineeId':  widget.traineeId,
      'exercise':   _exerciseController.text.trim(),
      'sets':       _setsController.text.trim(),
      'reps':       _repsController.text.trim(),
      'notes':      _notesController.text.trim(),
      'duration':   duration,
      'createdAt':  FieldValue.serverTimestamp(),
    });

    // ✅ Also save to trainee's trainer_sessions for progress tracking
    await FirebaseFirestore.instance
        .collection('users')
        .doc(widget.traineeId)
        .collection('trainer_sessions')
        .add({
      'trainerName':      'Your Trainer',
      'exercises':        exercises,
      'notes':            _notesController.text.trim(),
      'durationMinutes':  duration,
      'date':             FieldValue.serverTimestamp(),
      'monthKey':         monthKey,
      'dayKey':           dayKey,
    });

    // ✅ Mark workout as completed in daily progress
    await FirebaseFirestore.instance
        .collection('users')
        .doc(widget.traineeId)
        .collection('progress')
        .doc(dayKey)
        .set({
      'workoutCompleted': true,
      'lastWorkout':      _exerciseController.text.trim(),
      'lastWorkoutAt':    FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));

    _exerciseController.clear();
    _setsController.clear();
    _repsController.clear();
    _notesController.clear();
    _durationController.clear();

    setState(() => _isSaving = false);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: const Row(
          children: [
            Icon(Icons.check_circle_rounded, color: Colors.white, size: 16),
            SizedBox(width: 8),
            Text('Workout added & saved to trainee progress!'),
          ],
        ),
        backgroundColor: primaryPurple,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ));
    }
  }

  Future<void> _deleteWorkout(String docId) async {
    await FirebaseFirestore.instance.collection('workoutPlans').doc(docId).delete();
  }

  // ── Build ─────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgPage,
      appBar: AppBar(
        backgroundColor: bgPage,
        elevation: 0,
        title: const Text('Trainee Detail',
            style: TextStyle(color: textDark, fontWeight: FontWeight.w800)),
      ),
      body: Column(
        children: [
          // Tab bar
          Container(
            margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: surfaceCard,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: borderColor),
            ),
            child: Row(
              children: [
                _tabBtn('Workouts', 0, Icons.fitness_center_rounded),
                _tabBtn('Progress', 1, Icons.bar_chart_rounded),
              ],
            ),
          ),

          const SizedBox(height: 8),

          Expanded(
            child: _activeTab == 0
                ? _buildWorkoutsTab()
                : _buildProgressTab(),
          ),
        ],
      ),
    );
  }

  Widget _tabBtn(String label, int index, IconData icon) {
    final isActive = _activeTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _activeTab = index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isActive ? primaryPurple : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 16, color: isActive ? Colors.white : textMuted),
              const SizedBox(width: 6),
              Text(label,
                  style: TextStyle(
                    color: isActive ? Colors.white : textMuted,
                    fontSize: 13,
                    fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                  )),
            ],
          ),
        ),
      ),
    );
  }

  // ── Workouts tab ──────────────────────────────────────────────────

  Widget _buildWorkoutsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Add Workout',
              style: TextStyle(color: textDark, fontSize: 16, fontWeight: FontWeight.w800)),
          const SizedBox(height: 12),

          _textField(controller: _exerciseController, hint: 'Exercise name', icon: Icons.fitness_center_rounded),
          const SizedBox(height: 10),

          Row(
            children: [
              Expanded(child: _textField(
                  controller: _setsController,
                  hint: 'Sets',
                  icon: Icons.repeat_rounded,
                  keyboardType: TextInputType.number)),
              const SizedBox(width: 10),
              Expanded(child: _textField(
                  controller: _repsController,
                  hint: 'Reps',
                  icon: Icons.numbers_rounded,
                  keyboardType: TextInputType.number)),
              const SizedBox(width: 10),
              Expanded(child: _textField(
                  controller: _durationController,
                  hint: 'Min',
                  icon: Icons.timer_rounded,
                  keyboardType: TextInputType.number)),
            ],
          ),
          const SizedBox(height: 10),

          _textField(controller: _notesController, hint: 'Notes (optional)', icon: Icons.notes_rounded, maxLines: 2),
          const SizedBox(height: 16),

          GestureDetector(
            onTap: _isSaving ? null : _addWorkout,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                    colors: [primaryPurple, deepViolet],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: primaryPurple.withOpacity(0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: _isSaving
                  ? const Center(
                child: SizedBox(
                  width: 18, height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2.5, color: Colors.white),
                ),
              )
                  : const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.add_rounded, color: Colors.white, size: 18),
                  SizedBox(width: 8),
                  Text('ADD WORKOUT',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.5)),
                ],
              ),
            ),
          ),

          const SizedBox(height: 28),
          const Text('Assigned Workouts',
              style: TextStyle(color: textDark, fontSize: 16, fontWeight: FontWeight.w800)),
          const SizedBox(height: 12),

          StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance
                .collection('workoutPlans')
                .where('traineeId', isEqualTo: widget.traineeId)
                .orderBy('createdAt', descending: true)
                .snapshots(),
            builder: (context, snapshot) {
              if (!snapshot.hasData) {
                return const Center(child: CircularProgressIndicator(color: primaryPurple));
              }
              final workouts = snapshot.data!.docs;
              if (workouts.isEmpty) {
                return Text('No workouts assigned yet.',
                    style: TextStyle(color: textDim, fontSize: 13));
              }
              return Column(
                children: workouts.map((doc) {
                  final data  = doc.data() as Map<String, dynamic>;
                  final sets  = data['sets']  ?? '';
                  final reps  = data['reps']  ?? '';
                  final notes = data['notes'] ?? '';
                  final mins  = data['duration'] ?? 0;

                  return Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: surfaceCard,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: borderColor, width: 1.5),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: primaryPurple.withOpacity(0.08),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(Icons.fitness_center_rounded,
                              color: primaryPurple, size: 18),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(data['exercise'] ?? '',
                                  style: const TextStyle(
                                      color: textDark, fontSize: 14, fontWeight: FontWeight.w700)),
                              if (sets.toString().isNotEmpty || reps.toString().isNotEmpty)
                                Text(
                                    '${sets.toString().isNotEmpty ? "$sets sets" : ""}'
                                        '${sets.toString().isNotEmpty && reps.toString().isNotEmpty ? " · " : ""}'
                                        '${reps.toString().isNotEmpty ? "$reps reps" : ""}'
                                        '${mins > 0 ? " · $mins min" : ""}',
                                    style: const TextStyle(color: textMuted, fontSize: 12.5)),
                              if (notes.toString().isNotEmpty)
                                Text(notes, style: const TextStyle(color: textDim, fontSize: 12)),
                            ],
                          ),
                        ),
                        GestureDetector(
                          onTap: () => _deleteWorkout(doc.id),
                          child: const Icon(Icons.delete_outline_rounded, color: textDim, size: 20),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              );
            },
          ),
          SizedBox(height: MediaQuery.of(context).padding.bottom + 24),
        ],
      ),
    );
  }

  // ── Progress tab ──────────────────────────────────────────────────

  Widget _buildProgressTab() {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('users')
          .doc(widget.traineeId)
          .collection('trainer_sessions')
          .orderBy('date', descending: true)
          .snapshots(),
      builder: (context, trainerSnap) {
        return StreamBuilder<QuerySnapshot>(
          stream: FirebaseFirestore.instance
              .collection('users')
              .doc(widget.traineeId)
              .collection('ai_sessions')
              .orderBy('completedAt', descending: true)
              .snapshots(),
          builder: (context, aiSnap) {
            final trainerSessions = trainerSnap.data?.docs ?? [];
            final aiSessions      = aiSnap.data?.docs ?? [];

            return ListView(
              padding: const EdgeInsets.all(16),
              children: [

                // Summary cards
                Row(
                  children: [
                    _summaryCard('Trainer\nSessions', '${trainerSessions.length}',
                        Icons.person_rounded, tealColor),
                    const SizedBox(width: 10),
                    _summaryCard('AI\nSessions', '${aiSessions.length}',
                        Icons.bolt_rounded, primaryPurple),
                    const SizedBox(width: 10),
                    _summaryCard('Total\nWorkouts',
                        '${trainerSessions.length + aiSessions.length}',
                        Icons.fitness_center_rounded, scoreGreen),
                  ],
                ),

                const SizedBox(height: 20),

                if (trainerSessions.isNotEmpty) ...[
                  const Text('Trainer Sessions',
                      style: TextStyle(color: textDark, fontSize: 15, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 10),
                  ...trainerSessions.map((doc) {
                    final d        = doc.data() as Map<String, dynamic>;
                    final ts       = (d['date'] as Timestamp?)?.toDate();
                    final dateStr  = ts != null
                        ? '${ts.day}/${ts.month}/${ts.year}'
                        : '--';
                    final exercises = (d['exercises'] as List? ?? []).cast<String>();
                    final duration  = d['durationMinutes'] as int? ?? 0;
                    final notes     = d['notes'] as String? ?? '';

                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: surfaceCard,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: borderColor),
                        boxShadow: [BoxShadow(
                          color: tealColor.withOpacity(0.05),
                          blurRadius: 8, offset: const Offset(0, 2),
                        )],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                      colors: [tealColor, Color(0xFF0097A7)]),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Icon(Icons.person_rounded,
                                    color: Colors.white, size: 16),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text('Trainer Session',
                                    style: const TextStyle(
                                        color: textDark, fontSize: 14, fontWeight: FontWeight.w700)),
                              ),
                              Text(dateStr,
                                  style: const TextStyle(color: textMuted, fontSize: 11)),
                              if (duration > 0) ...[
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: tealColor.withOpacity(0.08),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text('$duration min',
                                      style: const TextStyle(
                                          color: tealColor, fontSize: 11, fontWeight: FontWeight.w700)),
                                ),
                              ],
                            ],
                          ),
                          if (exercises.isNotEmpty) ...[
                            const SizedBox(height: 8),
                            Wrap(
                              spacing: 6, runSpacing: 6,
                              children: exercises.map((e) => Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: tealColor.withOpacity(0.06),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(color: tealColor.withOpacity(0.2)),
                                ),
                                child: Text(e,
                                    style: const TextStyle(
                                        color: tealColor, fontSize: 11, fontWeight: FontWeight.w600)),
                              )).toList(),
                            ),
                          ],
                          if (notes.isNotEmpty) ...[
                            const SizedBox(height: 8),
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: bgMid,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(notes,
                                  style: const TextStyle(
                                      color: textMuted, fontSize: 12, height: 1.4)),
                            ),
                          ],
                        ],
                      ),
                    );
                  }),
                  const SizedBox(height: 16),
                ],

                if (aiSessions.isNotEmpty) ...[
                  const Text('AI Workout Sessions',
                      style: TextStyle(color: textDark, fontSize: 15, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 10),
                  ...aiSessions.map((doc) {
                    final d          = doc.data() as Map<String, dynamic>;
                    final ts         = (d['completedAt'] as Timestamp?)?.toDate();
                    final dateStr    = ts != null
                        ? '${ts.day}/${ts.month}/${ts.year}'
                        : '--';
                    final exercise   = d['exerciseName'] as String? ?? 'Workout';
                    final totalReps  = d['totalReps']   as int? ?? 0;
                    final correct    = d['correctReps'] as int? ?? 0;
                    final accuracy   = totalReps > 0
                        ? '${((correct / totalReps) * 100).round()}%'
                        : '--';

                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: surfaceCard,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: borderColor),
                        boxShadow: [BoxShadow(
                          color: primaryPurple.withOpacity(0.05),
                          blurRadius: 8, offset: const Offset(0, 2),
                        )],
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                  colors: [primaryPurple, Color(0xFF5B21B6)]),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Icon(Icons.bolt_rounded,
                                color: Colors.white, size: 16),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(exercise,
                                    style: const TextStyle(
                                        color: textDark, fontSize: 14, fontWeight: FontWeight.w700)),
                                Text('$totalReps reps · $correct correct · $accuracy accuracy',
                                    style: const TextStyle(color: textMuted, fontSize: 12)),
                              ],
                            ),
                          ),
                          Text(dateStr,
                              style: const TextStyle(color: textMuted, fontSize: 11)),
                        ],
                      ),
                    );
                  }),
                ],

                if (trainerSessions.isEmpty && aiSessions.isEmpty)
                  Container(
                    padding: const EdgeInsets.all(32),
                    decoration: BoxDecoration(
                      color: surfaceCard,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: borderColor),
                    ),
                    child: const Column(
                      children: [
                        Icon(Icons.bar_chart_rounded, color: textDim, size: 40),
                        SizedBox(height: 12),
                        Text('No sessions yet',
                            style: TextStyle(
                                color: textDark, fontSize: 15, fontWeight: FontWeight.w700)),
                        SizedBox(height: 6),
                        Text('Assign workouts to see trainee progress here.',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: textMuted, fontSize: 13, height: 1.5)),
                      ],
                    ),
                  ),

                SizedBox(height: MediaQuery.of(context).padding.bottom + 24),
              ],
            );
          },
        );
      },
    );
  }

  Widget _summaryCard(String label, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: surfaceCard,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: borderColor),
          boxShadow: [BoxShadow(
            color: color.withOpacity(0.06),
            blurRadius: 8, offset: const Offset(0, 2),
          )],
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(height: 6),
            Text(value,
                style: TextStyle(color: color, fontSize: 18, fontWeight: FontWeight.w800)),
            Text(label,
                textAlign: TextAlign.center,
                style: const TextStyle(color: textMuted, fontSize: 9, height: 1.3)),
          ],
        ),
      ),
    );
  }

  Widget _textField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      style: const TextStyle(color: textDark, fontSize: 14),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: textDim, fontSize: 14),
        prefixIcon: Icon(icon, color: textMuted, size: 20),
        filled: true,
        fillColor: surfaceCard,
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: borderColor, width: 1.5)),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: borderColor, width: 1.5)),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: primaryPurple, width: 1.5)),
        contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      ),
    );
  }
}