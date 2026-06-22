import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class TraineeDetailPage extends StatefulWidget {
  final String traineeId;

  TraineeDetailPage({required this.traineeId});

  @override
  _TraineeDetailPageState createState() => _TraineeDetailPageState();
}

class _TraineeDetailPageState extends State<TraineeDetailPage> {
  final _exerciseController = TextEditingController();
  final _setsController = TextEditingController();
  final _repsController = TextEditingController();
  final _notesController = TextEditingController();

  bool _isSaving = false;

  // ─── Palette (matches WelcomePage) ───────────────────────────────────────
  static const Color bgPage        = Color(0xFFF7F5FF);
  static const Color surfaceCard   = Color(0xFFFFFFFF);
  static const Color borderColor   = Color(0xFFDDD6FE);
  static const Color primaryPurple = Color(0xFF7C3AED);
  static const Color deepViolet    = Color(0xFF5B21B6);
  static const Color textDark      = Color(0xFF1E1B2E);
  static const Color textMuted     = Color(0xFF7C6FAF);
  static const Color textDim       = Color(0xFF9E94CC);

  @override
  void dispose() {
    _exerciseController.dispose();
    _setsController.dispose();
    _repsController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _addWorkout() async {
    if (_exerciseController.text.trim().isEmpty) return;

    setState(() => _isSaving = true);

    await FirebaseFirestore.instance.collection('workoutPlans').add({
      'traineeId': widget.traineeId,
      'exercise': _exerciseController.text.trim(),
      'sets': _setsController.text.trim(),
      'reps': _repsController.text.trim(),
      'notes': _notesController.text.trim(),
      'createdAt': FieldValue.serverTimestamp(),
    });

    _exerciseController.clear();
    _setsController.clear();
    _repsController.clear();
    _notesController.clear();

    setState(() => _isSaving = false);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Workout added')),
      );
    }
  }

  Future<void> _deleteWorkout(String docId) async {
    await FirebaseFirestore.instance.collection('workoutPlans').doc(docId).delete();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgPage,
      appBar: AppBar(
        backgroundColor: bgPage,
        elevation: 0,
        title: const Text('Trainee Workouts',
            style: TextStyle(color: textDark, fontWeight: FontWeight.w800)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Add workout',
                style: TextStyle(color: textDark, fontSize: 16, fontWeight: FontWeight.w800)),
            const SizedBox(height: 12),

            _textField(controller: _exerciseController, hint: 'Exercise name', icon: Icons.fitness_center_rounded),
            const SizedBox(height: 10),

            Row(
              children: [
                Expanded(child: _textField(controller: _setsController, hint: 'Sets', icon: Icons.repeat_rounded, keyboardType: TextInputType.number)),
                const SizedBox(width: 10),
                Expanded(child: _textField(controller: _repsController, hint: 'Reps', icon: Icons.numbers_rounded, keyboardType: TextInputType.number)),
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
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: _isSaving
                    ? const SizedBox(
                  height: 20, width: 20,
                  child: Center(
                    child: SizedBox(
                      height: 18, width: 18,
                      child: CircularProgressIndicator(strokeWidth: 2.5, color: Colors.white),
                    ),
                  ),
                )
                    : const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.add_rounded, color: Colors.white, size: 18),
                    SizedBox(width: 8),
                    Text('ADD WORKOUT',
                        style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w800, letterSpacing: 1.5)),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 28),
            const Text('Assigned workouts',
                style: TextStyle(color: textDark, fontSize: 16, fontWeight: FontWeight.w800)),
            const SizedBox(height: 12),

            StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('workoutPlans')
                  .where('traineeId', isEqualTo: widget.traineeId)
                  .orderBy('createdAt', descending: true)
                  .snapshots(),
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Text('Could not load workouts: ${snapshot.error}',
                      style: const TextStyle(color: textMuted));
                }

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
                    final data = doc.data() as Map<String, dynamic>;
                    final sets = data['sets'] ?? '';
                    final reps = data['reps'] ?? '';
                    final notes = data['notes'] ?? '';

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
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(data['exercise'] ?? '',
                                    style: const TextStyle(color: textDark, fontSize: 14, fontWeight: FontWeight.w700)),
                                if (sets.toString().isNotEmpty || reps.toString().isNotEmpty) ...[
                                  const SizedBox(height: 2),
                                  Text('${sets.toString().isNotEmpty ? "$sets sets" : ""}${sets.toString().isNotEmpty && reps.toString().isNotEmpty ? " · " : ""}${reps.toString().isNotEmpty ? "$reps reps" : ""}',
                                      style: const TextStyle(color: textMuted, fontSize: 12.5)),
                                ],
                                if (notes.toString().isNotEmpty) ...[
                                  const SizedBox(height: 2),
                                  Text(notes, style: const TextStyle(color: textDim, fontSize: 12)),
                                ],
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
    return Container(
      decoration: BoxDecoration(
        color: surfaceCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: borderColor, width: 1.5),
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        maxLines: maxLines,
        style: const TextStyle(color: textDark, fontSize: 14),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(color: textDim, fontSize: 14),
          prefixIcon: Icon(icon, color: textMuted, size: 20),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
        ),
      ),
    );
  }
}