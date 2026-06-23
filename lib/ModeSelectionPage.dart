// import 'package:flutter/material.dart';
// import 'AIWorkoutPage.dart';
// import 'MealPlanningPage.dart';
// import 'TrainerPage.dart';
// // import 'AIWorkoutPage.dart';
// // import 'MealPlanningPage.dart';
//
// class ModeSelectionPage extends StatelessWidget {
//
//   // 🎨 Same design system as your LoginPage
//   static const Color bgDeep        = Color(0xFF08060F);
//   static const Color bgMid         = Color(0xFF100D1E);
//   static const Color surfaceCard   = Color(0xFF1A1630);
//   static const Color surfaceBorder = Color(0xFF2E2850);
//   static const Color primaryPurple = Color(0xFF7C3AED);
//   static const Color brightPurple  = Color(0xFF9F6FF5);
//   static const Color accentViolet  = Color(0xFFB794F4);
//   static const Color accentWhite   = Color(0xFFF8F5FF);
//   static const Color mutedLavender = Color(0xFF8B7FC7);
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             colors: [bgDeep, bgMid, Color(0xFF130F28), bgDeep],
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//         ),
//         child: SafeArea(
//           child: Column(
//             children: [
//
//               SizedBox(height: 30),
//
//               // 🔥 Title
//               Text(
//                 "Choose Your Mode",
//                 style: TextStyle(
//                   fontSize: 30,
//                   fontWeight: FontWeight.w900,
//                   color: accentWhite,
//                   letterSpacing: 1.2,
//                 ),
//               ),
//
//               SizedBox(height: 8),
//
//               Text(
//                 "Select how you want to continue",
//                 style: TextStyle(
//                   color: mutedLavender,
//                   fontSize: 14,
//                 ),
//               ),
//
//               SizedBox(height: 40),
//
//               // 🧠 AI Workout
//               buildModeCard(
//                 context,
//                 title: "AI Workout Mode",
//                 subtitle: "Smart workouts powered by AI",
//                 icon: Icons.fitness_center,
//                 onTap: () {
//                    Navigator.push(context,
//                     MaterialPageRoute(builder: (_) => AIWorkoutPage()));
//                 },
//               ),
//
//               SizedBox(height: 20),
//
//               // 🧑‍🏫 Trainer Mode
//               buildModeCard(
//                 context,
//                 title: "Trainer Mode",
//                 subtitle: "Work with your personal trainer",
//                 icon: Icons.person,
//                 onTap: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (_) => TrainerPage()),
//                   );
//                 },
//               ),
//
//               SizedBox(height: 20),
//
//               // 🍽️ Meal Planning
//               buildModeCard(
//                 context,
//                 title: "AI Meal Planning",
//                 subtitle: "Personalized diet & nutrition",
//                 icon: Icons.restaurant_menu,
//                 onTap: () {
//                    Navigator.push(context,
//                     MaterialPageRoute(builder: (_) => MealPlanningPage()));
//                 },
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget buildModeCard(
//       BuildContext context, {
//         required String title,
//         required String subtitle,
//         required IconData icon,
//         required VoidCallback onTap,
//       }) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 24),
//       child: GestureDetector(
//         onTap: onTap,
//         child: Container(
//           padding: EdgeInsets.all(20),
//           decoration: BoxDecoration(
//             color: surfaceCard,
//             borderRadius: BorderRadius.circular(20),
//             border: Border.all(color: surfaceBorder),
//             boxShadow: [
//               BoxShadow(
//                 color: primaryPurple.withOpacity(0.25),
//                 blurRadius: 20,
//                 spreadRadius: 1,
//                 offset: Offset(0, 8),
//               )
//             ],
//           ),
//           child: Row(
//             children: [
//
//               // Icon container
//               Container(
//                 padding: EdgeInsets.all(14),
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   gradient: LinearGradient(
//                     colors: [primaryPurple, brightPurple],
//                   ),
//                 ),
//                 child: Icon(icon, color: Colors.white, size: 24),
//               ),
//
//               SizedBox(width: 18),
//
//               // Texts
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       title,
//                       style: TextStyle(
//                         color: accentWhite,
//                         fontSize: 18,
//                         fontWeight: FontWeight.w800,
//                       ),
//                     ),
//                     SizedBox(height: 4),
//                     Text(
//                       subtitle,
//                       style: TextStyle(
//                         color: mutedLavender,
//                         fontSize: 13,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//
//               // Arrow
//               Icon(Icons.arrow_forward_ios,
//                   color: accentViolet, size: 18),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
// import 'package:flutter/material.dart';
// import 'AIWorkoutPage.dart';
// import 'MealPlanningPage.dart';
// import 'TrainerPage.dart';
// import 'UserProgressPage.dart';
//
// class ModeSelectionPage extends StatelessWidget {
//
//   // 🎨 Light Theme - same accents, white/light backgrounds
//   static const Color bgLight        = Color(0xFFF5F3FF);
//   static const Color bgMid          = Color(0xFFEDE9FE);
//   static const Color surfaceCard    = Colors.white;
//   static const Color surfaceBorder  = Color(0xFFDDD6FE);
//   static const Color primaryPurple  = Color(0xFF7C3AED);
//   static const Color brightPurple   = Color(0xFF9F6FF5);
//   static const Color accentViolet   = Color(0xFFB794F4);
//   static const Color textDark       = Color(0xFF1E1B2E);
//   static const Color mutedLavender  = Color(0xFF6D5FA6);
//   static const Color progressGreen  = Color(0xFF00C853);
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             colors: [bgLight, bgMid, Color(0xFFF0EBFF), bgLight],
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//         ),
//         child: SafeArea(
//           child: SingleChildScrollView(
//             physics: const BouncingScrollPhysics(),
//             child: Column(
//               children: [
//
//                 const SizedBox(height: 30),
//
//                 // Header icon
//                 Container(
//                   padding: const EdgeInsets.all(16),
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     gradient: const LinearGradient(
//                       colors: [primaryPurple, brightPurple],
//                       begin: Alignment.topLeft,
//                       end: Alignment.bottomRight,
//                     ),
//                     boxShadow: [
//                       BoxShadow(
//                         color: primaryPurple.withOpacity(0.3),
//                         blurRadius: 20,
//                         spreadRadius: 2,
//                         offset: const Offset(0, 6),
//                       ),
//                     ],
//                   ),
//                   child: const Icon(Icons.bolt_rounded, color: Colors.white, size: 32),
//                 ),
//
//                 const SizedBox(height: 16),
//
//                 // 🔥 Title
//                 const Text(
//                   "Choose Your Mode",
//                   style: TextStyle(
//                     fontSize: 30,
//                     fontWeight: FontWeight.w900,
//                     color: textDark,
//                     letterSpacing: 1.0,
//                   ),
//                 ),
//
//                 const SizedBox(height: 8),
//
//                 Text(
//                   "Select how you want to continue",
//                   style: TextStyle(
//                     color: mutedLavender,
//                     fontSize: 14,
//                   ),
//                 ),
//
//                 const SizedBox(height: 40),
//
//                 // 🧠 AI Workout
//                 buildModeCard(
//                   context,
//                   title: "AI Workout Mode",
//                   subtitle: "Smart workouts according to your need",
//                   icon: Icons.fitness_center,
//                   onTap: () => Navigator.push(context,
//                       MaterialPageRoute(builder: (_) => AIWorkoutPage())),
//                 ),
//
//                 const SizedBox(height: 16),
//
//                 // 🧑‍🏫 Trainer Mode
//                 buildModeCard(
//                   context,
//                   title: "Trainer Mode",
//                   subtitle: "Work with your personal trainer",
//                   icon: Icons.person,
//                   onTap: () => Navigator.push(context,
//                       MaterialPageRoute(builder: (_) => TrainerPage())),
//                 ),
//
//                 const SizedBox(height: 16),
//
//                 // 🍽️ Meal Planning
//                 buildModeCard(
//                   context,
//                   title: "Meal Planning",
//                   subtitle: "Personalized diet & nutrition",
//                   icon: Icons.restaurant_menu,
//                   onTap: () => Navigator.push(context,
//                       MaterialPageRoute(builder: (_) => MealPlanningPage())),
//                 ),
//
//                 const SizedBox(height: 16),
//
//                 // 📊 My Progress
//                 buildModeCard(
//                   context,
//                   title: "My Progress",
//                   subtitle: "Streaks, stats & goals at a glance",
//                   icon: Icons.bar_chart_rounded,
//                   onTap: () => Navigator.push(context,
//                       MaterialPageRoute(builder: (_) => UserProgressPage())),
//                   isProgress: true,
//                 ),
//
//                 const SizedBox(height: 40),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget buildModeCard(
//       BuildContext context, {
//         required String title,
//         required String subtitle,
//         required IconData icon,
//         required VoidCallback onTap,
//         bool isProgress = false,
//       }) {
//     final List<Color> iconGradient = isProgress
//         ? [progressGreen, const Color(0xFF00897B)]
//         : [primaryPurple, brightPurple];
//
//     final Color glowColor = isProgress
//         ? progressGreen.withOpacity(0.15)
//         : primaryPurple.withOpacity(0.12);
//
//     final Color borderColor = isProgress
//         ? progressGreen.withOpacity(0.25)
//         : surfaceBorder;
//
//     final Color arrowColor = isProgress ? progressGreen : primaryPurple;
//
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 24),
//       child: GestureDetector(
//         onTap: onTap,
//         child: Container(
//           padding: const EdgeInsets.all(20),
//           decoration: BoxDecoration(
//             color: surfaceCard,
//             borderRadius: BorderRadius.circular(20),
//             border: Border.all(color: borderColor, width: 1.5),
//             boxShadow: [
//               BoxShadow(
//                 color: glowColor,
//                 blurRadius: 20,
//                 spreadRadius: 2,
//                 offset: const Offset(0, 8),
//               ),
//               BoxShadow(
//                 color: Colors.white.withOpacity(0.8),
//                 blurRadius: 6,
//                 offset: const Offset(0, -2),
//               ),
//             ],
//           ),
//           child: Row(
//             children: [
//
//               // Icon container
//               Container(
//                 padding: const EdgeInsets.all(14),
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   gradient: LinearGradient(colors: iconGradient),
//                   boxShadow: [
//                     BoxShadow(
//                       color: iconGradient.first.withOpacity(0.3),
//                       blurRadius: 12,
//                       offset: const Offset(0, 4),
//                     ),
//                   ],
//                 ),
//                 child: Icon(icon, color: Colors.white, size: 24),
//               ),
//
//               const SizedBox(width: 18),
//
//               // Texts
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       title,
//                       style: const TextStyle(
//                         color: textDark,
//                         fontSize: 17,
//                         fontWeight: FontWeight.w800,
//                       ),
//                     ),
//                     const SizedBox(height: 4),
//                     Text(
//                       subtitle,
//                       style: TextStyle(
//                         color: mutedLavender,
//                         fontSize: 13,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//
//               // Arrow in colored circle
//               Container(
//                 padding: const EdgeInsets.all(8),
//                 decoration: BoxDecoration(
//                   color: arrowColor.withOpacity(0.1),
//                   shape: BoxShape.circle,
//                 ),
//                 child: Icon(
//                   Icons.arrow_forward_ios_rounded,
//                   color: arrowColor,
//                   size: 14,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
//
//
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:newproject/SignOutPage.dart';
import 'package:newproject/WelcomePage.dart';
import 'AIWorkoutPage.dart';
import 'MealPlanningPage.dart';
import 'TrainerPage.dart';
import 'UserProgressPage.dart';
import 'PersonalDetailsPage.dart';
import 'AIChatPage.dart';
import 'Plangate.dart';

class ModeSelectionPage extends StatefulWidget {
  const ModeSelectionPage({super.key});

  @override
  State<ModeSelectionPage> createState() => _ModeSelectionPageState();
}

// Bottom nav tabs
enum _Tab { home, workout, meals, progress, chat }

class _ModeSelectionPageState extends State<ModeSelectionPage>
    with SingleTickerProviderStateMixin {

  _Tab _currentTab = _Tab.home;

  // Workout sub-selection: null = show picker, 'ai' = AI Workout, 'trainer' = Trainer
  String? _workoutMode;

  // ── User data ─────────────────────────────────────────────────────
  String _username    = '';
  String _userEmail   = '';
  String _initials    = '?';
  bool   _loadingUser = true;

  Map<String, dynamic> _userDetails   = {};
  Map<String, dynamic> _todayProgress = {};
  bool _loadingProfile = false;

  // ── Palette ───────────────────────────────────────────────────────
  static const Color bgLight       = Color(0xFFF5F3FF);
  static const Color bgMid         = Color(0xFFEDE9FE);
  static const Color surfaceBorder = Color(0xFFDDD6FE);
  static const Color primaryPurple = Color(0xFF7C3AED);
  static const Color brightPurple  = Color(0xFF9F6FF5);
  static const Color deepViolet    = Color(0xFF5B21B6);
  static const Color textDark      = Color(0xFF1E1B2E);
  static const Color mutedLavender = Color(0xFF6D5FA6);
  static const Color tealColor     = Color(0xFF00BCD4);
  static const Color tealDark      = Color(0xFF0097A7);
  static const Color scoreGreen    = Color(0xFF059669);

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  // ── Data loading ──────────────────────────────────────────────────

  Future<void> _loadUserData() async {
    final fbUser = FirebaseAuth.instance.currentUser;
    if (fbUser == null) { setState(() => _loadingUser = false); return; }

    String name  = fbUser.displayName ?? '';
    String email = fbUser.email ?? '';

    try {
      final doc  = await FirebaseFirestore.instance
          .collection('users').doc(fbUser.uid).get();
      final data = doc.data() ?? {};
      if ((data['name']  as String?)?.isNotEmpty == true) name  = data['name']  as String;
      if ((data['email'] as String?)?.isNotEmpty == true) email = data['email'] as String;
    } catch (_) {}

    final parts    = name.trim().split(RegExp(r'\s+'));
    final initials = parts.length >= 2
        ? '${parts.first[0]}${parts.last[0]}'.toUpperCase()
        : name.isNotEmpty ? name[0].toUpperCase() : '?';

    if (mounted) setState(() {
      _username    = name.isNotEmpty ? name : email;
      _userEmail   = email;
      _initials    = initials;
      _loadingUser = false;
    });
  }

  Future<void> _loadProfileData() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;
    setState(() => _loadingProfile = true);
    try {
      final userDoc = await FirebaseFirestore.instance
          .collection('users').doc(uid).get();
      final progDoc = await FirebaseFirestore.instance
          .collection('users').doc(uid)
          .collection('progress').doc(_todayKey()).get();
      if (mounted) setState(() {
        _userDetails   = userDoc.data() ?? {};
        _todayProgress = progDoc.data() ?? {};
        _loadingProfile = false;
      });
    } catch (_) {
      if (mounted) setState(() => _loadingProfile = false);
    }
  }

  String _todayKey() {
    final n = DateTime.now();
    return '${n.year}-${n.month.toString().padLeft(2,'0')}-${n.day.toString().padLeft(2,'0')}';
  }

  // ── Navigation ────────────────────────────────────────────────────

  Future<bool> _onWillPop() async {
    // If in workout sub-mode, go back to workout picker
    if (_currentTab == _Tab.workout && _workoutMode != null) {
      setState(() => _workoutMode = null);
      return false;
    }
    // If not on home, go to home
    if (_currentTab != _Tab.home) {
      setState(() => _currentTab = _Tab.home);
      return false;
    }
    final shouldLeave = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Leave App?',
            style: TextStyle(fontWeight: FontWeight.w700)),
        content: const Text('Do you want to go back to the welcome screen?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Stay', style: TextStyle(color: Colors.grey)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Go Back',
                style: TextStyle(color: Colors.red, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
    if (shouldLeave == true) {
      await FirebaseAuth.instance.signOut();
      if (mounted) Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => WelcomePage()),
            (_) => false,
      );
    }
    return false;
  }

  Future<void> _signOut() async {
    Navigator.pop(context);
    await FirebaseAuth.instance.signOut();
    if (mounted) Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => SignOutPage()),
          (_) => false,
    );
  }

  // ── Build ─────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        key: _scaffoldKey,
        drawer: _buildDrawer(),
        backgroundColor: bgLight,
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [bgLight, bgMid, Color(0xFFF0EBFF), bgLight],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: SafeArea(
            bottom: false,
            child: Column(
              children: [
                _buildTopBar(),
                Expanded(child: _buildBody()),
              ],
            ),
          ),
        ),
        bottomNavigationBar: _buildBottomNav(),
      ),
    );
  }

  // ── Top bar ───────────────────────────────────────────────────────

  Widget _buildTopBar() {
    final titles = {
      _Tab.home:     _greeting(),
      _Tab.workout:  _workoutMode == 'ai'
          ? 'AI Workout'
          : _workoutMode == 'trainer'
          ? 'Trainer Mode'
          : 'Workout',
      _Tab.meals:    'Meal Planning',
      _Tab.progress: 'My Progress',
      _Tab.chat:     'AI Coach Chat',
    };

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => _scaffoldKey.currentState?.openDrawer(),
            child: _iconBox(Icons.menu_rounded),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titles[_currentTab]!,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: textDark,
                  ),
                ),
                if (_currentTab == _Tab.home)
                  Text(
                    'Welcome back, ${_username.split(' ').first} 👋',
                    style: const TextStyle(
                      fontSize: 13,
                      color: mutedLavender,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
              ],
            ),
          ),
          // Back button when in workout sub-mode
          if (_currentTab == _Tab.workout && _workoutMode != null)
            GestureDetector(
              onTap: () => setState(() => _workoutMode = null),
              child: _iconBox(Icons.arrow_back_rounded),
            )
          else
            Stack(children: [
              _iconBox(Icons.notifications_none_rounded),
              Positioned(
                top: 8, right: 8,
                child: Container(
                  width: 7, height: 7,
                  decoration: const BoxDecoration(
                      color: primaryPurple, shape: BoxShape.circle),
                ),
              ),
            ]),
        ],
      ),
    );
  }

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning ☀️';
    if (hour < 17) return 'Good Afternoon 🌤️';
    return 'Good Evening 🌙';
  }

  // ── Body ──────────────────────────────────────────────────────────

  Widget _buildBody() {
    switch (_currentTab) {
      case _Tab.home:     return _buildHome();
      case _Tab.workout:  return _buildWorkoutSection();
      case _Tab.meals:    return const MealPlanningPage();
      case _Tab.progress: return const UserProgressPage();
      case _Tab.chat:     return const AIChatPage();
    }
  }

  // ── Home ──────────────────────────────────────────────────────────

  Widget _buildHome() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 100),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // ── Hero banner ──────────────────────────────────────────
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [primaryPurple, deepViolet],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: primaryPurple.withOpacity(0.35),
                  blurRadius: 24,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 48, height: 48,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: _loadingUser
                            ? const CircularProgressIndicator(
                            color: Colors.white, strokeWidth: 2)
                            : Text(_initials,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                            )),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(_username,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              )),
                          Text(_userEmail,
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.7),
                                fontSize: 12,
                              )),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.push(context,
                          MaterialPageRoute(
                              builder: (_) => PersonalDetailsPage())),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(Icons.edit_rounded,
                            color: Colors.white, size: 16),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                const Text(
                  'Ready to train today?',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Pick a section below and let\'s get moving.',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.75),
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 28),

          // ── Quick access label ───────────────────────────────────
          const Text('Quick Access',
              style: TextStyle(
                color: textDark,
                fontSize: 16,
                fontWeight: FontWeight.w800,
              )),

          const SizedBox(height: 14),

          // ── 2x2 quick access grid ────────────────────────────────
          GridView.count(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: 1.3,
            children: [
              _QuickCard(
                icon: Icons.fitness_center_rounded,
                label: 'Workout',
                sublabel: 'AI + Trainer',
                gradient: const [primaryPurple, brightPurple],
                onTap: () => setState(() => _currentTab = _Tab.workout),
              ),
              _QuickCard(
                icon: Icons.restaurant_menu_rounded,
                label: 'Meal Plan',
                sublabel: 'Nutrition guide',
                gradient: const [Color(0xFFFF7043), Color(0xFFE64A19)],
                onTap: () => setState(() => _currentTab = _Tab.meals),
              ),
              _QuickCard(
                icon: Icons.bar_chart_rounded,
                label: 'Progress',
                sublabel: 'Stats & streaks',
                gradient: const [scoreGreen, Color(0xFF00897B)],
                onTap: () => setState(() => _currentTab = _Tab.progress),
              ),
              _QuickCard(
                icon: Icons.smart_toy_rounded,
                label: 'AI Chat',
                sublabel: 'Ask your coach',
                gradient: const [tealColor, tealDark],
                onTap: () => setState(() => _currentTab = _Tab.chat),
              ),
            ],
          ),

          const SizedBox(height: 28),

          // ── Tip of the day ───────────────────────────────────────
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: surfaceBorder, width: 1.2),
              boxShadow: [
                BoxShadow(
                  color: primaryPurple.withOpacity(0.06),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: primaryPurple.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(Icons.lightbulb_rounded,
                      color: primaryPurple, size: 22),
                ),
                const SizedBox(width: 14),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Tip of the Day',
                          style: TextStyle(
                            color: mutedLavender,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.5,
                          )),
                      SizedBox(height: 4),
                      Text(
                        'Consistency beats intensity. Show up every day, even for 10 minutes.',
                        style: TextStyle(
                          color: textDark,
                          fontSize: 13,
                          height: 1.5,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Workout section ───────────────────────────────────────────────

  Widget _buildWorkoutSection() {
    // Show actual workout pages if selected
    if (_workoutMode == 'ai')      return const AIWorkoutPage();
    if (_workoutMode == 'trainer') return const TrainerPage();

    // Show workout mode picker
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 100),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // Header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [primaryPurple, brightPurple],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: primaryPurple.withOpacity(0.3),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Choose Workout Mode',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    )),
                SizedBox(height: 6),
                Text(
                  'Train with AI analysis or connect with a real trainer.',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // ── AI Workout card ──────────────────────────────────────
          _WorkoutModeCard(
            icon: Icons.bolt_rounded,
            title: 'AI Workout',
            subtitle: 'Real-time pose detection & form correction powered by MediaPipe',
            gradient: const [primaryPurple, brightPurple],
            glowColor: primaryPurple,
            features: const [
              '🤖 AI form analysis',
              '📊 Rep counting',
              '🔊 Voice corrections',
              '6 exercises supported',
            ],
            badge: 'Premium',
            badgeColor: primaryPurple,
            onTap: () {
              PlanGateSheet.show(
                context,
                mode: AppMode.aiWorkout,
                onUnlocked: () => setState(() => _workoutMode = 'ai'),
              );
            },
          ),

          const SizedBox(height: 16),

          // ── Trainer Mode card ────────────────────────────────────
          _WorkoutModeCard(
            icon: Icons.person_rounded,
            title: 'Trainer Mode',
            subtitle: 'Work 1-on-1 with a certified personal trainer',
            gradient: const [tealColor, tealDark],
            glowColor: tealColor,
            features: const [
              '👤 Personal trainer',
              '💬 Direct messaging',
              '📅 Custom plans',
              '🎯 Goal tracking',
            ],
            badge: 'Premium',
            badgeColor: tealDark,
            onTap: () {
              PlanGateSheet.show(
                context,
                mode: AppMode.trainerAccess,
                onUnlocked: () => setState(() => _workoutMode = 'trainer'),
              );
            },
          ),

          const SizedBox(height: 20),

          // Info note
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: primaryPurple.withOpacity(0.06),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: surfaceBorder),
            ),
            child: const Row(
              children: [
                Icon(Icons.info_outline_rounded,
                    color: primaryPurple, size: 18),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Both modes require a subscription plan. Meal planning and progress tracking are always free.',
                    style: TextStyle(
                      color: mutedLavender,
                      fontSize: 12,
                      height: 1.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Bottom nav ────────────────────────────────────────────────────

  Widget _buildBottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: surfaceBorder, width: 1.2)),
        boxShadow: [
          BoxShadow(
            color: primaryPurple.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Row(
            children: [
              _NavItem(
                icon: Icons.home_rounded,
                label: 'Home',
                isActive: _currentTab == _Tab.home,
                onTap: () => setState(() => _currentTab = _Tab.home),
              ),
              _NavItem(
                icon: Icons.fitness_center_rounded,
                label: 'Workout',
                isActive: _currentTab == _Tab.workout,
                onTap: () => setState(() {
                  _currentTab  = _Tab.workout;
                  _workoutMode = null;
                }),
              ),
              _NavItem(
                icon: Icons.restaurant_menu_rounded,
                label: 'Meals',
                isActive: _currentTab == _Tab.meals,
                onTap: () => setState(() => _currentTab = _Tab.meals),
              ),
              _NavItem(
                icon: Icons.bar_chart_rounded,
                label: 'Progress',
                isActive: _currentTab == _Tab.progress,
                onTap: () => setState(() => _currentTab = _Tab.progress),
              ),
              _NavItem(
                icon: Icons.smart_toy_rounded,
                label: 'AI Chat',
                isActive: _currentTab == _Tab.chat,
                onTap: () => setState(() => _currentTab = _Tab.chat),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── Drawer ────────────────────────────────────────────────────────

  Widget _buildDrawer() {
    return Drawer(
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight:    Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
      ),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(24, 56, 24, 28),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [primaryPurple, brightPurple],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.only(topRight: Radius.circular(28)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 60, height: 60,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withOpacity(0.2),
                    border: Border.all(
                        color: Colors.white.withOpacity(0.5), width: 2),
                  ),
                  child: _loadingUser
                      ? const CircularProgressIndicator(
                      color: Colors.white, strokeWidth: 2)
                      : Center(child: Text(_initials,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ))),
                ),
                const SizedBox(height: 14),
                Text(_loadingUser ? '...' : _username,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    )),
                const SizedBox(height: 2),
                Text(_userEmail,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.75),
                      fontSize: 13,
                    )),
              ],
            ),
          ),

          const SizedBox(height: 12),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              children: [
                _drawerTile(Icons.home_rounded, 'Home', _Tab.home),
                _drawerTile(Icons.fitness_center_rounded, 'Workout', _Tab.workout),
                _drawerTile(Icons.restaurant_menu_rounded, 'Meal Planning', _Tab.meals),
                _drawerTile(Icons.bar_chart_rounded, 'My Progress', _Tab.progress),
                _drawerTile(Icons.smart_toy_rounded, 'AI Chat', _Tab.chat),
                const Divider(height: 24),
                ListTile(
                  dense: true,
                  leading: Container(
                    width: 36, height: 36,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5F3FF),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.person_outline_rounded,
                        size: 18, color: mutedLavender),
                  ),
                  title: const Text('Profile',
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(context,
                        MaterialPageRoute(
                            builder: (_) => PersonalDetailsPage()));
                  },
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
            child: GestureDetector(
              onTap: _signOut,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF0F0),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFFFFCDD2)),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.logout_rounded,
                        color: Color(0xFFE53935), size: 18),
                    SizedBox(width: 8),
                    Text('Sign out',
                        style: TextStyle(
                          color: Color(0xFFE53935),
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        )),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _drawerTile(IconData icon, String label, _Tab tab) {
    final isActive = _currentTab == tab;
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 2),
      decoration: BoxDecoration(
        color: isActive ? primaryPurple.withOpacity(0.08) : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        dense: true,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        leading: Container(
          width: 36, height: 36,
          decoration: BoxDecoration(
            color: isActive
                ? primaryPurple.withOpacity(0.12)
                : const Color(0xFFF5F3FF),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon,
              size: 18,
              color: isActive ? primaryPurple : mutedLavender),
        ),
        title: Text(label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
              color: isActive ? primaryPurple : textDark,
            )),
        trailing: isActive
            ? Container(
          width: 6, height: 6,
          decoration: const BoxDecoration(
              color: primaryPurple, shape: BoxShape.circle),
        )
            : null,
        onTap: () {
          Navigator.pop(context);
          setState(() {
            _currentTab  = tab;
            _workoutMode = null;
          });
        },
      ),
    );
  }

  Widget _iconBox(IconData icon) => Container(
    width: 40, height: 40,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: surfaceBorder, width: 1.5),
      boxShadow: [
        BoxShadow(
          color: primaryPurple.withOpacity(0.08),
          blurRadius: 8,
          offset: const Offset(0, 2),
        ),
      ],
    ),
    child: Icon(icon, color: textDark, size: 20),
  );
}

// ─── Bottom Nav Item ──────────────────────────────────────────────────────────

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String   label;
  final bool     isActive;
  final VoidCallback onTap;

  static const Color primaryPurple = Color(0xFF7C3AED);
  static const Color mutedLavender = Color(0xFF6D5FA6);

  const _NavItem({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: isActive
                ? primaryPurple.withOpacity(0.08)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon,
                  size: 22,
                  color: isActive ? primaryPurple : mutedLavender),
              const SizedBox(height: 4),
              Text(label,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: isActive
                        ? FontWeight.w700
                        : FontWeight.w500,
                    color: isActive ? primaryPurple : mutedLavender,
                  )),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Quick access card ────────────────────────────────────────────────────────

class _QuickCard extends StatelessWidget {
  final IconData       icon;
  final String         label;
  final String         sublabel;
  final List<Color>    gradient;
  final VoidCallback   onTap;

  const _QuickCard({
    required this.icon,
    required this.label,
    required this.sublabel,
    required this.gradient,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: gradient,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: gradient.first.withOpacity(0.3),
              blurRadius: 14,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(icon, color: Colors.white, size: 26),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                    )),
                Text(sublabel,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.75),
                      fontSize: 11,
                    )),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Workout Mode Card ────────────────────────────────────────────────────────

class _WorkoutModeCard extends StatefulWidget {
  final IconData     icon;
  final String       title;
  final String       subtitle;
  final List<Color>  gradient;
  final Color        glowColor;
  final List<String> features;
  final String       badge;
  final Color        badgeColor;
  final VoidCallback onTap;

  const _WorkoutModeCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.gradient,
    required this.glowColor,
    required this.features,
    required this.badge,
    required this.badgeColor,
    required this.onTap,
  });

  @override
  State<_WorkoutModeCard> createState() => _WorkoutModeCardState();
}

class _WorkoutModeCardState extends State<_WorkoutModeCard> {
  bool _pressed = false;

  static const Color textDark      = Color(0xFF1E1B2E);
  static const Color mutedLavender = Color(0xFF6D5FA6);
  static const Color surfaceBorder = Color(0xFFDDD6FE);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown:   (_) => setState(() => _pressed = true),
      onTapUp:     (_) { setState(() => _pressed = false); widget.onTap(); },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedScale(
        scale: _pressed ? 0.97 : 1.0,
        duration: const Duration(milliseconds: 120),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: surfaceBorder, width: 1.5),
            boxShadow: [
              BoxShadow(
                color: widget.glowColor.withOpacity(0.12),
                blurRadius: 20,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: widget.gradient,
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: widget.glowColor.withOpacity(0.3),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Icon(widget.icon, color: Colors.white, size: 24),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(widget.title,
                                style: const TextStyle(
                                  color: textDark,
                                  fontSize: 17,
                                  fontWeight: FontWeight.w800,
                                )),
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: widget.badgeColor.withOpacity(0.10),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                    color: widget.badgeColor.withOpacity(0.3)),
                              ),
                              child: Text(widget.badge,
                                  style: TextStyle(
                                    color: widget.badgeColor,
                                    fontSize: 9,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 0.5,
                                  )),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(widget.subtitle,
                            style: const TextStyle(
                              color: mutedLavender,
                              fontSize: 12,
                              height: 1.4,
                            )),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),
              Divider(color: surfaceBorder, height: 1),
              const SizedBox(height: 14),

              // Features grid
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: widget.features.map((f) => Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: widget.glowColor.withOpacity(0.06),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                        color: widget.glowColor.withOpacity(0.15)),
                  ),
                  child: Text(f,
                      style: TextStyle(
                        color: widget.glowColor,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      )),
                )).toList(),
              ),

              const SizedBox(height: 16),

              // CTA row
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(colors: widget.gradient),
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: widget.glowColor.withOpacity(0.3),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.lock_open_rounded,
                              color: Colors.white, size: 16),
                          const SizedBox(width: 8),
                          Text('Unlock ${widget.title}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                              )),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}