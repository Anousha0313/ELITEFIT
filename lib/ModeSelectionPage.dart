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
import 'SignupPage.dart';

class ModeSelectionPage extends StatefulWidget {
  const ModeSelectionPage({super.key});

  @override
  State<ModeSelectionPage> createState() => _ModeSelectionPageState();
}

enum _Section { home, workout, meals, progress, profile }

class _ModeSelectionPageState extends State<ModeSelectionPage> {
  _Section _currentSection = _Section.home;

  String   _activeMode     = '';
  IconData _activeModeIcon = Icons.tune_rounded;

  String _username    = '';
  String _userEmail   = '';
  String _initials    = '?';
  bool   _loadingUser = true;

  Map<String, dynamic> _userDetails   = {};
  Map<String, dynamic> _todayProgress = {};
  bool _loadingProfile = false;

  static const Color bgLight       = Color(0xFFF5F3FF);
  static const Color bgMid         = Color(0xFFEDE9FE);
  static const Color surfaceBorder = Color(0xFFDDD6FE);
  static const Color primaryPurple = Color(0xFF7C3AED);
  static const Color brightPurple  = Color(0xFF9F6FF5);
  static const Color textDark      = Color(0xFF1E1B2E);
  static const Color mutedLavender = Color(0xFF6D5FA6);
  static const Color progressGreen = Color(0xFF00C853);
  static const Color tealColor     = Color(0xFF00BCD4);
  static const Color tealDark      = Color(0xFF0097A7);
  static const Color orangeColor   = Color(0xFFFF7043);
  static const Color orangeDark    = Color(0xFFE64A19);

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final fbUser = FirebaseAuth.instance.currentUser;
    if (fbUser == null) {
      setState(() => _loadingUser = false);
      return;
    }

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

    if (mounted) {
      setState(() {
        _username    = name.isNotEmpty ? name : email;
        _userEmail   = email;
        _initials    = initials;
        _loadingUser = false;
      });
    }
  }

  Future<void> _loadProfileData() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;
    setState(() => _loadingProfile = true);
    try {
      final userDoc  = await FirebaseFirestore.instance
          .collection('users').doc(uid).get();
      final progDoc  = await FirebaseFirestore.instance
          .collection('users').doc(uid)
          .collection('progress').doc(_todayKey()).get();
      if (mounted) {
        setState(() {
          _userDetails    = userDoc.data() ?? {};
          _todayProgress  = progDoc.data() ?? {};
          _loadingProfile = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _loadingProfile = false);
    }
  }

  String _todayKey() {
    final n = DateTime.now();
    return '${n.year}-${n.month.toString().padLeft(2,'0')}-${n.day.toString().padLeft(2,'0')}';
  }

  Future<void> _signOut() async {
    Navigator.pop(context);
    await FirebaseAuth.instance.signOut();
    if (mounted) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => SignOutPage()),
            (_) => false,
      );
    }
  }

  void _navigateTo(_Section section) {
    Navigator.pop(context);
    if (section == _Section.profile) _loadProfileData();
    setState(() => _currentSection = section);
  }

  // ── Handle back button ────────────────────────────────────────────
  Future<bool> _onWillPop() async {
    // If not on home, go back to home section
    if (_currentSection != _Section.home) {
      setState(() => _currentSection = _Section.home);
      return false;
    }

    // On home section — show exit dialog
    final shouldLeave = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16)),
        title: const Text('Leave App?',
            style: TextStyle(fontWeight: FontWeight.w700)),
        content: const Text(
            'Do you want to go back to the welcome screen?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Stay',
                style: TextStyle(color: Colors.grey)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Go Back',
                style: TextStyle(
                    color: Colors.red, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );

    if (shouldLeave == true) {
      await FirebaseAuth.instance.signOut();
      if (mounted) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => WelcomePage()),
              (_) => false,
        );
      }
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        key: _scaffoldKey,
        drawer: _buildDrawer(),
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [bgLight, bgMid, Color(0xFFF0EBFF), bgLight],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: SafeArea(
            child: Column(
              children: [
                _buildTopBar(),
                Expanded(child: _buildBody()),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static const Map<_Section, String> _titles = {
    _Section.home:     'Choose Your Mode',
    _Section.workout:  'AI Workout',
    _Section.meals:    'Meal Planning',
    _Section.progress: 'My Progress',
    _Section.profile:  'Profile',
  };

  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => _scaffoldKey.currentState?.openDrawer(),
            child: _iconBox(Icons.menu_rounded),
          ),
          Expanded(
            child: Center(
              child: Text(
                _titles[_currentSection]!,
                style: const TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: textDark,
                ),
              ),
            ),
          ),
          _currentSection == _Section.home
              ? Stack(children: [
            _iconBox(Icons.notifications_none_rounded),
            Positioned(
              top: 8, right: 8,
              child: Container(
                width: 7, height: 7,
                decoration: const BoxDecoration(
                    color: primaryPurple, shape: BoxShape.circle),
              ),
            ),
          ])
              : GestureDetector(
            onTap: () =>
                setState(() => _currentSection = _Section.home),
            child: _iconBox(Icons.home_rounded),
          ),
        ],
      ),
    );
  }

  Widget _buildBody() {
    switch (_currentSection) {
      case _Section.home:
        return _buildHomeCards();
      case _Section.workout:
        return _activeMode == 'AI Workout Mode'
            ? const AIWorkoutPage()
            : _noModePrompt('workout');
      case _Section.meals:
        return _activeMode == 'Meal Planning'
            ? const MealPlanningPage()
            : _noModePrompt('meal planning');
      case _Section.progress:
        return _activeMode == 'My Progress'
            ? const UserProgressPage()
            : _noModePrompt('progress tracking');
      case _Section.profile:
        return _buildProfileSection();
    }
  }

  Widget _buildHomeCards() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(22, 28, 22, 32),
      child: Column(
        children: [
          if (_activeMode.isNotEmpty)
            Container(
              margin: const EdgeInsets.only(bottom: 20),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: primaryPurple.withOpacity(0.08),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: surfaceBorder),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(_activeModeIcon, color: primaryPurple, size: 14),
                  const SizedBox(width: 6),
                  Text('Active: $_activeMode',
                      style: const TextStyle(
                        color: primaryPurple,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      )),
                ],
              ),
            ),

          _ModeCard(
            title: 'AI Workout Mode',
            subtitle: 'Smart workouts for your goals',
            icon: Icons.fitness_center_rounded,
            iconGradient: const [primaryPurple, brightPurple],
            glowColor: primaryPurple,
            borderColor: surfaceBorder,
            arrowColor: primaryPurple,
            onTap: () => setState(() {
              _activeMode     = 'AI Workout Mode';
              _activeModeIcon = Icons.fitness_center_rounded;
              _currentSection = _Section.workout;
            }),
          ),
          const SizedBox(height: 16),
          _ModeCard(
            title: 'Trainer Mode',
            subtitle: 'Work with your personal trainer',
            icon: Icons.person_rounded,
            iconGradient: const [tealColor, tealDark],
            glowColor: tealColor,
            borderColor: surfaceBorder,
            arrowColor: primaryPurple,
            onTap: () {
              setState(() {
                _activeMode     = 'Trainer Mode';
                _activeModeIcon = Icons.person_rounded;
              });
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const TrainerPage()));
            },
          ),
          const SizedBox(height: 16),
          _ModeCard(
            title: 'Meal Planning',
            subtitle: 'Personalized diet & nutrition',
            icon: Icons.restaurant_menu_rounded,
            iconGradient: const [orangeColor, orangeDark],
            glowColor: orangeColor,
            borderColor: surfaceBorder,
            arrowColor: primaryPurple,
            onTap: () => setState(() {
              _activeMode     = 'Meal Planning';
              _activeModeIcon = Icons.restaurant_menu_rounded;
              _currentSection = _Section.meals;
            }),
          ),
          const SizedBox(height: 16),
          _ModeCard(
            title: 'My Progress',
            subtitle: 'Streaks, stats & goals at a glance',
            icon: Icons.bar_chart_rounded,
            iconGradient: const [progressGreen, Color(0xFF00897B)],
            glowColor: progressGreen,
            borderColor: const Color(0x4000C853),
            arrowColor: progressGreen,
            onTap: () => setState(() {
              _activeMode     = 'My Progress';
              _activeModeIcon = Icons.bar_chart_rounded;
              _currentSection = _Section.progress;
            }),
          ),
        ],
      ),
    );
  }

  Widget _noModePrompt(String feature) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80, height: 80,
              decoration: BoxDecoration(
                color: primaryPurple.withOpacity(0.08),
                shape: BoxShape.circle,
                border: Border.all(color: surfaceBorder, width: 2),
              ),
              child: const Icon(Icons.lock_outline_rounded,
                  color: primaryPurple, size: 36),
            ),
            const SizedBox(height: 20),
            const Text('No Mode Selected',
                style: TextStyle(
                    color: textDark, fontSize: 20, fontWeight: FontWeight.w800)),
            const SizedBox(height: 8),
            Text(
              'Please go back to Home and\nselect $feature mode first.',
              textAlign: TextAlign.center,
              style: const TextStyle(
                  color: mutedLavender, fontSize: 14, height: 1.5),
            ),
            const SizedBox(height: 28),
            GestureDetector(
              onTap: () => setState(() => _currentSection = _Section.home),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                      colors: [primaryPurple, brightPurple]),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: primaryPurple.withOpacity(0.35),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: const Text('Go to Home',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                    )),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileSection() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [primaryPurple, brightPurple],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: primaryPurple.withOpacity(0.35),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 64, height: 64,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withOpacity(0.2),
                    border: Border.all(
                        color: Colors.white.withOpacity(0.5), width: 2),
                  ),
                  child: Center(
                    child: Text(_initials,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                        )),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(_username,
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
                GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => PersonalDetailsPage()),
                  ).then((_) => _loadProfileData()),
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.edit_rounded,
                        color: Colors.white, size: 18),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          if (_loadingProfile)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 24),
              child: CircularProgressIndicator(color: primaryPurple),
            )
          else ...[
            _SectionCard(
              title: 'Personal Details',
              icon: Icons.person_outline_rounded,
              child: _userDetails.isEmpty
                  ? _profilePromptBanner()
                  : Column(
                children: [
                  _detailRow('Age',    '${_userDetails['age'] ?? '—'} yrs'),
                  _detailRow('Height', '${_userDetails['height'] ?? '—'} cm'),
                  _detailRow('Weight', '${_userDetails['weight'] ?? '—'} kg'),
                  _detailRow('Gender', '${_userDetails['gender'] ?? '—'}'),
                  _detailRow('Goal',   '${_userDetails['goal'] ?? '—'}',
                      isLast: true),
                ],
              ),
            ),

            const SizedBox(height: 16),

            _SectionCard(
              title: "Today's Progress",
              icon: Icons.bar_chart_rounded,
              child: _todayProgress.isEmpty
                  ? const Padding(
                padding: EdgeInsets.symmetric(vertical: 4),
                child: Text(
                  'No activity logged today.\nStart a workout or log a meal!',
                  style: TextStyle(
                      color: mutedLavender, fontSize: 13, height: 1.5),
                ),
              )
                  : Column(
                children: [
                  _progressBar(
                    'Meals',
                    '${_todayProgress['mealsCompleted'] ?? 0}'
                        ' / ${_todayProgress['mealsTotal'] ?? 0}',
                    (_todayProgress['mealScore'] ?? 0) / 100.0,
                    const Color(0xFF34D399),
                  ),
                  const SizedBox(height: 12),
                  _progressBar(
                    'Workout Score',
                    '${_todayProgress['workoutScore'] ?? 0}%',
                    (_todayProgress['workoutScore'] ?? 0) / 100.0,
                    primaryPurple,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => PersonalDetailsPage()),
                ).then((_) => _loadProfileData()),
                icon: const Icon(Icons.edit_rounded, size: 16),
                label: const Text('Update Personal Details'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: primaryPurple,
                  side: const BorderSide(color: primaryPurple, width: 1.5),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _profilePromptBanner() {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => PersonalDetailsPage()),
      ).then((_) => _loadProfileData()),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: primaryPurple.withOpacity(0.06),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: surfaceBorder),
        ),
        child: const Row(
          children: [
            Icon(Icons.info_outline_rounded, color: primaryPurple, size: 20),
            SizedBox(width: 10),
            Expanded(
              child: Text(
                'Complete your profile to personalise your plan.',
                style: TextStyle(
                    color: mutedLavender, fontSize: 13, height: 1.4),
              ),
            ),
            Icon(Icons.arrow_forward_ios_rounded,
                color: primaryPurple, size: 13),
          ],
        ),
      ),
    );
  }

  Widget _detailRow(String label, String value, {bool isLast = false}) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label,
                  style: const TextStyle(
                      color: mutedLavender, fontSize: 13)),
              Text(value,
                  style: const TextStyle(
                    color: textDark,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  )),
            ],
          ),
        ),
        if (!isLast) Divider(color: surfaceBorder, height: 1),
      ],
    );
  }

  Widget _progressBar(
      String label, String value, double progress, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label,
                style: const TextStyle(
                  color: textDark,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                )),
            Text(value,
                style: TextStyle(
                  color: color,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                )),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: progress.clamp(0.0, 1.0),
            minHeight: 7,
            backgroundColor: color.withOpacity(0.15),
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
        ),
      ],
    );
  }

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
              borderRadius:
              BorderRadius.only(topRight: Radius.circular(28)),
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
                      : Center(
                      child: Text(_initials,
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
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(_activeModeIcon, color: Colors.white, size: 13),
                      const SizedBox(width: 5),
                      Text(
                        _activeMode.isEmpty
                            ? 'No mode selected'
                            : _activeMode,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(
                  horizontal: 12, vertical: 4),
              children: [
                _drawerTile(Icons.home_rounded,
                    'Home', _Section.home),
                _drawerTile(Icons.fitness_center_rounded,
                    'Workout', _Section.workout),
                _drawerTile(Icons.restaurant_menu_rounded,
                    'Meal Planning', _Section.meals),
                _drawerTile(Icons.bar_chart_rounded,
                    'My Progress', _Section.progress),
                _drawerTile(Icons.person_rounded,
                    'Profile', _Section.profile),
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
                  border:
                  Border.all(color: const Color(0xFFFFCDD2)),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.logout_rounded,
                        color: Color(0xFFE53935), size: 18),
                    SizedBox(width: 8),
                    Text(
                      'Sign out',
                      style: TextStyle(
                        color: Color(0xFFE53935),
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _drawerTile(IconData icon, String label, _Section section) {
    final isActive = _currentSection == section;
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 2),
      decoration: BoxDecoration(
        color: isActive
            ? primaryPurple.withOpacity(0.08)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        dense: true,
        shape:
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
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
              fontWeight:
              isActive ? FontWeight.w700 : FontWeight.w500,
              color: isActive ? primaryPurple : textDark,
            )),
        trailing: isActive
            ? Container(
          width: 6, height: 6,
          decoration: const BoxDecoration(
              color: primaryPurple, shape: BoxShape.circle),
        )
            : null,
        onTap: () => _navigateTo(section),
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

// ─── Reusable section card ────────────────────────────────────────────────────

class _SectionCard extends StatelessWidget {
  final String   title;
  final IconData icon;
  final Widget   child;

  const _SectionCard({
    required this.title,
    required this.icon,
    required this.child,
  });

  static const Color primaryPurple = Color(0xFF7C3AED);
  static const Color textDark      = Color(0xFF1E1B2E);
  static const Color surfaceBorder = Color(0xFFDDD6FE);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: surfaceBorder, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: primaryPurple.withOpacity(0.06),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(7),
                decoration: BoxDecoration(
                  color: primaryPurple.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Icon(icon, color: primaryPurple, size: 16),
              ),
              const SizedBox(width: 10),
              Text(title,
                  style: const TextStyle(
                    color: textDark,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  )),
            ],
          ),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }
}

// ─── Mode Card ────────────────────────────────────────────────────────────────

class _ModeCard extends StatefulWidget {
  final String        title;
  final String        subtitle;
  final IconData      icon;
  final List<Color>   iconGradient;
  final Color         glowColor;
  final Color         borderColor;
  final Color         arrowColor;
  final VoidCallback  onTap;

  const _ModeCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.iconGradient,
    required this.glowColor,
    required this.borderColor,
    required this.arrowColor,
    required this.onTap,
  });

  @override
  State<_ModeCard> createState() => _ModeCardState();
}

class _ModeCardState extends State<_ModeCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown:   (_) => setState(() => _pressed = true),
      onTapUp:     (_) { setState(() => _pressed = false); widget.onTap(); },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedScale(
        scale: _pressed ? 0.97 : 1.0,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: widget.borderColor, width: 1.5),
            boxShadow: [
              BoxShadow(
                color: widget.glowColor
                    .withOpacity(_pressed ? 0.06 : 0.13),
                blurRadius: _pressed ? 10 : 20,
                spreadRadius: 1,
                offset: const Offset(0, 6),
              ),
              BoxShadow(
                color: Colors.white.withOpacity(0.8),
                blurRadius: 6,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: widget.iconGradient,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: widget.iconGradient.first.withOpacity(0.30),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Icon(widget.icon, color: Colors.white, size: 24),
              ),
              const SizedBox(width: 18),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.title,
                        style: const TextStyle(
                          color: Color(0xFF1E1B2E),
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                        )),
                    const SizedBox(height: 4),
                    Text(widget.subtitle,
                        style: const TextStyle(
                            color: Color(0xFF6D5FA6), fontSize: 12)),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: widget.arrowColor.withOpacity(0.10),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.arrow_forward_ios_rounded,
                    color: widget.arrowColor, size: 13),
              ),
            ],
          ),
        ),
      ),
    );
  }
}