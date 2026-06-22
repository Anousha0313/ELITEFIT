import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'UserProgressPage.dart';

class TrainerUserListPage extends StatelessWidget {
  final String trainerName;
  const TrainerUserListPage({super.key, required this.trainerName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Users",
            style: TextStyle(fontWeight: FontWeight.w700, fontSize: 24)),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        elevation: 0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF6A5ACD), Color(0xFF9370DB), Color(0xFFBA55D3)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: StreamBuilder<QuerySnapshot>(
        // 🔥 Fetch only users assigned to THIS trainer
        stream: FirebaseFirestore.instance
            .collection('users')
            .where('trainer', isEqualTo: trainerName)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text('No users assigned yet.',
                  style: TextStyle(color: Colors.grey, fontSize: 16)),
            );
          }

          final users = snapshot.data!.docs;

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: users.length,
            itemBuilder: (context, index) {
              final data = users[index].data() as Map<String, dynamic>;
              final userUid = users[index].id; // this is the uid

              return Container(
                margin: const EdgeInsets.only(bottom: 14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.deepPurple.withOpacity(0.08),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                      horizontal: 20, vertical: 10),
                  leading: CircleAvatar(
                    backgroundColor: const Color(0xFF6A5ACD),
                    child: Text(
                      (data['name'] ?? 'U')[0].toUpperCase(),
                      style: const TextStyle(
                          color: Colors.white, fontWeight: FontWeight.w700),
                    ),
                  ),
                  title: Text(
                    data['name'] ?? 'Unknown User',
                    style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                        color: Color(0xFF2D3748)),
                  ),
                  subtitle: Text(
                    data['email'] ?? '',
                    style: TextStyle(color: Colors.grey[500], fontSize: 13),
                  ),
                  trailing: const Icon(Icons.arrow_forward_ios_rounded,
                      size: 16, color: Color(0xFF9370DB)),
                  onTap: () {
                    // 🔥 Navigate to THIS specific user's progress
                    // Navigator.push(
                    //   context,
                    //   // MaterialPageRoute(
                    //   //   builder: (_) => UserProgressPage(
                    //   //     targetUid: userUid,        // specific user's uid
                    //   //     userName: data['name'] ?? 'User',
                    //   //     isTrainerView: true,       // trainer can add entries
                    //   //   ),
                    //   // ),
                    // );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}