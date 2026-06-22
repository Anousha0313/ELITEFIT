import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:newproject/WelcomePage.dart';
import 'ChatWithTrainerPage.dart';
import 'TrainerPage.dart';
import 'WorkoutSessionPage.dart';
import 'ChatPage.dart';
class TrainerDetailPage extends StatelessWidget {
  final String trainerId;
  const TrainerDetailPage({super.key, required this.trainerId});

  @override
  Widget build(BuildContext context) {
    final trainerDoc = FirebaseFirestore.instance.collection('trainers').doc(trainerId);

    return Scaffold(
      backgroundColor: const Color(0xFFFDF4FF), // Very light purple background
      body: FutureBuilder<DocumentSnapshot>(
        future: trainerDoc.get(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Scaffold(
              appBar: AppBar(
                title: const Text("Trainer Details"),
                backgroundColor: const Color(0xFFF3E8FF), // Light purple
                foregroundColor: const Color(0xFF7C3AED), // Purple 600
                elevation: 0,
                actions: [
                  IconButton(
                    icon: const Icon(Icons.home),
                    onPressed: () {
                      Navigator.pushNamedAndRemoveUntil(
                        context,
                        WelcomePage() as String, // Replace with your welcome page route
                            (route) => false,
                      );
                    },
                    tooltip: 'Go to Welcome',
                  ),
                ],
              ),
              body: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.error_outline, size: 64, color: const Color(0xFFF87171)), // Light red
                    const SizedBox(height: 16),
                    Text(
                      'Failed to load trainer',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Please try again later',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: const Color(0xFF9CA3AF), // Light gray
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          if (!snapshot.hasData || snapshot.connectionState == ConnectionState.waiting) {
            return Scaffold(
              appBar: AppBar(
                title: const Text("Trainer Details"),
                backgroundColor: const Color(0xFFF3E8FF), // Light purple
                foregroundColor: const Color(0xFF7C3AED), // Purple 600
                elevation: 0,
                actions: [
                  IconButton(
                    icon: const Icon(Icons.home),
                    onPressed: () {
                      Navigator.pushNamedAndRemoveUntil(
                        context,
                        WelcomePage() as String, // Replace with your welcome page route
                            (route) => false,
                      );
                    },
                    tooltip: 'Go to Welcome',
                  ),
                ],
              ),
              body: const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF7C3AED)), // Purple 600
                    ),
                    SizedBox(height: 16),
                    Text('Loading trainer details...'),
                  ],
                ),
              ),
            );
          }

          if (!snapshot.data!.exists) {
            return Scaffold(
              appBar: AppBar(
                title: const Text("Trainer Details"),
                backgroundColor: const Color(0xFFF3E8FF), // Light purple
                foregroundColor: const Color(0xFF7C3AED), // Purple 600
                elevation: 0,
                actions: [
                  IconButton(
                    icon: const Icon(Icons.home),
                    onPressed: () {
                      Navigator.pushNamedAndRemoveUntil(
                        context,
                        WelcomePage() as String, // Replace with your welcome page route
                            (route) => false,
                      );
                    },
                    tooltip: 'Go to Welcome',
                  ),
                ],
              ),
              body: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.person_off, size: 64, color: const Color(0xFFD1D5DB)), // Light gray
                    const SizedBox(height: 16),
                    Text(
                      'Trainer not found',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: const Color(0xFF9CA3AF), // Light gray
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          final trainer = snapshot.data!;
          final data = trainer.data() as Map<String, dynamic>;

          return CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 200,
                pinned: true,
                backgroundColor: const Color(0xFFF3E8FF), // Light purple
                foregroundColor: const Color(0xFF7C3AED), // Purple 600
                actions: [
                  IconButton(
                    icon: const Icon(Icons.home),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => TrainerPage(),
                        ),
                      );
                    },
                    tooltip: 'Go to Welcome',
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  title: Text(
                    data['name'] ?? 'Unknown Trainer',
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF7C3AED), // Purple 600
                      shadows: [
                        Shadow(
                          offset: Offset(0, 1),
                          blurRadius: 3,
                          color: Color(0x40000000),
                        ),
                      ],
                    ),
                  ),
                  background: Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color(0xFFF3E8FF), // Light purple
                          Color(0xFFE9D5FF), // Slightly deeper light purple
                        ],
                      ),
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.fitness_center,
                        size: 80,
                        color: Color(0xFFA855F7), // Purple 500
                      ),
                    ),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildInfoCard(
                        icon: Icons.person,
                        title: 'Trainer Information',
                        children: [
                          _buildInfoRow(
                            icon: Icons.badge,
                            label: 'Name',
                            value: data['name'] ?? 'Not specified',
                          ),
                          _buildInfoRow(
                            icon: Icons.location_on,
                            label: 'Gym',
                            value: data['gymName'] ?? 'Not specified',
                          ),
                          _buildInfoRow(
                            icon: Icons.fitness_center,
                            label: 'Specialization',
                            value: data['exercise'] ?? 'Not specified',
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // What We Will Do Section
                      _buildInfoCard(
                        icon: Icons.assignment,
                        title: 'What We Will Do',
                        children: [
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: const Color(0xFFECFDF5), // Light mint green
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: const Color(0xFF6EE7B7), // Light green
                                width: 1,
                              ),
                            ),
                            child: Text(
                              data['whatWeWillDo'] ?? 'Join our comprehensive fitness program designed to help you achieve your goals through personalized training, proper form guidance, and progressive workout routines.',
                              style: const TextStyle(
                                fontSize: 16,
                                height: 1.5,
                                color: Color(0xFF374151), // Dark gray
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),

                      // Action Buttons
                      Column(
                        children: [
                          // Start Workout Session Button
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => WorkoutSessionPage(
                                      trainer: {
                                        'trainerId': trainerId,
                                        'trainerName': data['name'] ?? 'Trainer',
                                        'exercise': data['exercise'] ?? 'General Fitness',
                                        'gymName': data['gymName'] ?? 'Gym',
                                        'whatWeWillDo': data['whatWeWillDo'] ?? 'Personalized training session',
                                      }, workoutId: '', workoutTitle: '',
                                    ),
                                  ),
                                );
                              },
                              icon: const Icon(Icons.play_arrow, size: 24),
                              label: const Text('Start Workout Session'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF10B981), // Light emerald
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(vertical: 16),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                elevation: 2,
                                shadowColor: const Color(0xFF10B981).withOpacity(0.3),
                                textStyle: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),

                          // Chat Button
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              onPressed: () {
                                final uid = FirebaseAuth.instance.currentUser?.uid;
                                if (uid == null) return;
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => ChatPage(
                                      currentUserId: uid,
                                      otherUserId: trainerId,
                                      otherUserName: data['name'] ?? 'Trainer',
                                    ),
                                  ),
                                );
                              },
                              icon: const Icon(Icons.chat, size: 20),
                              label: const Text('Chat with Trainer'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF60A5FA), // Light blue
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(vertical: 14),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                elevation: 2,
                                shadowColor: const Color(0xFF60A5FA).withOpacity(0.3),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String title,
    required List<Widget> children,
  }) {
    return Card(
      color: Colors.white,
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: const Color(0xFF7C3AED), size: 24), // Purple 600
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF374151), // Dark gray
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ...children,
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
          Icon(icon, size: 20, color: const Color(0xFF9CA3AF)), // Light gray
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF9CA3AF), // Light gray
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF374151), // Dark gray
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}