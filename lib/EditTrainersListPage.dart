//
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'EditTrainerPage.dart';

// Trainer model class
class Trainer {
  String docId;
  String trainerName;
  String gymName;
  String exercise;

  Trainer({
    required this.docId,
    required this.trainerName,
    required this.gymName,
    required this.exercise,
  });

  Map<String, dynamic> toMap() {
    return {
      'trainerName': trainerName,
      'gymName': gymName,
      'exercise': exercise,
      'createdAt': FieldValue.serverTimestamp(),
    };
  }

  factory Trainer.fromDocument(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>?;

    if (data == null) {
      throw Exception('Document data is null for document ${doc.id}');
    }

    // Debug print to see what data we're getting
    print('=== DOCUMENT DEBUG ===');
    print('Document ID: ${doc.id}');
    print('Document data: $data');
    print('Available keys: ${data.keys.toList()}');
    print('trainerName value: "${data['trainerName']}"');
    print('trainerName type: ${data['trainerName'].runtimeType}');
    print('=====================');

    // Try different possible field names (case variations)
    String trainerName = '';
    String gymName = '';
    String exercise = '';

    // Check for trainer name with different possible field names
    if (data['trainerName'] != null) {
      trainerName = data['trainerName'].toString();
    } else if (data['trainer_name'] != null) {
      trainerName = data['trainer_name'].toString();
    } else if (data['name'] != null) {
      trainerName = data['name'].toString();
    } else if (data['TrainerName'] != null) {
      trainerName = data['TrainerName'].toString();
    }

    // Check for gym name with different possible field names
    if (data['gymName'] != null) {
      gymName = data['gymName'].toString();
    } else if (data['gym_name'] != null) {
      gymName = data['gym_name'].toString();
    } else if (data['gym'] != null) {
      gymName = data['gym'].toString();
    } else if (data['GymName'] != null) {
      gymName = data['GymName'].toString();
    }

    // Check for exercise with different possible field names
    if (data['exercise'] != null) {
      exercise = data['exercise'].toString();
    } else if (data['exercises'] != null) {
      exercise = data['exercises'].toString();
    } else if (data['specialization'] != null) {
      exercise = data['specialization'].toString();
    }

    print('Final parsed values:');
    print('trainerName: "$trainerName"');
    print('gymName: "$gymName"');
    print('exercise: "$exercise"');

    return Trainer(
      docId: doc.id,
      trainerName: trainerName,
      gymName: gymName,
      exercise: exercise,
    );
  }
}

// Edit Trainers List Page with enhanced debugging and delete function
class EditTrainersListPage extends StatelessWidget {

  // Delete trainer function
  Future<void> _deleteTrainer(BuildContext context, Trainer trainer) async {
    try {
      // Show loading indicator
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => Center(
          child: Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Color(0xFF2A2A3E), // Dark blue
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFef4444)),
                ),
                SizedBox(height: 16),
                Text(
                  'Deleting trainer...',
                  style: TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
        ),
      );

      // Delete from Firestore
      await FirebaseFirestore.instance
          .collection('trainers')
          .doc(trainer.docId)
          .delete();

      // Close loading dialog
      Navigator.of(context).pop();

      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${trainer.trainerName.isNotEmpty ? trainer.trainerName : "Trainer"} deleted successfully!'),
          backgroundColor: Color(0xFF059669), // Success green
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      );
    } catch (e) {
      // Close loading dialog if it's open
      Navigator.of(context).pop();

      print('Error deleting trainer: $e');

      // Show error message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to delete trainer: ${e.toString()}'),
          backgroundColor: Color(0xFFef4444), // Error red
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      );
    }
  }

  // Show delete confirmation dialog
  Future<void> _showDeleteConfirmation(BuildContext context, Trainer trainer) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Color(0xFF2A2A3E), // Dark blue background
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Row(
            children: [
              Icon(
                Icons.warning_amber_rounded,
                color: Color(0xFFf59e0b),
                size: 24,
              ),
              SizedBox(width: 8),
              Text(
                'Delete Trainer',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.white, // White text
                ),
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Are you sure you want to delete this trainer?',
                style: TextStyle(fontSize: 16, color: Colors.white), // White text
              ),
              SizedBox(height: 12),
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Color(0xFF3A3A4E), // Darker blue
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Color(0xFF4A4A5E)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      trainer.trainerName.isNotEmpty ? trainer.trainerName : 'Unnamed Trainer',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        color: Colors.white, // White text
                      ),
                    ),
                    if (trainer.gymName.isNotEmpty) ...[
                      SizedBox(height: 4),
                      Text(
                        trainer.gymName,
                        style: TextStyle(
                          color: Color(0xFFB0B0C0), // Light gray
                          fontSize: 12,
                        ),
                      ),
                    ],
                    if (trainer.exercise.isNotEmpty) ...[
                      SizedBox(height: 4),
                      Text(
                        trainer.exercise,
                        style: TextStyle(
                          color: Color(0xFFB0B0C0), // Light gray
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              SizedBox(height: 12),
              Text(
                'This action cannot be undone.',
                style: TextStyle(
                  color: Color(0xFFef4444),
                  fontSize: 12,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text(
                'Cancel',
                style: TextStyle(
                  color: Color(0xFFB0B0C0), // Light gray
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                _deleteTrainer(context, trainer);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFFef4444),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                'Delete',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF1a1a2e), // Dark blue background
      appBar: AppBar(
        title: Text('Edit Trainers'),
        backgroundColor: Color(0xFF16213e), // Darker blue for app bar
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('trainers')
            .snapshots(), // Removed orderBy temporarily for debugging
        builder: (context, snapshot) {
          // Enhanced debugging
          print('StreamBuilder state: ${snapshot.connectionState}');
          print('Has data: ${snapshot.hasData}');
          print('Has error: ${snapshot.hasError}');

          if (snapshot.hasData) {
            print('Documents count: ${snapshot.data!.docs.length}');
            // Print first few documents for debugging
            for (int i = 0; i < snapshot.data!.docs.length && i < 3; i++) {
              print('Doc $i: ${snapshot.data!.docs[i].data()}');
            }
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF667eea)),
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Loading trainers...',
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
            );
          }

          if (snapshot.hasError) {
            print('Firestore error: ${snapshot.error}');
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline, size: 64, color: Color(0xFFef4444)),
                  SizedBox(height: 16),
                  Text(
                    'Error loading trainers',
                    style: TextStyle(fontSize: 18, color: Color(0xFFef4444)),
                  ),
                  SizedBox(height: 8),
                  Text(
                    snapshot.error.toString(),
                    style: TextStyle(color: Color(0xFFB0B0C0)),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      // Force rebuild
                      (context as Element).markNeedsBuild();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF667eea),
                      foregroundColor: Colors.white,
                    ),
                    child: Text('Retry'),
                  ),
                ],
              ),
            );
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.edit_off, size: 64, color: Color(0xFF667eea)),
                  SizedBox(height: 16),
                  Text(
                    'No trainers found',
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Check if trainers exist in Firestore collection "trainers"',
                    style: TextStyle(color: Color(0xFFB0B0C0)),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 16),
                  // Debug button to check connection
                  ElevatedButton(
                    onPressed: () async {
                      try {
                        final testDoc = await FirebaseFirestore.instance
                            .collection('trainers')
                            .limit(1)
                            .get();
                        print('Test query result: ${testDoc.docs.length} documents');
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Connection test: ${testDoc.docs.length} documents found'),
                          ),
                        );
                      } catch (e) {
                        print('Test query error: $e');
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Connection error: $e'),
                            backgroundColor: Color(0xFFef4444),
                          ),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF667eea),
                      foregroundColor: Colors.white,
                    ),
                    child: Text('Test Connection'),
                  ),
                ],
              ),
            );
          }

          try {
            final trainers = snapshot.data!.docs
                .map((doc) {
              try {
                return Trainer.fromDocument(doc);
              } catch (e) {
                print('Error parsing document ${doc.id}: $e');
                print('Document data: ${doc.data()}');
                return null;
              }
            })
                .where((trainer) => trainer != null)
                .cast<Trainer>()
                .toList();

            print('Successfully parsed ${trainers.length} trainers');

            if (trainers.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.warning, size: 64, color: Color(0xFFf59e0b)),
                    SizedBox(height: 16),
                    Text(
                      'Documents found but parsing failed',
                      style: TextStyle(fontSize: 18, color: Color(0xFFf59e0b)),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Check document structure in Firestore',
                      style: TextStyle(color: Color(0xFFB0B0C0)),
                    ),
                  ],
                ),
              );
            }

            return ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: trainers.length,
              itemBuilder: (context, index) {
                final trainer = trainers[index];
                return Container(
                  margin: EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: Color(0xFF2A2A3E), // Dark blue card background
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Color(0xFF3A3A4E), width: 1),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 6,
                        offset: Offset(0, 1),
                      ),
                    ],
                  ),
                  child: ListTile(
                    contentPadding: EdgeInsets.all(16),
                    leading: Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: Color(0xFF667eea).withOpacity(0.2),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        Icons.person,
                        color: Color(0xFF667eea),
                        size: 24,
                      ),
                    ),
                    title: Text(
                      trainer.trainerName.isNotEmpty ? trainer.trainerName : 'Unnamed Trainer',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        color: Colors.white, // White text
                      ),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 6),
                        if (trainer.gymName.isNotEmpty) ...[
                          Row(
                            children: [
                              Icon(Icons.location_on_outlined, size: 16, color: Color(0xFFB0B0C0)),
                              SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  trainer.gymName,
                                  style: TextStyle(
                                    color: Color(0xFFB0B0C0), // Light gray
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 4),
                        ],
                        if (trainer.exercise.isNotEmpty) ...[
                          Row(
                            children: [
                              Icon(Icons.fitness_center_outlined, size: 16, color: Color(0xFFB0B0C0)),
                              SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  trainer.exercise,
                                  style: TextStyle(
                                    color: Color(0xFFB0B0C0), // Light gray
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 6),
                        ],
                        Row(
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: Color(0xFF667eea).withOpacity(0.2),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.edit_outlined, size: 12, color: Color(0xFF667eea)),
                                  SizedBox(width: 4),
                                  Text(
                                    'Edit',
                                    style: TextStyle(
                                      color: Color(0xFF667eea),
                                      fontSize: 11,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: 8),
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: Color(0xFFef4444).withOpacity(0.2),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.delete_outline, size: 12, color: Color(0xFFef4444)),
                                  SizedBox(width: 4),
                                  Text(
                                    'Delete',
                                    style: TextStyle(
                                      color: Color(0xFFef4444),
                                      fontSize: 11,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    trailing: PopupMenuButton<String>(
                      icon: Container(
                        width: 30,
                        height: 30,
                        decoration: BoxDecoration(
                          color: Color(0xFF3A3A4E),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Icon(
                          Icons.more_vert,
                          size: 16,
                          color: Color(0xFFB0B0C0),
                        ),
                      ),
                      color: Color(0xFF2A2A3E), // Dark popup menu
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      itemBuilder: (context) => [
                        PopupMenuItem<String>(
                          value: 'edit',
                          child: Row(
                            children: [
                              Icon(Icons.edit_outlined, size: 18, color: Color(0xFF667eea)),
                              SizedBox(width: 8),
                              Text(
                                'Edit Trainer',
                                style: TextStyle(color: Colors.white),
                              ),
                            ],
                          ),
                        ),
                        PopupMenuItem<String>(
                          value: 'delete',
                          child: Row(
                            children: [
                              Icon(Icons.delete_outline, size: 18, color: Color(0xFFef4444)),
                              SizedBox(width: 8),
                              Text(
                                'Delete Trainer',
                                style: TextStyle(color: Color(0xFFef4444)),
                              ),
                            ],
                          ),
                        ),
                      ],
                      onSelected: (value) async {
                        if (value == 'edit') {
                          final result = await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => EditTrainerPage(trainer: trainer),
                            ),
                          );

                          // Show success message if trainer was updated
                          if (result == true) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('${trainer.trainerName.isNotEmpty ? trainer.trainerName : "Trainer"} updated successfully!'),
                                backgroundColor: Color(0xFF059669), // Success green
                                behavior: SnackBarBehavior.floating,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                            );
                          }
                        } else if (value == 'delete') {
                          _showDeleteConfirmation(context, trainer);
                        }
                      },
                    ),
                    onTap: () async {
                      final result = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => EditTrainerPage(trainer: trainer),
                        ),
                      );

                      // Show success message if trainer was updated
                      if (result == true) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('${trainer.trainerName.isNotEmpty ? trainer.trainerName : "Trainer"} updated successfully!'),
                            backgroundColor: Color(0xFF059669), // Success green
                            behavior: SnackBarBehavior.floating,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        );
                      }
                    },
                  ),
                );
              },
            );
          } catch (e) {
            print('Error building trainer list: $e');
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error, size: 64, color: Color(0xFFef4444)),
                  SizedBox(height: 16),
                  Text(
                    'Error building trainer list',
                    style: TextStyle(fontSize: 18, color: Color(0xFFef4444)),
                  ),
                  SizedBox(height: 8),
                  Text(
                    e.toString(),
                    style: TextStyle(color: Color(0xFFB0B0C0)),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            );
          }
        },
      ),
    );
  }
}
// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
//
// import 'EditTrainerPage.dart';
//
// // Trainer model class
// class Trainer {
//   String docId;
//   String trainerName;
//   String gymName;
//   String exercise;
//
//   Trainer({
//     required this.docId,
//     required this.trainerName,
//     required this.gymName,
//     required this.exercise,
//   });
//
//   Map<String, dynamic> toMap() {
//     return {
//       'trainerName': trainerName,
//       'gymName': gymName,
//       'exercise': exercise,
//       'createdAt': FieldValue.serverTimestamp(),
//     };
//   }
//
//   factory Trainer.fromDocument(DocumentSnapshot doc) {
//     final data = doc.data() as Map<String, dynamic>;
//     return Trainer(
//       docId: doc.id,
//       trainerName: data['trainerName'] ?? '',
//       gymName: data['gymName'] ?? '',
//       exercise: data['exercise'] ?? '',
//     );
//   }
// }
//
// // Edit Trainers List Page with enhanced debugging
// class EditTrainersListPage extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Edit Trainers'),
//         backgroundColor: Colors.blue.shade600,
//         foregroundColor: Colors.white,
//         elevation: 0,
//       ),
//       body: StreamBuilder<QuerySnapshot>(
//         stream: FirebaseFirestore.instance
//             .collection('trainers')
//             .snapshots(), // Removed orderBy temporarily for debugging
//         builder: (context, snapshot) {
//           // Enhanced debugging
//           print('StreamBuilder state: ${snapshot.connectionState}');
//           print('Has data: ${snapshot.hasData}');
//           print('Has error: ${snapshot.hasError}');
//
//           if (snapshot.hasData) {
//             print('Documents count: ${snapshot.data!.docs.length}');
//             // Print first few documents for debugging
//             for (int i = 0; i < snapshot.data!.docs.length && i < 3; i++) {
//               print('Doc $i: ${snapshot.data!.docs[i].data()}');
//             }
//           }
//
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   CircularProgressIndicator(
//                     valueColor: AlwaysStoppedAnimation<Color>(Colors.blue.shade600),
//                   ),
//                   SizedBox(height: 16),
//                   Text('Loading trainers...'),
//                 ],
//               ),
//             );
//           }
//
//           if (snapshot.hasError) {
//             print('Firestore error: ${snapshot.error}');
//             return Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Icon(Icons.error_outline, size: 64, color: Colors.red),
//                   SizedBox(height: 16),
//                   Text(
//                     'Error loading trainers',
//                     style: TextStyle(fontSize: 18, color: Colors.red),
//                   ),
//                   SizedBox(height: 8),
//                   Text(
//                     snapshot.error.toString(),
//                     style: TextStyle(color: Colors.grey.shade600),
//                     textAlign: TextAlign.center,
//                   ),
//                   SizedBox(height: 16),
//                   ElevatedButton(
//                     onPressed: () {
//                       // Force rebuild
//                       (context as Element).markNeedsBuild();
//                     },
//                     child: Text('Retry'),
//                   ),
//                 ],
//               ),
//             );
//           }
//
//           if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
//             return Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Icon(Icons.edit_off, size: 64, color: Colors.grey),
//                   SizedBox(height: 16),
//                   Text(
//                     'No trainers found',
//                     style: TextStyle(fontSize: 18, color: Colors.grey),
//                   ),
//                   SizedBox(height: 8),
//                   Text(
//                     'Check if trainers exist in Firestore collection "trainers"',
//                     style: TextStyle(color: Colors.grey.shade600),
//                     textAlign: TextAlign.center,
//                   ),
//                   SizedBox(height: 16),
//                   // Debug button to check connection
//                   ElevatedButton(
//                     onPressed: () async {
//                       try {
//                         final testDoc = await FirebaseFirestore.instance
//                             .collection('trainers')
//                             .limit(1)
//                             .get();
//                         print('Test query result: ${testDoc.docs.length} documents');
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           SnackBar(
//                             content: Text('Connection test: ${testDoc.docs.length} documents found'),
//                           ),
//                         );
//                       } catch (e) {
//                         print('Test query error: $e');
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           SnackBar(
//                             content: Text('Connection error: $e'),
//                             backgroundColor: Colors.red,
//                           ),
//                         );
//                       }
//                     },
//                     child: Text('Test Connection'),
//                   ),
//                 ],
//               ),
//             );
//           }
//
//           try {
//             final trainers = snapshot.data!.docs
//                 .map((doc) {
//               try {
//                 return Trainer.fromDocument(doc);
//               } catch (e) {
//                 print('Error parsing document ${doc.id}: $e');
//                 print('Document data: ${doc.data()}');
//                 return null;
//               }
//             })
//                 .where((trainer) => trainer != null)
//                 .cast<Trainer>()
//                 .toList();
//
//             print('Successfully parsed ${trainers.length} trainers');
//
//             if (trainers.isEmpty) {
//               return Center(
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Icon(Icons.warning, size: 64, color: Colors.orange),
//                     SizedBox(height: 16),
//                     Text(
//                       'Documents found but parsing failed',
//                       style: TextStyle(fontSize: 18, color: Colors.orange),
//                     ),
//                     SizedBox(height: 8),
//                     Text(
//                       'Check document structure in Firestore',
//                       style: TextStyle(color: Colors.grey.shade600),
//                     ),
//                   ],
//                 ),
//               );
//             }
//
//             return ListView.builder(
//               padding: EdgeInsets.all(8),
//               itemCount: trainers.length,
//               itemBuilder: (context, index) {
//                 final trainer = trainers[index];
//                 return Card(
//                   margin: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
//                   elevation: 2,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   child: ListTile(
//                     contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                     leading: CircleAvatar(
//                       backgroundColor: Colors.blue.shade100,
//                       child: Icon(Icons.edit, color: Colors.blue.shade600),
//                     ),
//                     title: Text(
//                       trainer.trainerName.isEmpty ? 'No Name' : trainer.trainerName,
//                       style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 16,
//                       ),
//                     ),
//                     subtitle: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         SizedBox(height: 4),
//                         Row(
//                           children: [
//                             Icon(Icons.business, size: 14, color: Colors.grey.shade600),
//                             SizedBox(width: 4),
//                             Expanded(
//                               child: Text(
//                                 trainer.gymName.isEmpty ? 'No Gym' : trainer.gymName,
//                                 style: TextStyle(color: Colors.grey.shade700),
//                               ),
//                             ),
//                           ],
//                         ),
//                         if (trainer.exercise.isNotEmpty) ...[
//                           SizedBox(height: 2),
//                           Row(
//                             children: [
//                               Icon(Icons.fitness_center, size: 14, color: Colors.grey.shade600),
//                               SizedBox(width: 4),
//                               Expanded(
//                                 child: Text(
//                                   trainer.exercise,
//                                   style: TextStyle(color: Colors.grey.shade700, fontSize: 12),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ],
//                         SizedBox(height: 2),
//                         Text(
//                           'Tap to edit',
//                           style: TextStyle(
//                             color: Colors.blue.shade600,
//                             fontSize: 12,
//                             fontStyle: FontStyle.italic,
//                           ),
//                         ),
//                       ],
//                     ),
//                     trailing: Icon(
//                       Icons.arrow_forward_ios,
//                       size: 16,
//                       color: Colors.grey.shade400,
//                     ),
//                     onTap: () async {
//                       final result = await Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (_) => EditTrainerPage(trainer: trainer),
//                         ),
//                       );
//
//                       // Show success message if trainer was updated
//                       if (result == true) {
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           SnackBar(
//                             content: Text('${trainer.trainerName} updated successfully!'),
//                             backgroundColor: Colors.green,
//                             behavior: SnackBarBehavior.floating,
//                           ),
//                         );
//                       }
//                     },
//                   ),
//                 );
//               },
//             );
//           } catch (e) {
//             print('Error building trainer list: $e');
//             return Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Icon(Icons.error, size: 64, color: Colors.red),
//                   SizedBox(height: 16),
//                   Text(
//                     'Error building trainer list',
//                     style: TextStyle(fontSize: 18, color: Colors.red),
//                   ),
//                   SizedBox(height: 8),
//                   Text(
//                     e.toString(),
//                     style: TextStyle(color: Colors.grey.shade600),
//                     textAlign: TextAlign.center,
//                   ),
//                 ],
//               ),
//             );
//           }
//         },
//       ),
//     );
//   }
// }