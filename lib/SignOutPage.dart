// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:newproject/LoginPage.dart';
//
// class SignOutPage extends StatefulWidget {
//   @override
//   _SignOutPageState createState() => _SignOutPageState();
// }
//
// class _SignOutPageState extends State<SignOutPage> {
//   bool _isLoading = false;
//
//   void signOutUser(BuildContext context) async {
//     setState(() {
//       _isLoading = true;
//     });
//
//     try {
//       await FirebaseAuth.instance.signOut();
//       Navigator.push(
//         context,
//         MaterialPageRoute(builder: (_) => LoginPage()),
//             // This removes all previous routes
//       );
//     } catch (e) {
//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text('Sign out failed: ${e.toString()}'),
//             backgroundColor: Colors.red.shade600,
//             behavior: SnackBarBehavior.floating,
//           ),
//         );
//       }
//     } finally {
//       if (mounted) {
//         setState(() {
//           _isLoading = false;
//         });
//       }
//     }
//   }
//
//   void cancelSignOut(BuildContext context) {
//     Navigator.pop(context);
//   }
//
//   ButtonStyle get primaryButtonStyle => ElevatedButton.styleFrom(
//     padding: EdgeInsets.symmetric(vertical: 16, horizontal: 60),
//     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
//     elevation: 15,
//     shadowColor: Colors.black.withOpacity(0.3),
//   );
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       extendBodyBehindAppBar: true,
//       appBar: AppBar(
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         leading: BackButton(
//           color: Colors.white,
//           onPressed: _isLoading ? null : () => Navigator.pop(context),
//         ),
//       ),
//       body: SafeArea(
//         child: Container(
//           decoration: BoxDecoration(
//             gradient: RadialGradient(
//               center: Alignment.topLeft,
//               radius: 1.5,
//               colors: [
//                 Colors.blue.shade900,
//                 Colors.indigo.shade600,
//                 Colors.purple.shade400
//               ],
//             ),
//           ),
//           child: Center(
//             child: SingleChildScrollView(
//               padding: EdgeInsets.symmetric(horizontal: 30, vertical: 80),
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   // Sign out icon with animation
//                   AnimatedContainer(
//                     duration: Duration(milliseconds: 300),
//                     child: Icon(
//                       Icons.logout_rounded,
//                       size: 90,
//                       color: Colors.yellowAccent.shade700,
//                       semanticLabel: 'Sign out icon',
//                     ),
//                   ),
//                   SizedBox(height: 30),
//
//                   // Title
//                   Text(
//                     "Sign Out",
//                     style: TextStyle(
//                       fontSize: 34,
//                       color: Colors.white,
//                       fontWeight: FontWeight.bold,
//                       letterSpacing: 1.2,
//                     ),
//                   ),
//                   SizedBox(height: 20),
//
//                   // Subtitle
//                   Text(
//                     "Are you sure you want to sign out of EliteFit?",
//                     style: TextStyle(
//                       fontSize: 16,
//                       color: Colors.white70,
//                       height: 1.4,
//                     ),
//                     textAlign: TextAlign.center,
//                   ),
//                   SizedBox(height: 40),
//
//                   // Sign Out Button
//                   SizedBox(
//                     width: double.infinity,
//                     child: ElevatedButton(
//                       onPressed: _isLoading ? null : () => signOutUser(context),
//                       style: primaryButtonStyle.copyWith(
//                         backgroundColor: MaterialStateProperty.resolveWith<Color>(
//                               (Set<MaterialState> states) {
//                             if (states.contains(MaterialState.disabled)) {
//                               return Colors.grey.shade600;
//                             }
//                             return Colors.red.shade600;
//                           },
//                         ),
//                       ),
//                       child: _isLoading
//                           ? Row(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           SizedBox(
//                             height: 20,
//                             width: 20,
//                             child: CircularProgressIndicator(
//                               strokeWidth: 2,
//                               valueColor: AlwaysStoppedAnimation<Color>(
//                                 Colors.white,
//                               ),
//                             ),
//                           ),
//                           SizedBox(width: 12),
//                           Text(
//                             "Signing Out...",
//                             style: TextStyle(
//                               color: Colors.white,
//                               fontSize: 18,
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                         ],
//                       )
//                           : Text(
//                         "Yes, Sign Out",
//                         style: TextStyle(
//                           color: Colors.white,
//                           fontSize: 18,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                     ),
//                   ),
//                   SizedBox(height: 15),
//
//                   // Cancel Button
//                   SizedBox(
//                     width: double.infinity,
//                     child: ElevatedButton(
//                       onPressed: _isLoading ? null : () => cancelSignOut(context),
//                       style: primaryButtonStyle.copyWith(
//                         backgroundColor: MaterialStateProperty.resolveWith<Color>(
//                               (Set<MaterialState> states) {
//                             if (states.contains(MaterialState.disabled)) {
//                               return Colors.grey.shade400;
//                             }
//                             return Colors.yellowAccent.shade700;
//                           },
//                         ),
//                       ),
//                       child: Text(
//                         "Cancel",
//                         style: TextStyle(
//                           color: _isLoading ? Colors.grey.shade600 : Colors.black,
//                           fontSize: 18,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                     ),
//                   ),
//
//                   // Additional spacing for better visual balance
//                   SizedBox(height: 20),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:newproject/LoginPage.dart';
//
// class SignOutPage extends StatefulWidget {
//   @override
//   _SignOutPageState createState() => _SignOutPageState();
// }
//
// class _SignOutPageState extends State<SignOutPage> {
//   bool _isLoading = false;
//
//   void signOutUser(BuildContext context) async {
//     setState(() {
//       _isLoading = true;
//     });
//
//     try {
//       await FirebaseAuth.instance.signOut();
//
//       // Clear the navigation stack and go to LoginPage
//       Navigator.push(
//         context,
//         MaterialPageRoute(builder: (_) => LoginPage()),
//         // This removes all previous routes
//       );
//     } catch (e) {
//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text('Sign out failed: ${e.toString()}'),
//             backgroundColor: Colors.red.shade600,
//             behavior: SnackBarBehavior.floating,
//           ),
//         );
//       }
//     } finally {
//       if (mounted) {
//         setState(() {
//           _isLoading = false;
//         });
//       }
//     }
//   }
//
//   void cancelSignOut(BuildContext context) {
//     Navigator.pop(context);
//   }
//
//   ButtonStyle get primaryButtonStyle => ElevatedButton.styleFrom(
//     padding: EdgeInsets.symmetric(vertical: 16, horizontal: 60),
//     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
//     elevation: 15,
//     shadowColor: Colors.black.withOpacity(0.3),
//   );
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       extendBodyBehindAppBar: true,
//       appBar: AppBar(
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         leading: BackButton(
//           color: Colors.white,
//           onPressed: _isLoading ? null : () => Navigator.pop(context),
//         ),
//       ),
//       body: SafeArea(
//         child: Container(
//           decoration: BoxDecoration(
//             gradient: RadialGradient(
//               center: Alignment.topLeft,
//               radius: 1.5,
//               colors: [
//                 Colors.blue.shade900,
//                 Colors.indigo.shade600,
//                 Colors.purple.shade400
//               ],
//             ),
//           ),
//           child: Center(
//             child: SingleChildScrollView(
//               padding: EdgeInsets.symmetric(horizontal: 30, vertical: 80),
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   // Sign out icon with animation
//                   AnimatedContainer(
//                     duration: Duration(milliseconds: 300),
//                     child: Icon(
//                       Icons.logout_rounded,
//                       size: 90,
//                       color: Colors.yellowAccent.shade700,
//                       semanticLabel: 'Sign out icon',
//                     ),
//                   ),
//                   SizedBox(height: 30),
//
//                   // Title
//                   Text(
//                     "Sign Out",
//                     style: TextStyle(
//                       fontSize: 34,
//                       color: Colors.white,
//                       fontWeight: FontWeight.bold,
//                       letterSpacing: 1.2,
//                     ),
//                   ),
//                   SizedBox(height: 20),
//
//                   // Subtitle
//                   Text(
//                     "Are you sure you want to sign out of EliteFit?",
//                     style: TextStyle(
//                       fontSize: 16,
//                       color: Colors.white70,
//                       height: 1.4,
//                     ),
//                     textAlign: TextAlign.center,
//                   ),
//                   SizedBox(height: 40),
//
//                   // Sign Out Button
//                   SizedBox(
//                     width: double.infinity,
//                     child: ElevatedButton(
//                       onPressed: _isLoading ? null : () => signOutUser(context),
//                       style: primaryButtonStyle.copyWith(
//                         backgroundColor: MaterialStateProperty.resolveWith<Color>(
//                               (Set<MaterialState> states) {
//                             if (states.contains(MaterialState.disabled)) {
//                               return Colors.grey.shade600;
//                             }
//                             return Colors.red.shade600;
//                           },
//                         ),
//                       ),
//                       child: _isLoading
//                           ? Row(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           SizedBox(
//                             height: 20,
//                             width: 20,
//                             child: CircularProgressIndicator(
//                               strokeWidth: 2,
//                               valueColor: AlwaysStoppedAnimation<Color>(
//                                 Colors.white,
//                               ),
//                             ),
//                           ),
//                           SizedBox(width: 12),
//                           Text(
//                             "Signing Out...",
//                             style: TextStyle(
//                               color: Colors.white,
//                               fontSize: 18,
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                         ],
//                       )
//                           : Text(
//                         "Yes, Sign Out",
//                         style: TextStyle(
//                           color: Colors.white,
//                           fontSize: 18,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                     ),
//                   ),
//                   SizedBox(height: 15),
//
//                   // Cancel Button
//                   SizedBox(
//                     width: double.infinity,
//                     child: ElevatedButton(
//                       onPressed: _isLoading ? null : () => cancelSignOut(context),
//                       style: primaryButtonStyle.copyWith(
//                         backgroundColor: MaterialStateProperty.resolveWith<Color>(
//                               (Set<MaterialState> states) {
//                             if (states.contains(MaterialState.disabled)) {
//                               return Colors.grey.shade400;
//                             }
//                             return Colors.yellowAccent.shade700;
//                           },
//                         ),
//                       ),
//                       child: Text(
//                         "Cancel",
//                         style: TextStyle(
//                           color: _isLoading ? Colors.grey.shade600 : Colors.black,
//                           fontSize: 18,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                     ),
//                   ),
//
//                   // Additional spacing for better visual balance
//                   SizedBox(height: 20),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:newproject/LoginPage.dart';

class SignOutPage extends StatefulWidget {
  const SignOutPage({Key? key}) : super(key: key);

  @override
  _SignOutPageState createState() => _SignOutPageState();
}

class _SignOutPageState extends State<SignOutPage> with SingleTickerProviderStateMixin {
  bool _isLoading = false;
  late AnimationController _animController;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;

  // Theme Colors
  static const Color primaryPurple = Color(0xFF6C5CE7);
  static const Color deepPurple = Color(0xFF4834D4);
  static const Color lightPurple = Color(0xFFA29BFE);
  static const Color bgWhite = Color(0xFFF8F7FF);
  static const Color cardWhite = Colors.white;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _fadeAnim = CurvedAnimation(parent: _animController, curve: Curves.easeIn);
    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _animController, curve: Curves.easeOut));
    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  void signOutUser() async {
    setState(() => _isLoading = true);
    try {
      await FirebaseAuth.instance.signOut();
      if (mounted) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => LoginPage()),
              (route) => false,
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Sign out failed: ${e.toString()}'),
            backgroundColor: Colors.red.shade600,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgWhite,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: GestureDetector(
          onTap: _isLoading ? null : () => Navigator.pop(context),
          child: Container(
            margin: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: primaryPurple.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.arrow_back_ios_rounded, color: primaryPurple, size: 20),
          ),
        ),
      ),
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnim,
          child: SlideTransition(
            position: _slideAnim,
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
              child: Column(
                children: [
                  const SizedBox(height: 30),

                  // Icon Circle
                  Container(
                    width: 130,
                    height: 130,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const LinearGradient(
                        colors: [primaryPurple, deepPurple],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: primaryPurple.withOpacity(0.35),
                          blurRadius: 30,
                          spreadRadius: 5,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.logout_rounded,
                      size: 60,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 36),

                  // Title
                  const Text(
                    "Sign Out",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF2D3436),
                      letterSpacing: 0.5,
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Subtitle
                  Text(
                    "Are you sure you want to\nsign out of EliteFit?",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey.shade500,
                      height: 1.6,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 40),

                  // Card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(28),
                    decoration: BoxDecoration(
                      color: cardWhite,
                      borderRadius: BorderRadius.circular(28),
                      boxShadow: [
                        BoxShadow(
                          color: primaryPurple.withOpacity(0.08),
                          blurRadius: 30,
                          spreadRadius: 5,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        // Warning Row
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: primaryPurple.withOpacity(0.07),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: primaryPurple.withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Icon(Icons.info_outline_rounded,
                                    color: primaryPurple, size: 22),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  "You'll need to log in again to access your account.",
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.grey.shade600,
                                    height: 1.4,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 24),

                        // Sign Out Button
                        SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: ElevatedButton(
                            onPressed: _isLoading ? null : signOutUser,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.deepPurpleAccent.shade100,
                              disabledBackgroundColor: Colors.grey.shade300,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            child: _isLoading
                                ? const SizedBox(
                              width: 22,
                              height: 22,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.5,
                                color: Colors.white,
                              ),
                            )
                                : const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.logout_rounded,
                                    color: Colors.white, size: 20),
                                SizedBox(width: 10),
                                Text(
                                  "Yes, Sign Out",
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 14),

                        // Cancel Button
                        SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: ElevatedButton(
                            onPressed: _isLoading ? null : () => Navigator.pop(context),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: primaryPurple.withOpacity(0.1),
                              disabledBackgroundColor: Colors.grey.shade100,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            child: const Text(
                              "Cancel",
                              style: TextStyle(
                                fontSize: 16,
                                color: primaryPurple,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}