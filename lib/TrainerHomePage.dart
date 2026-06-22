import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:newproject/ChatPage.dart';
import 'package:newproject/TraineeDetailPage.dart';
import 'package:newproject/WelcomePage.dart';

class TrainerHomePage extends StatelessWidget {
  final String trainerId;

  TrainerHomePage({required this.trainerId});

  // ─── Palette (matches WelcomePage) ───────────────────────────────────────
  static const Color bgPage        = Color(0xFFF7F5FF);
  static const Color surfaceCard   = Color(0xFFFFFFFF);
  static const Color borderColor   = Color(0xFFDDD6FE);
  static const Color primaryPurple = Color(0xFF7C3AED);
  static const Color textDark      = Color(0xFF1E1B2E);
  static const Color textMuted     = Color(0xFF7C6FAF);
  static const Color textDim       = Color(0xFF9E94CC);

  Future<void> _logout(BuildContext context) async {
    await FirebaseAuth.instance.signOut();
    if (!context.mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => WelcomePage()),
          (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    print('TrainerHomePage trainerId: $trainerId');
    return Scaffold(
      backgroundColor: bgPage,
      appBar: AppBar(
        backgroundColor: bgPage,
        elevation: 0,
        title: const Text('My Trainees',
            style: TextStyle(color: textDark, fontWeight: FontWeight.w800)),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout_rounded, color: textMuted),
            onPressed: () => _logout(context),
          ),
        ],
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('users')
            .where('trainerId', isEqualTo: trainerId)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(
              child: Text('Something went wrong: ${snapshot.error}',
                  style: const TextStyle(color: textMuted)),
            );
          }

          if (!snapshot.hasData) {
            return const Center(
              child: CircularProgressIndicator(color: primaryPurple),
            );
          }

          final trainees = snapshot.data!.docs;

          if (trainees.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.people_outline_rounded, size: 48, color: textDim),
                    const SizedBox(height: 16),
                    const Text('No trainees yet',
                        style: TextStyle(
                          color: textDark, fontSize: 18, fontWeight: FontWeight.w700,
                        )),
                    const SizedBox(height: 8),
                    Text(
                      'Trainees who select you as their trainer will appear here.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: textMuted, fontSize: 13, height: 1.5),
                    ),
                  ],
                ),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            itemCount: trainees.length,
            itemBuilder: (context, index) {
              final trainee = trainees[index];
              final data = trainee.data() as Map<String, dynamic>;
              final name = data['name'] ?? 'Trainee';
              final score = data['score'];

              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: surfaceCard,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: borderColor, width: 1.5),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 46, height: 46,
                      decoration: BoxDecoration(
                        color: primaryPurple.withOpacity(0.10),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Center(
                        child: Text(
                          name.isNotEmpty ? name[0].toUpperCase() : '?',
                          style: const TextStyle(
                            color: primaryPurple, fontSize: 18, fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: GestureDetector(
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => TraineeDetailPage(traineeId: trainee.id),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(name,
                                style: const TextStyle(
                                  color: textDark, fontSize: 15, fontWeight: FontWeight.w700,
                                )),
                            if (score != null) ...[
                              const SizedBox(height: 2),
                              Text('Score: $score%',
                                  style: const TextStyle(color: textMuted, fontSize: 12.5)),
                            ],
                          ],
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ChatPage(
                            currentUserId: trainerId,
                            otherUserId: trainee.id,
                            otherUserName: name,
                          ),
                        ),
                      ),
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: primaryPurple.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.chat_bubble_outline_rounded,
                            color: primaryPurple, size: 20),
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}