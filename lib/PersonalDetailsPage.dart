import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'ModeSelectionPage.dart';

class PersonalDetailsPage extends StatefulWidget {
  final bool isOnboarding;
  const PersonalDetailsPage({super.key, this.isOnboarding = false});

  @override
  State<PersonalDetailsPage> createState() => _PersonalDetailsPageState();
}

class _PersonalDetailsPageState extends State<PersonalDetailsPage>
    with SingleTickerProviderStateMixin {

  final ageController    = TextEditingController();
  final heightController = TextEditingController();
  final weightController = TextEditingController();

  String  gender      = 'Male';
  String  goal        = 'Lose Weight';
  bool    _isLoading  = false;
  bool    _isLoadingData = true; // ← loading existing data
  String? _activeField;

  AnimationController? _fadeCtrl;
  Animation<double>    _fadeAnim = const AlwaysStoppedAnimation(1.0);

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
        vsync: this, duration: const Duration(milliseconds: 600));
    _fadeAnim = CurvedAnimation(parent: _fadeCtrl!, curve: Curves.easeOut);
    _fadeCtrl!.forward();
    _loadExistingData(); // ← load existing data on open
  }

  @override
  void dispose() {
    ageController.dispose();
    heightController.dispose();
    weightController.dispose();
    _fadeCtrl?.dispose();
    super.dispose();
  }

  // ── Load existing data ────────────────────────────────────────────

  Future<void> _loadExistingData() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      setState(() => _isLoadingData = false);
      return;
    }

    try {
      final doc  = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();
      final data = doc.data() ?? {};

      if (mounted) {
        setState(() {
          // Pre-fill fields with existing values
          final age    = data['age'];
          final height = data['height'];
          final weight = data['weight'];

          if (age    != null) ageController.text    = '$age';
          if (height != null) heightController.text = '$height';
          if (weight != null) weightController.text = '$weight';

          // Pre-select dropdowns
          final savedGender = data['gender'] as String?;
          final savedGoal   = data['goal']   as String?;

          if (savedGender != null &&
              ['Male', 'Female'].contains(savedGender)) {
            gender = savedGender;
          }
          if (savedGoal != null &&
              ['Lose Weight', 'Gain Muscle', 'Maintain'].contains(savedGoal)) {
            goal = savedGoal;
          }

          _isLoadingData = false;
        });
      }
    } catch (e) {
      if (mounted) setState(() => _isLoadingData = false);
    }
  }

  // ── Save ──────────────────────────────────────────────────────────

  Future<void> saveDetails() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final age    = int.tryParse(ageController.text.trim());
    final height = double.tryParse(heightController.text.trim());
    final weight = double.tryParse(weightController.text.trim());

    if (age == null || height == null || weight == null ||
        age <= 0 || height <= 0 || weight <= 0) {
      _snack('Please enter valid values for all fields');
      return;
    }

    setState(() => _isLoading = true);
    try {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .set({
        'age':              age,
        'height':           height,
        'weight':           weight,
        'gender':           gender,
        'goal':             goal,
        'profileCompleted': true,
        'updatedAt':        FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));

      if (mounted) {
        if (widget.isOnboarding) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const ModeSelectionPage()),
          );
        } else {
          _snack('Profile updated successfully! ✅');
          Navigator.pop(context);
        }
      }
    } catch (e) {
      if (mounted) _snack('Error: ${e.toString()}');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _snack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Row(children: [
        const Icon(Icons.check_circle_rounded, color: Colors.white, size: 16),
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

  // ── Build ─────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgPage,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: widget.isOnboarding || _isLoading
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
            Positioned(
              bottom: -80, right: -60,
              child: Container(
                width: 240, height: 240,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(colors: [
                    brightPurple.withOpacity(0.07),
                    Colors.transparent,
                  ]),
                ),
              ),
            ),

            SafeArea(
              child: _isLoadingData
              // ── Loading skeleton ─────────────────────────────
                  ? const Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircularProgressIndicator(color: primaryPurple),
                    SizedBox(height: 16),
                    Text('Loading your profile...',
                        style: TextStyle(color: textMuted, fontSize: 13)),
                  ],
                ),
              )
              // ── Form ─────────────────────────────────────────
                  : FadeTransition(
                opacity: _fadeAnim,
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(24, 8, 24, 40),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 12),

                      // Header
                      Center(
                        child: Column(
                          children: [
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
                                    color: primaryPurple.withOpacity(0.28),
                                    blurRadius: 20,
                                    offset: const Offset(0, 8),
                                  ),
                                ],
                              ),
                              child: const Icon(Icons.fitness_center_rounded,
                                  color: Colors.white, size: 32),
                            ),
                            const SizedBox(height: 16),
                            ShaderMask(
                              shaderCallback: (bounds) => const LinearGradient(
                                colors: [primaryPurple, brightPurple, primaryPurple],
                              ).createShader(bounds),
                              child: const Text('E L I T E F I T',
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: 5.5,
                                  )),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              widget.isOnboarding
                                  ? 'Personal Details'
                                  : 'Edit Profile',
                              style: const TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.w900,
                                color: textDark,
                                letterSpacing: -0.3,
                                height: 1.1,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              widget.isOnboarding
                                  ? 'Tell us about yourself to personalise your plan'
                                  : 'Update your details below',
                              style: const TextStyle(
                                fontSize: 13.5,
                                color: textMuted,
                                fontWeight: FontWeight.w400,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 32),

                      // Body Metrics
                      _card(
                        sectionLabel: 'Body Metrics',
                        child: Column(
                          children: [
                            _numericField(
                              label: 'Age',
                              suffix: 'yrs',
                              controller: ageController,
                              icon: Icons.cake_outlined,
                              fieldKey: 'age',
                            ),
                            const SizedBox(height: 10),
                            _numericField(
                              label: 'Height',
                              suffix: 'cm',
                              controller: heightController,
                              icon: Icons.straighten_rounded,
                              fieldKey: 'height',
                            ),
                            const SizedBox(height: 10),
                            _numericField(
                              label: 'Weight',
                              suffix: 'kg',
                              controller: weightController,
                              icon: Icons.monitor_weight_outlined,
                              fieldKey: 'weight',
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 14),

                      // Preferences
                      _card(
                        sectionLabel: 'Preferences',
                        child: Column(
                          children: [
                            _dropdownField(
                              label: 'Gender',
                              icon: Icons.person_outline_rounded,
                              value: gender,
                              items: ['Male', 'Female'],
                              onChanged: (v) => setState(() => gender = v!),
                            ),
                            const SizedBox(height: 10),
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
                            const SizedBox(height: 10),
                            _dropdownField(
                              label: 'Fitness Goal',
                              icon: Icons.track_changes_rounded,
                              value: goal,
                              items: ['Lose Weight', 'Gain Muscle', 'Maintain'],
                              onChanged: (v) => setState(() => goal = v!),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 28),

                      // Save button
                      GestureDetector(
                        onTap: _isLoading ? null : saveDetails,
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 18),
                          decoration: BoxDecoration(
                            gradient: _isLoading
                                ? const LinearGradient(
                                colors: [borderColor, borderColor])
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
                                color: primaryPurple.withOpacity(0.30),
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
                                  valueColor: AlwaysStoppedAnimation(primaryPurple),
                                ),
                              ),
                              const SizedBox(width: 12),
                              const Text('Saving...',
                                  style: TextStyle(
                                    color: textMuted,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  )),
                            ],
                          )
                              : Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.check_circle_outline_rounded,
                                  color: Colors.white, size: 18),
                              const SizedBox(width: 10),
                              Text(
                                widget.isOnboarding
                                    ? 'SAVE & CONTINUE'
                                    : 'UPDATE PROFILE',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 1.8,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 12),

                      Center(
                        child: Text(
                          'You can update these anytime from your Profile',
                          style: const TextStyle(color: textDim, fontSize: 11),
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

  Widget _card({required String sectionLabel, required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: surfaceCard,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: borderColor, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: primaryPurple.withOpacity(0.06),
            blurRadius: 18,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(sectionLabel.toUpperCase(),
              style: const TextStyle(
                color: textDim,
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.4,
              )),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }

  Widget _numericField({
    required String label,
    required String suffix,
    required TextEditingController controller,
    required IconData icon,
    required String fieldKey,
  }) {
    final focused = _activeField == fieldKey;
    return Focus(
      onFocusChange: (f) => setState(() => _activeField = f ? fieldKey : null),
      child: TextField(
        controller: controller,
        enabled: !_isLoading,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        style: const TextStyle(
            color: textDark, fontSize: 14.5, fontWeight: FontWeight.w500),
        decoration: InputDecoration(
          labelText: label,
          suffixText: suffix,
          suffixStyle: TextStyle(
              color: focused ? primaryPurple : textMuted,
              fontSize: 13,
              fontWeight: FontWeight.w600),
          labelStyle: TextStyle(
            color: focused ? primaryPurple : textMuted,
            fontSize: 13,
            fontWeight: FontWeight.w500,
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
          fillColor: _isLoading ? bgMid : surfaceCard,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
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
          disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: borderColor.withOpacity(0.5), width: 1),
          ),
        ),
      ),
    );
  }

  Widget _dropdownField({
    required String label,
    required IconData icon,
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Row(
      children: [
        Container(
          width: 36, height: 36,
          decoration: BoxDecoration(
            color: bgMid,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: textMuted, size: 16),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label,
                  style: const TextStyle(
                      color: textMuted, fontSize: 11.5, fontWeight: FontWeight.w500)),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
                decoration: BoxDecoration(
                  color: surfaceRaised,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: borderColor, width: 1),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: value,
                    isExpanded: true,
                    dropdownColor: surfaceCard,
                    style: const TextStyle(
                        color: textDark, fontSize: 14, fontWeight: FontWeight.w600),
                    icon: const Icon(Icons.keyboard_arrow_down_rounded,
                        color: textMuted, size: 18),
                    items: items
                        .map((e) => DropdownMenuItem(
                        value: e,
                        child: Text(e,
                            style: const TextStyle(
                                color: textDark,
                                fontSize: 14,
                                fontWeight: FontWeight.w500))))
                        .toList(),
                    onChanged: _isLoading ? null : onChanged,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}