import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class TrainerInquiryPage extends StatefulWidget {
  const TrainerInquiryPage({super.key});

  @override
  State<TrainerInquiryPage> createState() => _TrainerInquiryPageState();
}

class _TrainerInquiryPageState extends State<TrainerInquiryPage>
    with SingleTickerProviderStateMixin {

  // ─── Animation (safe — no late) ──────────────────────────────────────────
  AnimationController? _fadeCtrl;
  Animation<double> _fadeAnim = const AlwaysStoppedAnimation(1.0);

  // ─── Form ─────────────────────────────────────────────────────────────────
  final _formKey             = GlobalKey<FormState>();
  final _nameCtrl            = TextEditingController();
  final _emailCtrl           = TextEditingController();
  final _phoneCtrl           = TextEditingController();
  final _certCtrl            = TextEditingController();
  final _expCtrl             = TextEditingController();
  final _gymCtrl             = TextEditingController();
  final _bioCtrl             = TextEditingController();

  // ─── Doc upload ───────────────────────────────────────────────────────────
  final ImagePicker _picker  = ImagePicker();
  XFile?  _docFile;
  bool    _uploadingDoc      = false;
  bool    _isSubmitting      = false;
  bool    _submitted         = false;
  String? _activeField;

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
  static const Color successGreen  = Color(0xFF059669);
  static const Color successLight  = Color(0xFFD1FAE5);

  @override
  void initState() {
    super.initState();
    _fadeCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 600));
    _fadeAnim = CurvedAnimation(parent: _fadeCtrl!, curve: Curves.easeOut);
    _fadeCtrl!.forward();
  }

  @override
  void dispose() {
    _fadeCtrl?.dispose();
    _nameCtrl.dispose(); _emailCtrl.dispose(); _phoneCtrl.dispose();
    _certCtrl.dispose(); _expCtrl.dispose(); _gymCtrl.dispose();
    _bioCtrl.dispose();
    super.dispose();
  }

  // ─── Pick image (gallery or camera) ──────────────────────────────────────
  // image_picker handles permissions internally — no permission_handler needed

  Future<void> _pickDoc(ImageSource source) async {
    try {
      final XFile? file = await _picker.pickImage(
        source: source,
        imageQuality: 85,
        maxWidth: 1920,
        maxHeight: 1920,
      );
      if (file != null && mounted) {
        setState(() { _docFile = file; });
      }
    } catch (_) {
      if (mounted) {
        _snack('Could not open ${source == ImageSource.camera ? "camera" : "gallery"}.'
            ' Please allow access in Settings → Privacy.');
      }
    }
  }

  // ─── Upload to Firebase Storage ───────────────────────────────────────────

  Future<String?> _uploadDoc() async {
    if (_docFile == null) return null;
    setState(() => _uploadingDoc = true);
    try {
      final uid = FirebaseAuth.instance.currentUser?.uid ?? 'anon';
      final ext = _docFile!.path.split('.').last.toLowerCase();
      final ref = FirebaseStorage.instance
          .ref('trainerDocs/$uid/${DateTime.now().millisecondsSinceEpoch}.$ext');
      final mime = (ext == 'jpg' || ext == 'jpeg') ? 'image/jpeg'
          : ext == 'png' ? 'image/png' : 'image/$ext';
      await ref.putFile(File(_docFile!.path),
          SettableMetadata(contentType: mime));
      final url = await ref.getDownloadURL();
      if (mounted) setState(() => _uploadingDoc = false);
      return url;
    } catch (_) {
      if (mounted) {
        setState(() => _uploadingDoc = false);
        _snack('Document upload failed. Check connection and try again.');
      }
      return null;
    }
  }

  // ─── Submit ───────────────────────────────────────────────────────────────

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (_docFile == null) {
      _snack('Please attach your certification or CV document');
      return;
    }
    setState(() => _isSubmitting = true);
    try {
      final docUrl = await _uploadDoc();
      if (docUrl == null) { setState(() => _isSubmitting = false); return; }

      await FirebaseFirestore.instance.collection('trainerRequests').add({
        'name':          _nameCtrl.text.trim(),
        'email':         _emailCtrl.text.trim(),
        'phone':         _phoneCtrl.text.trim(),
        'certification': _certCtrl.text.trim(),
        'experience':    _expCtrl.text.trim(),
        'gymName':       _gymCtrl.text.trim(),
        'bio':           _bioCtrl.text.trim(),
        'documentUrl':   docUrl,
        'documentName':  _docFile!.name,
        'status':        'pending',
        'submittedBy':   FirebaseAuth.instance.currentUser?.uid,
        'submittedAt':   FieldValue.serverTimestamp(),
      });
      if (mounted) setState(() { _isSubmitting = false; _submitted = true; });
    } catch (_) {
      if (mounted) {
        setState(() => _isSubmitting = false);
        _snack('Submission failed. Please try again.');
      }
    }
  }

  void _snack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Row(children: [
        const Icon(Icons.info_outline_rounded, color: Colors.white, size: 16),
        const SizedBox(width: 10),
        Expanded(child: Text(msg, style: const TextStyle(
            fontSize: 13, color: Colors.white))),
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
        leading: IconButton(
          icon: Container(
            width: 36, height: 36,
            decoration: BoxDecoration(
              color: surfaceCard,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: borderColor, width: 1.5),
              boxShadow: [BoxShadow(color: primaryPurple.withOpacity(0.06),
                  blurRadius: 8, offset: const Offset(0, 2))],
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
        child: Stack(children: [
          // Top halo
          Positioned(top: -140,
            left: MediaQuery.of(context).size.width * 0.5 - 200,
            child: Container(width: 400, height: 400,
              decoration: BoxDecoration(shape: BoxShape.circle,
                  gradient: RadialGradient(colors: [
                    primaryPurple.withOpacity(0.08), Colors.transparent,
                  ])),
            ),
          ),
          SafeArea(
            child: _submitted ? _successScreen() : FadeTransition(
              opacity: _fadeAnim,
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
                child: Column(children: [
                  const SizedBox(height: 12),
                  _header(),
                  const SizedBox(height: 24),
                  _requirementsCard(),
                  const SizedBox(height: 16),
                  _formCard(),
                ]),
              ),
            ),
          ),
        ]),
      ),
    );
  }

  // ─── Header ───────────────────────────────────────────────────────────────

  Widget _header() => Center(child: Column(children: [
    Container(
      width: 72, height: 72,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [primaryPurple, deepViolet],
          begin: Alignment.topLeft, end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: primaryPurple.withOpacity(0.28),
            blurRadius: 20, offset: const Offset(0, 8))],
      ),
      child: const Icon(Icons.fitness_center_rounded,
          color: Colors.white, size: 32),
    ),
    const SizedBox(height: 16),
    ShaderMask(
      shaderCallback: (b) => const LinearGradient(
        colors: [primaryPurple, brightPurple, primaryPurple],
      ).createShader(b),
      child: const Text('E L I T E F I T',
          style: TextStyle(fontSize: 10, color: Colors.white,
              fontWeight: FontWeight.w900, letterSpacing: 5.5)),
    ),
    const SizedBox(height: 10),
    const Text('Become a Trainer',
        style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900,
            color: textDark, letterSpacing: -0.3)),
    const SizedBox(height: 6),
    const Text(
      'Fill in the form below. Our admin team\nreviews every application personally.',
      style: TextStyle(fontSize: 13.5, color: textMuted, height: 1.5),
      textAlign: TextAlign.center,
    ),
  ]));

  // ─── Requirements card ────────────────────────────────────────────────────

  Widget _requirementsCard() => _card(
    label: 'Requirements',
    child: Column(children: [
      _req(Icons.verified_rounded,    'Certified Professional',  'Valid fitness / training certification'),
      _req(Icons.timeline_rounded,    'Min. 2 Years Experience', 'Hands-on training experience required'),
      _req(Icons.chat_bubble_outline_rounded, 'Communication',  'Excellent verbal and written skills'),
      _req(Icons.schedule_rounded,    'Flexible Availability',   'Including weekends when needed'),
      _req(Icons.favorite_outline_rounded, 'Passion for Fitness','Genuine drive to help others', last: true),
    ]),
  );

  Widget _req(IconData icon, String title, String sub, {bool last = false}) =>
      Column(children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(children: [
            Container(width: 38, height: 38,
              decoration: BoxDecoration(
                color: primaryPurple.withOpacity(0.10),
                borderRadius: BorderRadius.circular(11),
              ),
              child: Icon(icon, color: primaryPurple, size: 18),
            ),
            const SizedBox(width: 12),
            Expanded(child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: textDark,
                    fontSize: 13.5, fontWeight: FontWeight.w700)),
                const SizedBox(height: 2),
                Text(sub, style: const TextStyle(color: textMuted,
                    fontSize: 12, height: 1.3)),
              ],
            )),
            const Icon(Icons.check_circle_rounded, color: primaryPurple, size: 16),
          ]),
        ),
        if (!last) Divider(color: borderColor, height: 1, thickness: 1),
      ]);

  // ─── Application form card ────────────────────────────────────────────────

  Widget _formCard() => _card(
    label: 'Your Application',
    child: Form(
      key: _formKey,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

        _sectionLabel('Personal Info'),
        const SizedBox(height: 10),
        _field(ctrl: _nameCtrl,  label: 'Full Name',
            icon: Icons.person_outline_rounded, key_: 'name'),
        const SizedBox(height: 10),
        _field(ctrl: _emailCtrl, label: 'Email Address',
            icon: Icons.email_outlined, key_: 'email',
            type: TextInputType.emailAddress,
            validator: (v) {
              if (v == null || v.trim().isEmpty) return 'Email is required';
              if (!v.contains('@')) return 'Enter a valid email';
              return null;
            }),
        const SizedBox(height: 10),
        _field(ctrl: _phoneCtrl, label: 'Phone Number',
            icon: Icons.phone_outlined, key_: 'phone',
            type: TextInputType.phone),

        const SizedBox(height: 20),
        _divider(),
        const SizedBox(height: 20),

        _sectionLabel('Professional Info'),
        const SizedBox(height: 10),
        _field(ctrl: _certCtrl, label: 'Certification Name',
            icon: Icons.verified_outlined, key_: 'cert',
            hint: 'e.g. ACE, NASM, ISSA'),
        const SizedBox(height: 10),
        _field(ctrl: _expCtrl, label: 'Years of Experience',
            icon: Icons.timeline_rounded, key_: 'exp',
            hint: 'e.g. 3', type: TextInputType.number),
        const SizedBox(height: 10),
        _field(ctrl: _gymCtrl, label: 'Current / Previous Gym',
            icon: Icons.fitness_center_outlined, key_: 'gym',
            hint: 'e.g. Gold\'s Gym'),
        const SizedBox(height: 10),
        _field(ctrl: _bioCtrl, label: 'Short Bio',
            icon: Icons.notes_rounded, key_: 'bio',
            hint: 'Tell us about your training style...',
            maxLines: 3),

        const SizedBox(height: 20),
        _divider(),
        const SizedBox(height: 20),

        // ── Document upload ──────────────────────────────────────
        _sectionLabel('Certification / CV Document'),
        const SizedBox(height: 6),
        const Text(
          'Attach a photo of your certification, degree or CV. '
              'Admin reviews this before approving.',
          style: TextStyle(color: textMuted, fontSize: 12, height: 1.4),
        ),
        const SizedBox(height: 12),

        if (_docFile == null) ...[
          // Gallery button
          _sourceButton(
            icon: Icons.photo_library_rounded,
            label: 'Choose from Gallery',
            sub: 'Select a photo of your certificate',
            onTap: () => _pickDoc(ImageSource.gallery),
          ),
          const SizedBox(height: 10),
          // Camera button
          _sourceButton(
            icon: Icons.camera_alt_rounded,
            label: 'Take a Photo',
            sub: 'Photograph your certificate or ID',
            onTap: () => _pickDoc(ImageSource.camera),
          ),
        ] else
        // File selected preview
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: primaryPurple.withOpacity(0.06),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: primaryPurple.withOpacity(0.3),
                  width: 1.5),
            ),
            child: Row(children: [
              Container(width: 42, height: 42,
                decoration: BoxDecoration(
                  color: primaryPurple.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.image_rounded,
                    color: primaryPurple, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(_docFile!.name,
                      style: const TextStyle(color: textDark,
                          fontSize: 13, fontWeight: FontWeight.w600),
                      overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 2),
                  const Text('Ready to upload',
                      style: TextStyle(color: textMuted, fontSize: 11)),
                ],
              )),
              GestureDetector(
                onTap: () => setState(() => _docFile = null),
                child: Container(width: 28, height: 28,
                  decoration: BoxDecoration(color: borderColor,
                      borderRadius: BorderRadius.circular(8)),
                  child: const Icon(Icons.close_rounded,
                      size: 14, color: textMuted),
                ),
              ),
            ]),
          ),

        const SizedBox(height: 24),

        // ── Submit button ────────────────────────────────────────
        GestureDetector(
          onTap: _isSubmitting ? null : _submit,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 18),
            decoration: BoxDecoration(
              gradient: _isSubmitting
                  ? LinearGradient(colors: [borderColor, borderColor])
                  : const LinearGradient(
                  colors: [primaryPurple, deepViolet],
                  begin: Alignment.topLeft, end: Alignment.bottomRight),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: _isSubmitting
                  ? borderColor : brightPurple.withOpacity(0.30)),
              boxShadow: _isSubmitting ? [] : [
                BoxShadow(color: primaryPurple.withOpacity(0.30),
                    blurRadius: 18, offset: const Offset(0, 6)),
              ],
            ),
            child: _isSubmitting
                ? Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              SizedBox(width: 18, height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation(primaryPurple))),
              const SizedBox(width: 12),
              Text(_uploadingDoc
                  ? 'Uploading document...'
                  : 'Submitting...',
                  style: const TextStyle(color: textMuted,
                      fontSize: 14, fontWeight: FontWeight.w600)),
            ])
                : const Row(mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.send_rounded, color: Colors.white, size: 18),
                  SizedBox(width: 10),
                  Text('Submit Application',
                      style: TextStyle(color: Colors.white, fontSize: 15,
                          fontWeight: FontWeight.w800, letterSpacing: 0.5)),
                ]),
          ),
        ),

        const SizedBox(height: 12),
        const Center(child: Text(
          'Admin reviews applications within 2–3 business days',
          style: TextStyle(color: textDim, fontSize: 11),
          textAlign: TextAlign.center,
        )),
      ]),
    ),
  );

  // ─── Success screen ───────────────────────────────────────────────────────

  Widget _successScreen() => FadeTransition(
    opacity: _fadeAnim,
    child: Center(child: Padding(
      padding: const EdgeInsets.all(32),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Container(width: 90, height: 90,
          decoration: BoxDecoration(color: successLight, shape: BoxShape.circle,
              border: Border.all(color: successGreen.withOpacity(0.3), width: 2)),
          child: const Icon(Icons.check_rounded, size: 50, color: successGreen),
        ),
        const SizedBox(height: 28),
        const Text('Application Submitted!',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900,
                color: textDark), textAlign: TextAlign.center),
        const SizedBox(height: 12),
        const Text(
          'Our admin team will review your application and attached document. '
              'You\'ll be notified once approved.',
          style: TextStyle(fontSize: 14, color: textMuted, height: 1.6),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: primaryPurple.withOpacity(0.08),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: borderColor),
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Container(width: 7, height: 7,
                decoration: const BoxDecoration(shape: BoxShape.circle,
                    color: Color(0xFFF59E0B))),
            const SizedBox(width: 8),
            const Text('Status: Pending Admin Review',
                style: TextStyle(color: textMid, fontSize: 12,
                    fontWeight: FontWeight.w600)),
          ]),
        ),
        const SizedBox(height: 36),
        GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 40),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                  colors: [primaryPurple, deepViolet],
                  begin: Alignment.topLeft, end: Alignment.bottomRight),
              borderRadius: BorderRadius.circular(18),
              boxShadow: [BoxShadow(color: primaryPurple.withOpacity(0.28),
                  blurRadius: 16, offset: const Offset(0, 6))],
            ),
            child: const Text('Back to Home',
                style: TextStyle(color: Colors.white, fontSize: 15,
                    fontWeight: FontWeight.w700)),
          ),
        ),
      ]),
    )),
  );

  // ─── Reusable widgets ─────────────────────────────────────────────────────

  Widget _card({required String label, required Widget child}) =>
      Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: surfaceCard,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: borderColor, width: 1.2),
          boxShadow: [BoxShadow(color: primaryPurple.withOpacity(0.06),
              blurRadius: 18, offset: const Offset(0, 5))],
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label.toUpperCase(),
              style: const TextStyle(color: textDim, fontSize: 10.5,
                  fontWeight: FontWeight.w700, letterSpacing: 1.4)),
          const SizedBox(height: 14),
          child,
        ]),
      );

  Widget _sectionLabel(String label) => Text(label.toUpperCase(),
      style: const TextStyle(color: textDim, fontSize: 10.5,
          fontWeight: FontWeight.w700, letterSpacing: 1.4));

  Widget _divider() => Container(height: 1,
      decoration: BoxDecoration(gradient: LinearGradient(colors: [
        Colors.transparent, borderColor, Colors.transparent,
      ])));

  Widget _sourceButton({
    required IconData icon,
    required String label,
    required String sub,
    required VoidCallback onTap,
  }) =>
      GestureDetector(
        onTap: onTap,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
          decoration: BoxDecoration(
            color: surfaceRaised,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: borderColor, width: 1.2),
          ),
          child: Row(children: [
            Container(width: 38, height: 38,
              decoration: BoxDecoration(
                color: primaryPurple.withOpacity(0.10),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: primaryPurple, size: 18),
            ),
            const SizedBox(width: 12),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(color: textDark,
                    fontSize: 14, fontWeight: FontWeight.w600)),
                const SizedBox(height: 2),
                Text(sub, style: const TextStyle(color: textMuted, fontSize: 11)),
              ],
            )),
            const Icon(Icons.chevron_right_rounded, color: textDim, size: 18),
          ]),
        ),
      );

  Widget _field({
    required TextEditingController ctrl,
    required String label,
    required IconData icon,
    required String key_,
    String? hint,
    int maxLines = 1,
    TextInputType type = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    final focused = _activeField == key_;
    return Focus(
      onFocusChange: (f) => setState(() => _activeField = f ? key_ : null),
      child: TextFormField(
        controller: ctrl,
        maxLines: maxLines,
        keyboardType: type,
        enabled: !_isSubmitting,
        style: const TextStyle(color: textDark, fontSize: 14.5,
            fontWeight: FontWeight.w500),
        validator: validator ??
                (v) => (v == null || v.trim().isEmpty) ? '$label is required' : null,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          hintStyle: TextStyle(color: textDim.withOpacity(0.7), fontSize: 13),
          labelStyle: TextStyle(
            color: focused ? primaryPurple : textMuted,
            fontSize: 13, fontWeight: FontWeight.w500,
          ),
          prefixIcon: Container(
            margin: const EdgeInsets.all(10),
            width: 32, height: 32,
            decoration: BoxDecoration(
              color: focused ? primaryPurple.withOpacity(0.10) : bgMid,
              borderRadius: BorderRadius.circular(9),
            ),
            child: Icon(icon,
                color: focused ? primaryPurple : textMuted, size: 16),
          ),
          filled: true,
          fillColor: _isSubmitting ? bgMid : surfaceCard,
          contentPadding: const EdgeInsets.symmetric(
              horizontal: 16, vertical: 15),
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
          disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: borderColor.withOpacity(0.5)),
          ),
        ),
      ),
    );
  }
}