import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:newproject/PersonalDetailsPage.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage>
    with SingleTickerProviderStateMixin {

  final _nameCtrl     = TextEditingController();
  final _contactCtrl  = TextEditingController();
  final _emailCtrl    = TextEditingController();
  final _passwordCtrl = TextEditingController();

  bool    _isLoading   = false;
  bool    _obscurePass = true;
  String? _activeField;

  late AnimationController _fadeCtrl;
  late Animation<double>   _fadeAnim;

  // ─── Light lavender palette — matches WelcomePage & ModeSelectionPage ─────
  static const Color bgPage        = Color(0xFFF7F5FF);
  static const Color bgMid         = Color(0xFFEFEBFF);
  static const Color bgAccent      = Color(0xFFE8E2FF);
  static const Color surfaceCard   = Color(0xFFFFFFFF);
  static const Color surfaceRaised = Color(0xFFF3F0FF);
  static const Color borderColor   = Color(0xFFDDD6FE);
  static const Color borderFocus   = Color(0xFFC4B5FD);
  static const Color primaryPurple = Color(0xFF7C3AED);
  static const Color brightPurple  = Color(0xFF9F6FF5);
  static const Color accentViolet  = Color(0xFFB794F4);
  static const Color deepViolet    = Color(0xFF5B21B6);
  static const Color midViolet     = Color(0xFF6D28D9);
  static const Color textDark      = Color(0xFF1E1B2E);
  static const Color textMid       = Color(0xFF4C3D8F);
  static const Color textMuted     = Color(0xFF7C6FAF);
  static const Color textDim       = Color(0xFF9E94CC);

  @override
  void initState() {
    super.initState();
    _fadeCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 600));
    _fadeAnim = CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeOut);
    _fadeCtrl.forward();
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _contactCtrl.dispose();
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    _fadeCtrl.dispose();
    super.dispose();
  }

  // ─── Register ─────────────────────────────────────────────────────────────

  Future<void> _register() async {
    final name     = _nameCtrl.text.trim();
    final contact  = _contactCtrl.text.trim();
    final email    = _emailCtrl.text.trim();
    final password = _passwordCtrl.text.trim();

    if (name.isEmpty || contact.isEmpty || email.isEmpty || password.isEmpty) {
      _snack('Please fill in all fields');
      return;
    }
    if (password.length < 6) {
      _snack('Password must be at least 6 characters');
      return;
    }

    setState(() => _isLoading = true);
    try {
      final cred = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);

      final uid = cred.user?.uid;
      await FirebaseFirestore.instance.collection('users').doc(uid).set({
        'name':      name,
        'contact':   contact,
        'email':     email,
        'createdAt': FieldValue.serverTimestamp(),
      });

      // Save FCM token
      final token = await FirebaseMessaging.instance.getToken();
      if (token != null && uid != null) {
        await FirebaseFirestore.instance
            .collection('users')
            .doc(uid)
            .set({'fcmToken': token}, SetOptions(merge: true));
      }

      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
              builder: (_) => const PersonalDetailsPage(isOnboarding: true)),
        );
      }
    } on FirebaseAuthException catch (e) {
      _snack(_authError(e.code));
    } catch (_) {
      _snack('Something went wrong. Please try again.');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  String _authError(String code) {
    switch (code) {
      case 'email-already-in-use':   return 'An account with this email already exists.';
      case 'invalid-email':          return 'Please enter a valid email address.';
      case 'weak-password':          return 'Password is too weak. Use at least 6 characters.';
      case 'network-request-failed': return 'No internet connection. Please try again.';
      default:                       return 'Signup failed. Please try again.';
    }
  }

  void _snack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Row(children: [
        const Icon(Icons.info_outline_rounded, color: Colors.white, size: 16),
        const SizedBox(width: 10),
        Expanded(child: Text(msg,
            style: const TextStyle(fontSize: 13, color: Colors.white))),
      ]),
      backgroundColor: primaryPurple,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
    ));
  }

  // ─── Build ────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgPage,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: _isLoading
            ? const SizedBox.shrink()
            : IconButton(
          icon: Container(
            width: 36, height: 36,
            decoration: BoxDecoration(
              color: surfaceCard,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: borderColor, width: 1.5),
              boxShadow: [
                BoxShadow(
                  color: primaryPurple.withOpacity(0.06),
                  blurRadius: 8, offset: const Offset(0, 2),
                ),
              ],
            ),
            child: const Icon(Icons.arrow_back_ios_new_rounded,
                color: textDark, size: 14),
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [bgPage, bgMid, bgAccent, bgMid, bgPage],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            stops: [0.0, 0.25, 0.5, 0.75, 1.0],
          ),
        ),
        child: Stack(
          children: [
            // Top purple halo — soft on light bg
            Positioned(
              top: -140,
              left: MediaQuery.of(context).size.width * 0.5 - 200,
              child: Container(
                width: 400, height: 400,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(colors: [
                    primaryPurple.withOpacity(0.09),
                    Colors.transparent,
                  ]),
                ),
              ),
            ),
            // Bottom orb
            Positioned(
              bottom: -80, right: -60,
              child: Container(
                width: 260, height: 260,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(colors: [
                    brightPurple.withOpacity(0.07),
                    Colors.transparent,
                  ]),
                ),
              ),
            ),

            // Main content
            SafeArea(
              child: FadeTransition(
                opacity: _fadeAnim,
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(24, 8, 24, 40),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 12),

                      // ── Header ───────────────────────────────────────
                      Center(
                        child: Column(
                          children: [
                            // Icon
                            Container(
                              width: 72, height: 72,
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [primaryPurple, deepViolet],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: [
                                  BoxShadow(
                                    color: primaryPurple.withOpacity(0.30),
                                    blurRadius: 20,
                                    offset: const Offset(0, 8),
                                  ),
                                ],
                              ),
                              child: const Icon(
                                  Icons.person_add_alt_1_rounded,
                                  color: Colors.white, size: 32),
                            ),
                            const SizedBox(height: 16),

                            // Wordmark
                            ShaderMask(
                              shaderCallback: (bounds) => const LinearGradient(
                                colors: [primaryPurple, brightPurple, primaryPurple],
                              ).createShader(bounds),
                              child: const Text(
                                'E L I T E F I T',
                                style: TextStyle(
                                  fontSize: 10,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 5.5,
                                ),
                              ),
                            ),
                            const SizedBox(height: 10),

                            const Text(
                              'Create Account',
                              style: TextStyle(
                                fontSize: 30,
                                color: textDark,
                                fontWeight: FontWeight.w900,
                                letterSpacing: -0.3,
                                height: 1.1,
                              ),
                            ),
                            const SizedBox(height: 6),
                            const Text(
                              'Join EliteFit and start your journey',
                              style: TextStyle(
                                fontSize: 13.5,
                                color: textMuted,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 32),

                      // ── Form card ─────────────────────────────────────
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: surfaceCard,
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(color: borderColor, width: 1.2),
                          boxShadow: [
                            BoxShadow(
                              color: primaryPurple.withOpacity(0.07),
                              blurRadius: 20,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Section — Personal
                            _sectionLabel('Personal Info'),
                            const SizedBox(height: 10),
                            _field(
                              label: 'Full Name',
                              controller: _nameCtrl,
                              icon: Icons.person_outline_rounded,
                              hint: 'e.g. Alex Johnson',
                              fieldKey: 'name',
                            ),
                            const SizedBox(height: 10),
                            _field(
                              label: 'Contact Number',
                              controller: _contactCtrl,
                              icon: Icons.phone_outlined,
                              hint: '+1 555 0123',
                              fieldKey: 'contact',
                              keyboardType: TextInputType.phone,
                            ),

                            const SizedBox(height: 20),

                            // Divider between sections
                            Container(
                              height: 1,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(colors: [
                                  Colors.transparent,
                                  borderColor,
                                  Colors.transparent,
                                ]),
                              ),
                            ),

                            const SizedBox(height: 20),

                            // Section — Account
                            _sectionLabel('Account Details'),
                            const SizedBox(height: 10),
                            _field(
                              label: 'Email Address',
                              controller: _emailCtrl,
                              icon: Icons.email_outlined,
                              hint: 'your@email.com',
                              fieldKey: 'email',
                              keyboardType: TextInputType.emailAddress,
                            ),
                            const SizedBox(height: 10),
                            _field(
                              label: 'Password',
                              controller: _passwordCtrl,
                              icon: Icons.lock_outline_rounded,
                              hint: 'Min. 6 characters',
                              fieldKey: 'password',
                              obscure: _obscurePass,
                              suffix: GestureDetector(
                                onTap: () => setState(
                                        () => _obscurePass = !_obscurePass),
                                child: Padding(
                                  padding: const EdgeInsets.only(right: 14),
                                  child: Icon(
                                    _obscurePass
                                        ? Icons.visibility_off_outlined
                                        : Icons.visibility_outlined,
                                    color: textMuted, size: 18,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      // ── Sign up button ────────────────────────────────
                      GestureDetector(
                        onTap: _isLoading ? null : _register,
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 18),
                          decoration: BoxDecoration(
                            gradient: _isLoading
                                ? LinearGradient(colors: [
                              borderColor,
                              borderColor,
                            ])
                                : const LinearGradient(
                              colors: [primaryPurple, deepViolet],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                              color: _isLoading
                                  ? borderColor
                                  : brightPurple.withOpacity(0.30),
                            ),
                            boxShadow: _isLoading
                                ? []
                                : [
                              BoxShadow(
                                color: primaryPurple.withOpacity(0.32),
                                blurRadius: 18,
                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),
                          child: _isLoading
                              ? Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(
                                width: 18, height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor:
                                  AlwaysStoppedAnimation(primaryPurple),
                                ),
                              ),
                              const SizedBox(width: 12),
                              const Text(
                                'Creating account...',
                                style: TextStyle(
                                  color: textMuted,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          )
                              : const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.person_add_rounded,
                                  color: Colors.white, size: 18),
                              SizedBox(width: 10),
                              Text(
                                'SIGN UP',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 2.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // ── Divider ───────────────────────────────────────
                      Row(children: [
                        Expanded(child: Container(
                            height: 1,
                            decoration: BoxDecoration(
                                gradient: LinearGradient(colors: [
                                  Colors.transparent, borderColor,
                                ])))),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          child: Text('or',
                              style: TextStyle(color: textDim, fontSize: 11)),
                        ),
                        Expanded(child: Container(
                            height: 1,
                            decoration: BoxDecoration(
                                gradient: LinearGradient(colors: [
                                  borderColor, Colors.transparent,
                                ])))),
                      ]),

                      const SizedBox(height: 20),

                      // ── Login link ────────────────────────────────────
                      Center(
                        child: GestureDetector(
                          onTap: _isLoading ? null : () => Navigator.pop(context),
                          child: RichText(
                            text: TextSpan(
                              text: 'Already have an account?  ',
                              style: const TextStyle(
                                color: textMuted,
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                              ),
                              children: [
                                TextSpan(
                                  text: 'Log in',
                                  style: TextStyle(
                                    color: _isLoading ? textDim : primaryPurple,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                    decoration: TextDecoration.underline,
                                    decorationColor: primaryPurple,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      // ── Terms ─────────────────────────────────────────
                      Center(
                        child: Text(
                          'By signing up you agree to our Terms & Privacy Policy',
                          style: const TextStyle(
                            color: textDim, fontSize: 11,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── Widgets ──────────────────────────────────────────────────────────────

  Widget _sectionLabel(String label) => Padding(
    padding: const EdgeInsets.only(left: 2, bottom: 2),
    child: Text(
      label.toUpperCase(),
      style: const TextStyle(
        color: textDim,
        fontSize: 10.5,
        fontWeight: FontWeight.w700,
        letterSpacing: 1.4,
      ),
    ),
  );

  Widget _field({
    required String label,
    required TextEditingController controller,
    required IconData icon,
    required String hint,
    required String fieldKey,
    bool obscure = false,
    Widget? suffix,
    TextInputType keyboardType = TextInputType.text,
  }) {
    final focused = _activeField == fieldKey;
    return Focus(
      onFocusChange: (f) =>
          setState(() => _activeField = f ? fieldKey : null),
      child: TextField(
        controller: controller,
        obscureText: obscure,
        enabled: !_isLoading,
        keyboardType: keyboardType,
        style: const TextStyle(
          color: textDark,
          fontSize: 14.5,
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          hintStyle: TextStyle(
              color: textDim.withOpacity(0.7), fontSize: 13),
          labelStyle: TextStyle(
            color: focused ? primaryPurple : textMuted,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
          prefixIcon: Container(
            margin: const EdgeInsets.all(10),
            width: 32, height: 32,
            decoration: BoxDecoration(
              color: focused
                  ? primaryPurple.withOpacity(0.10)
                  : bgMid,
              borderRadius: BorderRadius.circular(9),
            ),
            child: Icon(icon,
                color: focused ? primaryPurple : textMuted,
                size: 16),
          ),
          suffixIcon: suffix,
          filled: true,
          fillColor: _isLoading ? bgMid : surfaceCard,
          contentPadding: const EdgeInsets.symmetric(
              horizontal: 16, vertical: 15),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: borderColor, width: 1.2),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: primaryPurple, width: 1.5),
          ),
          disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(
                color: borderColor.withOpacity(0.5), width: 1),
          ),
        ),
      ),
    );
  }
}