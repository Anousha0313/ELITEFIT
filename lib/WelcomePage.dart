// // import 'package:flutter/material.dart';
// // import 'dart:math' as math;
// // import 'package:newproject/SettingsPage.dart';
// // import 'package:newproject/InfoPage.dart';
// // import 'package:newproject/AboutUsPage.dart';
// // import 'package:newproject/SupportPage.dart';
// // import 'package:newproject/LoginPage.dart';
// // import 'package:newproject/SignupPage.dart';
// // import 'package:newproject/AdminLoginPage.dart';
// // import 'package:newproject/TrainerInquiryPage.dart';
// // class WelcomePage extends StatefulWidget {
// //   @override
// //   _WelcomePageState createState() => _WelcomePageState();
// // }
// // class _WelcomePageState extends State<WelcomePage>
// //     with TickerProviderStateMixin {
// //   late AnimationController _scaleController;
// //   late AnimationController _fadeController;
// //   late AnimationController _slideController;
// //   late AnimationController _rotationController;
// //   late AnimationController _pulseController;
// //   late AnimationController _breatheController;
// //   late AnimationController _glowController;
// //   late AnimationController _waveController;
// //
// //   late Animation<double> _scaleAnimation;
// //   late Animation<double> _fadeAnimation;
// //   late Animation<Offset> _slideAnimation;
// //   late Animation<double> _rotationAnimation;
// //   late Animation<double> _pulseAnimation;
// //   late Animation<double> _breatheAnimation;
// //   late Animation<double> _glowAnimation;
// //   late Animation<double> _waveAnimation;
// //
// //   bool _isMenuOpen = false;
// //
// //   // Enhanced Color Palette
// //   static const Color primaryPurple = Color(0xFF6C5CE7);
// //   static const Color secondaryBlue = Color(0xFF00D4FF);
// //   static const Color accentGold = Color(0xFFFFD700);
// //   static const Color deepPurple = Color(0xFF4834D4);
// //   static const Color neonPink = Color(0xFFE84393);
// //   static const Color electricBlue = Color(0xFF0984E3);
// //   static const Color darkBackground = Color(0xFF0A0A0A);
// //   static const Color cardDark = Color(0xFF1A1A2E);
// //   static const Color textLight = Color(0xFFE8E8E8);
// //   static const Color textMuted = Color(0xFFB0B0B0);
// //
// //
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //
// //     // Initialize all animation controllers with staggered durations
// //     _scaleController = AnimationController(
// //         vsync: this,
// //         duration: Duration(milliseconds: 1800)
// //     );
// //
// //     _fadeController = AnimationController(
// //         vsync: this,
// //         duration: Duration(milliseconds: 2000)
// //     );
// //
// //     _slideController = AnimationController(
// //         vsync: this,
// //         duration: Duration(milliseconds: 1200)
// //     );
// //
// //     _rotationController = AnimationController(
// //         vsync: this,
// //         duration: Duration(seconds: 30)
// //     );
// //
// //     _pulseController = AnimationController(
// //         vsync: this,
// //         duration: Duration(milliseconds: 3000)
// //     );
// //
// //     _breatheController = AnimationController(
// //         vsync: this,
// //         duration: Duration(milliseconds: 4000)
// //     );
// //
// //     _glowController = AnimationController(
// //         vsync: this,
// //         duration: Duration(milliseconds: 2500)
// //     );
// //
// //     _waveController = AnimationController(
// //         vsync: this,
// //         duration: Duration(milliseconds: 8000)
// //     );
// //
// //     // Initialize enhanced animations
// //     _scaleAnimation = CurvedAnimation(
// //         parent: _scaleController,
// //         curve: Curves.elasticOut
// //     );
// //
// //     _fadeAnimation = CurvedAnimation(
// //         parent: _fadeController,
// //         curve: Curves.easeInOut
// //     );
// //
// //     _slideAnimation = Tween<Offset>(
// //       begin: Offset(0, 0.8),
// //       end: Offset.zero,
// //     ).animate(CurvedAnimation(
// //         parent: _slideController,
// //         curve: Curves.easeOutBack
// //     ));
// //
// //     _rotationAnimation = Tween<double>(
// //       begin: 0,
// //       end: 2 * math.pi,
// //     ).animate(CurvedAnimation(
// //         parent: _rotationController,
// //         curve: Curves.linear
// //     ));
// //
// //     _pulseAnimation = Tween<double>(
// //       begin: 0.95,
// //       end: 1.15,
// //     ).animate(CurvedAnimation(
// //         parent: _pulseController,
// //         curve: Curves.easeInOutSine
// //     ));
// //
// //     _breatheAnimation = Tween<double>(
// //       begin: 1.0,
// //       end: 1.3,
// //     ).animate(CurvedAnimation(
// //         parent: _breatheController,
// //         curve: Curves.easeInOutCirc
// //     ));
// //
// //     _glowAnimation = Tween<double>(
// //       begin: 0.3,
// //       end: 1.0,
// //     ).animate(CurvedAnimation(
// //         parent: _glowController,
// //         curve: Curves.easeInOutQuart
// //     ));
// //
// //     _waveAnimation = Tween<double>(
// //       begin: 0,
// //       end: 4 * math.pi,
// //     ).animate(CurvedAnimation(
// //         parent: _waveController,
// //         curve: Curves.linear
// //     ));
// //
// //     // Start animations with sophisticated timing
// //     _startAnimations();
// //   }
// //
// //   void _startAnimations() async {
// //     // Staggered entrance animations
// //     await Future.delayed(Duration(milliseconds: 200));
// //     _scaleController.forward();
// //
// //     await Future.delayed(Duration(milliseconds: 300));
// //     _fadeController.forward();
// //
// //     await Future.delayed(Duration(milliseconds: 400));
// //     _slideController.forward();
// //
// //     // Start continuous ambient animations
// //     _rotationController.repeat();
// //     _pulseController.repeat(reverse: true);
// //     _breatheController.repeat(reverse: true);
// //     _glowController.repeat(reverse: true);
// //     _waveController.repeat();
// //   }
// //
// //   @override
// //   void dispose() {
// //     _scaleController.dispose();
// //     _fadeController.dispose();
// //     _slideController.dispose();
// //     _rotationController.dispose();
// //     _pulseController.dispose();
// //     _breatheController.dispose();
// //     _glowController.dispose();
// //     _waveController.dispose();
// //     super.dispose();
// //   }
// //   Widget buildEnhancedLogo() {
// //     return AnimatedBuilder(
// //       animation: Listenable.merge([_rotationAnimation, _pulseAnimation, _breatheAnimation, _glowAnimation]),
// //       builder: (context, child) {
// //         return Transform.scale(
// //           scale: _breatheAnimation.value,
// //           child: Container(
// //             width: 140,
// //             height: 140,
// //             decoration: BoxDecoration(
// //               shape: BoxShape.circle,
// //               gradient: RadialGradient(
// //                 colors: [
// //                   primaryPurple.withOpacity(0.9),
// //                   deepPurple,
// //                   electricBlue,
// //                   secondaryBlue,
// //                 ],
// //                 stops: [0.2, 0.5, 0.8, 1.0],
// //               ),
// //               boxShadow: [
// //                 BoxShadow(
// //                   color: primaryPurple.withOpacity(_glowAnimation.value * 0.8),
// //                   blurRadius: 40 * _glowAnimation.value,
// //                   spreadRadius: 8 * _glowAnimation.value,
// //                 ),
// //                 BoxShadow(
// //                   color: secondaryBlue.withOpacity(_glowAnimation.value * 0.6),
// //                   blurRadius: 60 * _glowAnimation.value,
// //                   spreadRadius: 4 * _glowAnimation.value,
// //                 ),
// //                 BoxShadow(
// //                   color: Colors.black.withOpacity(0.4),
// //                   blurRadius: 20,
// //                   offset: Offset(0, 10),
// //                 ),
// //               ],
// //             ),
// //             child: Stack(
// //               alignment: Alignment.center,
// //               children: [
// //                 // Outer rotating ring
// //                 Transform.rotate(
// //                   angle: _rotationAnimation.value,
// //                   child: Container(
// //                     width: 120,
// //                     height: 120,
// //                     decoration: BoxDecoration(
// //                       shape: BoxShape.circle,
// //                       border: Border.all(
// //                         color: accentGold.withOpacity(0.6),
// //                         width: 3,
// //                       ),
// //                     ),
// //                     child: Stack(
// //                       children: List.generate(8, (index) {
// //                         return Transform.rotate(
// //                           angle: (index * math.pi / 4),
// //                           child: Align(
// //                             alignment: Alignment.topCenter,
// //                             child: Container(
// //                               width: 4,
// //                               height: 4,
// //                               margin: EdgeInsets.only(top: 4),
// //                               decoration: BoxDecoration(
// //                                 shape: BoxShape.circle,
// //                                 color: accentGold,
// //                                 boxShadow: [
// //                                   BoxShadow(
// //                                     color: accentGold.withOpacity(0.8),
// //                                     blurRadius: 6,
// //                                   ),
// //                                 ],
// //                               ),
// //                             ),
// //                           ),
// //                         );
// //                       }),
// //                     ),
// //                   ),
// //                 ),
// //                 // Inner counter-rotating ring
// //                 Transform.rotate(
// //                   angle: -_rotationAnimation.value * 0.7,
// //                   child: Container(
// //                     width: 90,
// //                     height: 90,
// //                     decoration: BoxDecoration(
// //                       shape: BoxShape.circle,
// //                       border: Border.all(
// //                         color: Colors.white.withOpacity(0.4),
// //                         width: 2,
// //                       ),
// //                     ),
// //                   ),
// //                 ),
// //                 // Center icon with pulse
// //                 Transform.scale(
// //                   scale: _pulseAnimation.value,
// //                   child: ShaderMask(
// //                     shaderCallback: (bounds) => LinearGradient(
// //                       colors: [
// //                         Colors.white,
// //                         accentGold,
// //                         neonPink,
// //                         Colors.white,
// //                       ],
// //                       stops: [0.0, 0.3, 0.7, 1.0],
// //                     ).createShader(bounds),
// //                     child: Icon(
// //                       Icons.self_improvement_rounded,
// //                       size: 60,
// //                       color: Colors.white,
// //                     ),
// //                   ),
// //                 ),
// //                 // Elite badge
// //                 Positioned(
// //                   bottom: 15,
// //                   child: Container(
// //                     padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
// //                     decoration: BoxDecoration(
// //                       gradient: LinearGradient(
// //                         colors: [accentGold, Color(0xFFFFA500)],
// //                       ),
// //                       borderRadius: BorderRadius.circular(10),
// //                       boxShadow: [
// //                         BoxShadow(
// //                           color: accentGold.withOpacity(0.5),
// //                           blurRadius: 8,
// //                         ),
// //                       ],
// //                     ),
// //                     child: Text(
// //                       "ELITE",
// //                       style: TextStyle(
// //                         color: darkBackground,
// //                         fontSize: 10,
// //                         fontWeight: FontWeight.w900,
// //                         letterSpacing: 1.5,
// //                       ),
// //                     ),
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ),
// //         );
// //       },
// //     );
// //   }
// //
// //   Widget buildEnhancedMenuWidget() {
// //     return Positioned(
// //       top: 50,
// //       left: 20,
// //       child: GestureDetector(
// //         onTap: () {
// //           setState(() {
// //             _isMenuOpen = !_isMenuOpen;
// //           });
// //         },
// //         child: AnimatedContainer(
// //           duration: Duration(milliseconds: 600),
// //           curve: Curves.easeInOutBack,
// //           width: _isMenuOpen ? MediaQuery.of(context).size.width * 0.6 : 70,
// //           height: _isMenuOpen ? 450 : 70, // Increased height for better spacing
// //           constraints: BoxConstraints(
// //             maxWidth: MediaQuery.of(context).size.width - 60,
// //             maxHeight: MediaQuery.of(context).size.height * 0.7,
// //           ),
// //           decoration: BoxDecoration(
// //             gradient: LinearGradient(
// //               colors: [
// //                 cardDark.withOpacity(0.95),
// //                 Color(0xFF2D1B69).withOpacity(0.95),
// //                 primaryPurple.withOpacity(0.85),
// //               ],
// //               begin: Alignment.topLeft,
// //               end: Alignment.bottomRight,
// //             ),
// //             borderRadius: BorderRadius.circular(30),
// //             border: Border.all(
// //               color: primaryPurple.withOpacity(0.6),
// //               width: 2,
// //             ),
// //             boxShadow: [
// //               BoxShadow(
// //                 color: primaryPurple.withOpacity(0.4),
// //                 blurRadius: 30,
// //                 spreadRadius: 3,
// //               ),
// //               BoxShadow(
// //                 color: Colors.black.withOpacity(0.5),
// //                 blurRadius: 20,
// //                 offset: Offset(0, 10),
// //               ),
// //             ],
// //           ),
// //           child: _isMenuOpen ? _buildExpandedMenu() : _buildCollapsedMenu(),
// //         ),
// //       ),
// //     );
// //   }
// //
// //   Widget _buildMenuItem({
// //     required IconData icon,
// //     required String title,
// //     required List<Color> gradient,
// //     required VoidCallback onTap,
// //   }) {
// //     return GestureDetector(
// //       onTap: () {
// //         print("$title tapped - starting navigation");
// //         setState(() {
// //           _isMenuOpen = false;
// //         });
// //
// //         // Add a small delay to let the menu close animation complete
// //         Future.delayed(Duration(milliseconds: 100), () {
// //           try {
// //             onTap();
// //           } catch (e) {
// //             print("Navigation error: $e");
// //             ScaffoldMessenger.of(context).showSnackBar(
// //               SnackBar(
// //                 content: Text('Error opening $title: $e'),
// //                 backgroundColor: Colors.red,
// //               ),
// //             );
// //           }
// //         });
// //       },
// //       child: AnimatedContainer(
// //         duration: Duration(milliseconds: 200),
// //         width: double.infinity,
// //         margin: EdgeInsets.symmetric(vertical: 4), // Reduced vertical margin
// //         padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16), // Adjusted padding
// //         decoration: BoxDecoration(
// //           gradient: LinearGradient(
// //             colors: gradient,
// //             begin: Alignment.topLeft,
// //             end: Alignment.bottomRight,
// //           ),
// //           borderRadius: BorderRadius.circular(18),
// //           boxShadow: [
// //             BoxShadow(
// //               color: gradient[0].withOpacity(0.4),
// //               blurRadius: 12,
// //               offset: Offset(0, 6),
// //             ),
// //           ],
// //         ),
// //         child: Row(
// //           mainAxisSize: MainAxisSize.min,
// //           children: [
// //             Container(
// //               padding: EdgeInsets.all(6),
// //               decoration: BoxDecoration(
// //                 color: Colors.white.withOpacity(0.2),
// //                 borderRadius: BorderRadius.circular(10),
// //               ),
// //               child: Icon(
// //                 icon,
// //                 size: 18,
// //                 color: Colors.white,
// //               ),
// //             ),
// //             SizedBox(width: 12), // Reduced spacing
// //             Flexible(
// //               child: Text(
// //                 title,
// //                 style: TextStyle(
// //                   color: Colors.white,
// //                   fontSize: 14, // Slightly reduced font size
// //                   fontWeight: FontWeight.w700,
// //                   letterSpacing: 0.5,
// //                 ),
// //                 overflow: TextOverflow.ellipsis,
// //                 maxLines: 1,
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// //
// //   Widget _buildCollapsedMenu() {
// //     return Center(
// //       child: AnimatedBuilder(
// //         animation: _pulseAnimation,
// //         builder: (context, child) {
// //           return Transform.scale(
// //             scale: 0.8 + (_pulseAnimation.value * 0.2),
// //             child: Container(
// //               width: 40,
// //               height: 40,
// //               decoration: BoxDecoration(
// //                 shape: BoxShape.circle,
// //                 gradient: LinearGradient(
// //                   colors: [primaryPurple, neonPink, accentGold],
// //                   begin: Alignment.topLeft,
// //                   end: Alignment.bottomRight,
// //                 ),
// //                 boxShadow: [
// //                   BoxShadow(
// //                     color: primaryPurple.withOpacity(0.6),
// //                     blurRadius: 15,
// //                   ),
// //                 ],
// //               ),
// //               child: Icon(
// //                 Icons.apps_rounded,
// //                 size: 24,
// //                 color: Colors.white,
// //               ),
// //             ),
// //           );
// //         },
// //       ),
// //     );
// //   }
// //
// //   Widget _buildExpandedMenu() {
// //     return Padding(
// //       padding: const EdgeInsets.all(20), // Reduced outer padding
// //       child: Column(
// //         mainAxisAlignment: MainAxisAlignment.start, // Changed to start
// //         crossAxisAlignment: CrossAxisAlignment.stretch, // Added for consistency
// //         children: [
// //           _buildMenuHeader(),
// //           const SizedBox(height: 15), // Consistent spacing
// //           Expanded( // Wrap menu items in Expanded
// //             child: Column(
// //               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
// //               children: [
// //                 _buildMenuItem(
// //                   icon: Icons.settings_rounded,
// //                   title: "Settings",
// //                   gradient: [primaryPurple, deepPurple],
// //                   onTap: () {
// //                     Navigator.push(
// //                       context,
// //                       MaterialPageRoute(builder: (context) => SettingsPage()),
// //                     );
// //                   },
// //                 ),
// //                 _buildMenuItem(
// //                   icon: Icons.info_rounded,
// //                   title: "Info",
// //                   gradient: [neonPink, Color(0xFFE84393)],
// //                   onTap: () {
// //                     Navigator.push(
// //                       context,
// //                       MaterialPageRoute(builder: (context) => InfoPage()),
// //                     );
// //                   },
// //                 ),
// //                 _buildMenuItem(
// //                   icon: Icons.people_rounded,
// //                   title: "About Us",
// //                   gradient: [electricBlue, secondaryBlue],
// //                   onTap: () {
// //                     Navigator.push(
// //                       context,
// //                       MaterialPageRoute(builder: (context) => AboutUsPage()),
// //                     );
// //                   },
// //                 ),
// //                 _buildMenuItem(
// //                   icon: Icons.support_agent_rounded,
// //                   title: "Support",
// //                   gradient: [accentGold, const Color(0xFFFFA500)],
// //                   onTap: () {
// //                     Navigator.push(
// //                       context,
// //                       MaterialPageRoute(builder: (context) => SupportPage()),
// //                     );
// //                   },
// //                 ),
// //                 _buildMenuItem(
// //                   icon: Icons.fitness_center_rounded,
// //                   title: "Want to be a Trainer?",
// //                   gradient: [primaryPurple, deepPurple],
// //                   onTap: () {
// //                     Navigator.push(
// //                       context,
// //                       MaterialPageRoute(builder: (context) => TrainerInquiryPage()),
// //                     );
// //                   },
// //                 ),
// //               ],
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// //   Widget _buildMenuHeader() {
// //     return Container(
// //       padding: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
// //       decoration: BoxDecoration(
// //         gradient: LinearGradient(
// //           colors: [primaryPurple, neonPink, accentGold],
// //           begin: Alignment.topLeft,
// //           end: Alignment.bottomRight,
// //         ),
// //         borderRadius: BorderRadius.circular(20),
// //         boxShadow: [
// //           BoxShadow(
// //             color: primaryPurple.withOpacity(0.4),
// //             blurRadius: 10,
// //           ),
// //         ],
// //       ),
// //       child: Row(
// //         mainAxisSize: MainAxisSize.min,
// //         children: [
// //           Icon(
// //             Icons.menu_rounded,
// //             size: 18,
// //             color: Colors.white,
// //           ),
// //           SizedBox(width: 10),
// //           Text(
// //             "Menu",
// //             style: TextStyle(
// //               color: Colors.white,
// //               fontSize: 16,
// //               fontWeight: FontWeight.bold,
// //               letterSpacing: 0.8,
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// //   Widget buildAnimatedButton({
// //     required String text,
// //     required List<Color> gradientColors,
// //     required VoidCallback onTap,
// //     required Color textColor,
// //     bool isPrimary = false,
// //   }) {
// //     return GestureDetector(
// //       onTap: onTap,
// //       child: AnimatedBuilder(
// //         animation: _glowAnimation,
// //         builder: (context, child) {
// //           return AnimatedContainer(
// //             duration: Duration(milliseconds: 300),
// //             curve: Curves.easeInOutCubic,
// //             padding: EdgeInsets.symmetric(
// //                 vertical: isPrimary ? 20 : 18,
// //                 horizontal: isPrimary ? 80 : 70
// //             ),
// //             decoration: BoxDecoration(
// //               gradient: LinearGradient(
// //                 colors: gradientColors,
// //                 begin: Alignment.topLeft,
// //                 end: Alignment.bottomRight,
// //               ),
// //               borderRadius: BorderRadius.circular(40),
// //               boxShadow: [
// //                 BoxShadow(
// //                   color: gradientColors[0].withOpacity(0.6 * _glowAnimation.value),
// //                   blurRadius: 30 * _glowAnimation.value,
// //                   spreadRadius: 3 * _glowAnimation.value,
// //                   offset: Offset(0, 8),
// //                 ),
// //                 BoxShadow(
// //                   color: gradientColors[1].withOpacity(0.4),
// //                   blurRadius: 20,
// //                   offset: Offset(0, 10),
// //                 ),
// //                 BoxShadow(
// //                   color: Colors.black.withOpacity(0.3),
// //                   blurRadius: 15,
// //                   offset: Offset(0, 5),
// //                 ),
// //               ],
// //             ),
// //             child: Text(
// //               text,
// //               style: TextStyle(
// //                 fontSize: isPrimary ? 22 : 20,
// //                 color: textColor,
// //                 fontWeight: FontWeight.w900,
// //                 letterSpacing: 2.0,
// //                 shadows: isPrimary ? [
// //                   Shadow(
// //                     color: textColor.withOpacity(0.3),
// //                     offset: Offset(0, 2),
// //                     blurRadius: 4,
// //                   ),
// //                 ] : null,
// //               ),
// //             ),
// //           );
// //         },
// //       ),
// //     );
// //   }
// //
// //   Widget buildFloatingParticle(int index) {
// //     return AnimatedBuilder(
// //       animation: Listenable.merge([_waveAnimation, _rotationAnimation]),
// //       builder: (context, child) {
// //         final double wave1 = math.sin(_waveAnimation.value + index * 0.5) * 50;
// //         final double wave2 = math.cos(_waveAnimation.value * 0.7 + index * 0.8) * 30;
// //         final double rotation = _rotationAnimation.value + index;
// //
// //         return Positioned(
// //           top: 80 + (index * 100).toDouble() + wave1,
// //           left: 30 + (index * 80).toDouble() + wave2,
// //           child: Transform.rotate(
// //             angle: rotation,
// //             child: Container(
// //               width: 6 + (index % 3) * 2,
// //               height: 6 + (index % 3) * 2,
// //               decoration: BoxDecoration(
// //                 shape: BoxShape.circle,
// //                 gradient: RadialGradient(
// //                   colors: [
// //                     [primaryPurple, neonPink, accentGold, secondaryBlue][index % 4],
// //                     Colors.transparent,
// //                   ],
// //                 ),
// //                 boxShadow: [
// //                   BoxShadow(
// //                     color: [primaryPurple, neonPink, accentGold, secondaryBlue][index % 4].withOpacity(0.8),
// //                     blurRadius: 8,
// //                   ),
// //                 ],
// //               ),
// //             ),
// //           ),
// //         );
// //       },
// //     );
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: darkBackground,
// //       body: Stack(
// //         children: [
// //           // Enhanced animated background
// //           Container(
// //             decoration: BoxDecoration(
// //               gradient: LinearGradient(
// //                 colors: [
// //                   darkBackground,
// //                   Color(0xFF1A0B2E),
// //                   Color(0xFF2D1B69),
// //                   cardDark,
// //                 ],
// //                 begin: Alignment.topLeft,
// //                 end: Alignment.bottomRight,
// //                 stops: [0.0, 0.3, 0.7, 1.0],
// //               ),
// //             ),
// //           ),
// //           // Enhanced floating particles
// //           ...List.generate(8, (index) => buildFloatingParticle(index)),
// //           // Main content
// //           Center(
// //             child: SlideTransition(
// //               position: _slideAnimation,
// //               child: FadeTransition(
// //                 opacity: _fadeAnimation,
// //                 child: ScaleTransition(
// //                   scale: _scaleAnimation,
// //                   child: Padding(
// //                     padding: const EdgeInsets.symmetric(horizontal: 30),
// //                     child: SingleChildScrollView(
// //                       physics: BouncingScrollPhysics(),
// //                       child: ConstrainedBox(
// //                         constraints: BoxConstraints(
// //                           minHeight: MediaQuery.of(context).size.height - 100,
// //                         ),
// //                         child: IntrinsicHeight(
// //                           child: Column(
// //                             mainAxisAlignment: MainAxisAlignment.center,
// //                             children: [
// //                               // Add some top padding to account for status bar
// //                               SizedBox(height: MediaQuery.of(context).padding.top + 20),
// //
// //                               // Enhanced Logo
// //                               buildEnhancedLogo(),
// //                               SizedBox(height: 40),
// //
// //                               // Enhanced App Title
// //                               ShaderMask(
// //                                 shaderCallback: (bounds) => LinearGradient(
// //                                   colors: [
// //                                     primaryPurple,
// //                                     neonPink,
// //                                     accentGold,
// //                                     secondaryBlue,
// //                                     primaryPurple,
// //                                   ],
// //                                 ).createShader(bounds),
// //                                 child: Text(
// //                                   "Welcome to EliteFit",
// //                                   style: TextStyle(
// //                                     fontSize: 32,
// //                                     fontWeight: FontWeight.w900,
// //                                     color: Colors.white,
// //                                     letterSpacing: 1.5,
// //                                     height: 1.2,
// //                                     shadows: [
// //                                       Shadow(
// //                                         color: primaryPurple.withOpacity(0.6),
// //                                         offset: Offset(0, 4),
// //                                         blurRadius: 20,
// //                                       ),
// //                                     ],
// //                                   ),
// //                                   textAlign: TextAlign.center,
// //                                 ),
// //                               ),
// //                               SizedBox(height: 15),
// //
// //                               // Enhanced Subtitle
// //                               Text(
// //                                 "Transform Your Body, Elevate Your Mind",
// //                                 style: TextStyle(
// //                                   fontSize: 18,
// //                                   color: textLight,
// //                                   fontWeight: FontWeight.w600,
// //                                   letterSpacing: 1.0,
// //                                   height: 1.3,
// //                                 ),
// //                                 textAlign: TextAlign.center,
// //                               ),
// //                               SizedBox(height: 8),
// //                               Text(
// //                                 "Train Smarter • Get Stronger • Live Better",
// //                                 style: TextStyle(
// //                                   fontSize: 14,
// //                                   color: accentGold,
// //                                   fontWeight: FontWeight.w500,
// //                                   letterSpacing: 1.2,
// //                                 ),
// //                                 textAlign: TextAlign.center,
// //                               ),
// //                               SizedBox(height: 50),
// //
// //                               // Enhanced buttons
// //                               buildAnimatedButton(
// //                                 text: "LOGIN",
// //                                 gradientColors: [
// //                                   primaryPurple,
// //                                   deepPurple,
// //                                   electricBlue,
// //                                 ],
// //                                 textColor: Colors.white,
// //                                 isPrimary: true,
// //                                 onTap: () {
// //                                   Navigator.push(
// //                                     context,
// //                                     MaterialPageRoute(builder: (_) => LoginPage()),
// //                                   );
// //                                   print("Login tapped");
// //                                 },
// //                               ),
// //                               SizedBox(height: 20),
// //
// //                               buildAnimatedButton(
// //                                 text: "SIGN UP",
// //                                 gradientColors: [
// //                                   accentGold,
// //                                   Color(0xFFFFA500),
// //                                   neonPink,
// //                                 ],
// //                                 textColor: darkBackground,
// //                                 onTap: () {
// //                                   Navigator.push(
// //                                     context,
// //                                     MaterialPageRoute(builder: (_) => SignupPage()),
// //                                   );
// //                                   print("Sign up tapped");
// //                                 },
// //                               ),
// //                               SizedBox(height: 20),
// //
// //                               buildAnimatedButton(
// //                                 text: "ADMIN",
// //                                 gradientColors: [
// //                                   primaryPurple,
// //                                   deepPurple,
// //                                   electricBlue,
// //                                 ],
// //                                 textColor: Colors.white,
// //                                 isPrimary: true,
// //                                 onTap: () {
// //                                   Navigator.push(
// //                                     context,
// //                                     MaterialPageRoute(builder: (_) => AdminLoginPage()),
// //                                   );
// //                                   print("Admin entered");
// //                                 },
// //                               ),
// //
// //                               // Add bottom padding to account for navigation bar
// //                               SizedBox(height: MediaQuery.of(context).padding.bottom + 20),
// //                             ],
// //                           ),
// //                         ),
// //                       ),
// //                     ),
// //                   ),
// //                 ),
// //               ),
// //             ),
// //           ),
// //           buildEnhancedMenuWidget(),
// //         ],
// //       ),
// //     );
// //   }
// // }
// import 'package:flutter/material.dart';
// import 'dart:math' as math;
// import 'package:newproject/SettingsPage.dart';
// import 'package:newproject/InfoPage.dart';
// import 'package:newproject/AboutUsPage.dart';
// import 'package:newproject/SupportPage.dart';
// import 'package:newproject/LoginPage.dart';
// import 'package:newproject/SignupPage.dart';
// import 'package:newproject/AdminLoginPage.dart';
// import 'package:newproject/TrainerInquiryPage.dart';
//
// class WelcomePage extends StatefulWidget {
//   @override
//   _WelcomePageState createState() => _WelcomePageState();
// }
//
// class _WelcomePageState extends State<WelcomePage>
//     with TickerProviderStateMixin {
//   late AnimationController _scaleController;
//   late AnimationController _fadeController;
//   late AnimationController _slideController;
//   late AnimationController _rotationController;
//   late AnimationController _pulseController;
//   late AnimationController _breatheController;
//   late AnimationController _glowController;
//   late AnimationController _waveController;
//
//   late Animation<double> _scaleAnimation;
//   late Animation<double> _fadeAnimation;
//   late Animation<Offset> _slideAnimation;
//   late Animation<double> _rotationAnimation;
//   late Animation<double> _pulseAnimation;
//   late Animation<double> _breatheAnimation;
//   late Animation<double> _glowAnimation;
//   late Animation<double> _waveAnimation;
//
//   bool _isMenuOpen = false;
//
//   // ── Color System ──────────────────────────────────────────────────────────
//   static const Color bgDeep        = Color(0xFF08060F);
//   static const Color bgMid         = Color(0xFF100D1E);
//   static const Color surfaceCard   = Color(0xFF1A1630);
//   static const Color surfaceBorder = Color(0xFF2E2850);
//   static const Color primaryPurple = Color(0xFF7C3AED);
//   static const Color brightPurple  = Color(0xFF9F6FF5);
//   static const Color accentViolet  = Color(0xFFB794F4);
//   static const Color accentWhite   = Color(0xFFF8F5FF);
//   static const Color mutedLavender = Color(0xFF8B7FC7);
//   static const Color dimPurple     = Color(0xFF4A3E7A);
//   // Rainbow logo colors — preserved exactly as original
//   static const Color logoGold      = Color(0xFFFFD700);
//   static const Color logoNeonPink  = Color(0xFFE84393);
//   static const Color logoElectric  = Color(0xFF0984E3);
//   static const Color logoDeepPurp  = Color(0xFF4834D4);
//   static const Color logoBlue      = Color(0xFF00D4FF);
//
//   @override
//   void initState() {
//     super.initState();
//
//     _scaleController    = AnimationController(vsync: this, duration: Duration(milliseconds: 1800));
//     _fadeController     = AnimationController(vsync: this, duration: Duration(milliseconds: 2000));
//     _slideController    = AnimationController(vsync: this, duration: Duration(milliseconds: 1200));
//     _rotationController = AnimationController(vsync: this, duration: Duration(seconds: 30));
//     _pulseController    = AnimationController(vsync: this, duration: Duration(milliseconds: 3000));
//     _breatheController  = AnimationController(vsync: this, duration: Duration(milliseconds: 4000));
//     _glowController     = AnimationController(vsync: this, duration: Duration(milliseconds: 2500));
//     _waveController     = AnimationController(vsync: this, duration: Duration(milliseconds: 8000));
//
//     _scaleAnimation = CurvedAnimation(parent: _scaleController, curve: Curves.elasticOut);
//     _fadeAnimation  = CurvedAnimation(parent: _fadeController,  curve: Curves.easeInOut);
//
//     _slideAnimation = Tween<Offset>(begin: Offset(0, 0.8), end: Offset.zero)
//         .animate(CurvedAnimation(parent: _slideController, curve: Curves.easeOutBack));
//
//     _rotationAnimation = Tween<double>(begin: 0, end: 2 * math.pi)
//         .animate(CurvedAnimation(parent: _rotationController, curve: Curves.linear));
//
//     _pulseAnimation = Tween<double>(begin: 0.95, end: 1.15)
//         .animate(CurvedAnimation(parent: _pulseController, curve: Curves.easeInOutSine));
//
//     _breatheAnimation = Tween<double>(begin: 1.0, end: 1.3)
//         .animate(CurvedAnimation(parent: _breatheController, curve: Curves.easeInOutCirc));
//
//     _glowAnimation = Tween<double>(begin: 0.3, end: 1.0)
//         .animate(CurvedAnimation(parent: _glowController, curve: Curves.easeInOutQuart));
//
//     _waveAnimation = Tween<double>(begin: 0, end: 4 * math.pi)
//         .animate(CurvedAnimation(parent: _waveController, curve: Curves.linear));
//
//     _startAnimations();
//   }
//
//   void _startAnimations() async {
//     await Future.delayed(Duration(milliseconds: 200));
//     _scaleController.forward();
//     await Future.delayed(Duration(milliseconds: 300));
//     _fadeController.forward();
//     await Future.delayed(Duration(milliseconds: 400));
//     _slideController.forward();
//     _rotationController.repeat();
//     _pulseController.repeat(reverse: true);
//     _breatheController.repeat(reverse: true);
//     _glowController.repeat(reverse: true);
//     _waveController.repeat();
//   }
//
//   @override
//   void dispose() {
//     _scaleController.dispose();
//     _fadeController.dispose();
//     _slideController.dispose();
//     _rotationController.dispose();
//     _pulseController.dispose();
//     _breatheController.dispose();
//     _glowController.dispose();
//     _waveController.dispose();
//     super.dispose();
//   }
//
//   // ── LOGO — rainbow logic 100% preserved ─────────────────────────────────
//
//   Widget buildEnhancedLogo() {
//     return AnimatedBuilder(
//       animation: Listenable.merge([
//         _rotationAnimation, _pulseAnimation, _breatheAnimation, _glowAnimation
//       ]),
//       builder: (context, child) {
//         return Transform.scale(
//           scale: _breatheAnimation.value,
//           child: Container(
//             width: 140,
//             height: 140,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               gradient: RadialGradient(
//                 colors: [
//                   primaryPurple.withOpacity(0.9),
//                   logoDeepPurp,
//                   logoElectric,
//                   logoBlue,
//                 ],
//                 stops: [0.2, 0.5, 0.8, 1.0],
//               ),
//               boxShadow: [
//                 BoxShadow(
//                   color: primaryPurple.withOpacity(_glowAnimation.value * 0.8),
//                   blurRadius: 40 * _glowAnimation.value,
//                   spreadRadius: 8 * _glowAnimation.value,
//                 ),
//                 BoxShadow(
//                   color: logoBlue.withOpacity(_glowAnimation.value * 0.6),
//                   blurRadius: 60 * _glowAnimation.value,
//                   spreadRadius: 4 * _glowAnimation.value,
//                 ),
//                 BoxShadow(
//                   color: Colors.black.withOpacity(0.4),
//                   blurRadius: 20,
//                   offset: Offset(0, 10),
//                 ),
//               ],
//             ),
//             child: Stack(
//               alignment: Alignment.center,
//               children: [
//                 // Outer rotating ring
//                 Transform.rotate(
//                   angle: _rotationAnimation.value,
//                   child: Container(
//                     width: 120,
//                     height: 120,
//                     decoration: BoxDecoration(
//                       shape: BoxShape.circle,
//                       border: Border.all(color: logoGold.withOpacity(0.6), width: 3),
//                     ),
//                     child: Stack(
//                       children: List.generate(8, (index) {
//                         return Transform.rotate(
//                           angle: (index * math.pi / 4),
//                           child: Align(
//                             alignment: Alignment.topCenter,
//                             child: Container(
//                               width: 4,
//                               height: 4,
//                               margin: EdgeInsets.only(top: 4),
//                               decoration: BoxDecoration(
//                                 shape: BoxShape.circle,
//                                 color: logoGold,
//                                 boxShadow: [
//                                   BoxShadow(color: logoGold.withOpacity(0.8), blurRadius: 6),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         );
//                       }),
//                     ),
//                   ),
//                 ),
//                 // Inner counter-rotating ring
//                 Transform.rotate(
//                   angle: -_rotationAnimation.value * 0.7,
//                   child: Container(
//                     width: 90,
//                     height: 90,
//                     decoration: BoxDecoration(
//                       shape: BoxShape.circle,
//                       border: Border.all(color: Colors.white.withOpacity(0.4), width: 2),
//                     ),
//                   ),
//                 ),
//                 // Center icon with ShaderMask gradient
//                 Transform.scale(
//                   scale: _pulseAnimation.value,
//                   child: ShaderMask(
//                     shaderCallback: (bounds) => LinearGradient(
//                       colors: [Colors.white, logoGold, logoNeonPink, Colors.white],
//                       stops: [0.0, 0.3, 0.7, 1.0],
//                     ).createShader(bounds),
//                     child: Icon(Icons.self_improvement_rounded, size: 60, color: Colors.white),
//                   ),
//                 ),
//                 // Elite badge
//                 Positioned(
//                   bottom: 15,
//                   child: Container(
//                     padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
//                     decoration: BoxDecoration(
//                       gradient: LinearGradient(colors: [logoGold, Color(0xFFFFA500)]),
//                       borderRadius: BorderRadius.circular(10),
//                       boxShadow: [BoxShadow(color: logoGold.withOpacity(0.5), blurRadius: 8)],
//                     ),
//                     child: Text(
//                       "ELITE",
//                       style: TextStyle(
//                         color: bgDeep,
//                         fontSize: 10,
//                         fontWeight: FontWeight.w900,
//                         letterSpacing: 1.5,
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
//
//   // ── MENU ─────────────────────────────────────────────────────────────────
//
//   Widget buildEnhancedMenuWidget() {
//     return Positioned(
//       top: 50,
//       left: 20,
//       child: GestureDetector(
//         onTap: () => setState(() => _isMenuOpen = !_isMenuOpen),
//         child: AnimatedContainer(
//           duration: Duration(milliseconds: 600),
//           curve: Curves.easeInOutBack,
//           width: _isMenuOpen ? MediaQuery.of(context).size.width * 0.6 : 70,
//           height: _isMenuOpen ? 450 : 70,
//           constraints: BoxConstraints(
//             maxWidth: MediaQuery.of(context).size.width - 60,
//             maxHeight: MediaQuery.of(context).size.height * 0.7,
//           ),
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               colors: [
//                 surfaceCard.withOpacity(0.97),
//                 Color(0xFF1E1245).withOpacity(0.97),
//                 primaryPurple.withOpacity(0.85),
//               ],
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//             ),
//             borderRadius: BorderRadius.circular(30),
//             border: Border.all(color: brightPurple.withOpacity(0.5), width: 1.5),
//             boxShadow: [
//               BoxShadow(color: primaryPurple.withOpacity(0.35), blurRadius: 30, spreadRadius: 2),
//               BoxShadow(color: Colors.black.withOpacity(0.6), blurRadius: 20, offset: Offset(0, 10)),
//             ],
//           ),
//           child: _isMenuOpen ? _buildExpandedMenu() : _buildCollapsedMenu(),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildMenuItem({
//     required IconData icon,
//     required String title,
//     required List<Color> gradient,
//     required VoidCallback onTap,
//   }) {
//     return GestureDetector(
//       onTap: () {
//         print("$title tapped - starting navigation");
//         setState(() => _isMenuOpen = false);
//         Future.delayed(Duration(milliseconds: 100), () {
//           try {
//             onTap();
//           } catch (e) {
//             print("Navigation error: $e");
//             ScaffoldMessenger.of(context).showSnackBar(
//               SnackBar(content: Text('Error opening $title: $e'), backgroundColor: Colors.red),
//             );
//           }
//         });
//       },
//       child: AnimatedContainer(
//         duration: Duration(milliseconds: 200),
//         width: double.infinity,
//         margin: EdgeInsets.symmetric(vertical: 4),
//         padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
//         decoration: BoxDecoration(
//           gradient: LinearGradient(colors: gradient, begin: Alignment.topLeft, end: Alignment.bottomRight),
//           borderRadius: BorderRadius.circular(18),
//           boxShadow: [
//             BoxShadow(color: gradient[0].withOpacity(0.35), blurRadius: 10, offset: Offset(0, 5)),
//           ],
//         ),
//         child: Row(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Container(
//               padding: EdgeInsets.all(6),
//               decoration: BoxDecoration(
//                 color: Colors.white.withOpacity(0.15),
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               child: Icon(icon, size: 18, color: Colors.white),
//             ),
//             SizedBox(width: 12),
//             Flexible(
//               child: Text(
//                 title,
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontSize: 14,
//                   fontWeight: FontWeight.w700,
//                   letterSpacing: 0.5,
//                 ),
//                 overflow: TextOverflow.ellipsis,
//                 maxLines: 1,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildCollapsedMenu() {
//     return Center(
//       child: AnimatedBuilder(
//         animation: _pulseAnimation,
//         builder: (context, child) {
//           return Transform.scale(
//             scale: 0.8 + (_pulseAnimation.value * 0.2),
//             child: Container(
//               width: 40,
//               height: 40,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 gradient: LinearGradient(
//                   colors: [primaryPurple, logoNeonPink, logoGold],
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                 ),
//                 boxShadow: [BoxShadow(color: primaryPurple.withOpacity(0.6), blurRadius: 15)],
//               ),
//               child: Icon(Icons.apps_rounded, size: 24, color: Colors.white),
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   Widget _buildExpandedMenu() {
//     return Padding(
//       padding: const EdgeInsets.all(20),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.start,
//         crossAxisAlignment: CrossAxisAlignment.stretch,
//         children: [
//           _buildMenuHeader(),
//           const SizedBox(height: 15),
//           Expanded(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 _buildMenuItem(
//                   icon: Icons.settings_rounded,
//                   title: "Settings",
//                   gradient: [primaryPurple, logoDeepPurp],
//                   onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => SettingsPage())),
//                 ),
//                 _buildMenuItem(
//                   icon: Icons.info_rounded,
//                   title: "Info",
//                   gradient: [logoNeonPink, Color(0xFFE84393)],
//                   onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => InfoPage())),
//                 ),
//                 _buildMenuItem(
//                   icon: Icons.people_rounded,
//                   title: "About Us",
//                   gradient: [logoElectric, logoBlue],
//                   onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => AboutUsPage())),
//                 ),
//                 _buildMenuItem(
//                   icon: Icons.support_agent_rounded,
//                   title: "Support",
//                   gradient: [logoGold, const Color(0xFFFFA500)],
//                   onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => SupportPage())),
//                 ),
//                 _buildMenuItem(
//                   icon: Icons.fitness_center_rounded,
//                   title: "Want to be a Trainer?",
//                   gradient: [primaryPurple, logoDeepPurp],
//                   onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => TrainerInquiryPage())),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildMenuHeader() {
//     return Container(
//       padding: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: [primaryPurple, logoNeonPink, logoGold],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [BoxShadow(color: primaryPurple.withOpacity(0.4), blurRadius: 10)],
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(Icons.menu_rounded, size: 18, color: Colors.white),
//           SizedBox(width: 10),
//           Text(
//             "Menu",
//             style: TextStyle(
//               color: Colors.white,
//               fontSize: 16,
//               fontWeight: FontWeight.bold,
//               letterSpacing: 0.8,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   // ── BUTTONS ───────────────────────────────────────────────────────────────
//
//   Widget buildAnimatedButton({
//     required String text,
//     required List<Color> gradientColors,
//     required VoidCallback onTap,
//     required Color textColor,
//     bool isPrimary = false,
//     IconData? leadingIcon,
//   }) {
//     return GestureDetector(
//       onTap: onTap,
//       child: AnimatedBuilder(
//         animation: _glowAnimation,
//         builder: (context, child) {
//           return AnimatedContainer(
//             duration: Duration(milliseconds: 300),
//             curve: Curves.easeInOutCubic,
//             width: double.infinity,
//             padding: EdgeInsets.symmetric(vertical: isPrimary ? 20 : 18),
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 colors: gradientColors,
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//               ),
//               borderRadius: BorderRadius.circular(20),
//               border: isPrimary
//                   ? null
//                   : Border.all(color: surfaceBorder, width: 1.5),
//               boxShadow: isPrimary
//                   ? [
//                 BoxShadow(
//                   color: gradientColors[0].withOpacity(0.55 * _glowAnimation.value),
//                   blurRadius: 28 * _glowAnimation.value,
//                   spreadRadius: 2 * _glowAnimation.value,
//                   offset: Offset(0, 8),
//                 ),
//                 BoxShadow(
//                   color: gradientColors[1].withOpacity(0.3),
//                   blurRadius: 18,
//                   offset: Offset(0, 10),
//                 ),
//               ]
//                   : null,
//             ),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 if (leadingIcon != null) ...[
//                   Icon(leadingIcon, color: textColor, size: 20),
//                   SizedBox(width: 10),
//                 ],
//                 Text(
//                   text,
//                   style: TextStyle(
//                     fontSize: isPrimary ? 17 : 15,
//                     color: textColor,
//                     fontWeight: FontWeight.w900,
//                     letterSpacing: 2.5,
//                   ),
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   // ── PARTICLES ─────────────────────────────────────────────────────────────
//
//   Widget buildFloatingParticle(int index) {
//     return AnimatedBuilder(
//       animation: Listenable.merge([_waveAnimation, _rotationAnimation]),
//       builder: (context, child) {
//         final double wave1 = math.sin(_waveAnimation.value + index * 0.5) * 50;
//         final double wave2 = math.cos(_waveAnimation.value * 0.7 + index * 0.8) * 30;
//         final double rotation = _rotationAnimation.value + index;
//
//         return Positioned(
//           top: 80 + (index * 100).toDouble() + wave1,
//           left: 30 + (index * 80).toDouble() + wave2,
//           child: Transform.rotate(
//             angle: rotation,
//             child: Container(
//               width: 6 + (index % 3) * 2,
//               height: 6 + (index % 3) * 2,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 gradient: RadialGradient(
//                   colors: [
//                     [primaryPurple, brightPurple, accentViolet, logoBlue][index % 4],
//                     Colors.transparent,
//                   ],
//                 ),
//                 boxShadow: [
//                   BoxShadow(
//                     color: [primaryPurple, brightPurple, accentViolet, logoBlue][index % 4]
//                         .withOpacity(0.7),
//                     blurRadius: 8,
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }
//
//   // ── AI TRAINER BADGE ──────────────────────────────────────────────────────
//
//   Widget _buildAIBadge() {
//     return AnimatedBuilder(
//       animation: _glowAnimation,
//       builder: (context, child) {
//         return Container(
//           padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//           decoration: BoxDecoration(
//             color: surfaceCard,
//             borderRadius: BorderRadius.circular(16),
//             border: Border.all(
//               color: brightPurple.withOpacity(0.35 + _glowAnimation.value * 0.25),
//               width: 1,
//             ),
//             boxShadow: [
//               BoxShadow(
//                 color: primaryPurple.withOpacity(0.18 * _glowAnimation.value),
//                 blurRadius: 16,
//               ),
//             ],
//           ),
//           child: Row(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Container(
//                 width: 28,
//                 height: 28,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   gradient: LinearGradient(
//                     colors: [primaryPurple, logoBlue],
//                     begin: Alignment.topLeft,
//                     end: Alignment.bottomRight,
//                   ),
//                 ),
//                 child: Icon(Icons.auto_awesome_rounded, size: 14, color: Colors.white),
//               ),
//               SizedBox(width: 10),
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     "AI PERSONAL TRAINER",
//                     style: TextStyle(
//                       color: accentViolet,
//                       fontSize: 10,
//                       fontWeight: FontWeight.w800,
//                       letterSpacing: 1.8,
//                     ),
//                   ),
//                   Text(
//                     "Powered by EliteFit Intelligence",
//                     style: TextStyle(
//                       color: mutedLavender,
//                       fontSize: 9,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                 ],
//               ),
//               SizedBox(width: 10),
//               Container(
//                 width: 6,
//                 height: 6,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   color: Color(0xFF00E676),
//                   boxShadow: [
//                     BoxShadow(color: Color(0xFF00E676).withOpacity(0.8), blurRadius: 6),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
//
//   // ── STAT CHIPS ────────────────────────────────────────────────────────────
//
//   Widget _buildStatChip(String value, String label, Color accent) {
//     return AnimatedBuilder(
//       animation: _glowAnimation,
//       builder: (context, child) {
//         return Expanded(
//           child: Container(
//             padding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
//             decoration: BoxDecoration(
//               color: surfaceCard,
//               borderRadius: BorderRadius.circular(16),
//               border: Border.all(color: surfaceBorder, width: 1),
//               boxShadow: [
//                 BoxShadow(
//                   color: accent.withOpacity(0.15 * _glowAnimation.value),
//                   blurRadius: 12,
//                 ),
//               ],
//             ),
//             child: Column(
//               children: [
//                 Text(
//                   value,
//                   style: TextStyle(
//                     color: accent,
//                     fontSize: 18,
//                     fontWeight: FontWeight.w900,
//                     letterSpacing: 0.5,
//                   ),
//                 ),
//                 SizedBox(height: 3),
//                 Text(
//                   label,
//                   style: TextStyle(
//                     color: mutedLavender,
//                     fontSize: 9,
//                     fontWeight: FontWeight.w600,
//                     letterSpacing: 1.0,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
//
//   // ── FEATURE PILLS ─────────────────────────────────────────────────────────
//
//   Widget _buildFeaturePill(IconData icon, String label) {
//     return Container(
//       padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
//       decoration: BoxDecoration(
//         color: surfaceCard,
//         borderRadius: BorderRadius.circular(30),
//         border: Border.all(color: surfaceBorder, width: 1),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(icon, size: 13, color: accentViolet),
//           SizedBox(width: 6),
//           Text(
//             label,
//             style: TextStyle(
//               color: mutedLavender,
//               fontSize: 11,
//               fontWeight: FontWeight.w600,
//               letterSpacing: 0.4,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   // ── BUILD ─────────────────────────────────────────────────────────────────
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: bgDeep,
//       body: Stack(
//         children: [
//           // Background
//           Container(
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [bgDeep, bgMid, Color(0xFF130F28), bgDeep],
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//                 stops: [0.0, 0.3, 0.7, 1.0],
//               ),
//             ),
//           ),
//
//           // Purple ambient glow top-center
//           Positioned(
//             top: -120,
//             left: MediaQuery.of(context).size.width * 0.5 - 180,
//             child: AnimatedBuilder(
//               animation: _glowAnimation,
//               builder: (context, child) {
//                 return Container(
//                   width: 360,
//                   height: 360,
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     gradient: RadialGradient(
//                       colors: [
//                         primaryPurple.withOpacity(0.18 * _glowAnimation.value),
//                         Colors.transparent,
//                       ],
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//
//           // Bottom-right teal glow
//           Positioned(
//             bottom: -80,
//             right: -60,
//             child: Container(
//               width: 260,
//               height: 260,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 gradient: RadialGradient(
//                   colors: [logoBlue.withOpacity(0.07), Colors.transparent],
//                 ),
//               ),
//             ),
//           ),
//
//           // Floating particles
//           ...List.generate(8, (index) => buildFloatingParticle(index)),
//
//           // Main content
//           Center(
//             child: SlideTransition(
//               position: _slideAnimation,
//               child: FadeTransition(
//                 opacity: _fadeAnimation,
//                 child: ScaleTransition(
//                   scale: _scaleAnimation,
//                   child: Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 28),
//                     child: SingleChildScrollView(
//                       physics: BouncingScrollPhysics(),
//                       child: ConstrainedBox(
//                         constraints: BoxConstraints(
//                           minHeight: MediaQuery.of(context).size.height - 100,
//                         ),
//                         child: IntrinsicHeight(
//                           child: Column(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             crossAxisAlignment: CrossAxisAlignment.center,
//                             children: [
//                               SizedBox(height: MediaQuery.of(context).padding.top + 24),
//
//                               // AI badge — top identity marker
//                               _buildAIBadge(),
//                               SizedBox(height: 30),
//
//                               // Logo — rainbow, fully preserved
//                               buildEnhancedLogo(),
//                               SizedBox(height: 28),
//
//                               // Brand
//                               Text(
//                                 "ELITEFIT",
//                                 style: TextStyle(
//                                   fontSize: 12,
//                                   color: accentViolet,
//                                   fontWeight: FontWeight.w900,
//                                   letterSpacing: 6.0,
//                                 ),
//                                 textAlign: TextAlign.center,
//                               ),
//                               SizedBox(height: 12),
//
//                               // Headline with white-to-violet gradient
//                               ShaderMask(
//                                 shaderCallback: (bounds) => LinearGradient(
//                                   colors: [accentWhite, accentViolet, brightPurple, accentWhite],
//                                 ).createShader(bounds),
//                                 child: Text(
//                                   "Welcome to EliteFit",
//                                   style: TextStyle(
//                                     fontSize: 32,
//                                     fontWeight: FontWeight.w900,
//                                     color: Colors.white,
//                                     letterSpacing: 1.5,
//                                     height: 1.2,
//                                   ),
//                                   textAlign: TextAlign.center,
//                                 ),
//                               ),
//                               SizedBox(height: 12),
//
//                               Text(
//                                 "Transform Your Body, Elevate Your Mind",
//                                 style: TextStyle(
//                                   fontSize: 16,
//                                   color: mutedLavender,
//                                   fontWeight: FontWeight.w500,
//                                   letterSpacing: 0.4,
//                                   height: 1.5,
//                                 ),
//                                 textAlign: TextAlign.center,
//                               ),
//                               SizedBox(height: 6),
//                               Text(
//                                 "Train Smarter  ·  Get Stronger  ·  Live Better",
//                                 style: TextStyle(
//                                   fontSize: 12,
//                                   color: dimPurple,
//                                   fontWeight: FontWeight.w600,
//                                   letterSpacing: 1.5,
//                                 ),
//                                 textAlign: TextAlign.center,
//                               ),
//                               SizedBox(height: 26),
//
//                               // Feature pills
//                               Wrap(
//                                 spacing: 8,
//                                 runSpacing: 8,
//                                 alignment: WrapAlignment.center,
//                                 children: [
//                                   _buildFeaturePill(Icons.psychology_rounded, "AI Coaching"),
//                                   _buildFeaturePill(Icons.bolt_rounded, "Smart Workouts"),
//                                   _buildFeaturePill(Icons.track_changes_rounded, "Live Progress"),
//                                 ],
//                               ),
//                               SizedBox(height: 24),
//
//
//                               SizedBox(height: 32),
//
//                               // LOGIN — primary purple
//                               buildAnimatedButton(
//                                 text: "LOGIN",
//                                 gradientColors: [primaryPurple, Color(0xFF5B21B6), logoDeepPurp],
//                                 textColor: Colors.white,
//                                 isPrimary: true,
//                                 leadingIcon: Icons.login_rounded,
//                                 onTap: () {
//                                   Navigator.push(context, MaterialPageRoute(builder: (_) => LoginPage()));
//                                   print("Login tapped");
//                                 },
//                               ),
//                               SizedBox(height: 14),
//
//                               // SIGN UP — ghost with violet border
//                               buildAnimatedButton(
//                                 text: "SIGN UP",
//                                 gradientColors: [surfaceCard, surfaceCard],
//                                 textColor: accentWhite,
//                                 isPrimary: false,
//                                 leadingIcon: Icons.person_add_rounded,
//                                 onTap: () {
//                                   Navigator.push(context, MaterialPageRoute(builder: (_) => SignupPage()));
//                                   print("Sign up tapped");
//                                 },
//                               ),
//                               SizedBox(height: 14),
//
//                               // ADMIN — subtle
//                               buildAnimatedButton(
//                                 text: "ADMIN",
//                                 gradientColors: [bgMid, bgMid],
//                                 textColor: mutedLavender,
//                                 isPrimary: false,
//                                 leadingIcon: Icons.admin_panel_settings_rounded,
//                                 onTap: () {
//                                   Navigator.push(context, MaterialPageRoute(builder: (_) => AdminLoginPage()));
//                                   print("Admin entered");
//                                 },
//                               ),
//
//                               SizedBox(height: MediaQuery.of(context).padding.bottom + 24),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//
//           // Menu
//           buildEnhancedMenuWidget(),
//         ],
//       ),
//     );
//   }
// }
// import 'package:flutter/material.dart';
// import 'dart:math' as math;
// import 'package:newproject/SettingsPage.dart';
// import 'package:newproject/InfoPage.dart';
// import 'package:newproject/AboutUsPage.dart';
// import 'package:newproject/SupportPage.dart';
// import 'package:newproject/LoginPage.dart';
// import 'package:newproject/SignupPage.dart';
// import 'package:newproject/AdminLoginPage.dart';
// import 'package:newproject/TrainerInquiryPage.dart';
//
// class WelcomePage extends StatefulWidget {
//   @override
//   _WelcomePageState createState() => _WelcomePageState();
// }
//
// class _WelcomePageState extends State<WelcomePage>
//     with TickerProviderStateMixin {
//   late AnimationController _scaleController;
//   late AnimationController _fadeController;
//   late AnimationController _slideController;
//   late AnimationController _rotationController;
//   late AnimationController _pulseController;
//   late AnimationController _breatheController;
//   late AnimationController _glowController;
//   late AnimationController _waveController;
//
//   late Animation<double> _scaleAnimation;
//   late Animation<double> _fadeAnimation;
//   late Animation<Offset> _slideAnimation;
//   late Animation<double> _rotationAnimation;
//   late Animation<double> _pulseAnimation;
//   late Animation<double> _breatheAnimation;
//   late Animation<double> _glowAnimation;
//   late Animation<double> _waveAnimation;
//
//   bool _isMenuOpen = false;
//
//   // ── Color System ──────────────────────────────────────────────────────────
//   static const Color bgDeep        = Color(0xFF08060F);
//   static const Color bgMid         = Color(0xFF100D1E);
//   static const Color surfaceCard   = Color(0xFF1A1630);
//   static const Color surfaceBorder = Color(0xFF2E2850);
//   static const Color primaryPurple = Color(0xFF7C3AED);
//   static const Color brightPurple  = Color(0xFF9F6FF5);
//   static const Color accentViolet  = Color(0xFFB794F4);
//   static const Color accentWhite   = Color(0xFFF8F5FF);
//   static const Color mutedLavender = Color(0xFF8B7FC7);
//   static const Color dimPurple     = Color(0xFF4A3E7A);
//   // Rainbow logo colors — preserved exactly
//   static const Color logoGold      = Color(0xFFFFD700);
//   static const Color logoNeonPink  = Color(0xFFE84393);
//   static const Color logoElectric  = Color(0xFF0984E3);
//   static const Color logoDeepPurp  = Color(0xFF4834D4);
//   static const Color logoBlue      = Color(0xFF00D4FF);
//
//   @override
//   void initState() {
//     super.initState();
//
//     _scaleController    = AnimationController(vsync: this, duration: Duration(milliseconds: 1800));
//     _fadeController     = AnimationController(vsync: this, duration: Duration(milliseconds: 2000));
//     _slideController    = AnimationController(vsync: this, duration: Duration(milliseconds: 1200));
//     _rotationController = AnimationController(vsync: this, duration: Duration(seconds: 30));
//     _pulseController    = AnimationController(vsync: this, duration: Duration(milliseconds: 3000));
//     _breatheController  = AnimationController(vsync: this, duration: Duration(milliseconds: 4000));
//     _glowController     = AnimationController(vsync: this, duration: Duration(milliseconds: 2500));
//     _waveController     = AnimationController(vsync: this, duration: Duration(milliseconds: 8000));
//
//     _scaleAnimation = CurvedAnimation(parent: _scaleController, curve: Curves.elasticOut);
//     _fadeAnimation  = CurvedAnimation(parent: _fadeController,  curve: Curves.easeInOut);
//
//     _slideAnimation = Tween<Offset>(begin: Offset(0, 0.8), end: Offset.zero)
//         .animate(CurvedAnimation(parent: _slideController, curve: Curves.easeOutBack));
//
//     _rotationAnimation = Tween<double>(begin: 0, end: 2 * math.pi)
//         .animate(CurvedAnimation(parent: _rotationController, curve: Curves.linear));
//
//     _pulseAnimation = Tween<double>(begin: 0.95, end: 1.15)
//         .animate(CurvedAnimation(parent: _pulseController, curve: Curves.easeInOutSine));
//
//     _breatheAnimation = Tween<double>(begin: 1.0, end: 1.3)
//         .animate(CurvedAnimation(parent: _breatheController, curve: Curves.easeInOutCirc));
//
//     _glowAnimation = Tween<double>(begin: 0.3, end: 1.0)
//         .animate(CurvedAnimation(parent: _glowController, curve: Curves.easeInOutQuart));
//
//     _waveAnimation = Tween<double>(begin: 0, end: 4 * math.pi)
//         .animate(CurvedAnimation(parent: _waveController, curve: Curves.linear));
//
//     _startAnimations();
//   }
//
//   void _startAnimations() async {
//     await Future.delayed(Duration(milliseconds: 200));
//     _scaleController.forward();
//     await Future.delayed(Duration(milliseconds: 300));
//     _fadeController.forward();
//     await Future.delayed(Duration(milliseconds: 400));
//     _slideController.forward();
//     _rotationController.repeat();
//     _pulseController.repeat(reverse: true);
//     _breatheController.repeat(reverse: true);
//     _glowController.repeat(reverse: true);
//     _waveController.repeat();
//   }
//
//   @override
//   void dispose() {
//     _scaleController.dispose();
//     _fadeController.dispose();
//     _slideController.dispose();
//     _rotationController.dispose();
//     _pulseController.dispose();
//     _breatheController.dispose();
//     _glowController.dispose();
//     _waveController.dispose();
//     super.dispose();
//   }
//
//   // ── LOGO — rainbow logic 100% preserved ──────────────────────────────────
//
//   Widget buildEnhancedLogo() {
//     return AnimatedBuilder(
//       animation: Listenable.merge([
//         _rotationAnimation, _pulseAnimation, _breatheAnimation, _glowAnimation
//       ]),
//       builder: (context, child) {
//         return Transform.scale(
//           scale: _breatheAnimation.value,
//           child: Container(
//             width: 140,
//             height: 140,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               gradient: RadialGradient(
//                 colors: [
//                   primaryPurple.withOpacity(0.9),
//                   logoDeepPurp,
//                   logoElectric,
//                   logoBlue,
//                 ],
//                 stops: [0.2, 0.5, 0.8, 1.0],
//               ),
//               boxShadow: [
//                 BoxShadow(
//                   color: primaryPurple.withOpacity(_glowAnimation.value * 0.8),
//                   blurRadius: 40 * _glowAnimation.value,
//                   spreadRadius: 8 * _glowAnimation.value,
//                 ),
//                 BoxShadow(
//                   color: logoBlue.withOpacity(_glowAnimation.value * 0.6),
//                   blurRadius: 60 * _glowAnimation.value,
//                   spreadRadius: 4 * _glowAnimation.value,
//                 ),
//                 BoxShadow(
//                   color: Colors.black.withOpacity(0.4),
//                   blurRadius: 20,
//                   offset: Offset(0, 10),
//                 ),
//               ],
//             ),
//             child: Stack(
//               alignment: Alignment.center,
//               children: [
//                 // Outer rotating ring
//                 Transform.rotate(
//                   angle: _rotationAnimation.value,
//                   child: Container(
//                     width: 120,
//                     height: 120,
//                     decoration: BoxDecoration(
//                       shape: BoxShape.circle,
//                       border: Border.all(color: logoGold.withOpacity(0.6), width: 3),
//                     ),
//                     child: Stack(
//                       children: List.generate(8, (index) {
//                         return Transform.rotate(
//                           angle: (index * math.pi / 4),
//                           child: Align(
//                             alignment: Alignment.topCenter,
//                             child: Container(
//                               width: 4,
//                               height: 4,
//                               margin: EdgeInsets.only(top: 4),
//                               decoration: BoxDecoration(
//                                 shape: BoxShape.circle,
//                                 color: logoGold,
//                                 boxShadow: [
//                                   BoxShadow(color: logoGold.withOpacity(0.8), blurRadius: 6),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         );
//                       }),
//                     ),
//                   ),
//                 ),
//                 // Inner counter-rotating ring
//                 Transform.rotate(
//                   angle: -_rotationAnimation.value * 0.7,
//                   child: Container(
//                     width: 90,
//                     height: 90,
//                     decoration: BoxDecoration(
//                       shape: BoxShape.circle,
//                       border: Border.all(color: Colors.white.withOpacity(0.4), width: 2),
//                     ),
//                   ),
//                 ),
//                 // Center icon with ShaderMask gradient
//                 Transform.scale(
//                   scale: _pulseAnimation.value,
//                   child: ShaderMask(
//                     shaderCallback: (bounds) => LinearGradient(
//                       colors: [Colors.white, logoGold, logoNeonPink, Colors.white],
//                       stops: [0.0, 0.3, 0.7, 1.0],
//                     ).createShader(bounds),
//                     child: Icon(Icons.self_improvement_rounded, size: 60, color: Colors.white),
//                   ),
//                 ),
//                 // Elite badge
//                 Positioned(
//                   bottom: 15,
//                   child: Container(
//                     padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
//                     decoration: BoxDecoration(
//                       gradient: LinearGradient(colors: [logoGold, Color(0xFFFFA500)]),
//                       borderRadius: BorderRadius.circular(10),
//                       boxShadow: [BoxShadow(color: logoGold.withOpacity(0.5), blurRadius: 8)],
//                     ),
//                     child: Text(
//                       "ELITE",
//                       style: TextStyle(
//                         color: bgDeep,
//                         fontSize: 10,
//                         fontWeight: FontWeight.w900,
//                         letterSpacing: 1.5,
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
//
//   // ── MENU — top-left ───────────────────────────────────────────────────────
//
//   Widget buildEnhancedMenuWidget() {
//     return Positioned(
//       top: 50,
//       left: 20,
//       child: GestureDetector(
//         onTap: () => setState(() => _isMenuOpen = !_isMenuOpen),
//         child: AnimatedContainer(
//           duration: Duration(milliseconds: 600),
//           curve: Curves.easeInOutBack,
//           width: _isMenuOpen ? MediaQuery.of(context).size.width * 0.6 : 70,
//           height: _isMenuOpen ? 450 : 70,
//           constraints: BoxConstraints(
//             maxWidth: MediaQuery.of(context).size.width - 60,
//             maxHeight: MediaQuery.of(context).size.height * 0.7,
//           ),
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               colors: [
//                 surfaceCard.withOpacity(0.97),
//                 Color(0xFF1E1245).withOpacity(0.97),
//                 primaryPurple.withOpacity(0.85),
//               ],
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//             ),
//             borderRadius: BorderRadius.circular(30),
//             border: Border.all(color: brightPurple.withOpacity(0.5), width: 1.5),
//             boxShadow: [
//               BoxShadow(color: primaryPurple.withOpacity(0.35), blurRadius: 30, spreadRadius: 2),
//               BoxShadow(color: Colors.black.withOpacity(0.6), blurRadius: 20, offset: Offset(0, 10)),
//             ],
//           ),
//           child: _isMenuOpen ? _buildExpandedMenu() : _buildCollapsedMenu(),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildMenuItem({
//     required IconData icon,
//     required String title,
//     required List<Color> gradient,
//     required VoidCallback onTap,
//   }) {
//     return GestureDetector(
//       onTap: () {
//         print("$title tapped - starting navigation");
//         setState(() => _isMenuOpen = false);
//         Future.delayed(Duration(milliseconds: 100), () {
//           try {
//             onTap();
//           } catch (e) {
//             print("Navigation error: $e");
//             ScaffoldMessenger.of(context).showSnackBar(
//               SnackBar(content: Text('Error opening $title: $e'), backgroundColor: Colors.red),
//             );
//           }
//         });
//       },
//       child: AnimatedContainer(
//         duration: Duration(milliseconds: 200),
//         width: double.infinity,
//         margin: EdgeInsets.symmetric(vertical: 4),
//         padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
//         decoration: BoxDecoration(
//           gradient: LinearGradient(colors: gradient, begin: Alignment.topLeft, end: Alignment.bottomRight),
//           borderRadius: BorderRadius.circular(18),
//           boxShadow: [
//             BoxShadow(color: gradient[0].withOpacity(0.35), blurRadius: 10, offset: Offset(0, 5)),
//           ],
//         ),
//         child: Row(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Container(
//               padding: EdgeInsets.all(6),
//               decoration: BoxDecoration(
//                 color: Colors.white.withOpacity(0.15),
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               child: Icon(icon, size: 18, color: Colors.white),
//             ),
//             SizedBox(width: 12),
//             Flexible(
//               child: Text(
//                 title,
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontSize: 14,
//                   fontWeight: FontWeight.w700,
//                   letterSpacing: 0.5,
//                 ),
//                 overflow: TextOverflow.ellipsis,
//                 maxLines: 1,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildCollapsedMenu() {
//     return Center(
//       child: AnimatedBuilder(
//         animation: _pulseAnimation,
//         builder: (context, child) {
//           return Transform.scale(
//             scale: 0.8 + (_pulseAnimation.value * 0.2),
//             child: Container(
//               width: 40,
//               height: 40,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 gradient: LinearGradient(
//                   colors: [primaryPurple, logoNeonPink, logoGold],
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                 ),
//                 boxShadow: [BoxShadow(color: primaryPurple.withOpacity(0.6), blurRadius: 15)],
//               ),
//               child: Icon(Icons.apps_rounded, size: 24, color: Colors.white),
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   Widget _buildExpandedMenu() {
//     return Padding(
//       padding: const EdgeInsets.all(20),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.start,
//         crossAxisAlignment: CrossAxisAlignment.stretch,
//         children: [
//           _buildMenuHeader(),
//           const SizedBox(height: 15),
//           Expanded(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 _buildMenuItem(
//                   icon: Icons.settings_rounded,
//                   title: "Settings",
//                   gradient: [primaryPurple, logoDeepPurp],
//                   onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => SettingsPage())),
//                 ),
//                 _buildMenuItem(
//                   icon: Icons.info_rounded,
//                   title: "Info",
//                   gradient: [logoNeonPink, Color(0xFFE84393)],
//                   onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => InfoPage())),
//                 ),
//                 _buildMenuItem(
//                   icon: Icons.people_rounded,
//                   title: "About Us",
//                   gradient: [logoElectric, logoBlue],
//                   onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => AboutUsPage())),
//                 ),
//                 _buildMenuItem(
//                   icon: Icons.support_agent_rounded,
//                   title: "Support",
//                   gradient: [logoGold, const Color(0xFFFFA500)],
//                   onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => SupportPage())),
//                 ),
//                 _buildMenuItem(
//                   icon: Icons.fitness_center_rounded,
//                   title: "Want to be a Trainer?",
//                   gradient: [primaryPurple, logoDeepPurp],
//                   onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => TrainerInquiryPage())),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildMenuHeader() {
//     return Container(
//       padding: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: [primaryPurple, logoNeonPink, logoGold],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [BoxShadow(color: primaryPurple.withOpacity(0.4), blurRadius: 10)],
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(Icons.menu_rounded, size: 18, color: Colors.white),
//           SizedBox(width: 10),
//           Text(
//             "Menu",
//             style: TextStyle(
//               color: Colors.white,
//               fontSize: 16,
//               fontWeight: FontWeight.bold,
//               letterSpacing: 0.8,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   // ── BUTTONS ───────────────────────────────────────────────────────────────
//
//   Widget buildAnimatedButton({
//     required String text,
//     required List<Color> gradientColors,
//     required VoidCallback onTap,
//     required Color textColor,
//     bool isPrimary = false,
//     IconData? leadingIcon,
//   }) {
//     return GestureDetector(
//       onTap: onTap,
//       child: AnimatedBuilder(
//         animation: _glowAnimation,
//         builder: (context, child) {
//           return AnimatedContainer(
//             duration: Duration(milliseconds: 300),
//             curve: Curves.easeInOutCubic,
//             width: double.infinity,
//             padding: EdgeInsets.symmetric(vertical: isPrimary ? 20 : 18),
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 colors: gradientColors,
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//               ),
//               borderRadius: BorderRadius.circular(20),
//               border: isPrimary
//                   ? null
//                   : Border.all(color: surfaceBorder, width: 1.5),
//               boxShadow: isPrimary
//                   ? [
//                 BoxShadow(
//                   color: gradientColors[0].withOpacity(0.55 * _glowAnimation.value),
//                   blurRadius: 28 * _glowAnimation.value,
//                   spreadRadius: 2 * _glowAnimation.value,
//                   offset: Offset(0, 8),
//                 ),
//                 BoxShadow(
//                   color: gradientColors[1].withOpacity(0.3),
//                   blurRadius: 18,
//                   offset: Offset(0, 10),
//                 ),
//               ]
//                   : null,
//             ),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 if (leadingIcon != null) ...[
//                   Icon(leadingIcon, color: textColor, size: 20),
//                   SizedBox(width: 10),
//                 ],
//                 Text(
//                   text,
//                   style: TextStyle(
//                     fontSize: isPrimary ? 17 : 15,
//                     color: textColor,
//                     fontWeight: FontWeight.w900,
//                     letterSpacing: 2.5,
//                   ),
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   // ── PARTICLES ─────────────────────────────────────────────────────────────
//
//   Widget buildFloatingParticle(int index) {
//     return AnimatedBuilder(
//       animation: Listenable.merge([_waveAnimation, _rotationAnimation]),
//       builder: (context, child) {
//         final double wave1 = math.sin(_waveAnimation.value + index * 0.5) * 50;
//         final double wave2 = math.cos(_waveAnimation.value * 0.7 + index * 0.8) * 30;
//         final double rotation = _rotationAnimation.value + index;
//
//         return Positioned(
//           top: 80 + (index * 100).toDouble() + wave1,
//           left: 30 + (index * 80).toDouble() + wave2,
//           child: Transform.rotate(
//             angle: rotation,
//             child: Container(
//               width: 6 + (index % 3) * 2,
//               height: 6 + (index % 3) * 2,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 gradient: RadialGradient(
//                   colors: [
//                     [primaryPurple, brightPurple, accentViolet, logoBlue][index % 4],
//                     Colors.transparent,
//                   ],
//                 ),
//                 boxShadow: [
//                   BoxShadow(
//                     color: [primaryPurple, brightPurple, accentViolet, logoBlue][index % 4]
//                         .withOpacity(0.7),
//                     blurRadius: 8,
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }
//
//   // ── AI TRAINER BADGE ──────────────────────────────────────────────────────
//
//   Widget _buildAIBadge() {
//     return AnimatedBuilder(
//       animation: _glowAnimation,
//       builder: (context, child) {
//         return Container(
//           padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//           decoration: BoxDecoration(
//             color: surfaceCard,
//             borderRadius: BorderRadius.circular(16),
//             border: Border.all(
//               color: brightPurple.withOpacity(0.35 + _glowAnimation.value * 0.25),
//               width: 1,
//             ),
//             boxShadow: [
//               BoxShadow(
//                 color: primaryPurple.withOpacity(0.18 * _glowAnimation.value),
//                 blurRadius: 16,
//               ),
//             ],
//           ),
//           child: Row(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Container(
//                 width: 28,
//                 height: 28,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   gradient: LinearGradient(
//                     colors: [primaryPurple, logoBlue],
//                     begin: Alignment.topLeft,
//                     end: Alignment.bottomRight,
//                   ),
//                 ),
//                 child: Icon(Icons.auto_awesome_rounded, size: 14, color: Colors.white),
//               ),
//               SizedBox(width: 10),
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     "AI PERSONAL TRAINER",
//                     style: TextStyle(
//                       color: accentViolet,
//                       fontSize: 10,
//                       fontWeight: FontWeight.w800,
//                       letterSpacing: 1.8,
//                     ),
//                   ),
//                   Text(
//                     "Powered by EliteFit Intelligence",
//                     style: TextStyle(
//                       color: mutedLavender,
//                       fontSize: 9,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                 ],
//               ),
//               SizedBox(width: 10),
//               Container(
//                 width: 6,
//                 height: 6,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   color: Color(0xFF00E676),
//                   boxShadow: [
//                     BoxShadow(color: Color(0xFF00E676).withOpacity(0.8), blurRadius: 6),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
//
//   // ── FEATURE PILLS ─────────────────────────────────────────────────────────
//
//   Widget _buildFeaturePill(IconData icon, String label) {
//     return Container(
//       padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
//       decoration: BoxDecoration(
//         color: surfaceCard,
//         borderRadius: BorderRadius.circular(30),
//         border: Border.all(color: surfaceBorder, width: 1),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(icon, size: 13, color: accentViolet),
//           SizedBox(width: 6),
//           Text(
//             label,
//             style: TextStyle(
//               color: mutedLavender,
//               fontSize: 11,
//               fontWeight: FontWeight.w600,
//               letterSpacing: 0.4,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   // ── BUILD ─────────────────────────────────────────────────────────────────
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: bgDeep,
//       body: Stack(
//         children: [
//           // Background
//           Container(
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [bgDeep, bgMid, Color(0xFF130F28), bgDeep],
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//                 stops: [0.0, 0.3, 0.7, 1.0],
//               ),
//             ),
//           ),
//
//           // Purple ambient glow top-center
//           Positioned(
//             top: -120,
//             left: MediaQuery.of(context).size.width * 0.5 - 180,
//             child: AnimatedBuilder(
//               animation: _glowAnimation,
//               builder: (context, child) {
//                 return Container(
//                   width: 360,
//                   height: 360,
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     gradient: RadialGradient(
//                       colors: [
//                         primaryPurple.withOpacity(0.18 * _glowAnimation.value),
//                         Colors.transparent,
//                       ],
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//
//           // Bottom-right teal glow
//           Positioned(
//             bottom: -80,
//             right: -60,
//             child: Container(
//               width: 260,
//               height: 260,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 gradient: RadialGradient(
//                   colors: [logoBlue.withOpacity(0.07), Colors.transparent],
//                 ),
//               ),
//             ),
//           ),
//
//           // Floating particles
//           ...List.generate(8, (index) => buildFloatingParticle(index)),
//
//           // Main content
//           Center(
//             child: SlideTransition(
//               position: _slideAnimation,
//               child: FadeTransition(
//                 opacity: _fadeAnimation,
//                 child: ScaleTransition(
//                   scale: _scaleAnimation,
//                   child: Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 28),
//                     child: SingleChildScrollView(
//                       physics: BouncingScrollPhysics(),
//                       child: ConstrainedBox(
//                         constraints: BoxConstraints(
//                           minHeight: MediaQuery.of(context).size.height - 100,
//                         ),
//                         child: IntrinsicHeight(
//                           child: Column(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             crossAxisAlignment: CrossAxisAlignment.center,
//                             children: [
//                               SizedBox(height: MediaQuery.of(context).padding.top + 24),
//
//                               // AI badge
//                               _buildAIBadge(),
//                               SizedBox(height: 30),
//
//                               // Logo — rainbow, fully preserved
//                               buildEnhancedLogo(),
//                               SizedBox(height: 28),
//
//                               // Brand label
//                               Text(
//                                 "ELITEFIT",
//                                 style: TextStyle(
//                                   fontSize: 12,
//                                   color: accentViolet,
//                                   fontWeight: FontWeight.w900,
//                                   letterSpacing: 6.0,
//                                 ),
//                                 textAlign: TextAlign.center,
//                               ),
//                               SizedBox(height: 12),
//
//                               // Headline
//                               ShaderMask(
//                                 shaderCallback: (bounds) => LinearGradient(
//                                   colors: [accentWhite, accentViolet, brightPurple, accentWhite],
//                                 ).createShader(bounds),
//                                 child: Text(
//                                   "Welcome to EliteFit",
//                                   style: TextStyle(
//                                     fontSize: 32,
//                                     fontWeight: FontWeight.w900,
//                                     color: Colors.white,
//                                     letterSpacing: 1.5,
//                                     height: 1.2,
//                                   ),
//                                   textAlign: TextAlign.center,
//                                 ),
//                               ),
//                               SizedBox(height: 12),
//
//                               Text(
//                                 "Transform Your Body, Elevate Your Mind",
//                                 style: TextStyle(
//                                   fontSize: 16,
//                                   color: mutedLavender,
//                                   fontWeight: FontWeight.w500,
//                                   letterSpacing: 0.4,
//                                   height: 1.5,
//                                 ),
//                                 textAlign: TextAlign.center,
//                               ),
//                               SizedBox(height: 6),
//                               Text(
//                                 "Train Smarter  ·  Get Stronger  ·  Live Better",
//                                 style: TextStyle(
//                                   fontSize: 12,
//                                   color: dimPurple,
//                                   fontWeight: FontWeight.w600,
//                                   letterSpacing: 1.5,
//                                 ),
//                                 textAlign: TextAlign.center,
//                               ),
//                               SizedBox(height: 30),
//
//                               // Feature pills
//                               Wrap(
//                                 spacing: 8,
//                                 runSpacing: 8,
//                                 alignment: WrapAlignment.center,
//                                 children: [
//                                   _buildFeaturePill(Icons.psychology_rounded, "AI Coaching"),
//                                   _buildFeaturePill(Icons.bolt_rounded, "Smart Workouts"),
//                                   _buildFeaturePill(Icons.track_changes_rounded, "Live Progress"),
//                                 ],
//                               ),
//                               SizedBox(height: 36),
//
//                               // LOGIN — primary CTA
//                               buildAnimatedButton(
//                                 text: "LOGIN",
//                                 gradientColors: [primaryPurple, Color(0xFF5B21B6), logoDeepPurp],
//                                 textColor: Colors.white,
//                                 isPrimary: true,
//                                 leadingIcon: Icons.login_rounded,
//                                 onTap: () {
//                                   Navigator.push(context, MaterialPageRoute(builder: (_) => LoginPage()));
//                                   print("Login tapped");
//                                 },
//                               ),
//                               SizedBox(height: 14),
//
//                               // SIGN UP
//                               buildAnimatedButton(
//                                 text: "SIGN UP",
//                                 gradientColors: [surfaceCard, surfaceCard],
//                                 textColor: accentWhite,
//                                 isPrimary: false,
//                                 leadingIcon: Icons.person_add_rounded,
//                                 onTap: () {
//                                   Navigator.push(context, MaterialPageRoute(builder: (_) => SignupPage()));
//                                   print("Sign up tapped");
//                                 },
//                               ),
//                               SizedBox(height: 14),
//
//                               // ADMIN — disguised as "Partner Portal"
//                               // Looks like a generic business link to regular users.
//                               // Only admins who know will recognise this.
//                               GestureDetector(
//                                 onTap: () {
//                                   Navigator.push(
//                                     context,
//                                     MaterialPageRoute(builder: (_) => AdminLoginPage()),
//                                   );
//                                   print("Admin entered");
//                                 },
//                                 child: Padding(
//                                   padding: const EdgeInsets.symmetric(vertical: 8),
//                                   child: Row(
//                                     mainAxisAlignment: MainAxisAlignment.center,
//                                     children: [
//                                       Icon(
//                                         Icons.business_center_outlined,
//                                         size: 13,
//                                         color: dimPurple,
//                                       ),
//                                       SizedBox(width: 6),
//                                       Text(
//                                         "Partner Portal",
//                                         style: TextStyle(
//                                           color: dimPurple,
//                                           fontSize: 12,
//                                           fontWeight: FontWeight.w500,
//                                           letterSpacing: 0.5,
//                                           decoration: TextDecoration.underline,
//                                           decorationColor: dimPurple,
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//
//                               SizedBox(height: MediaQuery.of(context).padding.bottom + 24),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//
//           // Menu — top-left
//           buildEnhancedMenuWidget(),
//         ],
//       ),
//     );
//   }
// }


//
// import 'package:flutter/material.dart';
// import 'dart:math' as math;
// import 'package:newproject/SettingsPage.dart';
// import 'package:newproject/InfoPage.dart';
// import 'package:newproject/AboutUsPage.dart';
// import 'package:newproject/SupportPage.dart';
// import 'package:newproject/LoginPage.dart';
// import 'package:newproject/SignupPage.dart';
// import 'package:newproject/AdminLoginPage.dart';
// import 'package:newproject/TrainerInquiryPage.dart';
//
// class WelcomePage extends StatefulWidget {
//   @override
//   _WelcomePageState createState() => _WelcomePageState();
// }
//
// class _WelcomePageState extends State<WelcomePage>
//     with TickerProviderStateMixin {
//   late AnimationController _scaleController;
//   late AnimationController _fadeController;
//   late AnimationController _slideController;
//   late AnimationController _rotationController;
//   late AnimationController _pulseController;
//   late AnimationController _breatheController;
//   late AnimationController _glowController;
//   late AnimationController _waveController;
//
//   late Animation<double> _scaleAnimation;
//   late Animation<double> _fadeAnimation;
//   late Animation<Offset> _slideAnimation;
//   late Animation<double> _rotationAnimation;
//   late Animation<double> _pulseAnimation;
//   late Animation<double> _breatheAnimation;
//   late Animation<double> _glowAnimation;
//   late Animation<double> _waveAnimation;
//
//   bool _isMenuOpen = false;
//
//   // ── Color System ──────────────────────────────────────────────────────────
//   static const Color bgDeep        = Color(0xFF05040C);
//   static const Color bgMid         = Color(0xFF0C0A1A);
//   static const Color surfaceCard   = Color(0xFF13102A);
//   static const Color surfaceBorder = Color(0xFF2A2448);
//   static const Color primaryPurple = Color(0xFF7C3AED);
//   static const Color brightPurple  = Color(0xFF9F6FF5);
//   static const Color accentViolet  = Color(0xFFB794F4);
//   static const Color accentWhite   = Color(0xFFF8F5FF);
//   static const Color mutedLavender = Color(0xFF8B7FC7);
//   static const Color dimPurple     = Color(0xFF4A3E7A);
//   // Rainbow logo colors — preserved exactly
//   static const Color logoGold      = Color(0xFFFFD700);
//   static const Color logoNeonPink  = Color(0xFFE84393);
//   static const Color logoElectric  = Color(0xFF0984E3);
//   static const Color logoDeepPurp  = Color(0xFF4834D4);
//   static const Color logoBlue      = Color(0xFF00D4FF);
//
//   @override
//   void initState() {
//     super.initState();
//
//     _scaleController    = AnimationController(vsync: this, duration: Duration(milliseconds: 1800));
//     _fadeController     = AnimationController(vsync: this, duration: Duration(milliseconds: 2000));
//     _slideController    = AnimationController(vsync: this, duration: Duration(milliseconds: 1200));
//     _rotationController = AnimationController(vsync: this, duration: Duration(seconds: 30));
//     _pulseController    = AnimationController(vsync: this, duration: Duration(milliseconds: 3000));
//     _breatheController  = AnimationController(vsync: this, duration: Duration(milliseconds: 4000));
//     _glowController     = AnimationController(vsync: this, duration: Duration(milliseconds: 2500));
//     _waveController     = AnimationController(vsync: this, duration: Duration(milliseconds: 8000));
//
//     _scaleAnimation = CurvedAnimation(parent: _scaleController, curve: Curves.elasticOut);
//     _fadeAnimation  = CurvedAnimation(parent: _fadeController,  curve: Curves.easeInOut);
//
//     _slideAnimation = Tween<Offset>(begin: Offset(0, 0.8), end: Offset.zero)
//         .animate(CurvedAnimation(parent: _slideController, curve: Curves.easeOutBack));
//
//     _rotationAnimation = Tween<double>(begin: 0, end: 2 * math.pi)
//         .animate(CurvedAnimation(parent: _rotationController, curve: Curves.linear));
//
//     _pulseAnimation = Tween<double>(begin: 0.95, end: 1.15)
//         .animate(CurvedAnimation(parent: _pulseController, curve: Curves.easeInOutSine));
//
//     _breatheAnimation = Tween<double>(begin: 1.0, end: 1.3)
//         .animate(CurvedAnimation(parent: _breatheController, curve: Curves.easeInOutCirc));
//
//     _glowAnimation = Tween<double>(begin: 0.3, end: 1.0)
//         .animate(CurvedAnimation(parent: _glowController, curve: Curves.easeInOutQuart));
//
//     _waveAnimation = Tween<double>(begin: 0, end: 4 * math.pi)
//         .animate(CurvedAnimation(parent: _waveController, curve: Curves.linear));
//
//     _startAnimations();
//   }
//
//   void _startAnimations() async {
//     await Future.delayed(Duration(milliseconds: 200));
//     _scaleController.forward();
//     await Future.delayed(Duration(milliseconds: 300));
//     _fadeController.forward();
//     await Future.delayed(Duration(milliseconds: 400));
//     _slideController.forward();
//     _rotationController.repeat();
//     _pulseController.repeat(reverse: true);
//     _breatheController.repeat(reverse: true);
//     _glowController.repeat(reverse: true);
//     _waveController.repeat();
//   }
//
//   @override
//   void dispose() {
//     _scaleController.dispose();
//     _fadeController.dispose();
//     _slideController.dispose();
//     _rotationController.dispose();
//     _pulseController.dispose();
//     _breatheController.dispose();
//     _glowController.dispose();
//     _waveController.dispose();
//     super.dispose();
//   }
//
//   // ── LOGO — rainbow logic 100% preserved ──────────────────────────────────
//
//   Widget buildEnhancedLogo() {
//     return AnimatedBuilder(
//       animation: Listenable.merge([
//         _rotationAnimation, _pulseAnimation, _breatheAnimation, _glowAnimation
//       ]),
//       builder: (context, child) {
//         return Transform.scale(
//           scale: _breatheAnimation.value,
//           child: Stack(
//             alignment: Alignment.center,
//             children: [
//               // Outer halo ring glow
//               Container(
//                 width: 168,
//                 height: 168,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   gradient: RadialGradient(
//                     colors: [
//                       primaryPurple.withOpacity(0.22 * _glowAnimation.value),
//                       logoBlue.withOpacity(0.10 * _glowAnimation.value),
//                       Colors.transparent,
//                     ],
//                     stops: [0.0, 0.55, 1.0],
//                   ),
//                 ),
//               ),
//               Container(
//                 width: 148,
//                 height: 148,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   gradient: RadialGradient(
//                     colors: [
//                       primaryPurple.withOpacity(0.9),
//                       logoDeepPurp,
//                       logoElectric,
//                       logoBlue,
//                     ],
//                     stops: [0.2, 0.5, 0.8, 1.0],
//                   ),
//                   boxShadow: [
//                     BoxShadow(
//                       color: primaryPurple.withOpacity(
//                           _glowAnimation.value * 0.9),
//                       blurRadius: 50 * _glowAnimation.value,
//                       spreadRadius: 10 * _glowAnimation.value,
//                     ),
//                     BoxShadow(
//                       color: logoBlue.withOpacity(_glowAnimation.value * 0.7),
//                       blurRadius: 70 * _glowAnimation.value,
//                       spreadRadius: 5 * _glowAnimation.value,
//                     ),
//                     BoxShadow(
//                       color: logoNeonPink.withOpacity(
//                           0.18 * _glowAnimation.value),
//                       blurRadius: 40,
//                       spreadRadius: 2,
//                     ),
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.5),
//                       blurRadius: 24,
//                       offset: Offset(0, 12),
//                     ),
//                   ],
//                 ),
//                 child: Stack(
//                   alignment: Alignment.center,
//                   children: [
//                     // Outer rotating ring
//                     Transform.rotate(
//                       angle: _rotationAnimation.value,
//                       child: Container(
//                         width: 126,
//                         height: 126,
//                         decoration: BoxDecoration(
//                           shape: BoxShape.circle,
//                           border: Border.all(
//                               color: logoGold.withOpacity(0.7), width: 2.5),
//                         ),
//                         child: Stack(
//                           children: List.generate(8, (index) {
//                             return Transform.rotate(
//                               angle: (index * math.pi / 4),
//                               child: Align(
//                                 alignment: Alignment.topCenter,
//                                 child: Container(
//                                   width: 5,
//                                   height: 5,
//                                   margin: EdgeInsets.only(top: 4),
//                                   decoration: BoxDecoration(
//                                     shape: BoxShape.circle,
//                                     color: logoGold,
//                                     boxShadow: [
//                                       BoxShadow(
//                                           color: logoGold.withOpacity(0.9),
//                                           blurRadius: 8),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                             );
//                           }),
//                         ),
//                       ),
//                     ),
//                     // Inner counter-rotating ring
//                     Transform.rotate(
//                       angle: -_rotationAnimation.value * 0.7,
//                       child: Container(
//                         width: 96,
//                         height: 96,
//                         decoration: BoxDecoration(
//                           shape: BoxShape.circle,
//                           border: Border.all(
//                               color: Colors.white.withOpacity(0.5), width: 1.5),
//                         ),
//                       ),
//                     ),
//                     // Extra inner ring for depth
//                     Transform.rotate(
//                       angle: _rotationAnimation.value * 0.4,
//                       child: Container(
//                         width: 76,
//                         height: 76,
//                         decoration: BoxDecoration(
//                           shape: BoxShape.circle,
//                           border: Border.all(
//                             color: logoNeonPink.withOpacity(0.3),
//                             width: 1,
//                           ),
//                         ),
//                       ),
//                     ),
//                     // Center icon with ShaderMask gradient
//                     Transform.scale(
//                       scale: _pulseAnimation.value,
//                       child: ShaderMask(
//                         shaderCallback: (bounds) =>
//                             LinearGradient(
//                               colors: [
//                                 Colors.white,
//                                 logoGold,
//                                 logoNeonPink,
//                                 Colors.white
//                               ],
//                               stops: [0.0, 0.3, 0.7, 1.0],
//                             ).createShader(bounds),
//                         child: Icon(Icons.self_improvement_rounded, size: 62,
//                             color: Colors.white),
//                       ),
//                     ),
//                     // Elite badge
//                     Positioned(
//                       bottom: 16,
//                       child: Container(
//                         padding: EdgeInsets.symmetric(
//                             horizontal: 10, vertical: 3),
//                         decoration: BoxDecoration(
//                           gradient: LinearGradient(
//                               colors: [logoGold, Color(0xFFFFA500)]),
//                           borderRadius: BorderRadius.circular(10),
//                           boxShadow: [
//                             BoxShadow(color: logoGold.withOpacity(0.6),
//                                 blurRadius: 10),
//                           ],
//                         ),
//                         child: Text(
//                           "ELITE",
//                           style: TextStyle(
//                             color: bgDeep,
//                             fontSize: 9,
//                             fontWeight: FontWeight.w900,
//                             letterSpacing: 2.0,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
//
//   // ── MENU — top-left ───────────────────────────────────────────────────────
//
//   Widget buildEnhancedMenuWidget() {
//     return Positioned(
//       top: 50,
//       left: 20,
//       child: GestureDetector(
//         onTap: () => setState(() => _isMenuOpen = !_isMenuOpen),
//         child: AnimatedContainer(
//           duration: Duration(milliseconds: 600),
//           curve: Curves.easeInOutBack,
//           width: _isMenuOpen ? MediaQuery
//               .of(context)
//               .size
//               .width * 0.6 : 70,
//           height: _isMenuOpen ? 450 : 70,
//           constraints: BoxConstraints(
//             maxWidth: MediaQuery
//                 .of(context)
//                 .size
//                 .width - 60,
//             maxHeight: MediaQuery
//                 .of(context)
//                 .size
//                 .height * 0.7,
//           ),
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               colors: [
//                 surfaceCard.withOpacity(0.97),
//                 Color(0xFF1A1040).withOpacity(0.97),
//                 primaryPurple.withOpacity(0.80),
//               ],
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//             ),
//             borderRadius: BorderRadius.circular(30),
//             border: Border.all(
//                 color: brightPurple.withOpacity(0.45), width: 1.5),
//             boxShadow: [
//               BoxShadow(color: primaryPurple.withOpacity(0.40),
//                   blurRadius: 36,
//                   spreadRadius: 2),
//               BoxShadow(color: logoBlue.withOpacity(0.10),
//                   blurRadius: 24,
//                   spreadRadius: 0),
//               BoxShadow(color: Colors.black.withOpacity(0.65),
//                   blurRadius: 24,
//                   offset: Offset(0, 12)),
//             ],
//           ),
//           child: _isMenuOpen ? _buildExpandedMenu() : _buildCollapsedMenu(),
//         ),
//       ),
//     );
//   }
//   Widget buildTrainerTopButton() {
//     return Positioned(
//       top: MediaQuery.of(context).padding.top + 10,
//       right: 20,
//       child: GestureDetector(
//         onTap: () {
//           Navigator.push(
//             context,
//             MaterialPageRoute(builder: (_) => TrainerInquiryPage()),
//           );
//         },
//         child: AnimatedBuilder(
//           animation: _glowAnimation,
//           builder: (context, child) {
//             return Container(
//               padding: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   colors: [
//                     primaryPurple,
//                     logoDeepPurp,
//                     logoBlue,
//                   ],
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                 ),
//                 borderRadius: BorderRadius.circular(22),
//                 border: Border.all(
//                   color: brightPurple.withOpacity(0.4),
//                   width: 1,
//                 ),
//                 boxShadow: [
//                   BoxShadow(
//                     color: primaryPurple.withOpacity(0.6 * _glowAnimation.value),
//                     blurRadius: 20 * _glowAnimation.value,
//                     spreadRadius: 2,
//                   ),
//                   BoxShadow(
//                     color: logoBlue.withOpacity(0.4 * _glowAnimation.value),
//                     blurRadius: 25 * _glowAnimation.value,
//                   ),
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.4),
//                     blurRadius: 10,
//                     offset: Offset(0, 6),
//                   ),
//                 ],
//               ),
//               child: Row(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Icon(
//                     Icons.fitness_center_rounded,
//                     size: 16,
//                     color: Colors.white,
//                   ),
//                   SizedBox(width: 8),
//                   Text(
//                     "Be Trainer",
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 13,
//                       fontWeight: FontWeight.w800,
//                       letterSpacing: 0.5,
//                     ),
//                   ),
//                 ],
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
//
//   Widget _buildCollapsedMenu() {
//     return Center(
//       child: AnimatedBuilder(
//         animation: _pulseAnimation,
//         builder: (context, child) {
//           return Transform.scale(
//             scale: 0.8 + (_pulseAnimation.value * 0.2),
//             child: Container(
//               width: 44,
//               height: 44,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 gradient: LinearGradient(
//                   colors: [primaryPurple, logoNeonPink, logoGold],
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                 ),
//                 boxShadow: [
//                   BoxShadow(
//                       color: primaryPurple.withOpacity(0.7), blurRadius: 18),
//                   BoxShadow(
//                       color: logoNeonPink.withOpacity(0.3), blurRadius: 10),
//                 ],
//               ),
//               child: Icon(Icons.apps_rounded, size: 24, color: Colors.white),
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   Widget _buildExpandedMenu() {
//     return Padding(
//       padding: const EdgeInsets.all(20),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.start,
//         crossAxisAlignment: CrossAxisAlignment.stretch,
//         children: [
//           _buildMenuHeader(),
//           const SizedBox(height: 15),
//           Expanded(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 _buildMenuItem(
//                   icon: Icons.info_rounded,
//                   title: "Info",
//                   gradient: [logoNeonPink, Color(0xFFE84393)],
//                   onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => InfoPage())),
//                 ),
//                 _buildMenuItem(
//                   icon: Icons.people_rounded,
//                   title: "About Us",
//                   gradient: [logoElectric, logoBlue],
//                   onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => AboutUsPage())),
//                 ),
//                 _buildMenuItem(
//                   icon: Icons.support_agent_rounded,
//                   title: "Support",
//                   gradient: [logoGold, const Color(0xFFFFA500)],
//                   onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => SupportPage())),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//   Widget _buildMenuHeader() {
//     return Container(
//       padding: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: [primaryPurple, logoNeonPink, logoGold],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [
//           BoxShadow(color: primaryPurple.withOpacity(0.5), blurRadius: 14),
//           BoxShadow(color: logoNeonPink.withOpacity(0.2), blurRadius: 8),
//         ],
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(Icons.menu_rounded, size: 18, color: Colors.white),
//           SizedBox(width: 10),
//           Text(
//             "Menu",
//             style: TextStyle(
//               color: Colors.white,
//               fontSize: 16,
//               fontWeight: FontWeight.bold,
//               letterSpacing: 0.8,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//   Widget _buildMenuItem({
//     required IconData icon,
//     required String title,
//     required List<Color> gradient,
//     required VoidCallback onTap,
//   }) {
//     return GestureDetector(
//       onTap: () {
//         setState(() => _isMenuOpen = false);
//
//         Future.delayed(Duration(milliseconds: 100), () {
//           onTap();
//         });
//       },
//       child: AnimatedContainer(
//         duration: Duration(milliseconds: 200),
//         width: double.infinity,
//         margin: EdgeInsets.symmetric(vertical: 6),
//         padding: EdgeInsets.symmetric(vertical: 14, horizontal: 16),
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             colors: gradient,
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//           borderRadius: BorderRadius.circular(18),
//           boxShadow: [
//             BoxShadow(
//               color: gradient[0].withOpacity(0.4),
//               blurRadius: 12,
//               offset: Offset(0, 5),
//             ),
//           ],
//         ),
//         child: Row(
//           children: [
//             Container(
//               padding: EdgeInsets.all(6),
//               decoration: BoxDecoration(
//                 color: Colors.white.withOpacity(0.18),
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               child: Icon(icon, size: 18, color: Colors.white),
//             ),
//             SizedBox(width: 12),
//             Expanded(
//               child: Text(
//                 title,
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontSize: 14,
//                   fontWeight: FontWeight.w700,
//                 ),
//               ),
//             ),
//             Icon(Icons.chevron_right_rounded,
//                 size: 16, color: Colors.white54),
//           ],
//         ),
//       ),
//     );
//   }
//
//   // ── BUTTONS ───────────────────────────────────────────────────────────────
//   Widget buildAnimatedButton({
//     required String text,
//     required List<Color> gradientColors,
//     required VoidCallback onTap,
//     required Color textColor,
//     bool isPrimary = false,
//     IconData? leadingIcon,
//   }) {
//     return GestureDetector(
//       onTap: onTap,
//       child: AnimatedBuilder(
//         animation: _glowAnimation,
//         builder: (context, child) {
//           return AnimatedContainer(
//             duration: Duration(milliseconds: 300),
//             curve: Curves.easeInOutCubic,
//             width: double.infinity,
//             padding: EdgeInsets.symmetric(vertical: isPrimary ? 20 : 18),
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 colors: gradientColors,
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//               ),
//               borderRadius: BorderRadius.circular(20),
//               border: isPrimary
//                   ? Border.all(color: brightPurple.withOpacity(0.35), width: 1)
//                   : Border.all(color: surfaceBorder, width: 1.5),
//               boxShadow: isPrimary
//                   ? [
//                 BoxShadow(
//                   color: gradientColors[0].withOpacity(0.60 * _glowAnimation.value),
//                   blurRadius: 32 * _glowAnimation.value,
//                   spreadRadius: 2 * _glowAnimation.value,
//                   offset: Offset(0, 8),
//                 ),
//                 BoxShadow(
//                   color: gradientColors[1].withOpacity(0.35),
//                   blurRadius: 20,
//                   offset: Offset(0, 10),
//                 ),
//                 BoxShadow(
//                   color: logoBlue.withOpacity(0.10 * _glowAnimation.value),
//                   blurRadius: 40,
//                   spreadRadius: 0,
//                 ),
//               ]
//                   : [
//                 BoxShadow(
//                   color: Colors.black.withOpacity(0.3),
//                   blurRadius: 10,
//                   offset: Offset(0, 4),
//                 ),
//               ],
//             ),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 if (leadingIcon != null) ...[
//                   Icon(leadingIcon, color: textColor, size: 20),
//                   SizedBox(width: 10),
//                 ],
//                 Text(
//                   text,
//                   style: TextStyle(
//                     fontSize: isPrimary ? 17 : 15,
//                     color: textColor,
//                     fontWeight: FontWeight.w900,
//                     letterSpacing: 2.5,
//                   ),
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   // ── PARTICLES ─────────────────────────────────────────────────────────────
//   Widget buildFloatingParticle(int index) {
//     return AnimatedBuilder(
//       animation: Listenable.merge([_waveAnimation, _rotationAnimation]),
//       builder: (context, child) {
//         final double wave1 = math.sin(_waveAnimation.value + index * 0.5) * 50;
//         final double wave2 = math.cos(_waveAnimation.value * 0.7 + index * 0.8) * 30;
//         final double rotation = _rotationAnimation.value + index;
//         return Positioned(
//           top: 80 + (index * 100).toDouble() + wave1,
//           left: 30 + (index * 80).toDouble() + wave2,
//           child: Transform.rotate(
//             angle: rotation,
//             child: Container(
//               width: 7 + (index % 3) * 2,
//               height: 7 + (index % 3) * 2,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 gradient: RadialGradient(
//                   colors: [
//                     [primaryPurple, brightPurple, accentViolet, logoBlue][index % 4],
//                     Colors.transparent,
//                   ],
//                 ),
//                 boxShadow: [
//                   BoxShadow(
//                     color: [primaryPurple, brightPurple, accentViolet, logoBlue][index % 4]
//                         .withOpacity(0.85),
//                     blurRadius: 12,
//                     spreadRadius: 2,
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }
//
//   // ── AI TRAINER BADGE ──────────────────────────────────────────────────────
//
//   Widget _buildAIBadge() {
//     return AnimatedBuilder(
//       animation: _glowAnimation,
//       builder: (context, child) {
//         return Container(
//           padding: EdgeInsets.symmetric(horizontal: 18, vertical: 11),
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               colors: [
//                 surfaceCard,
//                 Color(0xFF1A1240),
//               ],
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//             ),
//             borderRadius: BorderRadius.circular(18),
//             border: Border.all(
//               color: brightPurple.withOpacity(0.40 + _glowAnimation.value * 0.28),
//               width: 1.2,
//             ),
//             boxShadow: [
//               BoxShadow(
//                 color: primaryPurple.withOpacity(0.22 * _glowAnimation.value),
//                 blurRadius: 20,
//               ),
//               BoxShadow(
//                 color: logoBlue.withOpacity(0.08 * _glowAnimation.value),
//                 blurRadius: 14,
//               ),
//             ],
//           ),
//           child: Row(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Container(
//                 width: 30,
//                 height: 30,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   gradient: LinearGradient(
//                     colors: [primaryPurple, logoBlue],
//                     begin: Alignment.topLeft,
//                     end: Alignment.bottomRight,
//                   ),
//                   boxShadow: [
//                     BoxShadow(color: primaryPurple.withOpacity(0.5), blurRadius: 10),
//                   ],
//                 ),
//                 child: Icon(Icons.auto_awesome_rounded, size: 15, color: Colors.white),
//               ),
//               SizedBox(width: 12),
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     "AI PERSONAL TRAINER",
//                     style: TextStyle(
//                       color: accentViolet,
//                       fontSize: 10,
//                       fontWeight: FontWeight.w800,
//                       letterSpacing: 1.8,
//                     ),
//                   ),
//                   Text(
//                     "Powered by EliteFit Intelligence",
//                     style: TextStyle(
//                       color: mutedLavender,
//                       fontSize: 9,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                 ],
//               ),
//               SizedBox(width: 12),
//               Container(
//                 width: 7,
//                 height: 7,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   color: Color(0xFF00E676),
//                   boxShadow: [
//                     BoxShadow(color: Color(0xFF00E676).withOpacity(0.9), blurRadius: 8),
//                     BoxShadow(color: Color(0xFF00E676).withOpacity(0.4), blurRadius: 16),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
//   // ── FEATURE PILLS ─────────────────────────────────────────────────────────
//   Widget _buildFeaturePill(IconData icon, String label) {
//     return Container(
//       padding: EdgeInsets.symmetric(horizontal: 15, vertical: 9),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: [surfaceCard, Color(0xFF1A1240)],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         borderRadius: BorderRadius.circular(30),
//         border: Border.all(color: surfaceBorder, width: 1),
//         boxShadow: [
//           BoxShadow(color: primaryPurple.withOpacity(0.10), blurRadius: 10),
//         ],
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Container(
//             width: 20,
//             height: 20,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               color: primaryPurple.withOpacity(0.18),
//             ),
//             child: Icon(icon, size: 12, color: accentViolet),
//           ),
//           SizedBox(width: 7),
//           Text(
//             label,
//             style: TextStyle(
//               color: mutedLavender,
//               fontSize: 11,
//               fontWeight: FontWeight.w600,
//               letterSpacing: 0.4,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   // ── BUILD ─────────────────────────────────────────────────────────────────
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: bgDeep,
//       body: Stack(
//         children: [
//           // Background
//           Container(
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [bgDeep, bgMid, Color(0xFF0F0B24), bgDeep],
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//                 stops: [0.0, 0.3, 0.7, 1.0],
//               ),
//             ),
//           ),
//
//           // Subtle grid overlay for depth
//           Opacity(
//             opacity: 0.04,
//             child: CustomPaint(
//               painter: _GridPainter(),
//               size: Size.infinite,
//             ),
//           ),
//
//           // Purple ambient glow top-center — enhanced
//           Positioned(
//             top: -140,
//             left: MediaQuery.of(context).size.width * 0.5 - 200,
//             child: AnimatedBuilder(
//               animation: _glowAnimation,
//               builder: (context, child) {
//                 return Container(
//                   width: 400,
//                   height: 400,
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     gradient: RadialGradient(
//                       colors: [
//                         primaryPurple.withOpacity(0.22 * _glowAnimation.value),
//                         logoBlue.withOpacity(0.08 * _glowAnimation.value),
//                         Colors.transparent,
//                       ],
//                       stops: [0.0, 0.5, 1.0],
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//           // Mid-page accent glow
//           Positioned(
//             top: MediaQuery.of(context).size.height * 0.40,
//             right: -80,
//             child: AnimatedBuilder(
//               animation: _glowAnimation,
//               builder: (context, child) {
//                 return Container(
//                   width: 220,
//                   height: 220,
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     gradient: RadialGradient(
//                       colors: [
//                         logoNeonPink.withOpacity(0.07 * _glowAnimation.value),
//                         Colors.transparent,
//                       ],
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//           // Bottom-right teal glow — enhanced
//           Positioned(
//             bottom: -80,
//             right: -60,
//             child: Container(
//               width: 300,
//               height: 300,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 gradient: RadialGradient(
//                   colors: [logoBlue.withOpacity(0.09), Colors.transparent],
//                 ),
//               ),
//             ),
//           ),
//           // Bottom-left accent
//           Positioned(
//             bottom: -60,
//             left: -60,
//             child: Container(
//               width: 200,
//               height: 200,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 gradient: RadialGradient(
//                   colors: [logoDeepPurp.withOpacity(0.08), Colors.transparent],
//                 ),
//               ),
//             ),
//           ),
//           // Floating particles
//           ...List.generate(8, (index) => buildFloatingParticle(index)),
//           // Main content
//           Center(
//             child: SlideTransition(
//               position: _slideAnimation,
//               child: FadeTransition(
//                 opacity: _fadeAnimation,
//                 child: ScaleTransition(
//                   scale: _scaleAnimation,
//                   child: Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 28),
//                     child: SingleChildScrollView(
//                       physics: BouncingScrollPhysics(),
//                       child: ConstrainedBox(
//                         constraints: BoxConstraints(
//                           minHeight: MediaQuery.of(context).size.height - 100,
//                         ),
//                         child: IntrinsicHeight(
//                           child: Column(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             crossAxisAlignment: CrossAxisAlignment.center,
//                             children: [
//                               SizedBox(height: MediaQuery.of(context).padding.top + 24),
//                               // AI badge
//                               _buildAIBadge(),
//                               SizedBox(height: 32),
//                               // Logo — rainbow, fully preserved
//                               buildEnhancedLogo(),
//                               SizedBox(height: 30),
//                               // Brand label
//                               ShaderMask(
//                                 shaderCallback: (bounds) => LinearGradient(
//                                   colors: [accentViolet, brightPurple, accentViolet],
//                                 ).createShader(bounds),
//                                 child: Text(
//                                   "ELITEFIT",
//                                   style: TextStyle(
//                                     fontSize: 13,
//                                     color: Colors.white,
//                                     fontWeight: FontWeight.w900,
//                                     letterSpacing: 7.0,
//                                   ),
//                                   textAlign: TextAlign.center,
//                                 ),
//                               ),
//                               SizedBox(height: 14),
//                               // Headline
//                               ShaderMask(
//                                 shaderCallback: (bounds) => LinearGradient(
//                                   colors: [accentWhite, accentViolet, brightPurple, accentWhite],
//                                 ).createShader(bounds),
//                                 child: Text(
//                                   "Welcome to EliteFit",
//                                   style: TextStyle(
//                                     fontSize: 34,
//                                     fontWeight: FontWeight.w900,
//                                     color: Colors.white,
//                                     letterSpacing: 1.5,
//                                     height: 1.2,
//                                   ),
//                                   textAlign: TextAlign.center,
//                                 ),
//                               ),
//                               SizedBox(height: 14),
//                               Text(
//                                 "Transform Your Body, Elevate Your Mind",
//                                 style: TextStyle(
//                                   fontSize: 16,
//                                   color: mutedLavender,
//                                   fontWeight: FontWeight.w500,
//                                   letterSpacing: 0.4,
//                                   height: 1.5,
//                                 ),
//                                 textAlign: TextAlign.center,
//                               ),
//                               SizedBox(height: 6),
//                               Text(
//                                 "Train Smarter  ·  Get Stronger  ·  Live Better",
//                                 style: TextStyle(
//                                   fontSize: 12,
//                                   color: dimPurple,
//                                   fontWeight: FontWeight.w600,
//                                   letterSpacing: 1.5,
//                                 ),
//                                 textAlign: TextAlign.center,
//                               ),
//                               SizedBox(height: 32),
//                               // Feature pills
//                               Wrap(
//                                 spacing: 8,
//                                 runSpacing: 8,
//                                 alignment: WrapAlignment.center,
//                                 children: [
//                                   _buildFeaturePill(Icons.psychology_rounded, "AI Coaching"),
//                                   _buildFeaturePill(Icons.bolt_rounded, "Smart Workouts"),
//                                   _buildFeaturePill(Icons.track_changes_rounded, "Live Progress"),
//                                 ],
//                               ),
//                               SizedBox(height: 38),
//                               // LOGIN — primary CTA
//                               buildAnimatedButton(
//                                 text: "LOGIN",
//                                 gradientColors: [primaryPurple, Color(0xFF5B21B6), logoDeepPurp],
//                                 textColor: Colors.white,
//                                 isPrimary: true,
//                                 leadingIcon: Icons.login_rounded,
//                                 onTap: () {
//                                   Navigator.push(context, MaterialPageRoute(builder: (_) => LoginPage()));
//                                   print("Login tapped");
//                                 },
//                               ),
//                               SizedBox(height: 14),
//                               // SIGN UP
//                               buildAnimatedButton(
//                                 text: "SIGN UP",
//                                 gradientColors: [surfaceCard, surfaceCard],
//                                 textColor: accentWhite,
//                                 isPrimary: false,
//                                 leadingIcon: Icons.person_add_rounded,
//                                 onTap: () {
//                                   Navigator.push(context, MaterialPageRoute(builder: (_) => SignupPage()));
//                                   print("Sign up tapped");
//                                 },
//                               ),
//                               SizedBox(height: 14),
//                               // ADMIN — disguised as "Partner Portal"
//                               GestureDetector(
//                                 onTap: () {
//                                   Navigator.push(
//                                     context,
//                                     MaterialPageRoute(builder: (_) => AdminLoginPage()),
//                                   );
//                                   print("Admin entered");
//                                 },
//                                 child: Padding(
//                                   padding: const EdgeInsets.symmetric(vertical: 8),
//                                   child: Row(
//                                     mainAxisAlignment: MainAxisAlignment.center,
//                                     children: [
//                                       Icon(
//                                         Icons.business_center_outlined,
//                                         size: 13,
//                                         color: dimPurple,
//                                       ),
//                                       SizedBox(width: 6),
//                                       Text(
//                                         "Partner Portal",
//                                         style: TextStyle(
//                                           color: dimPurple,
//                                           fontSize: 12,
//                                           fontWeight: FontWeight.w500,
//                                           letterSpacing: 0.5,
//                                           decoration: TextDecoration.underline,
//                                           decorationColor: dimPurple,
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                               SizedBox(height: MediaQuery.of(context).padding.bottom + 24),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//           // Menu — top-left
//           buildEnhancedMenuWidget(),
//           buildTrainerTopButton(),
//         ],
//       ),
//     );
//   }
// }
// // ── GRID PAINTER — subtle background texture ──────────────────────────────
// class _GridPainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     final paint = Paint()
//       ..color = const Color(0xFFB794F4)
//       ..strokeWidth = 0.5
//       ..style = PaintingStyle.stroke;
//     const double spacing = 40;
//     for (double x = 0; x < size.width; x += spacing) {
//       canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
//     }
//     for (double y = 0; y < size.height; y += spacing) {
//       canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
//     }
//   }
//   @override
//   bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
// }
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'dart:math' as math;
// import 'package:newproject/InfoPage.dart';
// import 'package:newproject/AboutUsPage.dart';
// import 'package:newproject/SupportPage.dart';
// import 'package:newproject/LoginPage.dart';
// import 'package:newproject/SignupPage.dart';
// import 'package:newproject/AdminLoginPage.dart';
// import 'package:newproject/TrainerInquiryPage.dart';
//
// class WelcomePage extends StatefulWidget {
//   @override
//   _WelcomePageState createState() => _WelcomePageState();
// }
//
// class _WelcomePageState extends State<WelcomePage>
//     with TickerProviderStateMixin {
//
//   // ── Animation controllers ─────────────────────────────────────────────────
//   late AnimationController _scaleController;
//   late AnimationController _fadeController;
//   late AnimationController _slideController;
//   late AnimationController _rotationController;
//   late AnimationController _pulseController;
//   late AnimationController _breatheController;
//   late AnimationController _glowController;
//   late AnimationController _waveController;
//   late AnimationController _menuController;
//
//   late Animation<double> _scaleAnimation;
//   late Animation<double> _fadeAnimation;
//   late Animation<Offset>  _slideAnimation;
//   late Animation<double> _rotationAnimation;
//   late Animation<double> _pulseAnimation;
//   late Animation<double> _breatheAnimation;
//   late Animation<double> _glowAnimation;
//   late Animation<double> _waveAnimation;
//   late Animation<double> _menuAnimation;
//   late Animation<double> _overlayAnimation;
//
//   bool _isMenuOpen = false;
//
//   // ─── LOGO colors — 100% ORIGINAL, untouched ──────────────────────────────
//   static const Color logoGold     = Color(0xFFFFD700);
//   static const Color logoNeonPink = Color(0xFFE84393);
//   static const Color logoElectric = Color(0xFF0984E3);
//   static const Color logoDeepPurp = Color(0xFF4834D4);
//   static const Color logoBlue     = Color(0xFF00D4FF);
//
//   // ─── Light UI palette ─────────────────────────────────────────────────────
//   static const Color bgPage       = Color(0xFFF7F5FF);
//   static const Color bgMid        = Color(0xFFEFEBFF);
//   static const Color bgAccent     = Color(0xFFE8E2FF);
//   static const Color surfaceCard  = Color(0xFFFFFFFF);
//   static const Color surfaceRaise = Color(0xFFF3F0FF);
//   static const Color borderColor  = Color(0xFFDDD6FE);
//   static const Color primaryPurple= Color(0xFF7C3AED);
//   static const Color brightPurple = Color(0xFF9F6FF5);
//   static const Color accentViolet = Color(0xFFB794F4);
//   static const Color deepViolet   = Color(0xFF5B21B6);
//   static const Color midViolet    = Color(0xFF6D28D9);
//   static const Color textDark     = Color(0xFF1E1B2E);
//   static const Color textMid      = Color(0xFF4C3D8F);
//   static const Color textMuted    = Color(0xFF7C6FAF);
//   static const Color textDim      = Color(0xFF9E94CC);
//
//   @override
//   void initState() {
//     super.initState();
//
//     _scaleController    = AnimationController(vsync: this, duration: const Duration(milliseconds: 1800));
//     _fadeController     = AnimationController(vsync: this, duration: const Duration(milliseconds: 2000));
//     _slideController    = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200));
//     _rotationController = AnimationController(vsync: this, duration: const Duration(seconds: 30));
//     _pulseController    = AnimationController(vsync: this, duration: const Duration(milliseconds: 3000));
//     _breatheController  = AnimationController(vsync: this, duration: const Duration(milliseconds: 4000));
//     _glowController     = AnimationController(vsync: this, duration: const Duration(milliseconds: 2500));
//     _waveController     = AnimationController(vsync: this, duration: const Duration(milliseconds: 8000));
//     _menuController     = AnimationController(vsync: this, duration: const Duration(milliseconds: 380));
//
//     _scaleAnimation = CurvedAnimation(parent: _scaleController, curve: Curves.elasticOut);
//     _fadeAnimation  = CurvedAnimation(parent: _fadeController,  curve: Curves.easeInOut);
//
//     _slideAnimation = Tween<Offset>(begin: const Offset(0, 0.6), end: Offset.zero)
//         .animate(CurvedAnimation(parent: _slideController, curve: Curves.easeOutCubic));
//
//     _rotationAnimation = Tween<double>(begin: 0, end: 2 * math.pi)
//         .animate(CurvedAnimation(parent: _rotationController, curve: Curves.linear));
//
//     _pulseAnimation = Tween<double>(begin: 0.95, end: 1.15)
//         .animate(CurvedAnimation(parent: _pulseController, curve: Curves.easeInOutSine));
//
//     _breatheAnimation = Tween<double>(begin: 1.0, end: 1.3)
//         .animate(CurvedAnimation(parent: _breatheController, curve: Curves.easeInOutCirc));
//
//     _glowAnimation = Tween<double>(begin: 0.3, end: 1.0)
//         .animate(CurvedAnimation(parent: _glowController, curve: Curves.easeInOutQuart));
//
//     _waveAnimation = Tween<double>(begin: 0, end: 4 * math.pi)
//         .animate(CurvedAnimation(parent: _waveController, curve: Curves.linear));
//
//     _menuAnimation    = CurvedAnimation(parent: _menuController, curve: Curves.easeOutCubic);
//     _overlayAnimation = CurvedAnimation(parent: _menuController, curve: Curves.easeOut);
//
//     _startAnimations();
//   }
//
//   void _startAnimations() async {
//     await Future.delayed(const Duration(milliseconds: 200));
//     _scaleController.forward();
//     await Future.delayed(const Duration(milliseconds: 300));
//     _fadeController.forward();
//     await Future.delayed(const Duration(milliseconds: 400));
//     _slideController.forward();
//     _rotationController.repeat();
//     _pulseController.repeat(reverse: true);
//     _breatheController.repeat(reverse: true);
//     _glowController.repeat(reverse: true);
//     _waveController.repeat();
//   }
//
//   void _openMenu() {
//     HapticFeedback.lightImpact();
//     setState(() => _isMenuOpen = true);
//     _menuController.forward();
//   }
//
//   void _closeMenu() {
//     _menuController.reverse().then((_) {
//       if (mounted) setState(() => _isMenuOpen = false);
//     });
//   }
//
//   @override
//   void dispose() {
//     _scaleController.dispose();
//     _fadeController.dispose();
//     _slideController.dispose();
//     _rotationController.dispose();
//     _pulseController.dispose();
//     _breatheController.dispose();
//     _glowController.dispose();
//     _waveController.dispose();
//     _menuController.dispose();
//     super.dispose();
//   }
//
//   // ─── LOGO — 100% ORIGINAL ─────────────────────────────────────────────────
//   Widget buildEnhancedLogo() {
//     return AnimatedBuilder(
//       animation: Listenable.merge([
//         _rotationAnimation, _pulseAnimation, _breatheAnimation, _glowAnimation,
//       ]),
//       builder: (context, child) {
//         return Transform.scale(
//           scale: _breatheAnimation.value,
//           child: Stack(
//             alignment: Alignment.center,
//             children: [
//               Container(
//                 width: 172, height: 172,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   gradient: RadialGradient(
//                     colors: [
//                       primaryPurple.withOpacity(0.28 * _glowAnimation.value),
//                       logoBlue.withOpacity(0.12 * _glowAnimation.value),
//                       Colors.transparent,
//                     ],
//                     stops: const [0.0, 0.55, 1.0],
//                   ),
//                 ),
//               ),
//               Container(
//                 width: 162, height: 162,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   border: Border.all(
//                     color: accentViolet.withOpacity(0.12 * _glowAnimation.value),
//                     width: 1,
//                   ),
//                 ),
//               ),
//               Container(
//                 width: 150, height: 150,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   gradient: RadialGradient(
//                     colors: [
//                       primaryPurple.withOpacity(0.95),
//                       logoDeepPurp,
//                       logoElectric,
//                       logoBlue,
//                     ],
//                     stops: const [0.2, 0.5, 0.8, 1.0],
//                   ),
//                   boxShadow: [
//                     BoxShadow(
//                       color: primaryPurple.withOpacity(_glowAnimation.value * 0.85),
//                       blurRadius: 55 * _glowAnimation.value,
//                       spreadRadius: 8 * _glowAnimation.value,
//                     ),
//                     BoxShadow(
//                       color: logoBlue.withOpacity(_glowAnimation.value * 0.65),
//                       blurRadius: 75 * _glowAnimation.value,
//                       spreadRadius: 4 * _glowAnimation.value,
//                     ),
//                     BoxShadow(
//                       color: logoNeonPink.withOpacity(0.16 * _glowAnimation.value),
//                       blurRadius: 40, spreadRadius: 2,
//                     ),
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.6),
//                       blurRadius: 30, offset: const Offset(0, 16),
//                     ),
//                   ],
//                 ),
//                 child: Stack(
//                   alignment: Alignment.center,
//                   children: [
//                     Transform.rotate(
//                       angle: _rotationAnimation.value,
//                       child: Container(
//                         width: 128, height: 128,
//                         decoration: BoxDecoration(
//                           shape: BoxShape.circle,
//                           border: Border.all(
//                               color: logoGold.withOpacity(0.65), width: 2),
//                         ),
//                         child: Stack(
//                           children: List.generate(8, (index) {
//                             return Transform.rotate(
//                               angle: (index * math.pi / 4),
//                               child: Align(
//                                 alignment: Alignment.topCenter,
//                                 child: Container(
//                                   width: 5, height: 5,
//                                   margin: const EdgeInsets.only(top: 4),
//                                   decoration: BoxDecoration(
//                                     shape: BoxShape.circle,
//                                     color: logoGold,
//                                     boxShadow: [
//                                       BoxShadow(
//                                           color: logoGold.withOpacity(0.9),
//                                           blurRadius: 8),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                             );
//                           }),
//                         ),
//                       ),
//                     ),
//                     Transform.rotate(
//                       angle: -_rotationAnimation.value * 0.7,
//                       child: Container(
//                         width: 98, height: 98,
//                         decoration: BoxDecoration(
//                           shape: BoxShape.circle,
//                           border: Border.all(
//                               color: Colors.white.withOpacity(0.45), width: 1.5),
//                         ),
//                       ),
//                     ),
//                     Transform.rotate(
//                       angle: _rotationAnimation.value * 0.4,
//                       child: Container(
//                         width: 78, height: 78,
//                         decoration: BoxDecoration(
//                           shape: BoxShape.circle,
//                           border: Border.all(
//                               color: logoNeonPink.withOpacity(0.28), width: 1),
//                         ),
//                       ),
//                     ),
//                     Transform.scale(
//                       scale: _pulseAnimation.value,
//                       child: ShaderMask(
//                         shaderCallback: (bounds) => const LinearGradient(
//                           colors: [Colors.white, logoGold, logoNeonPink, Colors.white],
//                           stops: [0.0, 0.3, 0.7, 1.0],
//                         ).createShader(bounds),
//                         child: const Icon(Icons.self_improvement_rounded,
//                             size: 64, color: Colors.white),
//                       ),
//                     ),
//                     Positioned(
//                       bottom: 15,
//                       child: Container(
//                         padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 4),
//                         decoration: BoxDecoration(
//                           gradient: const LinearGradient(
//                               colors: [logoGold, Color(0xFFFFB300)]),
//                           borderRadius: BorderRadius.circular(10),
//                           boxShadow: [
//                             BoxShadow(color: logoGold.withOpacity(0.7), blurRadius: 12),
//                           ],
//                         ),
//                         child: const Text(
//                           "ELITE",
//                           style: TextStyle(
//                             color: Color(0xFF1A0A00),
//                             fontSize: 8.5,
//                             fontWeight: FontWeight.w900,
//                             letterSpacing: 2.5,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
//
//   // ─── MENU BUTTON (top-left) — light themed ────────────────────────────────
//   Widget _buildMenuButton() {
//     return Positioned(
//       top: MediaQuery.of(context).padding.top + 12,
//       left: 20,
//       child: AnimatedBuilder(
//         animation: _glowAnimation,
//         builder: (context, _) {
//           return GestureDetector(
//             onTap: _openMenu,
//             child: Container(
//               width: 46, height: 46,
//               decoration: BoxDecoration(
//                 color: surfaceCard,
//                 borderRadius: BorderRadius.circular(14),
//                 border: Border.all(color: borderColor, width: 1.5),
//                 boxShadow: [
//                   BoxShadow(
//                     color: primaryPurple.withOpacity(0.10 * _glowAnimation.value),
//                     blurRadius: 14, offset: const Offset(0, 4),
//                   ),
//                 ],
//               ),
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   _menuLine(18),
//                   const SizedBox(height: 4),
//                   _menuLine(12),
//                   const SizedBox(height: 4),
//                   _menuLine(15),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   Widget _menuLine(double width) => Container(
//     width: width, height: 1.5,
//     decoration: BoxDecoration(
//       color: primaryPurple,
//       borderRadius: BorderRadius.circular(2),
//     ),
//   );
//
//   // ─── "BE A TRAINER" BUTTON (top-right) — updated to light theme ──────────
//   Widget buildTrainerTopButton() {
//     return Positioned(
//       top: MediaQuery.of(context).padding.top + 12,
//       right: 20,
//       child: GestureDetector(
//         onTap: () => Navigator.push(context,
//             MaterialPageRoute(builder: (_) => TrainerInquiryPage())),
//         child: AnimatedBuilder(
//           animation: _glowAnimation,
//           builder: (context, child) {
//             return Container(
//               padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 16),
//               decoration: BoxDecoration(
//                 // ✅ Light theme: white card with purple border & text
//                 color: surfaceCard,
//                 borderRadius: BorderRadius.circular(14),
//                 border: Border.all(color: borderColor, width: 1.5),
//                 boxShadow: [
//                   BoxShadow(
//                     color: primaryPurple.withOpacity(0.10 * _glowAnimation.value),
//                     blurRadius: 14 * _glowAnimation.value,
//                     offset: const Offset(0, 4),
//                   ),
//                 ],
//               ),
//               child: const Row(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Icon(Icons.fitness_center_rounded,
//                       size: 14, color: primaryPurple),
//                   SizedBox(width: 7),
//                   Text(
//                     "Be a Trainer",
//                     style: TextStyle(
//                       color: primaryPurple,
//                       fontSize: 12,
//                       fontWeight: FontWeight.w700,
//                       letterSpacing: 0.4,
//                     ),
//                   ),
//                 ],
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
//
//   // ─── SLIDE MENU ───────────────────────────────────────────────────────────
//   Widget _buildSlideMenu() {
//     if (!_isMenuOpen) return const SizedBox.shrink();
//
//     return AnimatedBuilder(
//       animation: _menuAnimation,
//       builder: (context, child) {
//         return Stack(
//           children: [
//             GestureDetector(
//               onTap: _closeMenu,
//               child: Container(
//                 color: Colors.black.withOpacity(0.18 * _overlayAnimation.value),
//               ),
//             ),
//             Positioned(
//               top: 0, left: 0, bottom: 0,
//               width: MediaQuery.of(context).size.width * 0.78,
//               child: Transform.translate(
//                 offset: Offset(
//                   -MediaQuery.of(context).size.width * 0.78 *
//                       (1 - _menuAnimation.value),
//                   0,
//                 ),
//                 child: child,
//               ),
//             ),
//           ],
//         );
//       },
//       child: _buildMenuPanel(),
//     );
//   }
//
//   Widget _buildMenuPanel() {
//     return Container(
//       decoration: const BoxDecoration(
//         color: surfaceCard,
//         borderRadius: BorderRadius.only(
//           topRight: Radius.circular(28),
//           bottomRight: Radius.circular(28),
//         ),
//         boxShadow: [
//           BoxShadow(color: Color(0x18000000), blurRadius: 40, offset: Offset(8, 0)),
//         ],
//       ),
//       child: SafeArea(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Padding(
//               padding: const EdgeInsets.fromLTRB(24, 24, 20, 0),
//               child: Row(
//                 children: [
//                   Container(
//                     width: 42, height: 42,
//                     decoration: BoxDecoration(
//                       gradient: const LinearGradient(
//                         colors: [primaryPurple, brightPurple],
//                         begin: Alignment.topLeft,
//                         end: Alignment.bottomRight,
//                       ),
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: const Icon(Icons.self_improvement_rounded,
//                         color: Colors.white, size: 22),
//                   ),
//                   const SizedBox(width: 12),
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       const Text('EliteFit',
//                           style: TextStyle(
//                             color: textDark, fontSize: 17,
//                             fontWeight: FontWeight.w800, letterSpacing: 0.2,
//                           )),
//                       Text('Your fitness journey',
//                           style: TextStyle(
//                             color: textMuted, fontSize: 11.5, fontWeight: FontWeight.w500,
//                           )),
//                     ],
//                   ),
//                   const Spacer(),
//                   GestureDetector(
//                     onTap: _closeMenu,
//                     child: Container(
//                       width: 36, height: 36,
//                       decoration: BoxDecoration(
//                         color: bgMid,
//                         borderRadius: BorderRadius.circular(10),
//                         border: Border.all(color: borderColor, width: 1),
//                       ),
//                       child: const Icon(Icons.close_rounded, size: 16, color: textMid),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 28),
//             Padding(
//               padding: const EdgeInsets.only(left: 24, bottom: 8),
//               child: Text('EXPLORE',
//                   style: TextStyle(
//                     color: textDim, fontSize: 10.5,
//                     fontWeight: FontWeight.w700, letterSpacing: 1.8,
//                   )),
//             ),
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16),
//               child: Column(
//                 children: [
//                   _navItem(
//                     icon: Icons.info_outline_rounded,
//                     label: 'App Info',
//                     sublabel: 'About EliteFit & features',
//                     onTap: () { _closeMenu(); Future.delayed(const Duration(milliseconds: 320), () { Navigator.push(context, MaterialPageRoute(builder: (_) => InfoPage())); }); },
//                   ),
//                   _navItem(
//                     icon: Icons.groups_rounded,
//                     label: 'About Us',
//                     sublabel: 'Our team & mission',
//                     onTap: () { _closeMenu(); Future.delayed(const Duration(milliseconds: 320), () { Navigator.push(context, MaterialPageRoute(builder: (_) => AboutUsPage())); }); },
//                   ),
//                   _navItem(
//                     icon: Icons.headset_mic_rounded,
//                     label: 'Support',
//                     sublabel: 'Help centre & contact',
//                     onTap: () { _closeMenu(); Future.delayed(const Duration(milliseconds: 320), () { Navigator.push(context, MaterialPageRoute(builder: (_) => SupportPage())); }); },
//                   ),
//                   _navItem(
//                     icon: Icons.fitness_center_rounded,
//                     label: 'Become a Trainer',
//                     sublabel: 'Join our trainer network',
//                     onTap: () { _closeMenu(); Future.delayed(const Duration(milliseconds: 320), () { Navigator.push(context, MaterialPageRoute(builder: (_) => TrainerInquiryPage())); }); },
//                     accent: true,
//                   ),
//                 ],
//               ),
//             ),
//             const Spacer(),
//             Padding(
//               padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
//               child: Column(
//                 children: [
//                   Divider(color: borderColor, height: 1),
//                   const SizedBox(height: 16),
//                   Row(
//                     children: [
//                       Expanded(child: _menuButton(label: 'Log in', icon: Icons.login_rounded, isPrimary: false, onTap: () { _closeMenu(); Future.delayed(const Duration(milliseconds: 320), () { Navigator.push(context, MaterialPageRoute(builder: (_) => LoginPage())); }); })),
//                       const SizedBox(width: 10),
//                       Expanded(child: _menuButton(label: 'Sign up', icon: Icons.person_add_rounded, isPrimary: true, onTap: () { _closeMenu(); Future.delayed(const Duration(milliseconds: 320), () { Navigator.push(context, MaterialPageRoute(builder: (_) => SignupPage())); }); })),
//                     ],
//                   ),
//                   const SizedBox(height: 10),
//                   GestureDetector(
//                     onTap: () { _closeMenu(); Future.delayed(const Duration(milliseconds: 320), () { Navigator.push(context, MaterialPageRoute(builder: (_) => AdminLoginPage())); }); },
//                     child: Container(
//                       width: double.infinity,
//                       padding: const EdgeInsets.symmetric(vertical: 11),
//                       decoration: BoxDecoration(
//                         color: bgMid,
//                         borderRadius: BorderRadius.circular(12),
//                         border: Border.all(color: borderColor),
//                       ),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Icon(Icons.business_center_outlined, size: 13, color: textMuted),
//                           const SizedBox(width: 6),
//                           Text('Partner / Admin portal',
//                               style: TextStyle(color: textMuted, fontSize: 12, fontWeight: FontWeight.w600)),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _navItem({
//     required IconData icon,
//     required String label,
//     required String sublabel,
//     required VoidCallback onTap,
//     bool accent = false,
//   }) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         margin: const EdgeInsets.only(bottom: 6),
//         padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
//         decoration: BoxDecoration(
//           color: accent ? primaryPurple.withOpacity(0.05) : Colors.transparent,
//           borderRadius: BorderRadius.circular(14),
//           border: Border.all(color: accent ? primaryPurple.withOpacity(0.18) : Colors.transparent),
//         ),
//         child: Row(
//           children: [
//             Container(
//               width: 38, height: 38,
//               decoration: BoxDecoration(
//                 color: accent ? primaryPurple.withOpacity(0.10) : bgMid,
//                 borderRadius: BorderRadius.circular(11),
//               ),
//               child: Icon(icon, size: 18, color: accent ? primaryPurple : textMid),
//             ),
//             const SizedBox(width: 14),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(label, style: TextStyle(color: accent ? primaryPurple : textDark, fontSize: 14, fontWeight: FontWeight.w700)),
//                   const SizedBox(height: 1),
//                   Text(sublabel, style: const TextStyle(color: textMuted, fontSize: 11.5, fontWeight: FontWeight.w400)),
//                 ],
//               ),
//             ),
//             Icon(Icons.chevron_right_rounded, size: 16, color: textDim),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _menuButton({
//     required String label,
//     required IconData icon,
//     required bool isPrimary,
//     required VoidCallback onTap,
//   }) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         padding: const EdgeInsets.symmetric(vertical: 12),
//         decoration: BoxDecoration(
//           gradient: isPrimary
//               ? const LinearGradient(colors: [primaryPurple, deepViolet], begin: Alignment.topLeft, end: Alignment.bottomRight)
//               : null,
//           color: isPrimary ? null : bgMid,
//           borderRadius: BorderRadius.circular(12),
//           border: Border.all(color: isPrimary ? Colors.transparent : borderColor),
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(icon, size: 14, color: isPrimary ? Colors.white : textMid),
//             const SizedBox(width: 6),
//             Text(label,
//                 style: TextStyle(
//                   color: isPrimary ? Colors.white : textMid,
//                   fontSize: 13, fontWeight: FontWeight.w700,
//                 )),
//           ],
//         ),
//       ),
//     );
//   }
//
//   // ─── FLOATING PARTICLES ───────────────────────────────────────────────────
//   Widget buildFloatingParticle(int index) {
//     const colors = [primaryPurple, brightPurple, accentViolet, midViolet];
//     return AnimatedBuilder(
//       animation: Listenable.merge([_waveAnimation, _rotationAnimation]),
//       builder: (context, child) {
//         final w1 = math.sin(_waveAnimation.value + index * 0.5) * 50;
//         final w2 = math.cos(_waveAnimation.value * 0.7 + index * 0.8) * 30;
//         return Positioned(
//           top:  80  + (index * 100).toDouble() + w1,
//           left: 30  + (index * 80).toDouble()  + w2,
//           child: Transform.rotate(
//             angle: _rotationAnimation.value + index,
//             child: Container(
//               width:  5 + (index % 3) * 2,
//               height: 5 + (index % 3) * 2,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 gradient: RadialGradient(colors: [
//                   colors[index % 4].withOpacity(0.35),
//                   Colors.transparent,
//                 ]),
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }
//
//   // ─── FEATURE PILL ─────────────────────────────────────────────────────────
//   Widget _pill(IconData icon, String label, Color accent) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
//       decoration: BoxDecoration(
//         color: accent.withOpacity(0.07),
//         borderRadius: BorderRadius.circular(30),
//         border: Border.all(color: accent.withOpacity(0.20), width: 1),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(icon, size: 12, color: accent),
//           const SizedBox(width: 5),
//           Text(label, style: TextStyle(color: accent, fontSize: 11, fontWeight: FontWeight.w600)),
//         ],
//       ),
//     );
//   }
//
//   // ─── STAT STRIP ───────────────────────────────────────────────────────────
//   Widget _statStrip() {
//     return Container(
//       padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 6),
//       decoration: BoxDecoration(
//         color: surfaceCard,
//         borderRadius: BorderRadius.circular(18),
//         border: Border.all(color: borderColor, width: 1),
//         boxShadow: [
//           BoxShadow(color: primaryPurple.withOpacity(0.06), blurRadius: 16, offset: const Offset(0, 4)),
//         ],
//       ),
//       child: Row(
//         children: [
//           _stat('10K+', 'Users'),
//           _vertDivider(),
//           _stat('500+', 'Trainers'),
//           _vertDivider(),
//           _stat('4.9★', 'Rating'),
//         ],
//       ),
//     );
//   }
//
//   Widget _stat(String value, String label) {
//     return Expanded(
//       child: Column(
//         children: [
//           Text(value, style: const TextStyle(color: primaryPurple, fontSize: 16, fontWeight: FontWeight.w800)),
//           const SizedBox(height: 2),
//           Text(label, style: const TextStyle(color: textMuted, fontSize: 11, fontWeight: FontWeight.w500)),
//         ],
//       ),
//     );
//   }
//
//   Widget _vertDivider() => Container(width: 1, height: 28, color: borderColor);
//
//   // ─── SHARED BUTTON (LOGIN & SIGN UP — white with dark text) ─────────────
//   Widget _primaryButton({
//     required String label,
//     required IconData icon,
//     required VoidCallback onTap,
//   }) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         width: double.infinity,
//         padding: const EdgeInsets.symmetric(vertical: 18),
//         decoration: BoxDecoration(
//           color: surfaceCard,
//           borderRadius: BorderRadius.circular(18),
//           border: Border.all(color: borderColor, width: 1.5),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.06),
//               blurRadius: 12,
//               offset: const Offset(0, 4),
//             ),
//           ],
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Container(
//               width: 28, height: 28,
//               decoration: BoxDecoration(
//                 color: textDark.withOpacity(0.07),
//                 borderRadius: BorderRadius.circular(8),
//               ),
//               child: Icon(icon, color: textDark, size: 15),
//             ),
//             const SizedBox(width: 12),
//             Text(
//               label,
//               style: const TextStyle(
//                 color: textDark,
//                 fontSize: 15,
//                 fontWeight: FontWeight.w800,
//                 letterSpacing: 2.5,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   // ─── SECONDARY BUTTON — same as primary ──────────────────────────────────
//   Widget _secondaryButton({
//     required String label,
//     required IconData icon,
//     required VoidCallback onTap,
//   }) => _primaryButton(label: label, icon: icon, onTap: onTap);
//
//   Widget _divider() {
//     return Row(
//       children: [
//         Expanded(child: Container(height: 1, decoration: BoxDecoration(gradient: LinearGradient(colors: [Colors.transparent, borderColor])))),
//         Padding(padding: const EdgeInsets.symmetric(horizontal: 14), child: Text('or', style: TextStyle(color: textDim, fontSize: 11))),
//         Expanded(child: Container(height: 1, decoration: BoxDecoration(gradient: LinearGradient(colors: [borderColor, Colors.transparent])))),
//       ],
//     );
//   }
//
//   // ─── BUILD ────────────────────────────────────────────────────────────────
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: bgPage,
//       body: Stack(
//         children: [
//           Container(
//             decoration: const BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [bgPage, bgMid, bgAccent, bgMid, bgPage],
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//                 stops: [0.0, 0.25, 0.5, 0.75, 1.0],
//               ),
//             ),
//           ),
//           Opacity(
//             opacity: 0.03,
//             child: CustomPaint(painter: _GridPainter(), size: Size.infinite),
//           ),
//           Positioned(
//             top: -160,
//             left: MediaQuery.of(context).size.width * 0.5 - 210,
//             child: AnimatedBuilder(
//               animation: _glowAnimation,
//               builder: (context, _) => Container(
//                 width: 420, height: 420,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   gradient: RadialGradient(colors: [
//                     primaryPurple.withOpacity(0.10 * _glowAnimation.value),
//                     Colors.transparent,
//                   ]),
//                 ),
//               ),
//             ),
//           ),
//           Positioned(bottom: -80, right: -60, child: Container(width: 260, height: 260, decoration: BoxDecoration(shape: BoxShape.circle, gradient: RadialGradient(colors: [brightPurple.withOpacity(0.07), Colors.transparent])))),
//           Positioned(bottom: -60, left: -60, child: Container(width: 200, height: 200, decoration: BoxDecoration(shape: BoxShape.circle, gradient: RadialGradient(colors: [deepViolet.withOpacity(0.06), Colors.transparent])))),
//           ...List.generate(8, (i) => buildFloatingParticle(i)),
//           SafeArea(
//             child: FadeTransition(
//               opacity: _fadeAnimation,
//               child: SlideTransition(
//                 position: _slideAnimation,
//                 child: SingleChildScrollView(
//                   physics: const BouncingScrollPhysics(),
//                   padding: const EdgeInsets.symmetric(horizontal: 26),
//                   child: Column(
//                     children: [
//                       const SizedBox(height: 80),
//                       buildEnhancedLogo(),
//                       const SizedBox(height: 20),
//                       ShaderMask(
//                         shaderCallback: (bounds) => const LinearGradient(
//                           colors: [primaryPurple, brightPurple, primaryPurple],
//                         ).createShader(bounds),
//                         child: const Text('E L I T E F I T',
//                             style: TextStyle(fontSize: 11, color: Colors.white, fontWeight: FontWeight.w900, letterSpacing: 6.0),
//                             textAlign: TextAlign.center),
//                       ),
//                       const SizedBox(height: 18),
//                       const Text('Welcome to\nEliteFit',
//                           style: TextStyle(fontSize: 40, fontWeight: FontWeight.w900, color: textDark, letterSpacing: -0.5, height: 1.05),
//                           textAlign: TextAlign.center),
//                       const SizedBox(height: 12),
//                       Text('Transform your body.\nElevate your mind.',
//                           style: TextStyle(fontSize: 15, color: textMuted, fontWeight: FontWeight.w400, height: 1.55),
//                           textAlign: TextAlign.center),
//                       const SizedBox(height: 6),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Container(width: 3, height: 3, decoration: BoxDecoration(shape: BoxShape.circle, color: textDim)),
//                           const SizedBox(width: 8),
//                           Text('Train Smarter  ·  Get Stronger  ·  Live Better',
//                               style: TextStyle(fontSize: 11, color: textDim, fontWeight: FontWeight.w600, letterSpacing: 1.0)),
//                           const SizedBox(width: 8),
//                           Container(width: 3, height: 3, decoration: BoxDecoration(shape: BoxShape.circle, color: textDim)),
//                         ],
//                       ),
//                       const SizedBox(height: 24),
//                       Wrap(
//                         spacing: 8, runSpacing: 8,
//                         alignment: WrapAlignment.center,
//                         children: [
//                           _pill(Icons.psychology_rounded,   'AI Coaching',    accentViolet),
//                           _pill(Icons.bolt_rounded,          'Smart Workouts', primaryPurple),
//                           _pill(Icons.track_changes_rounded, 'Live Progress',  brightPurple),
//                         ],
//                       ),
//                       const SizedBox(height: 24),
//                       _statStrip(),
//                       const SizedBox(height: 32),
//
//                       // ✅ LOGIN — now light/outline style
//                       _primaryButton(
//                         label: 'LOGIN',
//                         icon: Icons.login_rounded,
//                         onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => LoginPage())),
//                       ),
//                       const SizedBox(height: 12),
//                       _divider(),
//                       const SizedBox(height: 12),
//
//                       // ✅ SIGN UP — purple gradient (primary action)
//                       _secondaryButton(
//                         label: 'SIGN UP',
//                         icon: Icons.person_add_rounded,
//                         onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => SignupPage())),
//                       ),
//                       const SizedBox(height: 18),
//                       GestureDetector(
//                         onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => AdminLoginPage())),
//                         child: Container(
//                           padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(10),
//                             border: Border.all(color: borderColor),
//                           ),
//                           child: Row(
//                             mainAxisSize: MainAxisSize.min,
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               Icon(Icons.business_center_outlined, size: 12, color: textDim),
//                               const SizedBox(width: 6),
//                               Text('Partner Portal', style: TextStyle(color: textDim, fontSize: 12, fontWeight: FontWeight.w600)),
//                             ],
//                           ),
//                         ),
//                       ),
//                       SizedBox(height: MediaQuery.of(context).padding.bottom + 32),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ),
//           _buildMenuButton(),
//           buildTrainerTopButton(),
//           _buildSlideMenu(),
//         ],
//       ),
//     );
//   }
// }
//
// // ─── Grid Painter ─────────────────────────────────────────────────────────────
// class _GridPainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     final paint = Paint()
//       ..color = const Color(0xFF7C3AED)
//       ..strokeWidth = 0.5
//       ..style = PaintingStyle.stroke;
//     const double spacing = 44;
//     for (double x = 0; x < size.width; x += spacing) {
//       canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
//     }
//     for (double y = 0; y < size.height; y += spacing) {
//       canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
//     }
//   }
//
//   @override
//   bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
// }
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'dart:math' as math;
// import 'package:newproject/InfoPage.dart';
// import 'package:newproject/AboutUsPage.dart';
// import 'package:newproject/SupportPage.dart';
// import 'package:newproject/LoginPage.dart';
// import 'package:newproject/SignupPage.dart';
// import 'package:newproject/AdminLoginPage.dart';
// import 'package:newproject/TrainerInquiryPage.dart';
//
// class WelcomePage extends StatefulWidget {
//   @override
//   _WelcomePageState createState() => _WelcomePageState();
// }
//
// class _WelcomePageState extends State<WelcomePage>
//     with TickerProviderStateMixin {
//
//   // ── Animation controllers ─────────────────────────────────────────────────
//   late AnimationController _scaleController;
//   late AnimationController _fadeController;
//   late AnimationController _slideController;
//   late AnimationController _rotationController;
//   late AnimationController _pulseController;
//   late AnimationController _breatheController;
//   late AnimationController _glowController;
//   late AnimationController _waveController;
//   late AnimationController _menuController;
//
//   late Animation<double> _scaleAnimation;
//   late Animation<double> _fadeAnimation;
//   late Animation<Offset>  _slideAnimation;
//   late Animation<double> _rotationAnimation;
//   late Animation<double> _pulseAnimation;
//   late Animation<double> _breatheAnimation;
//   late Animation<double> _glowAnimation;
//   late Animation<double> _waveAnimation;
//   late Animation<double> _menuAnimation;
//   late Animation<double> _overlayAnimation;
//
//   bool _isMenuOpen = false;
//
//   // ─── LOGO colors — 100% ORIGINAL, untouched ──────────────────────────────
//   static const Color logoGold     = Color(0xFFFFD700);
//   static const Color logoNeonPink = Color(0xFFE84393);
//   static const Color logoElectric = Color(0xFF0984E3);
//   static const Color logoDeepPurp = Color(0xFF4834D4);
//   static const Color logoBlue     = Color(0xFF00D4FF);
//
//   // ─── Light UI palette ─────────────────────────────────────────────────────
//   static const Color bgPage       = Color(0xFFF7F5FF);
//   static const Color bgMid        = Color(0xFFEFEBFF);
//   static const Color bgAccent     = Color(0xFFE8E2FF);
//   static const Color surfaceCard  = Color(0xFFFFFFFF);
//   static const Color surfaceRaise = Color(0xFFF3F0FF);
//   static const Color borderColor  = Color(0xFFDDD6FE);
//   static const Color primaryPurple= Color(0xFF7C3AED);
//   static const Color brightPurple = Color(0xFF9F6FF5);
//   static const Color accentViolet = Color(0xFFB794F4);
//   static const Color deepViolet   = Color(0xFF5B21B6);
//   static const Color midViolet    = Color(0xFF6D28D9);
//   static const Color textDark     = Color(0xFF1E1B2E);
//   static const Color textMid      = Color(0xFF4C3D8F);
//   static const Color textMuted    = Color(0xFF7C6FAF);
//   static const Color textDim      = Color(0xFF9E94CC);
//
//   @override
//   void initState() {
//     super.initState();
//
//     _scaleController    = AnimationController(vsync: this, duration: const Duration(milliseconds: 1800));
//     _fadeController     = AnimationController(vsync: this, duration: const Duration(milliseconds: 2000));
//     _slideController    = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200));
//     _rotationController = AnimationController(vsync: this, duration: const Duration(seconds: 30));
//     _pulseController    = AnimationController(vsync: this, duration: const Duration(milliseconds: 3000));
//     _breatheController  = AnimationController(vsync: this, duration: const Duration(milliseconds: 4000));
//     _glowController     = AnimationController(vsync: this, duration: const Duration(milliseconds: 2500));
//     _waveController     = AnimationController(vsync: this, duration: const Duration(milliseconds: 8000));
//     _menuController     = AnimationController(vsync: this, duration: const Duration(milliseconds: 380));
//
//     _scaleAnimation = CurvedAnimation(parent: _scaleController, curve: Curves.elasticOut);
//     _fadeAnimation  = CurvedAnimation(parent: _fadeController,  curve: Curves.easeInOut);
//
//     _slideAnimation = Tween<Offset>(begin: const Offset(0, 0.6), end: Offset.zero)
//         .animate(CurvedAnimation(parent: _slideController, curve: Curves.easeOutCubic));
//
//     _rotationAnimation = Tween<double>(begin: 0, end: 2 * math.pi)
//         .animate(CurvedAnimation(parent: _rotationController, curve: Curves.linear));
//
//     _pulseAnimation = Tween<double>(begin: 0.95, end: 1.15)
//         .animate(CurvedAnimation(parent: _pulseController, curve: Curves.easeInOutSine));
//
//     _breatheAnimation = Tween<double>(begin: 1.0, end: 1.3)
//         .animate(CurvedAnimation(parent: _breatheController, curve: Curves.easeInOutCirc));
//
//     _glowAnimation = Tween<double>(begin: 0.3, end: 1.0)
//         .animate(CurvedAnimation(parent: _glowController, curve: Curves.easeInOutQuart));
//
//     _waveAnimation = Tween<double>(begin: 0, end: 4 * math.pi)
//         .animate(CurvedAnimation(parent: _waveController, curve: Curves.linear));
//
//     _menuAnimation    = CurvedAnimation(parent: _menuController, curve: Curves.easeOutCubic);
//     _overlayAnimation = CurvedAnimation(parent: _menuController, curve: Curves.easeOut);
//
//     _startAnimations();
//   }
//
//   void _startAnimations() async {
//     await Future.delayed(const Duration(milliseconds: 200));
//     _scaleController.forward();
//     await Future.delayed(const Duration(milliseconds: 300));
//     _fadeController.forward();
//     await Future.delayed(const Duration(milliseconds: 400));
//     _slideController.forward();
//     _rotationController.repeat();
//     _pulseController.repeat(reverse: true);
//     _breatheController.repeat(reverse: true);
//     _glowController.repeat(reverse: true);
//     _waveController.repeat();
//   }
//
//   void _openMenu() {
//     HapticFeedback.lightImpact();
//     setState(() => _isMenuOpen = true);
//     _menuController.forward();
//   }
//
//   void _closeMenu() {
//     _menuController.reverse().then((_) {
//       if (mounted) setState(() => _isMenuOpen = false);
//     });
//   }
//
//   @override
//   void dispose() {
//     _scaleController.dispose();
//     _fadeController.dispose();
//     _slideController.dispose();
//     _rotationController.dispose();
//     _pulseController.dispose();
//     _breatheController.dispose();
//     _glowController.dispose();
//     _waveController.dispose();
//     _menuController.dispose();
//     super.dispose();
//   }
//
//   // ─── LOGO — 100% ORIGINAL ─────────────────────────────────────────────────
//   Widget buildEnhancedLogo() {
//     return AnimatedBuilder(
//       animation: Listenable.merge([
//         _rotationAnimation, _pulseAnimation, _breatheAnimation, _glowAnimation,
//       ]),
//       builder: (context, child) {
//         return Transform.scale(
//           scale: _breatheAnimation.value,
//           child: Stack(
//             alignment: Alignment.center,
//             children: [
//               Container(
//                 width: 172, height: 172,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   gradient: RadialGradient(
//                     colors: [
//                       primaryPurple.withOpacity(0.28 * _glowAnimation.value),
//                       logoBlue.withOpacity(0.12 * _glowAnimation.value),
//                       Colors.transparent,
//                     ],
//                     stops: const [0.0, 0.55, 1.0],
//                   ),
//                 ),
//               ),
//               Container(
//                 width: 162, height: 162,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   border: Border.all(
//                     color: accentViolet.withOpacity(0.12 * _glowAnimation.value),
//                     width: 1,
//                   ),
//                 ),
//               ),
//               Container(
//                 width: 150, height: 150,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   gradient: RadialGradient(
//                     colors: [
//                       primaryPurple.withOpacity(0.95),
//                       logoDeepPurp,
//                       logoElectric,
//                       logoBlue,
//                     ],
//                     stops: const [0.2, 0.5, 0.8, 1.0],
//                   ),
//                   boxShadow: [
//                     BoxShadow(
//                       color: primaryPurple.withOpacity(_glowAnimation.value * 0.85),
//                       blurRadius: 55 * _glowAnimation.value,
//                       spreadRadius: 8 * _glowAnimation.value,
//                     ),
//                     BoxShadow(
//                       color: logoBlue.withOpacity(_glowAnimation.value * 0.65),
//                       blurRadius: 75 * _glowAnimation.value,
//                       spreadRadius: 4 * _glowAnimation.value,
//                     ),
//                     BoxShadow(
//                       color: logoNeonPink.withOpacity(0.16 * _glowAnimation.value),
//                       blurRadius: 40, spreadRadius: 2,
//                     ),
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.6),
//                       blurRadius: 30, offset: const Offset(0, 16),
//                     ),
//                   ],
//                 ),
//                 child: Stack(
//                   alignment: Alignment.center,
//                   children: [
//                     Transform.rotate(
//                       angle: _rotationAnimation.value,
//                       child: Container(
//                         width: 128, height: 128,
//                         decoration: BoxDecoration(
//                           shape: BoxShape.circle,
//                           border: Border.all(
//                               color: logoGold.withOpacity(0.65), width: 2),
//                         ),
//                         child: Stack(
//                           children: List.generate(8, (index) {
//                             return Transform.rotate(
//                               angle: (index * math.pi / 4),
//                               child: Align(
//                                 alignment: Alignment.topCenter,
//                                 child: Container(
//                                   width: 5, height: 5,
//                                   margin: const EdgeInsets.only(top: 4),
//                                   decoration: BoxDecoration(
//                                     shape: BoxShape.circle,
//                                     color: logoGold,
//                                     boxShadow: [
//                                       BoxShadow(
//                                           color: logoGold.withOpacity(0.9),
//                                           blurRadius: 8),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                             );
//                           }),
//                         ),
//                       ),
//                     ),
//                     Transform.rotate(
//                       angle: -_rotationAnimation.value * 0.7,
//                       child: Container(
//                         width: 98, height: 98,
//                         decoration: BoxDecoration(
//                           shape: BoxShape.circle,
//                           border: Border.all(
//                               color: Colors.white.withOpacity(0.45), width: 1.5),
//                         ),
//                       ),
//                     ),
//                     Transform.rotate(
//                       angle: _rotationAnimation.value * 0.4,
//                       child: Container(
//                         width: 78, height: 78,
//                         decoration: BoxDecoration(
//                           shape: BoxShape.circle,
//                           border: Border.all(
//                               color: logoNeonPink.withOpacity(0.28), width: 1),
//                         ),
//                       ),
//                     ),
//                     Transform.scale(
//                       scale: _pulseAnimation.value,
//                       child: ShaderMask(
//                         shaderCallback: (bounds) => const LinearGradient(
//                           colors: [Colors.white, logoGold, logoNeonPink, Colors.white],
//                           stops: [0.0, 0.3, 0.7, 1.0],
//                         ).createShader(bounds),
//                         child: const Icon(Icons.self_improvement_rounded,
//                             size: 64, color: Colors.white),
//                       ),
//                     ),
//                     Positioned(
//                       bottom: 15,
//                       child: Container(
//                         padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 4),
//                         decoration: BoxDecoration(
//                           gradient: const LinearGradient(
//                               colors: [logoGold, Color(0xFFFFB300)]),
//                           borderRadius: BorderRadius.circular(10),
//                           boxShadow: [
//                             BoxShadow(color: logoGold.withOpacity(0.7), blurRadius: 12),
//                           ],
//                         ),
//                         child: const Text(
//                           "ELITE",
//                           style: TextStyle(
//                             color: Color(0xFF1A0A00),
//                             fontSize: 8.5,
//                             fontWeight: FontWeight.w900,
//                             letterSpacing: 2.5,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
//
//   // ─── MENU BUTTON (top-left) — light themed ────────────────────────────────
//   Widget _buildMenuButton() {
//     return Positioned(
//       top: MediaQuery.of(context).padding.top + 12,
//       left: 20,
//       child: AnimatedBuilder(
//         animation: _glowAnimation,
//         builder: (context, _) {
//           return GestureDetector(
//             onTap: _openMenu,
//             child: Container(
//               width: 46, height: 46,
//               decoration: BoxDecoration(
//                 color: surfaceCard,
//                 borderRadius: BorderRadius.circular(14),
//                 border: Border.all(color: borderColor, width: 1.5),
//                 boxShadow: [
//                   BoxShadow(
//                     color: primaryPurple.withOpacity(0.10 * _glowAnimation.value),
//                     blurRadius: 14, offset: const Offset(0, 4),
//                   ),
//                 ],
//               ),
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   _menuLine(18),
//                   const SizedBox(height: 4),
//                   _menuLine(12),
//                   const SizedBox(height: 4),
//                   _menuLine(15),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   Widget _menuLine(double width) => Container(
//     width: width, height: 1.5,
//     decoration: BoxDecoration(
//       color: primaryPurple,
//       borderRadius: BorderRadius.circular(2),
//     ),
//   );
//
//   // ─── "BE A TRAINER" BUTTON (top-right) ───────────────────────────────────
//   Widget buildTrainerTopButton() {
//     return Positioned(
//       top: MediaQuery.of(context).padding.top + 12,
//       right: 20,
//       child: GestureDetector(
//         onTap: () => Navigator.push(context,
//             MaterialPageRoute(builder: (_) => TrainerInquiryPage())),
//         child: AnimatedBuilder(
//           animation: _glowAnimation,
//           builder: (context, child) {
//             return Container(
//               padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 16),
//               decoration: BoxDecoration(
//                 color: surfaceCard,
//                 borderRadius: BorderRadius.circular(14),
//                 border: Border.all(color: borderColor, width: 1.5),
//                 boxShadow: [
//                   BoxShadow(
//                     color: primaryPurple.withOpacity(0.10 * _glowAnimation.value),
//                     blurRadius: 14 * _glowAnimation.value,
//                     offset: const Offset(0, 4),
//                   ),
//                 ],
//               ),
//               child: const Row(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Icon(Icons.fitness_center_rounded,
//                       size: 14, color: primaryPurple),
//                   SizedBox(width: 7),
//                   Text(
//                     "Be a Trainer",
//                     style: TextStyle(
//                       color: primaryPurple,
//                       fontSize: 12,
//                       fontWeight: FontWeight.w700,
//                       letterSpacing: 0.4,
//                     ),
//                   ),
//                 ],
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
//
//   // ─── SLIDE MENU ───────────────────────────────────────────────────────────
//   Widget _buildSlideMenu() {
//     if (!_isMenuOpen) return const SizedBox.shrink();
//
//     return AnimatedBuilder(
//       animation: _menuAnimation,
//       builder: (context, child) {
//         return Stack(
//           children: [
//             GestureDetector(
//               onTap: _closeMenu,
//               child: Container(
//                 color: Colors.black.withOpacity(0.18 * _overlayAnimation.value),
//               ),
//             ),
//             Positioned(
//               top: 0, left: 0, bottom: 0,
//               width: MediaQuery.of(context).size.width * 0.78,
//               child: Transform.translate(
//                 offset: Offset(
//                   -MediaQuery.of(context).size.width * 0.78 *
//                       (1 - _menuAnimation.value),
//                   0,
//                 ),
//                 child: child,
//               ),
//             ),
//           ],
//         );
//       },
//       child: _buildMenuPanel(),
//     );
//   }
//
//   Widget _buildMenuPanel() {
//     return Container(
//       decoration: const BoxDecoration(
//         color: surfaceCard,
//         borderRadius: BorderRadius.only(
//           topRight: Radius.circular(28),
//           bottomRight: Radius.circular(28),
//         ),
//         boxShadow: [
//           BoxShadow(color: Color(0x18000000), blurRadius: 40, offset: Offset(8, 0)),
//         ],
//       ),
//       child: SafeArea(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Padding(
//               padding: const EdgeInsets.fromLTRB(24, 24, 20, 0),
//               child: Row(
//                 children: [
//                   Container(
//                     width: 42, height: 42,
//                     decoration: BoxDecoration(
//                       gradient: const LinearGradient(
//                         colors: [primaryPurple, brightPurple],
//                         begin: Alignment.topLeft,
//                         end: Alignment.bottomRight,
//                       ),
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: const Icon(Icons.self_improvement_rounded,
//                         color: Colors.white, size: 22),
//                   ),
//                   const SizedBox(width: 12),
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       const Text('EliteFit',
//                           style: TextStyle(
//                             color: textDark, fontSize: 17,
//                             fontWeight: FontWeight.w800, letterSpacing: 0.2,
//                           )),
//                       Text('Your fitness journey',
//                           style: TextStyle(
//                             color: textMuted, fontSize: 11.5, fontWeight: FontWeight.w500,
//                           )),
//                     ],
//                   ),
//                   const Spacer(),
//                   GestureDetector(
//                     onTap: _closeMenu,
//                     child: Container(
//                       width: 36, height: 36,
//                       decoration: BoxDecoration(
//                         color: bgMid,
//                         borderRadius: BorderRadius.circular(10),
//                         border: Border.all(color: borderColor, width: 1),
//                       ),
//                       child: const Icon(Icons.close_rounded, size: 16, color: textMid),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 28),
//             Padding(
//               padding: const EdgeInsets.only(left: 24, bottom: 8),
//               child: Text('EXPLORE',
//                   style: TextStyle(
//                     color: textDim, fontSize: 10.5,
//                     fontWeight: FontWeight.w700, letterSpacing: 1.8,
//                   )),
//             ),
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16),
//               child: Column(
//                 children: [
//                   _navItem(
//                     icon: Icons.info_outline_rounded,
//                     label: 'App Info',
//                     sublabel: 'About EliteFit & features',
//                     onTap: () { _closeMenu(); Future.delayed(const Duration(milliseconds: 320), () { Navigator.push(context, MaterialPageRoute(builder: (_) => InfoPage())); }); },
//                   ),
//                   _navItem(
//                     icon: Icons.groups_rounded,
//                     label: 'About Us',
//                     sublabel: 'Our team & mission',
//                     onTap: () { _closeMenu(); Future.delayed(const Duration(milliseconds: 320), () { Navigator.push(context, MaterialPageRoute(builder: (_) => AboutUsPage())); }); },
//                   ),
//                   _navItem(
//                     icon: Icons.headset_mic_rounded,
//                     label: 'Support',
//                     sublabel: 'Help centre & contact',
//                     onTap: () { _closeMenu(); Future.delayed(const Duration(milliseconds: 320), () { Navigator.push(context, MaterialPageRoute(builder: (_) => SupportPage())); }); },
//                   ),
//                   _navItem(
//                     icon: Icons.fitness_center_rounded,
//                     label: 'Become a Trainer',
//                     sublabel: 'Join our trainer network',
//                     onTap: () { _closeMenu(); Future.delayed(const Duration(milliseconds: 320), () { Navigator.push(context, MaterialPageRoute(builder: (_) => TrainerInquiryPage())); }); },
//                     accent: true,
//                   ),
//                 ],
//               ),
//             ),
//             const Spacer(),
//             Padding(
//               padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
//               child: Column(
//                 children: [
//                   Divider(color: borderColor, height: 1),
//                   const SizedBox(height: 16),
//                   Row(
//                     children: [
//                       // ── FIX 1: slide menu "Log in" ──────────────────────
//                       Expanded(child: _menuButton(label: 'Log in', icon: Icons.login_rounded, isPrimary: false, onTap: () { _closeMenu(); Future.delayed(const Duration(milliseconds: 320), () { Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => LoginPage())); }); })),
//                       const SizedBox(width: 10),
//                       Expanded(child: _menuButton(label: 'Sign up', icon: Icons.person_add_rounded, isPrimary: true, onTap: () { _closeMenu(); Future.delayed(const Duration(milliseconds: 320), () { Navigator.push(context, MaterialPageRoute(builder: (_) => SignupPage())); }); })),
//                     ],
//                   ),
//                   const SizedBox(height: 10),
//                   GestureDetector(
//                     onTap: () { _closeMenu(); Future.delayed(const Duration(milliseconds: 320), () { Navigator.push(context, MaterialPageRoute(builder: (_) => AdminLoginPage())); }); },
//                     child: Container(
//                       width: double.infinity,
//                       padding: const EdgeInsets.symmetric(vertical: 11),
//                       decoration: BoxDecoration(
//                         color: bgMid,
//                         borderRadius: BorderRadius.circular(12),
//                         border: Border.all(color: borderColor),
//                       ),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Icon(Icons.business_center_outlined, size: 13, color: textMuted),
//                           const SizedBox(width: 6),
//                           Text('Partner / Admin portal',
//                               style: TextStyle(color: textMuted, fontSize: 12, fontWeight: FontWeight.w600)),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _navItem({
//     required IconData icon,
//     required String label,
//     required String sublabel,
//     required VoidCallback onTap,
//     bool accent = false,
//   }) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         margin: const EdgeInsets.only(bottom: 6),
//         padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
//         decoration: BoxDecoration(
//           color: accent ? primaryPurple.withOpacity(0.05) : Colors.transparent,
//           borderRadius: BorderRadius.circular(14),
//           border: Border.all(color: accent ? primaryPurple.withOpacity(0.18) : Colors.transparent),
//         ),
//         child: Row(
//           children: [
//             Container(
//               width: 38, height: 38,
//               decoration: BoxDecoration(
//                 color: accent ? primaryPurple.withOpacity(0.10) : bgMid,
//                 borderRadius: BorderRadius.circular(11),
//               ),
//               child: Icon(icon, size: 18, color: accent ? primaryPurple : textMid),
//             ),
//             const SizedBox(width: 14),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(label, style: TextStyle(color: accent ? primaryPurple : textDark, fontSize: 14, fontWeight: FontWeight.w700)),
//                   const SizedBox(height: 1),
//                   Text(sublabel, style: const TextStyle(color: textMuted, fontSize: 11.5, fontWeight: FontWeight.w400)),
//                 ],
//               ),
//             ),
//             Icon(Icons.chevron_right_rounded, size: 16, color: textDim),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _menuButton({
//     required String label,
//     required IconData icon,
//     required bool isPrimary,
//     required VoidCallback onTap,
//   }) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         padding: const EdgeInsets.symmetric(vertical: 12),
//         decoration: BoxDecoration(
//           gradient: isPrimary
//               ? const LinearGradient(colors: [primaryPurple, deepViolet], begin: Alignment.topLeft, end: Alignment.bottomRight)
//               : null,
//           color: isPrimary ? null : bgMid,
//           borderRadius: BorderRadius.circular(12),
//           border: Border.all(color: isPrimary ? Colors.transparent : borderColor),
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(icon, size: 14, color: isPrimary ? Colors.white : textMid),
//             const SizedBox(width: 6),
//             Text(label,
//                 style: TextStyle(
//                   color: isPrimary ? Colors.white : textMid,
//                   fontSize: 13, fontWeight: FontWeight.w700,
//                 )),
//           ],
//         ),
//       ),
//     );
//   }
//
//   // ─── FLOATING PARTICLES ───────────────────────────────────────────────────
//   Widget buildFloatingParticle(int index) {
//     const colors = [primaryPurple, brightPurple, accentViolet, midViolet];
//     return AnimatedBuilder(
//       animation: Listenable.merge([_waveAnimation, _rotationAnimation]),
//       builder: (context, child) {
//         final w1 = math.sin(_waveAnimation.value + index * 0.5) * 50;
//         final w2 = math.cos(_waveAnimation.value * 0.7 + index * 0.8) * 30;
//         return Positioned(
//           top:  80  + (index * 100).toDouble() + w1,
//           left: 30  + (index * 80).toDouble()  + w2,
//           child: Transform.rotate(
//             angle: _rotationAnimation.value + index,
//             child: Container(
//               width:  5 + (index % 3) * 2,
//               height: 5 + (index % 3) * 2,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 gradient: RadialGradient(colors: [
//                   colors[index % 4].withOpacity(0.35),
//                   Colors.transparent,
//                 ]),
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }
//
//   // ─── FEATURE PILL ─────────────────────────────────────────────────────────
//   Widget _pill(IconData icon, String label, Color accent) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
//       decoration: BoxDecoration(
//         color: accent.withOpacity(0.07),
//         borderRadius: BorderRadius.circular(30),
//         border: Border.all(color: accent.withOpacity(0.20), width: 1),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(icon, size: 12, color: accent),
//           const SizedBox(width: 5),
//           Text(label, style: TextStyle(color: accent, fontSize: 11, fontWeight: FontWeight.w600)),
//         ],
//       ),
//     );
//   }
//
//   // ─── STAT STRIP ───────────────────────────────────────────────────────────
//   Widget _statStrip() {
//     return Container(
//       padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 6),
//       decoration: BoxDecoration(
//         color: surfaceCard,
//         borderRadius: BorderRadius.circular(18),
//         border: Border.all(color: borderColor, width: 1),
//         boxShadow: [
//           BoxShadow(color: primaryPurple.withOpacity(0.06), blurRadius: 16, offset: const Offset(0, 4)),
//         ],
//       ),
//       child: Row(
//         children: [
//           _stat('10K+', 'Users'),
//           _vertDivider(),
//           _stat('500+', 'Trainers'),
//           _vertDivider(),
//           _stat('4.9★', 'Rating'),
//         ],
//       ),
//     );
//   }
//
//   Widget _stat(String value, String label) {
//     return Expanded(
//       child: Column(
//         children: [
//           Text(value, style: const TextStyle(color: primaryPurple, fontSize: 16, fontWeight: FontWeight.w800)),
//           const SizedBox(height: 2),
//           Text(label, style: const TextStyle(color: textMuted, fontSize: 11, fontWeight: FontWeight.w500)),
//         ],
//       ),
//     );
//   }
//
//   Widget _vertDivider() => Container(width: 1, height: 28, color: borderColor);
//
//   // ─── SHARED BUTTON ────────────────────────────────────────────────────────
//   Widget _primaryButton({
//     required String label,
//     required IconData icon,
//     required VoidCallback onTap,
//   }) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         width: double.infinity,
//         padding: const EdgeInsets.symmetric(vertical: 18),
//         decoration: BoxDecoration(
//           color: surfaceCard,
//           borderRadius: BorderRadius.circular(18),
//           border: Border.all(color: borderColor, width: 1.5),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.06),
//               blurRadius: 12,
//               offset: const Offset(0, 4),
//             ),
//           ],
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Container(
//               width: 28, height: 28,
//               decoration: BoxDecoration(
//                 color: textDark.withOpacity(0.07),
//                 borderRadius: BorderRadius.circular(8),
//               ),
//               child: Icon(icon, color: textDark, size: 15),
//             ),
//             const SizedBox(width: 12),
//             Text(
//               label,
//               style: const TextStyle(
//                 color: textDark,
//                 fontSize: 15,
//                 fontWeight: FontWeight.w800,
//                 letterSpacing: 2.5,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _secondaryButton({
//     required String label,
//     required IconData icon,
//     required VoidCallback onTap,
//   }) => _primaryButton(label: label, icon: icon, onTap: onTap);
//
//   Widget _divider() {
//     return Row(
//       children: [
//         Expanded(child: Container(height: 1, decoration: BoxDecoration(gradient: LinearGradient(colors: [Colors.transparent, borderColor])))),
//         Padding(padding: const EdgeInsets.symmetric(horizontal: 14), child: Text('or', style: TextStyle(color: textDim, fontSize: 11))),
//         Expanded(child: Container(height: 1, decoration: BoxDecoration(gradient: LinearGradient(colors: [borderColor, Colors.transparent])))),
//       ],
//     );
//   }
//
//   // ─── BUILD ────────────────────────────────────────────────────────────────
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: bgPage,
//       body: Stack(
//         children: [
//           Container(
//             decoration: const BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [bgPage, bgMid, bgAccent, bgMid, bgPage],
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//                 stops: [0.0, 0.25, 0.5, 0.75, 1.0],
//               ),
//             ),
//           ),
//           Opacity(
//             opacity: 0.03,
//             child: CustomPaint(painter: _GridPainter(), size: Size.infinite),
//           ),
//           Positioned(
//             top: -160,
//             left: MediaQuery.of(context).size.width * 0.5 - 210,
//             child: AnimatedBuilder(
//               animation: _glowAnimation,
//               builder: (context, _) => Container(
//                 width: 420, height: 420,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   gradient: RadialGradient(colors: [
//                     primaryPurple.withOpacity(0.10 * _glowAnimation.value),
//                     Colors.transparent,
//                   ]),
//                 ),
//               ),
//             ),
//           ),
//           Positioned(bottom: -80, right: -60, child: Container(width: 260, height: 260, decoration: BoxDecoration(shape: BoxShape.circle, gradient: RadialGradient(colors: [brightPurple.withOpacity(0.07), Colors.transparent])))),
//           Positioned(bottom: -60, left: -60, child: Container(width: 200, height: 200, decoration: BoxDecoration(shape: BoxShape.circle, gradient: RadialGradient(colors: [deepViolet.withOpacity(0.06), Colors.transparent])))),
//           ...List.generate(8, (i) => buildFloatingParticle(i)),
//           SafeArea(
//             child: FadeTransition(
//               opacity: _fadeAnimation,
//               child: SlideTransition(
//                 position: _slideAnimation,
//                 child: SingleChildScrollView(
//                   physics: const BouncingScrollPhysics(),
//                   padding: const EdgeInsets.symmetric(horizontal: 26),
//                   child: Column(
//                     children: [
//                       const SizedBox(height: 80),
//                       buildEnhancedLogo(),
//                       const SizedBox(height: 20),
//                       ShaderMask(
//                         shaderCallback: (bounds) => const LinearGradient(
//                           colors: [primaryPurple, brightPurple, primaryPurple],
//                         ).createShader(bounds),
//                         child: const Text('E L I T E F I T',
//                             style: TextStyle(fontSize: 11, color: Colors.white, fontWeight: FontWeight.w900, letterSpacing: 6.0),
//                             textAlign: TextAlign.center),
//                       ),
//                       const SizedBox(height: 18),
//                       const Text('Welcome to\nEliteFit',
//                           style: TextStyle(fontSize: 40, fontWeight: FontWeight.w900, color: textDark, letterSpacing: -0.5, height: 1.05),
//                           textAlign: TextAlign.center),
//                       const SizedBox(height: 12),
//                       Text('Transform your body.\nElevate your mind.',
//                           style: TextStyle(fontSize: 15, color: textMuted, fontWeight: FontWeight.w400, height: 1.55),
//                           textAlign: TextAlign.center),
//                       const SizedBox(height: 6),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Container(width: 3, height: 3, decoration: BoxDecoration(shape: BoxShape.circle, color: textDim)),
//                           const SizedBox(width: 8),
//                           Text('Train Smarter  ·  Get Stronger  ·  Live Better',
//                               style: TextStyle(fontSize: 11, color: textDim, fontWeight: FontWeight.w600, letterSpacing: 1.0)),
//                           const SizedBox(width: 8),
//                           Container(width: 3, height: 3, decoration: BoxDecoration(shape: BoxShape.circle, color: textDim)),
//                         ],
//                       ),
//                       const SizedBox(height: 24),
//                       Wrap(
//                         spacing: 8, runSpacing: 8,
//                         alignment: WrapAlignment.center,
//                         children: [
//                           _pill(Icons.psychology_rounded,   'AI Coaching',    accentViolet),
//                           _pill(Icons.bolt_rounded,          'Smart Workouts', primaryPurple),
//                           _pill(Icons.track_changes_rounded, 'Live Progress',  brightPurple),
//                         ],
//                       ),
//                       const SizedBox(height: 24),
//                       _statStrip(),
//                       const SizedBox(height: 32),
//
//                       // ── FIX 2: main LOGIN button ─────────────────────────
//                       _primaryButton(
//                         label: 'LOGIN',
//                         icon: Icons.login_rounded,
//                         onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => LoginPage())),
//                       ),
//                       const SizedBox(height: 12),
//                       _divider(),
//                       const SizedBox(height: 12),
//
//                       _secondaryButton(
//                         label: 'SIGN UP',
//                         icon: Icons.person_add_rounded,
//                         onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => SignupPage())),
//                       ),
//                       const SizedBox(height: 18),
//                       GestureDetector(
//                         onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => AdminLoginPage())),
//                         child: Container(
//                           padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(10),
//                             border: Border.all(color: borderColor),
//                           ),
//                           child: Row(
//                             mainAxisSize: MainAxisSize.min,
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               Icon(Icons.business_center_outlined, size: 12, color: textDim),
//                               const SizedBox(width: 6),
//                               Text('Partner Portal', style: TextStyle(color: textDim, fontSize: 12, fontWeight: FontWeight.w600)),
//                             ],
//                           ),
//                         ),
//                       ),
//                       SizedBox(height: MediaQuery.of(context).padding.bottom + 32),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ),
//           _buildMenuButton(),
//           buildTrainerTopButton(),
//           _buildSlideMenu(),
//         ],
//       ),
//     );
//   }
// }
//
// // ─── Grid Painter ─────────────────────────────────────────────────────────────
// class _GridPainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     final paint = Paint()
//       ..color = const Color(0xFF7C3AED)
//       ..strokeWidth = 0.5
//       ..style = PaintingStyle.stroke;
//     const double spacing = 44;
//     for (double x = 0; x < size.width; x += spacing) {
//       canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
//     }
//     for (double y = 0; y < size.height; y += spacing) {
//       canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
//     }
//   }
//
//   @override
//   bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
// }
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:math' as math;
import 'package:newproject/InfoPage.dart';
import 'package:newproject/AboutUsPage.dart';
import 'package:newproject/SupportPage.dart';
import 'package:newproject/LoginPage.dart';
import 'package:newproject/SignupPage.dart';
import 'package:newproject/AdminLoginPage.dart';
import 'package:newproject/TrainerInquiryPage.dart';
import 'package:newproject/TrainerHomePage.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class WelcomePage extends StatefulWidget {
  @override
  _WelcomePageState createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage>
    with TickerProviderStateMixin {

  late AnimationController _scaleController;
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late AnimationController _rotationController;
  late AnimationController _pulseController;
  late AnimationController _breatheController;
  late AnimationController _glowController;
  late AnimationController _waveController;
  late AnimationController _menuController;
  late AnimationController _logoHintController;

  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;
  late Animation<Offset>  _slideAnimation;
  late Animation<double> _rotationAnimation;
  late Animation<double> _pulseAnimation;
  late Animation<double> _breatheAnimation;
  late Animation<double> _glowAnimation;
  late Animation<double> _waveAnimation;
  late Animation<double> _menuAnimation;
  late Animation<double> _overlayAnimation;
  late Animation<double> _logoHintAnimation;

  bool _isMenuOpen  = false;
  bool _isLoggingIn = false;

  static const Color logoGold     = Color(0xFFFFD700);
  static const Color logoNeonPink = Color(0xFFE84393);
  static const Color logoElectric = Color(0xFF0984E3);
  static const Color logoDeepPurp = Color(0xFF4834D4);
  static const Color logoBlue     = Color(0xFF00D4FF);

  static const Color bgPage       = Color(0xFFF7F5FF);
  static const Color bgMid        = Color(0xFFEFEBFF);
  static const Color bgAccent     = Color(0xFFE8E2FF);
  static const Color surfaceCard  = Color(0xFFFFFFFF);
  static const Color surfaceRaise = Color(0xFFF3F0FF);
  static const Color borderColor  = Color(0xFFDDD6FE);
  static const Color primaryPurple= Color(0xFF7C3AED);
  static const Color brightPurple = Color(0xFF9F6FF5);
  static const Color accentViolet = Color(0xFFB794F4);
  static const Color deepViolet   = Color(0xFF5B21B6);
  static const Color midViolet    = Color(0xFF6D28D9);
  static const Color textDark     = Color(0xFF1E1B2E);
  static const Color textMid      = Color(0xFF4C3D8F);
  static const Color textMuted    = Color(0xFF7C6FAF);
  static const Color textDim      = Color(0xFF9E94CC);

  @override
  void initState() {
    super.initState();

    _scaleController    = AnimationController(vsync: this, duration: const Duration(milliseconds: 1800));
    _fadeController     = AnimationController(vsync: this, duration: const Duration(milliseconds: 2000));
    _slideController    = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200));
    _rotationController = AnimationController(vsync: this, duration: const Duration(seconds: 30));
    _pulseController    = AnimationController(vsync: this, duration: const Duration(milliseconds: 3000));
    _breatheController  = AnimationController(vsync: this, duration: const Duration(milliseconds: 4000));
    _glowController     = AnimationController(vsync: this, duration: const Duration(milliseconds: 2500));
    _waveController     = AnimationController(vsync: this, duration: const Duration(milliseconds: 8000));
    _menuController     = AnimationController(vsync: this, duration: const Duration(milliseconds: 380));
    _logoHintController = AnimationController(vsync: this, duration: const Duration(milliseconds: 600));

    _scaleAnimation = CurvedAnimation(parent: _scaleController, curve: Curves.elasticOut);
    _fadeAnimation  = CurvedAnimation(parent: _fadeController,  curve: Curves.easeInOut);

    _slideAnimation = Tween<Offset>(begin: const Offset(0, 0.6), end: Offset.zero)
        .animate(CurvedAnimation(parent: _slideController, curve: Curves.easeOutCubic));

    _rotationAnimation = Tween<double>(begin: 0, end: 2 * math.pi)
        .animate(CurvedAnimation(parent: _rotationController, curve: Curves.linear));

    _pulseAnimation = Tween<double>(begin: 0.95, end: 1.15)
        .animate(CurvedAnimation(parent: _pulseController, curve: Curves.easeInOutSine));

    _breatheAnimation = Tween<double>(begin: 1.0, end: 1.3)
        .animate(CurvedAnimation(parent: _breatheController, curve: Curves.easeInOutCirc));

    _glowAnimation = Tween<double>(begin: 0.3, end: 1.0)
        .animate(CurvedAnimation(parent: _glowController, curve: Curves.easeInOutQuart));

    _waveAnimation = Tween<double>(begin: 0, end: 4 * math.pi)
        .animate(CurvedAnimation(parent: _waveController, curve: Curves.linear));

    _menuAnimation    = CurvedAnimation(parent: _menuController, curve: Curves.easeOutCubic);
    _overlayAnimation = CurvedAnimation(parent: _menuController, curve: Curves.easeOut);

    _logoHintAnimation = Tween<double>(begin: 1.0, end: 1.18)
        .animate(CurvedAnimation(parent: _logoHintController, curve: Curves.elasticOut));

    _startAnimations();
  }

  void _startAnimations() async {
    await Future.delayed(const Duration(milliseconds: 200));
    _scaleController.forward();
    await Future.delayed(const Duration(milliseconds: 300));
    _fadeController.forward();
    await Future.delayed(const Duration(milliseconds: 400));
    _slideController.forward();
    _rotationController.repeat();
    _pulseController.repeat(reverse: true);
    _breatheController.repeat(reverse: true);
    _glowController.repeat(reverse: true);
    _waveController.repeat();
  }

  void _openMenu() {
    HapticFeedback.lightImpact();
    setState(() => _isMenuOpen = true);
    _menuController.forward();
  }

  void _closeMenu() {
    _menuController.reverse().then((_) {
      if (mounted) setState(() => _isMenuOpen = false);
    });
  }

  // ─── HIDDEN TRAINER LOGIN ─────────────────────────────────────────────────
  // Queries the 'trainers' collection by email + uses Firebase Auth password
  void _onLogoLongPress() async {
    HapticFeedback.mediumImpact();
    _logoHintController.forward().then((_) => _logoHintController.reverse());

    // Show bottom sheet — returns {email, password} or null
    final result = await showModalBottomSheet<Map<String, String>>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _TrainerLoginSheet(),
    );

    if (result == null) return;

    final email    = result['email']    ?? '';
    final password = result['password'] ?? '';
    if (email.isEmpty || password.isEmpty) return;

    setState(() => _isLoggingIn = true);

    try {
      // 1. Sign in with Firebase Auth
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email.trim().toLowerCase(),
        password: password.trim(),
      );

      final uid = credential.user!.uid;

      // 2. Verify this email exists in the 'trainers' collection
      final query = await FirebaseFirestore.instance
          .collection('trainers')
          .where('email', isEqualTo: email.trim().toLowerCase())
          .limit(1)
          .get();

      if (query.docs.isEmpty) {
        // Not a trainer — sign out and show error
        await FirebaseAuth.instance.signOut();
        if (mounted) {
          _showError('This account is not registered as a trainer.');
        }
        return;
      }

      final trainerDoc  = query.docs.first;
      final trainerId   = trainerDoc.id;
      final trainerName = trainerDoc.data()['name'] ?? 'Trainer';
      final gymName     = trainerDoc.data()['gymName'] ?? '';

      if (!mounted) return;

      HapticFeedback.lightImpact();
      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          pageBuilder: (_, __, ___) => TrainerHomePage(
            trainerId:   trainerId,
          ),
          transitionsBuilder: (_, anim, __, child) =>
              FadeTransition(opacity: anim, child: child),
          transitionDuration: const Duration(milliseconds: 400),
        ),
      );
    } on FirebaseAuthException catch (e) {
      if (mounted) _showError(e.message ?? 'Login failed.');
    } catch (e) {
      if (mounted) _showError('Something went wrong. Please try again.');
    } finally {
      if (mounted) setState(() => _isLoggingIn = false);
    }
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: const Color(0xFFD03434),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  @override
  void dispose() {
    _scaleController.dispose();
    _fadeController.dispose();
    _slideController.dispose();
    _rotationController.dispose();
    _pulseController.dispose();
    _breatheController.dispose();
    _glowController.dispose();
    _waveController.dispose();
    _menuController.dispose();
    _logoHintController.dispose();
    super.dispose();
  }

  Widget buildEnhancedLogo() {
    return AnimatedBuilder(
      animation: Listenable.merge([
        _rotationAnimation, _pulseAnimation, _breatheAnimation,
        _glowAnimation, _logoHintAnimation,
      ]),
      builder: (context, child) {
        return Transform.scale(
          scale: _breatheAnimation.value * _logoHintAnimation.value,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 172, height: 172,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      primaryPurple.withOpacity(0.28 * _glowAnimation.value),
                      logoBlue.withOpacity(0.12 * _glowAnimation.value),
                      Colors.transparent,
                    ],
                    stops: const [0.0, 0.55, 1.0],
                  ),
                ),
              ),
              Container(
                width: 162, height: 162,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: accentViolet.withOpacity(0.12 * _glowAnimation.value),
                    width: 1,
                  ),
                ),
              ),
              Container(
                width: 150, height: 150,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      primaryPurple.withOpacity(0.95),
                      logoDeepPurp,
                      logoElectric,
                      logoBlue,
                    ],
                    stops: const [0.2, 0.5, 0.8, 1.0],
                  ),
                  boxShadow: [
                    BoxShadow(color: primaryPurple.withOpacity(_glowAnimation.value * 0.85), blurRadius: 55 * _glowAnimation.value, spreadRadius: 8 * _glowAnimation.value),
                    BoxShadow(color: logoBlue.withOpacity(_glowAnimation.value * 0.65), blurRadius: 75 * _glowAnimation.value, spreadRadius: 4 * _glowAnimation.value),
                    BoxShadow(color: logoNeonPink.withOpacity(0.16 * _glowAnimation.value), blurRadius: 40, spreadRadius: 2),
                    BoxShadow(color: Colors.black.withOpacity(0.6), blurRadius: 30, offset: const Offset(0, 16)),
                  ],
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Transform.rotate(
                      angle: _rotationAnimation.value,
                      child: Container(
                        width: 128, height: 128,
                        decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: logoGold.withOpacity(0.65), width: 2)),
                        child: Stack(
                          children: List.generate(8, (index) => Transform.rotate(
                            angle: (index * math.pi / 4),
                            child: Align(
                              alignment: Alignment.topCenter,
                              child: Container(
                                width: 5, height: 5,
                                margin: const EdgeInsets.only(top: 4),
                                decoration: BoxDecoration(shape: BoxShape.circle, color: logoGold, boxShadow: [BoxShadow(color: logoGold.withOpacity(0.9), blurRadius: 8)]),
                              ),
                            ),
                          )),
                        ),
                      ),
                    ),
                    Transform.rotate(angle: -_rotationAnimation.value * 0.7, child: Container(width: 98, height: 98, decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Colors.white.withOpacity(0.45), width: 1.5)))),
                    Transform.rotate(angle: _rotationAnimation.value * 0.4, child: Container(width: 78, height: 78, decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: logoNeonPink.withOpacity(0.28), width: 1)))),
                    Transform.scale(
                      scale: _pulseAnimation.value,
                      child: ShaderMask(
                        shaderCallback: (bounds) => const LinearGradient(colors: [Colors.white, logoGold, logoNeonPink, Colors.white], stops: [0.0, 0.3, 0.7, 1.0]).createShader(bounds),
                        child: _isLoggingIn
                            ? const SizedBox(width: 40, height: 40, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 3))
                            : const Icon(Icons.self_improvement_rounded, size: 64, color: Colors.white),
                      ),
                    ),
                    Positioned(
                      bottom: 15,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 4),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(colors: [logoGold, Color(0xFFFFB300)]),
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [BoxShadow(color: logoGold.withOpacity(0.7), blurRadius: 12)],
                        ),
                        child: const Text("ELITE", style: TextStyle(color: Color(0xFF1A0A00), fontSize: 8.5, fontWeight: FontWeight.w900, letterSpacing: 2.5)),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMenuButton() {
    return Positioned(
      top: MediaQuery.of(context).padding.top + 12,
      left: 20,
      child: AnimatedBuilder(
        animation: _glowAnimation,
        builder: (context, _) {
          return GestureDetector(
            onTap: _openMenu,
            child: Container(
              width: 46, height: 46,
              decoration: BoxDecoration(
                color: surfaceCard,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: borderColor, width: 1.5),
                boxShadow: [BoxShadow(color: primaryPurple.withOpacity(0.10 * _glowAnimation.value), blurRadius: 14, offset: const Offset(0, 4))],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [_menuLine(18), const SizedBox(height: 4), _menuLine(12), const SizedBox(height: 4), _menuLine(15)],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _menuLine(double width) => Container(
    width: width, height: 1.5,
    decoration: BoxDecoration(color: primaryPurple, borderRadius: BorderRadius.circular(2)),
  );

  Widget buildTrainerTopButton() {
    return Positioned(
      top: MediaQuery.of(context).padding.top + 12,
      right: 20,
      child: GestureDetector(
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => TrainerInquiryPage())),
        child: AnimatedBuilder(
          animation: _glowAnimation,
          builder: (context, child) {
            return Container(
              padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 16),
              decoration: BoxDecoration(
                color: surfaceCard,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: borderColor, width: 1.5),
                boxShadow: [BoxShadow(color: primaryPurple.withOpacity(0.10 * _glowAnimation.value), blurRadius: 14 * _glowAnimation.value, offset: const Offset(0, 4))],
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.fitness_center_rounded, size: 14, color: primaryPurple),
                  SizedBox(width: 7),
                  Text("Be a Trainer", style: TextStyle(color: primaryPurple, fontSize: 12, fontWeight: FontWeight.w700, letterSpacing: 0.4)),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildSlideMenu() {
    if (!_isMenuOpen) return const SizedBox.shrink();
    return AnimatedBuilder(
      animation: _menuAnimation,
      builder: (context, child) {
        return Stack(
          children: [
            GestureDetector(onTap: _closeMenu, child: Container(color: Colors.black.withOpacity(0.18 * _overlayAnimation.value))),
            Positioned(
              top: 0, left: 0, bottom: 0,
              width: MediaQuery.of(context).size.width * 0.78,
              child: Transform.translate(
                offset: Offset(-MediaQuery.of(context).size.width * 0.78 * (1 - _menuAnimation.value), 0),
                child: child,
              ),
            ),
          ],
        );
      },
      child: _buildMenuPanel(),
    );
  }

  Widget _buildMenuPanel() {
    return Container(
      decoration: const BoxDecoration(
        color: surfaceCard,
        borderRadius: BorderRadius.only(topRight: Radius.circular(28), bottomRight: Radius.circular(28)),
        boxShadow: [BoxShadow(color: Color(0x18000000), blurRadius: 40, offset: Offset(8, 0))],
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 20, 0),
              child: Row(
                children: [
                  Container(
                    width: 42, height: 42,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(colors: [primaryPurple, brightPurple], begin: Alignment.topLeft, end: Alignment.bottomRight),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.self_improvement_rounded, color: Colors.white, size: 22),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('EliteFit', style: TextStyle(color: textDark, fontSize: 17, fontWeight: FontWeight.w800, letterSpacing: 0.2)),
                      Text('Your fitness journey', style: TextStyle(color: textMuted, fontSize: 11.5, fontWeight: FontWeight.w500)),
                    ],
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: _closeMenu,
                    child: Container(
                      width: 36, height: 36,
                      decoration: BoxDecoration(color: bgMid, borderRadius: BorderRadius.circular(10), border: Border.all(color: borderColor, width: 1)),
                      child: const Icon(Icons.close_rounded, size: 16, color: textMid),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),
            Padding(
              padding: const EdgeInsets.only(left: 24, bottom: 8),
              child: Text('EXPLORE', style: TextStyle(color: textDim, fontSize: 10.5, fontWeight: FontWeight.w700, letterSpacing: 1.8)),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  _navItem(icon: Icons.info_outline_rounded, label: 'App Info', sublabel: 'About EliteFit & features', onTap: () { _closeMenu(); Future.delayed(const Duration(milliseconds: 320), () { Navigator.push(context, MaterialPageRoute(builder: (_) => InfoPage())); }); }),
                  _navItem(icon: Icons.groups_rounded, label: 'About Us', sublabel: 'Our team & mission', onTap: () { _closeMenu(); Future.delayed(const Duration(milliseconds: 320), () { Navigator.push(context, MaterialPageRoute(builder: (_) => AboutUsPage())); }); }),
                  _navItem(icon: Icons.headset_mic_rounded, label: 'Support', sublabel: 'Help centre & contact', onTap: () { _closeMenu(); Future.delayed(const Duration(milliseconds: 320), () { Navigator.push(context, MaterialPageRoute(builder: (_) => SupportPage())); }); }),
                  _navItem(icon: Icons.fitness_center_rounded, label: 'Become a Trainer', sublabel: 'Join our trainer network', onTap: () { _closeMenu(); Future.delayed(const Duration(milliseconds: 320), () { Navigator.push(context, MaterialPageRoute(builder: (_) => TrainerInquiryPage())); }); }, accent: true),
                ],
              ),
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Column(
                children: [
                  Divider(color: borderColor, height: 1),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(child: _menuButton(label: 'Log in', icon: Icons.login_rounded, isPrimary: false, onTap: () { _closeMenu(); Future.delayed(const Duration(milliseconds: 320), () { Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => LoginPage())); }); })),
                      const SizedBox(width: 10),
                      Expanded(child: _menuButton(label: 'Sign up', icon: Icons.person_add_rounded, isPrimary: true, onTap: () { _closeMenu(); Future.delayed(const Duration(milliseconds: 320), () { Navigator.push(context, MaterialPageRoute(builder: (_) => SignupPage())); }); })),
                    ],
                  ),
                  const SizedBox(height: 10),
                  GestureDetector(
                    onTap: () { _closeMenu(); Future.delayed(const Duration(milliseconds: 320), () { Navigator.push(context, MaterialPageRoute(builder: (_) => AdminLoginPage())); }); },
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 11),
                      decoration: BoxDecoration(color: bgMid, borderRadius: BorderRadius.circular(12), border: Border.all(color: borderColor)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.business_center_outlined, size: 13, color: textMuted),
                          const SizedBox(width: 6),
                          Text('Partner / Admin portal', style: TextStyle(color: textMuted, fontSize: 12, fontWeight: FontWeight.w600)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _navItem({required IconData icon, required String label, required String sublabel, required VoidCallback onTap, bool accent = false}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 6),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        decoration: BoxDecoration(
          color: accent ? primaryPurple.withOpacity(0.05) : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: accent ? primaryPurple.withOpacity(0.18) : Colors.transparent),
        ),
        child: Row(
          children: [
            Container(width: 38, height: 38, decoration: BoxDecoration(color: accent ? primaryPurple.withOpacity(0.10) : bgMid, borderRadius: BorderRadius.circular(11)), child: Icon(icon, size: 18, color: accent ? primaryPurple : textMid)),
            const SizedBox(width: 14),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(label, style: TextStyle(color: accent ? primaryPurple : textDark, fontSize: 14, fontWeight: FontWeight.w700)),
              const SizedBox(height: 1),
              Text(sublabel, style: const TextStyle(color: textMuted, fontSize: 11.5, fontWeight: FontWeight.w400)),
            ])),
            Icon(Icons.chevron_right_rounded, size: 16, color: textDim),
          ],
        ),
      ),
    );
  }

  Widget _menuButton({required String label, required IconData icon, required bool isPrimary, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          gradient: isPrimary ? const LinearGradient(colors: [primaryPurple, deepViolet], begin: Alignment.topLeft, end: Alignment.bottomRight) : null,
          color: isPrimary ? null : bgMid,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isPrimary ? Colors.transparent : borderColor),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 14, color: isPrimary ? Colors.white : textMid),
            const SizedBox(width: 6),
            Text(label, style: TextStyle(color: isPrimary ? Colors.white : textMid, fontSize: 13, fontWeight: FontWeight.w700)),
          ],
        ),
      ),
    );
  }

  Widget buildFloatingParticle(int index) {
    const colors = [primaryPurple, brightPurple, accentViolet, midViolet];
    return AnimatedBuilder(
      animation: Listenable.merge([_waveAnimation, _rotationAnimation]),
      builder: (context, child) {
        final w1 = math.sin(_waveAnimation.value + index * 0.5) * 50;
        final w2 = math.cos(_waveAnimation.value * 0.7 + index * 0.8) * 30;
        return Positioned(
          top:  80  + (index * 100).toDouble() + w1,
          left: 30  + (index * 80).toDouble()  + w2,
          child: Transform.rotate(
            angle: _rotationAnimation.value + index,
            child: Container(
              width: 5 + (index % 3) * 2, height: 5 + (index % 3) * 2,
              decoration: BoxDecoration(shape: BoxShape.circle, gradient: RadialGradient(colors: [colors[index % 4].withOpacity(0.35), Colors.transparent])),
            ),
          ),
        );
      },
    );
  }

  Widget _pill(IconData icon, String label, Color accent) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(color: accent.withOpacity(0.07), borderRadius: BorderRadius.circular(30), border: Border.all(color: accent.withOpacity(0.20), width: 1)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [Icon(icon, size: 12, color: accent), const SizedBox(width: 5), Text(label, style: TextStyle(color: accent, fontSize: 11, fontWeight: FontWeight.w600))]),
    );
  }

  Widget _statStrip() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 6),
      decoration: BoxDecoration(color: surfaceCard, borderRadius: BorderRadius.circular(18), border: Border.all(color: borderColor, width: 1), boxShadow: [BoxShadow(color: primaryPurple.withOpacity(0.06), blurRadius: 16, offset: const Offset(0, 4))]),
      child: Row(children: [_stat('10K+', 'Users'), _vertDivider(), _stat('500+', 'Trainers'), _vertDivider(), _stat('4.9★', 'Rating')]),
    );
  }

  Widget _stat(String value, String label) {
    return Expanded(child: Column(children: [
      Text(value, style: const TextStyle(color: primaryPurple, fontSize: 16, fontWeight: FontWeight.w800)),
      const SizedBox(height: 2),
      Text(label, style: const TextStyle(color: textMuted, fontSize: 11, fontWeight: FontWeight.w500)),
    ]));
  }

  Widget _vertDivider() => Container(width: 1, height: 28, color: borderColor);

  Widget _primaryButton({required String label, required IconData icon, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(color: surfaceCard, borderRadius: BorderRadius.circular(18), border: Border.all(color: borderColor, width: 1.5), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 12, offset: const Offset(0, 4))]),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(width: 28, height: 28, decoration: BoxDecoration(color: textDark.withOpacity(0.07), borderRadius: BorderRadius.circular(8)), child: Icon(icon, color: textDark, size: 15)),
            const SizedBox(width: 12),
            Text(label, style: const TextStyle(color: textDark, fontSize: 15, fontWeight: FontWeight.w800, letterSpacing: 2.5)),
          ],
        ),
      ),
    );
  }

  Widget _secondaryButton({required String label, required IconData icon, required VoidCallback onTap}) => _primaryButton(label: label, icon: icon, onTap: onTap);

  Widget _divider() {
    return Row(children: [
      Expanded(child: Container(height: 1, decoration: BoxDecoration(gradient: LinearGradient(colors: [Colors.transparent, borderColor])))),
      Padding(padding: const EdgeInsets.symmetric(horizontal: 14), child: Text('or', style: TextStyle(color: textDim, fontSize: 11))),
      Expanded(child: Container(height: 1, decoration: BoxDecoration(gradient: LinearGradient(colors: [borderColor, Colors.transparent])))),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgPage,
      body: Stack(
        children: [
          Container(decoration: const BoxDecoration(gradient: LinearGradient(colors: [bgPage, bgMid, bgAccent, bgMid, bgPage], begin: Alignment.topLeft, end: Alignment.bottomRight, stops: [0.0, 0.25, 0.5, 0.75, 1.0]))),
          Opacity(opacity: 0.03, child: CustomPaint(painter: _GridPainter(), size: Size.infinite)),
          Positioned(
            top: -160,
            left: MediaQuery.of(context).size.width * 0.5 - 210,
            child: AnimatedBuilder(
              animation: _glowAnimation,
              builder: (context, _) => Container(width: 420, height: 420, decoration: BoxDecoration(shape: BoxShape.circle, gradient: RadialGradient(colors: [primaryPurple.withOpacity(0.10 * _glowAnimation.value), Colors.transparent]))),
            ),
          ),
          Positioned(bottom: -80, right: -60, child: Container(width: 260, height: 260, decoration: BoxDecoration(shape: BoxShape.circle, gradient: RadialGradient(colors: [brightPurple.withOpacity(0.07), Colors.transparent])))),
          Positioned(bottom: -60, left: -60, child: Container(width: 200, height: 200, decoration: BoxDecoration(shape: BoxShape.circle, gradient: RadialGradient(colors: [deepViolet.withOpacity(0.06), Colors.transparent])))),
          ...List.generate(8, (i) => buildFloatingParticle(i)),
          SafeArea(
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: SlideTransition(
                position: _slideAnimation,
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 26),
                  child: Column(
                    children: [
                      const SizedBox(height: 80),

                      // ── HIDDEN: long-press logo to open trainer login ────
                      GestureDetector(
                        onLongPress: _onLogoLongPress,
                        child: buildEnhancedLogo(),
                      ),

                      const SizedBox(height: 20),
                      ShaderMask(
                        shaderCallback: (bounds) => const LinearGradient(colors: [primaryPurple, brightPurple, primaryPurple]).createShader(bounds),
                        child: const Text('E L I T E F I T', style: TextStyle(fontSize: 11, color: Colors.white, fontWeight: FontWeight.w900, letterSpacing: 6.0), textAlign: TextAlign.center),
                      ),
                      const SizedBox(height: 18),
                      const Text('Welcome to\nEliteFit', style: TextStyle(fontSize: 40, fontWeight: FontWeight.w900, color: textDark, letterSpacing: -0.5, height: 1.05), textAlign: TextAlign.center),
                      const SizedBox(height: 12),
                      Text('Transform your body.\nElevate your mind.', style: TextStyle(fontSize: 15, color: textMuted, fontWeight: FontWeight.w400, height: 1.55), textAlign: TextAlign.center),
                      const SizedBox(height: 6),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(width: 3, height: 3, decoration: BoxDecoration(shape: BoxShape.circle, color: textDim)),
                          const SizedBox(width: 8),
                          Text('Train Smarter  ·  Get Stronger  ·  Live Better', style: TextStyle(fontSize: 11, color: textDim, fontWeight: FontWeight.w600, letterSpacing: 1.0)),
                          const SizedBox(width: 8),
                          Container(width: 3, height: 3, decoration: BoxDecoration(shape: BoxShape.circle, color: textDim)),
                        ],
                      ),
                      const SizedBox(height: 24),
                      Wrap(
                        spacing: 8, runSpacing: 8, alignment: WrapAlignment.center,
                        children: [
                          _pill(Icons.psychology_rounded,   'AI Coaching',    accentViolet),
                          _pill(Icons.bolt_rounded,          'Smart Workouts', primaryPurple),
                          _pill(Icons.track_changes_rounded, 'Live Progress',  brightPurple),
                        ],
                      ),
                      const SizedBox(height: 24),
                      _statStrip(),
                      const SizedBox(height: 32),
                      _primaryButton(label: 'LOGIN', icon: Icons.login_rounded, onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => LoginPage()))),
                      const SizedBox(height: 12),
                      _divider(),
                      const SizedBox(height: 12),
                      _secondaryButton(label: 'SIGN UP', icon: Icons.person_add_rounded, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => SignupPage()))),
                      const SizedBox(height: 18),
                      GestureDetector(
                        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => AdminLoginPage())),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                          decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), border: Border.all(color: borderColor)),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.business_center_outlined, size: 12, color: textDim),
                              const SizedBox(width: 6),
                              Text('Partner Portal', style: TextStyle(color: textDim, fontSize: 12, fontWeight: FontWeight.w600)),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: MediaQuery.of(context).padding.bottom + 32),
                    ],
                  ),
                ),
              ),
            ),
          ),
          _buildMenuButton(),
          buildTrainerTopButton(),
          _buildSlideMenu(),
        ],
      ),
    );
  }
}

// ─── Trainer Login Bottom Sheet ───────────────────────────────────────────────
// Replace the _TrainerLoginSheet class in your WelcomePage.dart with this
class _TrainerLoginSheet extends StatefulWidget {
  @override
  _TrainerLoginSheetState createState() => _TrainerLoginSheetState();
}

class _TrainerLoginSheetState extends State<_TrainerLoginSheet> {
  final _emailController    = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscure = true;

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
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    Navigator.pop(context, {
      'email':    _emailController.text,
      'password': _passwordController.text,
    });
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      // Intercept back button — just close the sheet, don't bubble up
      onWillPop: () async {
        Navigator.pop(context); // close sheet only
        return false;           // don't propagate to ModeSelectionPage
      },
      child: Container(
        padding: EdgeInsets.only(
          left: 24,
          right: 24,
          top: 24,
          bottom: MediaQuery.of(context).viewInsets.bottom + 24,
        ),
        decoration: const BoxDecoration(
          color: surfaceCard,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Handle bar
            Center(
              child: Container(
                width: 40, height: 4,
                decoration: BoxDecoration(
                  color: borderColor,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Title row
            Row(
              children: [
                Container(
                  width: 38, height: 38,
                  decoration: BoxDecoration(
                    color: primaryPurple.withOpacity(0.10),
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: const Icon(
                    Icons.fitness_center_rounded,
                    color: primaryPurple,
                    size: 18,
                  ),
                ),
                const SizedBox(width: 12),
                const Text(
                  'Trainer Access',
                  style: TextStyle(
                    color: textDark,
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 6),

            const Text(
              'Sign in with your trainer credentials.',
              style: TextStyle(color: textMuted, fontSize: 13),
            ),

            const SizedBox(height: 20),

            // ── Email field ──────────────────────────────────────────
            TextField(
              controller: _emailController,
              autofocus: true,
              keyboardType: TextInputType.emailAddress,
              style: const TextStyle(color: textDark, fontSize: 14),
              decoration: InputDecoration(
                hintText: 'trainer@elitefit.com',
                hintStyle: const TextStyle(color: textDim, fontSize: 14),
                prefixIcon: const Icon(
                  Icons.mail_outline_rounded,
                  color: textMuted,
                  size: 20,
                ),
                filled: true,
                fillColor: bgPage,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: borderColor, width: 1.5),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: borderColor, width: 1.5),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: primaryPurple, width: 1.5),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 14,
                  horizontal: 16,
                ),
              ),
            ),

            const SizedBox(height: 10),

            // ── Password field ───────────────────────────────────────
            TextField(
              controller: _passwordController,
              obscureText: _obscure,
              style: const TextStyle(color: textDark, fontSize: 14),
              decoration: InputDecoration(
                hintText: '••••••••',
                hintStyle: const TextStyle(color: textDim, fontSize: 14),
                prefixIcon: const Icon(
                  Icons.lock_outline_rounded,
                  color: textMuted,
                  size: 20,
                ),
                suffixIcon: IconButton(
                  icon: Icon(
                    _obscure
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                    color: textDim,
                    size: 20,
                  ),
                  onPressed: () => setState(() => _obscure = !_obscure),
                ),
                filled: true,
                fillColor: bgPage,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: borderColor, width: 1.5),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: borderColor, width: 1.5),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: primaryPurple, width: 1.5),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 14,
                  horizontal: 16,
                ),
              ),
              onSubmitted: (_) => _submit(),
            ),

            const SizedBox(height: 14),

            // ── Login button ─────────────────────────────────────────
            GestureDetector(
              onTap: _submit,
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
                  boxShadow: [
                    BoxShadow(
                      color: primaryPurple.withOpacity(0.35),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.login_rounded, color: Colors.white, size: 18),
                    SizedBox(width: 8),
                    Text(
                      'LOGIN AS TRAINER',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 8),

            // ── Cancel ───────────────────────────────────────────────
            Center(
              child: GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 8),
                  child: Text(
                    'Cancel',
                    style: TextStyle(
                      color: textMuted,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
// ─── Grid Painter ─────────────────────────────────────────────────────────────
class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF7C3AED)
      ..strokeWidth = 0.5
      ..style = PaintingStyle.stroke;

    const double spacing = 44;

    for (double x = 0; x < size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}