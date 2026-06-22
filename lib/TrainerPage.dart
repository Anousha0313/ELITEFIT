// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:newproject/SignOutPage.dart';
// import 'TrainerDetailPage.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// class TrainerPage extends StatelessWidget {
//   const TrainerPage({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(
//           "Our Trainers",
//           style: TextStyle(
//             fontWeight: FontWeight.w700,
//             fontSize: 24,
//             letterSpacing: 0.5,
//           ),
//         ),
//         backgroundColor: Colors.transparent,
//         foregroundColor: Colors.white,
//         elevation: 0,
//         flexibleSpace: Container(
//           decoration: const BoxDecoration(
//             gradient: LinearGradient(
//               colors: [
//                 Color(0xFF6A5ACD),
//                 Color(0xFF9370DB),
//                 Color(0xFFBA55D3),
//               ],
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//             ),
//           ),
//         ),
//       ),
//       body: Stack(
//         children: [
//           Container(
//             decoration: const BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [
//                   Color(0xFFF8F9FF),
//                   Color(0xFFF0F4FF),
//                 ],
//                 begin: Alignment.topCenter,
//                 end: Alignment.bottomCenter,
//               ),
//             ),
//             // firebase creation of trainers
//             child: StreamBuilder<QuerySnapshot>(
//               stream: FirebaseFirestore.instance
//                   .collection('trainers')
//                   .orderBy('name')
//                   .snapshots(),
//               builder: (context, snapshot) {
//                 if (snapshot.hasError) {
//                   return Center(
//                     child: Container(
//                       padding: const EdgeInsets.all(32),
//                       margin: const EdgeInsets.all(24),
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(20),
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.red.withOpacity(0.1),
//                             blurRadius: 20,
//                             offset: const Offset(0, 10),
//                           ),
//                         ],
//                       ),
//                       child: Column(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           Container(
//                             padding: const EdgeInsets.all(16),
//                             decoration: BoxDecoration(
//                               color: Colors.red.withOpacity(0.1),
//                               shape: BoxShape.circle,
//                             ),
//                             child: Icon(
//                               Icons.error_outline_rounded,
//                               size: 48,
//                               color: Colors.red[400],
//                             ),
//                           ),
//                           const SizedBox(height: 24),
//                           Text(
//                             'Something went wrong',
//                             style: Theme.of(context).textTheme.headlineSmall?.copyWith(
//                               fontWeight: FontWeight.w600,
//                               color: Colors.grey[800],
//                             ),
//                           ),
//                           const SizedBox(height: 8),
//                           Text(
//                             'Please try again later',
//                             style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//                               color: Colors.grey[600],
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   );
//                 }
//
//                 if (snapshot.connectionState == ConnectionState.waiting) {
//                   return Center(
//                     child: Container(
//                       padding: const EdgeInsets.all(32),
//                       margin: const EdgeInsets.all(24),
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(20),
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.deepPurple.withOpacity(0.1),
//                             blurRadius: 20,
//                             offset: const Offset(0, 10),
//                           ),
//                         ],
//                       ),
//                       child: Column(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           Container(
//                             padding: const EdgeInsets.all(20),
//                             decoration: BoxDecoration(
//                               gradient: const LinearGradient(
//                                 colors: [Color(0xFF6A5ACD), Color(0xFF9370DB)],
//                               ),
//                               shape: BoxShape.circle,
//                             ),
//                             child: const CircularProgressIndicator(
//                               valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
//                               strokeWidth: 3,
//                             ),
//                           ),
//                           const SizedBox(height: 24),
//                           Text(
//                             'Loading trainers...',
//                             style: TextStyle(
//                               fontSize: 16,
//                               fontWeight: FontWeight.w500,
//                               color: Colors.grey[700],
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   );
//                 }
//
//                 final trainers = snapshot.data!.docs;
//
//                 if (trainers.isEmpty) {
//                   return Center(
//                     child: Container(
//                       padding: const EdgeInsets.all(32),
//                       margin: const EdgeInsets.all(24),
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(20),
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.grey.withOpacity(0.1),
//                             blurRadius: 20,
//                             offset: const Offset(0, 10),
//                           ),
//                         ],
//                       ),
//                       child: Column(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           Container(
//                             padding: const EdgeInsets.all(20),
//                             decoration: BoxDecoration(
//                               color: Colors.grey.withOpacity(0.1),
//                               shape: BoxShape.circle,
//                             ),
//                             child: Icon(
//                               Icons.people_outline_rounded,
//                               size: 48,
//                               color: Colors.grey[400],
//                             ),
//                           ),
//                           const SizedBox(height: 24),
//                           Text(
//                             'No trainers available',
//                             style: Theme.of(context).textTheme.headlineSmall?.copyWith(
//                               fontWeight: FontWeight.w600,
//                               color: Colors.grey[700],
//                             ),
//                           ),
//                           const SizedBox(height: 8),
//                           Text(
//                             'Check back later for new trainers',
//                             style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//                               color: Colors.grey[500],
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   );
//                 }
//
//                 return RefreshIndicator(
//                   color: Colors.deepPurple,
//                   backgroundColor: Colors.white,
//                   onRefresh: () async {
//                     // Force refresh by rebuilding the stream
//                     await Future.delayed(const Duration(milliseconds: 500));
//                   },
//                   child: ListView.builder(
//                     padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
//                     itemCount: trainers.length,
//                     itemBuilder: (context, index) {
//                       final trainer = trainers[index];
//                       final data = trainer.data() as Map<String, dynamic>;
//
//                       return Container(
//                         margin: const EdgeInsets.only(bottom: 16),
//                         child: Card(
//                           elevation: 0,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(20),
//                           ),
//                           child: Container(
//                             decoration: BoxDecoration(
//                               borderRadius: BorderRadius.circular(20),
//                               gradient: const LinearGradient(
//                                 colors: [Colors.white, Color(0xFFFBFCFF)],
//                                 begin: Alignment.topLeft,
//                                 end: Alignment.bottomRight,
//                               ),
//                               boxShadow: [
//                                 BoxShadow(
//                                   color: Colors.deepPurple.withOpacity(0.08),
//                                   blurRadius: 20,
//                                   offset: const Offset(0, 8),
//                                 ),
//                                 BoxShadow(
//                                   color: Colors.black.withOpacity(0.02),
//                                   blurRadius: 6,
//                                   offset: const Offset(0, 2),
//                                 ),
//                               ],
//                               border: Border.all(
//                                 color: Colors.deepPurple.withOpacity(0.05),
//                                 width: 1,
//                               ),
//                             ),
//                             child: Material(
//                               color: Colors.transparent,
//                               child: InkWell(
//                                 borderRadius: BorderRadius.circular(20),
//                                 onTap: () async {
//                                   final uid = FirebaseAuth.instance.currentUser!.uid;
//                                   final trainerTopic = data['name'].toLowerCase().replaceAll(' ', '_');
//                                   // 🔥 Store topic in Firestore under user
//                                   await FirebaseFirestore.instance.collection('users').doc(uid).set({
//                                     'trainer': data['name'],
//                                     'subscribedTopic': trainerTopic,
//                                   }, SetOptions(merge: true));
//
//                                   // 🔔 Subscribe to the topic
//                                   await FirebaseMessaging.instance.subscribeToTopic(trainerTopic);
//                                   print('✅ Subscribed to topic: $trainerTopic');
//
//                                   // Go to trainer detail page
//                                   Navigator.push(
//                                     context,
//                                     MaterialPageRoute(
//                                       builder: (_) => TrainerDetailPage(trainerId: trainer.id),
//                                     ),
//                                   );
//                                 },
//                                 child: Padding(
//                                   padding: const EdgeInsets.all(20),
//                                   child: Row(
//                                     children: [
//                                       Container(
//                                         width: 64,
//                                         height: 64,
//                                         decoration: BoxDecoration(
//                                           gradient: const LinearGradient(
//                                             colors: [
//                                               Color(0xFF6A5ACD),
//                                               Color(0xFF9370DB),
//                                               Color(0xFFBA55D3),
//                                             ],
//                                             begin: Alignment.topLeft,
//                                             end: Alignment.bottomRight,
//                                           ),
//                                           borderRadius: BorderRadius.circular(18),
//                                           boxShadow: [
//                                             BoxShadow(
//                                               color: Colors.deepPurple.withOpacity(0.3),
//                                               blurRadius: 12,
//                                               offset: const Offset(0, 4),
//                                             ),
//                                           ],
//                                         ),
//                                         child: const Icon(
//                                           Icons.fitness_center_rounded,
//                                           color: Colors.white,
//                                           size: 28,
//                                         ),
//                                       ),
//                                       const SizedBox(width: 20),
//                                       Expanded(
//                                         child: Column(
//                                           crossAxisAlignment: CrossAxisAlignment.start,
//                                           children: [
//                                             Text(
//                                               data['name'] ?? 'Unknown Trainer',
//                                               style: const TextStyle(
//                                                 fontWeight: FontWeight.w700,
//                                                 fontSize: 18,
//                                                 color: Color(0xFF2D3748),
//                                                 letterSpacing: 0.3,
//                                               ),
//                                             ),
//                                             const SizedBox(height: 8),
//                                             Row(
//                                               children: [
//                                                 Container(
//                                                   padding: const EdgeInsets.all(4),
//                                                   decoration: BoxDecoration(
//                                                     color: Colors.deepPurple.withOpacity(0.1),
//                                                     borderRadius: BorderRadius.circular(6),
//                                                   ),
//                                                   child: Icon(
//                                                     Icons.location_on_rounded,
//                                                     size: 16,
//                                                     color: Colors.deepPurple[400],
//                                                   ),
//                                                 ),
//                                                 const SizedBox(width: 8),
//                                                 Expanded(
//                                                   child: Text(
//                                                     data['gymName'] ?? 'No gym specified',
//                                                     style: TextStyle(
//                                                       color: Colors.grey[600],
//                                                       fontSize: 15,
//                                                       fontWeight: FontWeight.w500,
//                                                     ),
//                                                     overflow: TextOverflow.ellipsis,
//                                                   ),
//                                                 ),
//                                               ],
//                                             ),
//                                           ],
//                                         ),
//                                       ),
//                                       Container(
//                                         padding: const EdgeInsets.all(8),
//                                         decoration: BoxDecoration(
//                                           color: Colors.deepPurple.withOpacity(0.05),
//                                           borderRadius: BorderRadius.circular(10),
//                                         ),
//                                         child: Icon(
//                                           Icons.arrow_forward_ios_rounded,
//                                           size: 16,
//                                           color: Colors.deepPurple[300],
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//                 );
//               },
//             ),
//           ),
//           // Sign Out Button positioned at bottom left
//           Positioned(
//             bottom: 13,
//             right: 20,
//             child: FloatingActionButton(
//               onPressed: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (context) => SignOutPage()),
//                 );
//               },
//               backgroundColor: const Color(0xFFEF4444),
//               foregroundColor: Colors.white,
//               elevation: 8,
//               child: const Icon(Icons.logout),
//             ),
//           )
//         ],
//       ),
//
//     );
//
//   }
// }
// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:newproject/SignOutPage.dart';
// import 'TrainerDetailPage.dart';
//
// class TrainerPage extends StatelessWidget {
//   const TrainerPage({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(
//           "Our Trainers",
//           style: TextStyle(
//             fontWeight: FontWeight.w700,
//             fontSize: 24,
//             letterSpacing: 0.5,
//           ),
//         ),
//         backgroundColor: Colors.transparent,
//         foregroundColor: Colors.white,
//         elevation: 0,
//         flexibleSpace: Container(
//           decoration: const BoxDecoration(
//             gradient: LinearGradient(
//               colors: [
//                 Color(0xFF6A5ACD),
//                 Color(0xFF9370DB),
//                 Color(0xFFBA55D3),
//               ],
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//             ),
//           ),
//         ),
//       ),
//       body: Stack(
//         children: [
//           Container(
//             decoration: const BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [Color(0xFFF8F9FF), Color(0xFFF0F4FF)],
//                 begin: Alignment.topCenter,
//                 end: Alignment.bottomCenter,
//               ),
//             ),
//             child: StreamBuilder<QuerySnapshot>(
//               stream: FirebaseFirestore.instance
//                   .collection('trainers')
//                   .orderBy('name')
//                   .snapshots(),
//               builder: (context, snapshot) {
//                 if (snapshot.hasError) {
//                   return Center(
//                     child: Container(
//                       padding: const EdgeInsets.all(32),
//                       margin: const EdgeInsets.all(24),
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(20),
//                         boxShadow: [
//                           BoxShadow(color: Colors.red.withOpacity(0.1), blurRadius: 20, offset: const Offset(0, 10)),
//                         ],
//                       ),
//                       child: Column(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           Container(
//                             padding: const EdgeInsets.all(16),
//                             decoration: BoxDecoration(color: Colors.red.withOpacity(0.1), shape: BoxShape.circle),
//                             child: Icon(Icons.error_outline_rounded, size: 48, color: Colors.red[400]),
//                           ),
//                           const SizedBox(height: 24),
//                           Text('Something went wrong',
//                               style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w600, color: Colors.grey[800])),
//                           const SizedBox(height: 8),
//                           Text('Please try again later',
//                               style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey[600])),
//                         ],
//                       ),
//                     ),
//                   );
//                 }
//
//                 if (snapshot.connectionState == ConnectionState.waiting) {
//                   return Center(
//                     child: Container(
//                       padding: const EdgeInsets.all(32),
//                       margin: const EdgeInsets.all(24),
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(20),
//                         boxShadow: [
//                           BoxShadow(color: Colors.deepPurple.withOpacity(0.1), blurRadius: 20, offset: const Offset(0, 10)),
//                         ],
//                       ),
//                       child: Column(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           Container(
//                             padding: const EdgeInsets.all(20),
//                             decoration: const BoxDecoration(
//                               gradient: LinearGradient(colors: [Color(0xFF6A5ACD), Color(0xFF9370DB)]),
//                               shape: BoxShape.circle,
//                             ),
//                             child: const CircularProgressIndicator(
//                               valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
//                               strokeWidth: 3,
//                             ),
//                           ),
//                           const SizedBox(height: 24),
//                           Text('Loading trainers...',
//                               style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.grey[700])),
//                         ],
//                       ),
//                     ),
//                   );
//                 }
//
//                 final trainers = snapshot.data!.docs;
//
//                 if (trainers.isEmpty) {
//                   return Center(
//                     child: Container(
//                       padding: const EdgeInsets.all(32),
//                       margin: const EdgeInsets.all(24),
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(20),
//                         boxShadow: [
//                           BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 20, offset: const Offset(0, 10)),
//                         ],
//                       ),
//                       child: Column(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           Container(
//                             padding: const EdgeInsets.all(20),
//                             decoration: BoxDecoration(color: Colors.grey.withOpacity(0.1), shape: BoxShape.circle),
//                             child: Icon(Icons.people_outline_rounded, size: 48, color: Colors.grey[400]),
//                           ),
//                           const SizedBox(height: 24),
//                           Text('No trainers available',
//                               style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w600, color: Colors.grey[700])),
//                           const SizedBox(height: 8),
//                           Text('Check back later for new trainers',
//                               style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey[500])),
//                         ],
//                       ),
//                     ),
//                   );
//                 }
//
//                 return RefreshIndicator(
//                   color: Colors.deepPurple,
//                   backgroundColor: Colors.white,
//                   onRefresh: () async => await Future.delayed(const Duration(milliseconds: 500)),
//                   child: ListView.builder(
//                     padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
//                     itemCount: trainers.length,
//                     itemBuilder: (context, index) {
//                       final trainer = trainers[index];
//                       final data = trainer.data() as Map<String, dynamic>;
//
//                       return _TrainerCard(
//                         trainerId: trainer.id,
//                         data: data,
//                       );
//                     },
//                   ),
//                 );
//               },
//             ),
//           ),
//           Positioned(
//             bottom: 13,
//             right: 20,
//             child: FloatingActionButton(
//               onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => SignOutPage())),
//               backgroundColor: const Color(0xFFEF4444),
//               foregroundColor: Colors.white,
//               elevation: 8,
//               child: const Icon(Icons.logout),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// // ── Trainer Card with Rating ───────────────────────────────────────────────
//
// class _TrainerCard extends StatefulWidget {
//   final String trainerId;
//   final Map<String, dynamic> data;
//
//   const _TrainerCard({required this.trainerId, required this.data});
//
//   @override
//   State<_TrainerCard> createState() => _TrainerCardState();
// }
//
// class _TrainerCardState extends State<_TrainerCard> {
//   int _userRating = 0;       // current user's selected stars (0 = not rated yet)
//   bool _hasRated = false;    // whether the current user already rated
//   bool _isSubmitting = false;
//
//   final String? _uid = FirebaseAuth.instance.currentUser?.uid;
//
//   @override
//   void initState() {
//     super.initState();
//     _loadUserRating();
//   }
//
//   // Check if logged-in user already rated this trainer
//   Future<void> _loadUserRating() async {
//     if (_uid == null) return;
//     final doc = await FirebaseFirestore.instance
//         .collection('trainers')
//         .doc(widget.trainerId)
//         .collection('ratings')
//         .doc(_uid)
//         .get();
//
//     if (doc.exists && mounted) {
//       setState(() {
//         _userRating = (doc.data()?['stars'] ?? 0) as int;
//         _hasRated = true;
//       });
//     }
//   }
//
//   // Submit or update star rating
//   Future<void> _submitRating(int stars) async {
//     if (_uid == null || _isSubmitting) return;
//     setState(() => _isSubmitting = true);
//
//     final ratingRef = FirebaseFirestore.instance
//         .collection('trainers')
//         .doc(widget.trainerId)
//         .collection('ratings')
//         .doc(_uid);
//
//     final trainerRef = FirebaseFirestore.instance
//         .collection('trainers')
//         .doc(widget.trainerId);
//
//     await FirebaseFirestore.instance.runTransaction((transaction) async {
//       final trainerSnap = await transaction.get(trainerRef);
//       final trainerData = trainerSnap.data() ?? {};
//
//       final oldRatingSnap = await transaction.get(ratingRef);
//       final int oldStars = oldRatingSnap.exists ? (oldRatingSnap.data()?['stars'] ?? 0) as int : 0;
//
//       int totalRatings = (trainerData['totalRatings'] ?? 0) as int;
//       double totalStars = (trainerData['totalStars'] ?? 0.0).toDouble();
//
//       if (oldRatingSnap.exists) {
//         // Update: remove old star, add new
//         totalStars = totalStars - oldStars + stars;
//       } else {
//         // New rating
//         totalRatings += 1;
//         totalStars += stars;
//       }
//
//       final double avgRating = totalRatings > 0 ? totalStars / totalRatings : 0.0;
//
//       transaction.set(ratingRef, {'stars': stars, 'ratedAt': FieldValue.serverTimestamp()});
//       transaction.update(trainerRef, {
//         'totalRatings': totalRatings,
//         'totalStars': totalStars,
//         'avgRating': double.parse(avgRating.toStringAsFixed(1)),
//       });
//     });
//
//     if (mounted) {
//       setState(() {
//         _userRating = stars;
//         _hasRated = true;
//         _isSubmitting = false;
//       });
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Row(
//             children: [
//               const Icon(Icons.star_rounded, color: Colors.white, size: 18),
//               const SizedBox(width: 8),
//               Text('You rated ${widget.data['name']?.toString().split(' ').first ?? 'trainer'} $stars star${stars > 1 ? 's' : ''}!'),
//             ],
//           ),
//           backgroundColor: const Color(0xFF6A5ACD),
//           behavior: SnackBarBehavior.floating,
//           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//           duration: const Duration(seconds: 2),
//         ),
//       );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 16),
//       child: Card(
//         elevation: 0,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//         child: Container(
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(20),
//             gradient: const LinearGradient(
//               colors: [Colors.white, Color(0xFFFBFCFF)],
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//             ),
//             boxShadow: [
//               BoxShadow(color: Colors.deepPurple.withOpacity(0.08), blurRadius: 20, offset: const Offset(0, 8)),
//               BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 6, offset: const Offset(0, 2)),
//             ],
//             border: Border.all(color: Colors.deepPurple.withOpacity(0.05), width: 1),
//           ),
//           child: Material(
//             color: Colors.transparent,
//             child: InkWell(
//               borderRadius: BorderRadius.circular(20),
//               onTap: () async {
//                 if (_uid == null) return;
//                 final trainerTopic = widget.data['name'].toLowerCase().replaceAll(' ', '_');
//                 await FirebaseFirestore.instance.collection('users').doc(_uid).set({
//                   'trainer': widget.data['name'],
//                   'subscribedTopic': trainerTopic,
//                 }, SetOptions(merge: true));
//                 await FirebaseMessaging.instance.subscribeToTopic(trainerTopic);
//
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (_) => TrainerDetailPage(trainerId: widget.trainerId)),
//                 );
//               },
//               child: Padding(
//                 padding: const EdgeInsets.all(20),
//                 child: Column(
//                   children: [
//                     // ── Top Row: avatar + name + gym + arrow ──
//                     Row(
//                       children: [
//                         Container(
//                           width: 64,
//                           height: 64,
//                           decoration: BoxDecoration(
//                             gradient: const LinearGradient(
//                               colors: [Color(0xFF6A5ACD), Color(0xFF9370DB), Color(0xFFBA55D3)],
//                               begin: Alignment.topLeft,
//                               end: Alignment.bottomRight,
//                             ),
//                             borderRadius: BorderRadius.circular(18),
//                             boxShadow: [
//                               BoxShadow(color: Colors.deepPurple.withOpacity(0.3), blurRadius: 12, offset: const Offset(0, 4)),
//                             ],
//                           ),
//                           child: const Icon(Icons.fitness_center_rounded, color: Colors.white, size: 28),
//                         ),
//                         const SizedBox(width: 20),
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 widget.data['name'] ?? 'Unknown Trainer',
//                                 style: const TextStyle(
//                                   fontWeight: FontWeight.w700,
//                                   fontSize: 18,
//                                   color: Color(0xFF2D3748),
//                                   letterSpacing: 0.3,
//                                 ),
//                               ),
//                               const SizedBox(height: 6),
//                               Row(
//                                 children: [
//                                   Container(
//                                     padding: const EdgeInsets.all(4),
//                                     decoration: BoxDecoration(
//                                       color: Colors.deepPurple.withOpacity(0.1),
//                                       borderRadius: BorderRadius.circular(6),
//                                     ),
//                                     child: Icon(Icons.location_on_rounded, size: 16, color: Colors.deepPurple[400]),
//                                   ),
//                                   const SizedBox(width: 8),
//                                   Expanded(
//                                     child: Text(
//                                       widget.data['gymName'] ?? 'No gym specified',
//                                       style: TextStyle(color: Colors.grey[600], fontSize: 15, fontWeight: FontWeight.w500),
//                                       overflow: TextOverflow.ellipsis,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ],
//                           ),
//                         ),
//                         Container(
//                           padding: const EdgeInsets.all(8),
//                           decoration: BoxDecoration(
//                             color: Colors.deepPurple.withOpacity(0.05),
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                           child: Icon(Icons.arrow_forward_ios_rounded, size: 16, color: Colors.deepPurple[300]),
//                         ),
//                       ],
//                     ),
//
//                     const SizedBox(height: 16),
//
//                     // ── Divider ──
//                     Container(
//                       height: 1,
//                       decoration: BoxDecoration(
//                         gradient: LinearGradient(
//                           colors: [Colors.transparent, Colors.deepPurple.withOpacity(0.1), Colors.transparent],
//                         ),
//                       ),
//                     ),
//
//                     const SizedBox(height: 14),
//
//                     // ── Rating Row ──
//                     StreamBuilder<DocumentSnapshot>(
//                       stream: FirebaseFirestore.instance
//                           .collection('trainers')
//                           .doc(widget.trainerId)
//                           .snapshots(),
//                       builder: (context, snap) {
//                         double avg = 0.0;
//                         int total = 0;
//                         if (snap.hasData && snap.data!.exists) {
//                           final d = snap.data!.data() as Map<String, dynamic>;
//                           avg = (d['avgRating'] ?? 0.0).toDouble();
//                           total = (d['totalRatings'] ?? 0) as int;
//                         }
//
//                         return Row(
//                           children: [
//                             // Average display
//                             Container(
//                               padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
//                               decoration: BoxDecoration(
//                                 gradient: LinearGradient(
//                                   colors: avg >= 4
//                                       ? [const Color(0xFF6A5ACD), const Color(0xFF9370DB)]
//                                       : avg >= 3
//                                       ? [const Color(0xFFF59E0B), const Color(0xFFD97706)]
//                                       : [Colors.grey[400]!, Colors.grey[500]!],
//                                 ),
//                                 borderRadius: BorderRadius.circular(10),
//                               ),
//                               child: Row(
//                                 mainAxisSize: MainAxisSize.min,
//                                 children: [
//                                   const Icon(Icons.star_rounded, color: Colors.white, size: 15),
//                                   const SizedBox(width: 4),
//                                   Text(
//                                     avg > 0 ? avg.toStringAsFixed(1) : '—',
//                                     style: const TextStyle(
//                                       color: Colors.white,
//                                       fontWeight: FontWeight.w700,
//                                       fontSize: 13,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             const SizedBox(width: 8),
//                             Text(
//                               total > 0 ? '($total ${total == 1 ? 'rating' : 'ratings'})' : 'No ratings yet',
//                               style: TextStyle(color: Colors.grey[500], fontSize: 12, fontWeight: FontWeight.w500),
//                             ),
//
//                             const Spacer(),
//
//                             // ── Interactive star bar ──
//                             _isSubmitting
//                                 ? const SizedBox(
//                               width: 20,
//                               height: 20,
//                               child: CircularProgressIndicator(strokeWidth: 2, color: Color(0xFF6A5ACD)),
//                             )
//                                 : Row(
//                               mainAxisSize: MainAxisSize.min,
//                               children: List.generate(5, (i) {
//                                 final starNum = i + 1;
//                                 final filled = starNum <= _userRating;
//                                 return GestureDetector(
//                                   onTap: () => _submitRating(starNum),
//                                   child: Padding(
//                                     padding: const EdgeInsets.symmetric(horizontal: 2),
//                                     child: Icon(
//                                       filled ? Icons.star_rounded : Icons.star_outline_rounded,
//                                       color: filled ? const Color(0xFFFFB703) : Colors.grey[350],
//                                       size: 26,
//                                     ),
//                                   ),
//                                 );
//                               }),
//                             ),
//                           ],
//                         );
//                       },
//                     ),
//
//                     // ── "Your rating" label ──
//                     if (_hasRated)
//                       Padding(
//                         padding: const EdgeInsets.only(top: 6),
//                         child: Align(
//                           alignment: Alignment.centerRight,
//                           child: Text(
//                             'Your rating: $_userRating★',
//                             style: TextStyle(
//                               fontSize: 11,
//                               color: Colors.deepPurple[300],
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                         ),
//                       ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:newproject/SignOutPage.dart';
import 'TrainerDetailPage.dart';
import 'Plangate.dart';

class TrainerPage extends StatelessWidget {
  const TrainerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Our Trainers",
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 24,
            letterSpacing: 0.5,
          ),
        ),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        elevation: 0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xFF6A5ACD),
                Color(0xFF9370DB),
                Color(0xFFBA55D3),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFF8F9FF), Color(0xFFF0F4FF)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('trainers')
                  .orderBy('name')
                  .snapshots(),
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Center(
                    child: Container(
                      padding: const EdgeInsets.all(32),
                      margin: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.red.withOpacity(0.1),
                              blurRadius: 20,
                              offset: const Offset(0, 10)),
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                                color: Colors.red.withOpacity(0.1),
                                shape: BoxShape.circle),
                            child: Icon(Icons.error_outline_rounded,
                                size: 48, color: Colors.red[400]),
                          ),
                          const SizedBox(height: 24),
                          Text('Something went wrong',
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineSmall
                                  ?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: Colors.grey[800])),
                          const SizedBox(height: 8),
                          Text('Please try again later',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(color: Colors.grey[600])),
                        ],
                      ),
                    ),
                  );
                }

                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(
                    child: Container(
                      padding: const EdgeInsets.all(32),
                      margin: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.deepPurple.withOpacity(0.1),
                              blurRadius: 20,
                              offset: const Offset(0, 10)),
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(20),
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                  colors: [
                                    Color(0xFF6A5ACD),
                                    Color(0xFF9370DB)
                                  ]),
                              shape: BoxShape.circle,
                            ),
                            child: const CircularProgressIndicator(
                              valueColor: AlwaysStoppedAnimation<Color>(
                                  Colors.white),
                              strokeWidth: 3,
                            ),
                          ),
                          const SizedBox(height: 24),
                          Text('Loading trainers...',
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.grey[700])),
                        ],
                      ),
                    ),
                  );
                }

                final trainers = snapshot.data!.docs;

                if (trainers.isEmpty) {
                  return Center(
                    child: Container(
                      padding: const EdgeInsets.all(32),
                      margin: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.grey.withOpacity(0.1),
                              blurRadius: 20,
                              offset: const Offset(0, 10)),
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                                color: Colors.grey.withOpacity(0.1),
                                shape: BoxShape.circle),
                            child: Icon(Icons.people_outline_rounded,
                                size: 48, color: Colors.grey[400]),
                          ),
                          const SizedBox(height: 24),
                          Text('No trainers available',
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineSmall
                                  ?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: Colors.grey[700])),
                          const SizedBox(height: 8),
                          Text('Check back later for new trainers',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(color: Colors.grey[500])),
                        ],
                      ),
                    ),
                  );
                }

                return RefreshIndicator(
                  color: Colors.deepPurple,
                  backgroundColor: Colors.white,
                  onRefresh: () async =>
                  await Future.delayed(const Duration(milliseconds: 500)),
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(
                        vertical: 16, horizontal: 16),
                    itemCount: trainers.length,
                    itemBuilder: (context, index) {
                      final trainer = trainers[index];
                      final data =
                      trainer.data() as Map<String, dynamic>;
                      return _TrainerCard(
                        trainerId: trainer.id,
                        data: data,
                      );
                    },
                  ),
                );
              },
            ),
          ),
          Positioned(
            bottom: 13,
            right: 20,
            child: FloatingActionButton(
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => SignOutPage())),
              backgroundColor: const Color(0xFFEF4444),
              foregroundColor: Colors.white,
              elevation: 8,
              child: const Icon(Icons.logout),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Trainer Card with Rating ───────────────────────────────────────────────

class _TrainerCard extends StatefulWidget {
  final String trainerId;
  final Map<String, dynamic> data;

  const _TrainerCard({required this.trainerId, required this.data});

  @override
  State<_TrainerCard> createState() => _TrainerCardState();
}

class _TrainerCardState extends State<_TrainerCard> {
  int _userRating = 0;
  bool _hasRated = false;
  bool _isSubmitting = false;

  final String? _uid = FirebaseAuth.instance.currentUser?.uid;

  @override
  void initState() {
    super.initState();
    _loadUserRating();
  }

  Future<void> _loadUserRating() async {
    if (_uid == null) return;
    final doc = await FirebaseFirestore.instance
        .collection('trainers')
        .doc(widget.trainerId)
        .collection('ratings')
        .doc(_uid)
        .get();

    if (doc.exists && mounted) {
      setState(() {
        _userRating = (doc.data()?['stars'] ?? 0) as int;
        _hasRated = true;
      });
    }
  }

  Future<void> _submitRating(int stars) async {
    if (_uid == null || _isSubmitting) return;
    setState(() => _isSubmitting = true);

    final ratingRef = FirebaseFirestore.instance
        .collection('trainers')
        .doc(widget.trainerId)
        .collection('ratings')
        .doc(_uid);

    final trainerRef = FirebaseFirestore.instance
        .collection('trainers')
        .doc(widget.trainerId);

    await FirebaseFirestore.instance.runTransaction((transaction) async {
      final trainerSnap = await transaction.get(trainerRef);
      final trainerData = trainerSnap.data() ?? {};
      final oldRatingSnap = await transaction.get(ratingRef);
      final int oldStars = oldRatingSnap.exists
          ? (oldRatingSnap.data()?['stars'] ?? 0) as int
          : 0;

      int totalRatings = (trainerData['totalRatings'] ?? 0) as int;
      double totalStars = (trainerData['totalStars'] ?? 0.0).toDouble();

      if (oldRatingSnap.exists) {
        totalStars = totalStars - oldStars + stars;
      } else {
        totalRatings += 1;
        totalStars += stars;
      }

      final double avgRating =
      totalRatings > 0 ? totalStars / totalRatings : 0.0;

      transaction.set(ratingRef, {
        'stars': stars,
        'ratedAt': FieldValue.serverTimestamp()
      });
      transaction.update(trainerRef, {
        'totalRatings': totalRatings,
        'totalStars': totalStars,
        'avgRating': double.parse(avgRating.toStringAsFixed(1)),
      });
    });

    if (mounted) {
      setState(() {
        _userRating = stars;
        _hasRated = true;
        _isSubmitting = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.star_rounded, color: Colors.white, size: 18),
              const SizedBox(width: 8),
              Text(
                  'You rated ${widget.data['name']?.toString().split(' ').first ?? 'trainer'} $stars star${stars > 1 ? 's' : ''}!'),
            ],
          ),
          backgroundColor: const Color(0xFF6A5ACD),
          behavior: SnackBarBehavior.floating,
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  // ── Check unlock status then show gate or go directly ─────────────
  void _onCardTap(BuildContext context) async {
    if (_uid == null) return;

    // Check if trainer access already unlocked
    final doc = await FirebaseFirestore.instance
        .collection('users')
        .doc(_uid)
        .get();

    final unlockedModes =
        (doc.data()?['unlockedModes'] as List?)?.cast<String>() ?? [];
    final alreadyUnlocked = unlockedModes.contains('trainerAccess');

    if (alreadyUnlocked) {
      // Skip gate — go directly to trainer detail
      await _assignTrainerAndNavigate(context);
      return;
    }

    // Show plan gate
    PlanGateSheet.show(
      context,
      mode: AppMode.trainerAccess,
      onUnlocked: () async {
        // Save unlocked state to Firestore so gate never shows again
        await FirebaseFirestore.instance
            .collection('users')
            .doc(_uid)
            .set({
          'unlockedModes': FieldValue.arrayUnion(['trainerAccess']),
        }, SetOptions(merge: true));

        await _assignTrainerAndNavigate(context);
      },
    );
  }

  // ── Save trainerId + navigate to TrainerDetailPage ─────────────────
  Future<void> _assignTrainerAndNavigate(BuildContext context) async {
    if (_uid == null) return;

    final trainerTopic =
    widget.data['name'].toString().toLowerCase().replaceAll(' ', '_');

    await FirebaseFirestore.instance
        .collection('users')
        .doc(_uid)
        .set({
      'trainer': widget.data['name'],
      'trainerId': widget.trainerId,
      'subscribedTopic': trainerTopic,
    }, SetOptions(merge: true));

    await FirebaseMessaging.instance.subscribeToTopic(trainerTopic);

    if (context.mounted) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => TrainerDetailPage(trainerId: widget.trainerId),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Card(
        elevation: 0,
        shape:
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: const LinearGradient(
              colors: [Colors.white, Color(0xFFFBFCFF)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                  color: Colors.deepPurple.withOpacity(0.08),
                  blurRadius: 20,
                  offset: const Offset(0, 8)),
              BoxShadow(
                  color: Colors.black.withOpacity(0.02),
                  blurRadius: 6,
                  offset: const Offset(0, 2)),
            ],
            border: Border.all(
                color: Colors.deepPurple.withOpacity(0.05), width: 1),
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: () => _onCardTap(context),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 64,
                          height: 64,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [
                                Color(0xFF6A5ACD),
                                Color(0xFF9370DB),
                                Color(0xFFBA55D3)
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(18),
                            boxShadow: [
                              BoxShadow(
                                  color:
                                  Colors.deepPurple.withOpacity(0.3),
                                  blurRadius: 12,
                                  offset: const Offset(0, 4)),
                            ],
                          ),
                          child: const Icon(
                              Icons.fitness_center_rounded,
                              color: Colors.white,
                              size: 28),
                        ),
                        const SizedBox(width: 20),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.data['name'] ?? 'Unknown Trainer',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 18,
                                  color: Color(0xFF2D3748),
                                  letterSpacing: 0.3,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(4),
                                    decoration: BoxDecoration(
                                      color: Colors.deepPurple
                                          .withOpacity(0.1),
                                      borderRadius:
                                      BorderRadius.circular(6),
                                    ),
                                    child: Icon(
                                        Icons.location_on_rounded,
                                        size: 16,
                                        color: Colors.deepPurple[400]),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      widget.data['gymName'] ??
                                          'No gym specified',
                                      style: TextStyle(
                                          color: Colors.grey[600],
                                          fontSize: 15,
                                          fontWeight: FontWeight.w500),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.deepPurple.withOpacity(0.05),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(Icons.arrow_forward_ios_rounded,
                              size: 16, color: Colors.deepPurple[300]),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    Container(
                      height: 1,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.transparent,
                            Colors.deepPurple.withOpacity(0.1),
                            Colors.transparent
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 14),

                    StreamBuilder<DocumentSnapshot>(
                      stream: FirebaseFirestore.instance
                          .collection('trainers')
                          .doc(widget.trainerId)
                          .snapshots(),
                      builder: (context, snap) {
                        double avg = 0.0;
                        int total = 0;
                        if (snap.hasData && snap.data!.exists) {
                          final d = snap.data!.data()
                          as Map<String, dynamic>;
                          avg = (d['avgRating'] ?? 0.0).toDouble();
                          total = (d['totalRatings'] ?? 0) as int;
                        }

                        return Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 6),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: avg >= 4
                                      ? [
                                    const Color(0xFF6A5ACD),
                                    const Color(0xFF9370DB)
                                  ]
                                      : avg >= 3
                                      ? [
                                    const Color(0xFFF59E0B),
                                    const Color(0xFFD97706)
                                  ]
                                      : [
                                    Colors.grey[400]!,
                                    Colors.grey[500]!
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(Icons.star_rounded,
                                      color: Colors.white, size: 15),
                                  const SizedBox(width: 4),
                                  Text(
                                    avg > 0
                                        ? avg.toStringAsFixed(1)
                                        : '—',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              total > 0
                                  ? '($total ${total == 1 ? 'rating' : 'ratings'})'
                                  : 'No ratings yet',
                              style: TextStyle(
                                  color: Colors.grey[500],
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500),
                            ),
                            const Spacer(),
                            _isSubmitting
                                ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Color(0xFF6A5ACD)),
                            )
                                : Row(
                              mainAxisSize: MainAxisSize.min,
                              children: List.generate(5, (i) {
                                final starNum = i + 1;
                                final filled =
                                    starNum <= _userRating;
                                return GestureDetector(
                                  onTap: () =>
                                      _submitRating(starNum),
                                  child: Padding(
                                    padding:
                                    const EdgeInsets.symmetric(
                                        horizontal: 2),
                                    child: Icon(
                                      filled
                                          ? Icons.star_rounded
                                          : Icons
                                          .star_outline_rounded,
                                      color: filled
                                          ? const Color(0xFFFFB703)
                                          : Colors.grey[350],
                                      size: 26,
                                    ),
                                  ),
                                );
                              }),
                            ),
                          ],
                        );
                      },
                    ),

                    if (_hasRated)
                      Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            'Your rating: $_userRating★',
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.deepPurple[300],
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}