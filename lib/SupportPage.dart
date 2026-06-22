import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class SupportPage extends StatefulWidget {
  const SupportPage({super.key});

  @override
  State<SupportPage> createState() => _SupportPageState();
}

class _SupportPageState extends State<SupportPage>
    with SingleTickerProviderStateMixin {

  final _messageCtrl = TextEditingController();
  final _formKey     = GlobalKey<FormState>();
  bool  _isLoading   = false;

  // ── Safe animation (no late) ──────────────────────────────────────────────
  AnimationController? _fadeCtrl;
  Animation<double> _fadeAnim = const AlwaysStoppedAnimation(1.0);

  // ─── Light lavender palette ───────────────────────────────────────────────
  static const Color bgPage        = Color(0xFFF7F5FF);
  static const Color bgMid         = Color(0xFFEFEBFF);
  static const Color bgAccent      = Color(0xFFE8E2FF);
  static const Color surfaceCard   = Color(0xFFFFFFFF);
  static const Color surfaceRaised = Color(0xFFF3F0FF);
  static const Color borderColor   = Color(0xFFDDD6FE);
  static const Color primaryPurple = Color(0xFF7C3AED);
  static const Color brightPurple  = Color(0xFF9F6FF5);
  static const Color accentViolet  = Color(0xFFB794F4);
  static const Color deepViolet    = Color(0xFF5B21B6);
  static const Color textDark      = Color(0xFF1E1B2E);
  static const Color textMid       = Color(0xFF4C3D8F);
  static const Color textMuted     = Color(0xFF7C6FAF);
  static const Color textDim       = Color(0xFF9E94CC);

  @override
  void initState() {
    super.initState();
    _fadeCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 700));
    _fadeAnim = CurvedAnimation(parent: _fadeCtrl!, curve: Curves.easeOut);
    _fadeCtrl!.forward();
  }

  @override
  void dispose() {
    _messageCtrl.dispose();
    _fadeCtrl?.dispose();
    super.dispose();
  }

  // ─── Build ────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgPage,
      appBar: AppBar(
        title: const Text('Support Centre',
            style: TextStyle(color: Colors.white,
                fontWeight: FontWeight.w700, fontSize: 18)),
        backgroundColor: primaryPurple,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: Container(
            width: 34, height: 34,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(9),
            ),
            child: const Icon(Icons.arrow_back_ios_new_rounded,
                color: Colors.white, size: 14),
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
        child: FadeTransition(
          opacity: _fadeAnim,
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _welcomeCard(),
                const SizedBox(height: 24),
                _quickActionsSection(),
                const SizedBox(height: 24),
                _contactForm(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ─── Welcome card ─────────────────────────────────────────────────────────

  Widget _welcomeCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [primaryPurple, deepViolet],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: primaryPurple.withOpacity(0.28),
            blurRadius: 20, offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44, height: 44,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.18),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.headset_mic_rounded,
                color: Colors.white, size: 22),
          ),
          const SizedBox(height: 14),
          const Text("We're here to help!",
              style: TextStyle(color: Colors.white, fontSize: 22,
                  fontWeight: FontWeight.w900)),
          const SizedBox(height: 6),
          Text(
            'Get instant support or send us a message.\nWe typically respond within 24 hours.',
            style: TextStyle(
                color: Colors.white.withOpacity(0.82),
                fontSize: 13.5, height: 1.5),
          ),
        ],
      ),
    );
  }

  // ─── Quick actions ────────────────────────────────────────────────────────

  Widget _quickActionsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Quick Actions',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700,
                color: textDark, letterSpacing: 0.2)),
        const SizedBox(height: 14),
        Row(children: [
          Expanded(child: _actionCard('FAQ', 'Common questions',
              Icons.quiz_outlined, _showFAQDialog)),
          const SizedBox(width: 12),
          Expanded(child: _actionCard('Rate App', 'Share feedback',
              Icons.star_outline_rounded, _handleAppStoreTap)),
        ]),
        const SizedBox(height: 12),
        Row(children: [
          Expanded(child: _actionCard('Email Us', 'Direct contact',
              Icons.email_outlined, _handleEmailTap)),
          const SizedBox(width: 12),
          Expanded(child: _actionCard('Call Us', '24/7 hotline',
              Icons.phone_outlined, _handlePhoneTap)),
        ]),
      ],
    );
  }

  Widget _actionCard(String title, String sub, IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: surfaceCard,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: borderColor, width: 1.2),
          boxShadow: [
            BoxShadow(color: primaryPurple.withOpacity(0.06),
                blurRadius: 12, offset: const Offset(0, 3)),
          ],
        ),
        child: Column(children: [
          Container(
            width: 44, height: 44,
            decoration: BoxDecoration(
              color: primaryPurple.withOpacity(0.10),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: primaryPurple, size: 20),
          ),
          const SizedBox(height: 10),
          Text(title, style: const TextStyle(fontWeight: FontWeight.w700,
              fontSize: 13, color: textDark), textAlign: TextAlign.center),
          const SizedBox(height: 3),
          Text(sub, style: const TextStyle(color: textMuted, fontSize: 11),
              textAlign: TextAlign.center),
        ]),
      ),
    );
  }

  // ─── Contact form ─────────────────────────────────────────────────────────

  Widget _contactForm() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: surfaceCard,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: borderColor, width: 1.2),
        boxShadow: [
          BoxShadow(color: primaryPurple.withOpacity(0.06),
              blurRadius: 16, offset: const Offset(0, 4)),
        ],
      ),
      child: Form(
        key: _formKey,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          // Header
          Row(children: [
            Container(width: 40, height: 40,
              decoration: BoxDecoration(
                color: primaryPurple.withOpacity(0.10),
                borderRadius: BorderRadius.circular(11),
              ),
              child: const Icon(Icons.message_outlined,
                  color: primaryPurple, size: 20),
            ),
            const SizedBox(width: 12),
            const Text('Send us a message',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700,
                    color: textDark)),
          ]),

          const SizedBox(height: 14),
          Container(height: 1,
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [
                  Colors.transparent, borderColor, Colors.transparent,
                ]),
              )),
          const SizedBox(height: 16),

          // Text area
          TextFormField(
            controller: _messageCtrl,
            maxLines: 6,
            maxLength: 500,
            style: const TextStyle(color: textDark, fontSize: 14),
            validator: (v) {
              if (v == null || v.trim().isEmpty) return 'Please enter your message';
              if (v.trim().length < 10) return 'Message must be at least 10 characters';
              return null;
            },
            decoration: InputDecoration(
              hintText: 'Describe your issue, question, or feedback in detail...',
              hintStyle: TextStyle(color: textDim.withOpacity(0.7), fontSize: 13),
              counterStyle: const TextStyle(color: textDim, fontSize: 11),
              filled: true,
              fillColor: surfaceRaised,
              prefixIcon: Padding(
                padding: const EdgeInsets.fromLTRB(14, 14, 0, 0),
                child: Icon(Icons.edit_outlined, color: textMuted, size: 18),
              ),
              prefixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
              contentPadding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: borderColor, width: 1.2),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: primaryPurple, width: 1.5),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: Color(0xFFE53935), width: 1),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: Color(0xFFE53935), width: 1.5),
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Send button
          GestureDetector(
            onTap: _isLoading ? null : _sendMessage,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                gradient: _isLoading
                    ? LinearGradient(colors: [borderColor, borderColor])
                    : const LinearGradient(
                    colors: [primaryPurple, deepViolet],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                    color: _isLoading
                        ? borderColor
                        : brightPurple.withOpacity(0.30)),
                boxShadow: _isLoading ? [] : [
                  BoxShadow(color: primaryPurple.withOpacity(0.28),
                      blurRadius: 14, offset: const Offset(0, 5)),
                ],
              ),
              child: _isLoading
                  ? Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                SizedBox(width: 18, height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation(primaryPurple))),
                const SizedBox(width: 12),
                const Text('Sending...',
                    style: TextStyle(color: textMuted,
                        fontSize: 14, fontWeight: FontWeight.w600)),
              ])
                  : const Row(mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.send_rounded, color: Colors.white, size: 16),
                    SizedBox(width: 8),
                    Text('Send Message',
                        style: TextStyle(color: Colors.white,
                            fontSize: 15, fontWeight: FontWeight.w700)),
                  ]),
            ),
          ),
        ]),
      ),
    );
  }

  // ─── Send message ─────────────────────────────────────────────────────────

  Future<void> _sendMessage() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);
    try {
      final uid = FirebaseAuth.instance.currentUser?.uid ?? 'anonymous';
      await FirebaseFirestore.instance.collection('support_messages').add({
        'message':   _messageCtrl.text.trim(),
        'userId':    uid,
        'status':    'new',
        'timestamp': FieldValue.serverTimestamp(),
      });
      if (mounted) {
        _messageCtrl.clear();
        _snack('Message sent! We\'ll get back to you within 24 hours.',
            isSuccess: true);
      }
    } catch (e) {
      if (mounted) _snack('Failed to send. Please try again.');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  // ─── FAQ dialog ───────────────────────────────────────────────────────────

  void _showFAQDialog() {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        backgroundColor: surfaceCard,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: SizedBox(
          width: MediaQuery.of(context).size.width * 0.92,
          height: MediaQuery.of(context).size.height * 0.78,
          child: Column(children: [
            // Dialog header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(18, 16, 8, 16),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                    colors: [primaryPurple, deepViolet],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: Row(children: [
                const Icon(Icons.quiz_rounded, color: Colors.white, size: 20),
                const SizedBox(width: 10),
                const Expanded(child: Text('Frequently Asked Questions',
                    style: TextStyle(color: Colors.white,
                        fontSize: 15, fontWeight: FontWeight.w700))),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Container(
                    width: 28, height: 28,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.close_rounded,
                        color: Colors.white, size: 14),
                  ),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ]),
            ),

            // FAQ list
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.all(16),
                child: Column(children: [
                  _faqItem('How do I reset my password?',
                      'Go to the login screen and tap "Forgot Password". Enter your email and we\'ll send a reset link.'),
                  _faqItem('How can I update my profile?',
                      'Navigate to Profile → Edit. Update your name, email, and personal details, then save.'),
                  _faqItem('Is my data secure?',
                      'Yes. We use industry-standard encryption. Your data is never shared with third parties without consent.'),
                  _faqItem('How do I delete my account?',
                      'Go to Settings → Account → Delete Account. This is permanent and all data will be removed.'),
                  _faqItem('Why am I not receiving notifications?',
                      'Check device notification settings and ensure notifications are enabled for EliteFit.'),
                  _faqItem('How do I contact support?',
                      'Send a message on this page, call +92 313 4713230, or email anoushaasheikh@gmail.com.'),
                  _faqItem('Can I use the app offline?',
                      'Some features work offline. The app syncs automatically once reconnected.'),
                  _faqItem('How do I report a bug?',
                      'Use the contact form below with as much detail as possible about the issue.'),
                ]),
              ),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _faqItem(String question, String answer) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: surfaceRaised,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor),
      ),
      child: Theme(
        data: ThemeData().copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
          childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 12),
          iconColor: primaryPurple,
          collapsedIconColor: textDim,
          title: Text(question,
              style: const TextStyle(fontWeight: FontWeight.w600,
                  fontSize: 13.5, color: textDark)),
          children: [
            Text(answer,
                style: const TextStyle(color: textMuted,
                    fontSize: 13, height: 1.5)),
          ],
        ),
      ),
    );
  }

  // ─── Quick action handlers ────────────────────────────────────────────────

  void _handleEmailTap() => _snack('Email us: anoushaasheikh@gmail.com');

  void _handlePhoneTap() => _snack('Call us: +92 313 4713230');

  void _handleAppStoreTap() =>
      _snack('Thanks! Please rate us on your app store ★', isSuccess: true);

  // ─── Snackbar ─────────────────────────────────────────────────────────────

  void _snack(String msg, {bool isSuccess = false}) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Row(children: [
        Icon(isSuccess ? Icons.check_circle_outline_rounded
            : Icons.info_outline_rounded,
            color: Colors.white, size: 16),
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
}