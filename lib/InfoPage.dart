import 'package:flutter/material.dart';

class InfoPage extends StatelessWidget {
  const InfoPage({super.key});

  // ─── Light lavender palette ───────────────────────────────────────────────
  static const Color bgPage        = Color(0xFFF7F5FF);
  static const Color bgMid         = Color(0xFFEFEBFF);
  static const Color surfaceCard   = Color(0xFFFFFFFF);
  static const Color surfaceRaised = Color(0xFFF3F0FF);
  static const Color borderColor   = Color(0xFFDDD6FE);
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
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgPage,
      appBar: AppBar(
        title: const Text('App Information',
            style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 18)),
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
            colors: [bgPage, bgMid, Color(0xFFE8E2FF), bgMid, bgPage],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            stops: [0.0, 0.25, 0.5, 0.75, 1.0],
          ),
        ),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              // ── Hero header ───────────────────────────────────────
              Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [primaryPurple, midViolet, brightPurple],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(32),
                    bottomRight: Radius.circular(32),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(32, 28, 32, 36),
                  child: Column(
                    children: [
                      Container(
                        width: 76, height: 76,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.18),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                              color: Colors.white.withOpacity(0.3), width: 1.5),
                        ),
                        child: const Icon(Icons.fitness_center_rounded,
                            size: 38, color: Colors.white),
                      ),
                      const SizedBox(height: 14),
                      const Text('EliteFit',
                          style: TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.w900,
                              color: Colors.white,
                              letterSpacing: 0.5)),
                      const SizedBox(height: 6),
                      Text('Version 1.0.0',
                          style: TextStyle(
                              fontSize: 13,
                              color: Colors.white.withOpacity(0.75),
                              fontWeight: FontWeight.w500)),
                      const SizedBox(height: 14),
                      // Pill badges
                      Wrap(
                        spacing: 8, runSpacing: 8,
                        alignment: WrapAlignment.center,
                        children: [
                          _pill('Flutter'),
                          _pill('Firebase'),
                          _pill('Android & iOS'),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              // ── Content ───────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    _infoCard(
                      icon: Icons.info_outline_rounded,
                      title: 'About EliteFit',
                      content:
                      'EliteFit is designed to help users manage their fitness journey, connect with professional trainers, and track progress — all in one place. We focus on simplicity and a premium experience.',
                    ),

                    const SizedBox(height: 14),

                    _infoCard(
                      icon: Icons.star_outline_rounded,
                      title: 'Key Features',
                      content:
                      '• AI-powered workout analysis\n'
                          '• Personal trainer matching\n'
                          '• Meal planning & nutrition\n'
                          '• Progress tracking & streaks\n'
                          '• Secure cloud authentication',
                    ),

                    const SizedBox(height: 14),

                    _infoCard(
                      icon: Icons.code_rounded,
                      title: 'Technical Information',
                      content:
                      'Built with Flutter & Firebase\n'
                          'Supports Android and iOS\n'
                          'Real-time data synchronisation\n'
                          'Secure cloud storage & auth',
                    ),

                    const SizedBox(height: 14),

                    // Expandable user manual
                    _expandableCard(
                      icon: Icons.menu_book_outlined,
                      title: 'User Manual',
                      sections: const [
                        {
                          'title': '1. Getting Started',
                          'content':
                          '• Create your account or sign in\n'
                              '• Set up your profile with personal details\n'
                              '• Choose your fitness goals and preferences',
                        },
                        {
                          'title': '2. Managing Your Profile',
                          'content':
                          '• Tap Profile to edit your information\n'
                              '• Update your fitness goals anytime\n'
                              '• Set your age, height, weight and goal',
                        },
                        {
                          'title': '3. Finding Trainers',
                          'content':
                          '• Browse available trainers\n'
                              '• View profiles, ratings and certifications\n'
                              '• Select your trainer to get started',
                        },
                        {
                          'title': '4. AI Workout Mode',
                          'content':
                          '• Real-time posture correction via camera\n'
                              '• Automatic rep and set tracking\n'
                              '• Instant form feedback and cues',
                        },
                        {
                          'title': '5. Meal Planning',
                          'content':
                          '• Plans auto-selected based on your goal\n'
                              '• Check off meals as you complete them\n'
                              '• Switch plans anytime from the menu',
                        },
                        {
                          'title': '6. Troubleshooting',
                          'content':
                          '• Check your internet connection\n'
                              '• Update the app to the latest version\n'
                              '• Contact support for technical issues',
                        },
                      ],
                    ),

                    const SizedBox(height: 14),

                    _infoCard(
                      icon: Icons.headset_mic_rounded,
                      title: 'Support & Contact',
                      content:
                      'Need help? Reach our support team:\n'
                          'Email: support@elitefit.app',
                    ),

                    const SizedBox(height: 28),

                    // Footer
                    Center(
                      child: Column(
                        children: [
                          Text('Made with ♥ by Anoushaa',
                              style: const TextStyle(
                                  fontSize: 13,
                                  color: primaryPurple,
                                  fontWeight: FontWeight.w600)),
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 18, vertical: 8),
                            decoration: BoxDecoration(
                              color: primaryPurple.withOpacity(0.08),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: borderColor),
                            ),
                            child: const Text(
                              '© 2025 EliteFit Team',
                              style: TextStyle(
                                  fontSize: 13,
                                  color: textMid,
                                  fontWeight: FontWeight.w600),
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
        ),
      ),
    );
  }

  // ─── Hero pill badge ──────────────────────────────────────────────────────

  Widget _pill(String label) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
    decoration: BoxDecoration(
      color: Colors.white.withOpacity(0.15),
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: Colors.white.withOpacity(0.25)),
    ),
    child: Text(label,
        style: const TextStyle(
            color: Colors.white,
            fontSize: 11,
            fontWeight: FontWeight.w600)),
  );

  // ─── Info card ────────────────────────────────────────────────────────────

  Widget _infoCard({
    required IconData icon,
    required String title,
    required String content,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: surfaceCard,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: borderColor, width: 1.2),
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
                width: 40, height: 40,
                decoration: BoxDecoration(
                  color: primaryPurple.withOpacity(0.10),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(icon, color: primaryPurple, size: 20),
              ),
              const SizedBox(width: 12),
              Text(title,
                  style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: textDark)),
            ],
          ),
          const SizedBox(height: 14),
          Container(height: 1,
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [
                  Colors.transparent, borderColor, Colors.transparent,
                ]),
              )),
          const SizedBox(height: 14),
          Text(content,
              style: const TextStyle(
                  fontSize: 13.5,
                  height: 1.65,
                  color: textMuted)),
        ],
      ),
    );
  }

  // ─── Expandable user manual card ──────────────────────────────────────────

  Widget _expandableCard({
    required IconData icon,
    required String title,
    required List<Map<String, String>> sections,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: surfaceCard,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: borderColor, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: primaryPurple.withOpacity(0.06),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Theme(
          // Remove default ExpansionTile divider
          data: ThemeData().copyWith(dividerColor: Colors.transparent),
          child: ExpansionTile(
            tilePadding: const EdgeInsets.fromLTRB(18, 4, 18, 4),
            leading: Container(
              width: 40, height: 40,
              decoration: BoxDecoration(
                color: primaryPurple.withOpacity(0.10),
                borderRadius: BorderRadius.circular(11),
              ),
              child: Icon(icon, color: primaryPurple, size: 20),
            ),
            title: const Text('User Manual',
                style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: textDark)),
            iconColor: primaryPurple,
            collapsedIconColor: textMuted,
            children: [
              Divider(color: borderColor, height: 1, thickness: 1),
              ...sections.map((s) => _manualSection(
                  s['title']!, s['content']!)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _manualSection(String title, String content) {
    return Theme(
      data: ThemeData().copyWith(dividerColor: Colors.transparent),
      child: ExpansionTile(
        tilePadding: const EdgeInsets.fromLTRB(18, 2, 18, 2),
        title: Text(title,
            style: const TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
                color: textMid)),
        iconColor: primaryPurple,
        collapsedIconColor: textDim,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 0, 18, 14),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(content,
                  style: const TextStyle(
                      fontSize: 13,
                      height: 1.65,
                      color: textMuted)),
            ),
          ),
        ],
      ),
    );
  }
}