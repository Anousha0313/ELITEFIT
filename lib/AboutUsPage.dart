import 'package:flutter/material.dart';

class AboutUsPage extends StatelessWidget {
  const AboutUsPage({super.key});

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
  static const Color midViolet     = Color(0xFF6D28D9);
  static const Color textDark      = Color(0xFF1E1B2E);
  static const Color textMid       = Color(0xFF4C3D8F);
  static const Color textMuted     = Color(0xFF7C6FAF);
  static const Color textDim       = Color(0xFF9E94CC);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgPage,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('About EliteFit',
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
            colors: [bgPage, bgMid, bgAccent, bgMid, bgPage],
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
                child: SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(32, 24, 32, 36),
                    child: Column(children: [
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
                              fontSize: 28,
                              fontWeight: FontWeight.w900,
                              color: Colors.white,
                              letterSpacing: 1.2)),
                      const SizedBox(height: 6),
                      Text('Transform Your Fitness Journey',
                          style: TextStyle(
                              fontSize: 14,
                              color: Colors.white.withOpacity(0.8),
                              fontStyle: FontStyle.italic)),
                    ]),
                  ),
                ),
              ),

              // ── Content ───────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    _section(
                      icon: Icons.rocket_launch_rounded,
                      title: 'Our Mission',
                      content:
                      'At EliteFit, we believe fitness should be accessible to everyone, everywhere. Our mission is to revolutionize the way people approach fitness by providing cutting-edge virtual training experiences that adapt to your lifestyle, goals, and preferences.',
                    ),
                    const SizedBox(height: 14),

                    _section(
                      icon: Icons.visibility_rounded,
                      title: 'Our Vision',
                      content:
                      'To create a world where distance and time are no barriers to achieving your fitness dreams. We envision a future where personalized, AI-driven fitness coaching is available at your fingertips, making elite-level training accessible to all.',
                    ),
                    const SizedBox(height: 14),

                    _section(
                      icon: Icons.favorite_outline_rounded,
                      title: 'Our Values',
                      content:
                      'Innovation · Excellence · Inclusivity · Dedication · Community\n\n'
                          'We are committed to continuous innovation while maintaining the highest standards of quality and inclusivity in everything we do.',
                    ),
                    const SizedBox(height: 14),

                    // ── Team spotlight ────────────────────────────────
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: surfaceCard,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: borderColor, width: 1.2),
                        boxShadow: [
                          BoxShadow(
                            color: primaryPurple.withOpacity(0.06),
                            blurRadius: 16, offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Section header
                          Row(children: [
                            Container(
                              width: 40, height: 40,
                              decoration: BoxDecoration(
                                color: primaryPurple.withOpacity(0.10),
                                borderRadius: BorderRadius.circular(11),
                              ),
                              child: const Icon(Icons.groups_rounded,
                                  color: primaryPurple, size: 20),
                            ),
                            const SizedBox(width: 12),
                            const Text('Meet Our Team',
                                style: TextStyle(fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                    color: textDark)),
                          ]),

                          const SizedBox(height: 14),
                          Container(height: 1,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(colors: [
                                  Colors.transparent, borderColor,
                                  Colors.transparent,
                                ]),
                              )),
                          const SizedBox(height: 14),

                          // Developer card
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: surfaceRaised,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: borderColor),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 48, height: 48,
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      colors: [primaryPurple, brightPurple],
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                    ),
                                    borderRadius: BorderRadius.circular(14),
                                    boxShadow: [
                                      BoxShadow(
                                        color: primaryPurple.withOpacity(0.25),
                                        blurRadius: 10,
                                        offset: const Offset(0, 4),
                                      ),
                                    ],
                                  ),
                                  child: const Icon(Icons.code_rounded,
                                      color: Colors.white, size: 22),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const Text('Anousha',
                                          style: TextStyle(fontSize: 16,
                                              fontWeight: FontWeight.w800,
                                              color: textDark)),
                                      const SizedBox(height: 2),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 8, vertical: 3),
                                        decoration: BoxDecoration(
                                          color: primaryPurple.withOpacity(0.10),
                                          borderRadius: BorderRadius.circular(6),
                                        ),
                                        child: const Text('Lead Developer',
                                            style: TextStyle(
                                                fontSize: 11,
                                                color: primaryPurple,
                                                fontWeight: FontWeight.w600)),
                                      ),
                                      const SizedBox(height: 8),
                                      const Text(
                                        'The visionary behind EliteFit\'s innovative architecture. '
                                            'Combining deep technical expertise with a passion for creating '
                                            'seamless experiences that motivate fitness enthusiasts worldwide.',
                                        style: TextStyle(fontSize: 12.5,
                                            color: textMuted, height: 1.5),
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

                    const SizedBox(height: 14),

                    _section(
                      icon: Icons.psychology_rounded,
                      title: 'Our Devotion',
                      content:
                      'We are devoted to your success. Every feature, every workout, every interaction is carefully crafted with your fitness journey in mind. Our commitment goes beyond just building an app — we\'re building a community of achievers.',
                    ),
                    const SizedBox(height: 14),

                    // ── Contact card ──────────────────────────────────
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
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
                            blurRadius: 20, offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(children: [
                            Container(
                              width: 40, height: 40,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.18),
                                borderRadius: BorderRadius.circular(11),
                              ),
                              child: const Icon(Icons.contact_mail_rounded,
                                  color: Colors.white, size: 20),
                            ),
                            const SizedBox(width: 12),
                            const Text('Get In Touch',
                                style: TextStyle(fontSize: 18,
                                    fontWeight: FontWeight.w800,
                                    color: Colors.white)),
                          ]),
                          const SizedBox(height: 18),
                          _contactRow(Icons.email_outlined,
                              'support@elitefit.app'),
                          const SizedBox(height: 10),
                          _contactRow(Icons.language_rounded,
                              'www.elitefit.app'),
                          const SizedBox(height: 14),
                          Text(
                            'We love hearing from our community! Reach out with questions, feedback, or just to share your fitness wins.',
                            style: TextStyle(fontSize: 13,
                                color: Colors.white.withOpacity(0.8),
                                height: 1.5),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 28),

                    // ── Footer ────────────────────────────────────────
                    Center(
                      child: Column(children: [
                        Text('Made with ♥ for fitness enthusiasts everywhere',
                            style: const TextStyle(color: textMuted,
                                fontSize: 13, fontStyle: FontStyle.italic),
                            textAlign: TextAlign.center),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 18, vertical: 8),
                          decoration: BoxDecoration(
                            color: primaryPurple.withOpacity(0.08),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: borderColor),
                          ),
                          child: const Text('© 2025 EliteFit. All rights reserved.',
                              style: TextStyle(color: textMid,
                                  fontSize: 12, fontWeight: FontWeight.w600)),
                        ),
                      ]),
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

  // ─── Section card ─────────────────────────────────────────────────────────

  Widget _section({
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
            blurRadius: 16, offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Container(
            width: 40, height: 40,
            decoration: BoxDecoration(
              color: primaryPurple.withOpacity(0.10),
              borderRadius: BorderRadius.circular(11),
            ),
            child: Icon(icon, color: primaryPurple, size: 20),
          ),
          const SizedBox(width: 12),
          Text(title, style: const TextStyle(fontSize: 15,
              fontWeight: FontWeight.w700, color: textDark)),
        ]),
        const SizedBox(height: 14),
        Container(height: 1,
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [
                Colors.transparent, borderColor, Colors.transparent,
              ]),
            )),
        const SizedBox(height: 14),
        Text(content, style: const TextStyle(fontSize: 13.5,
            height: 1.65, color: textMuted)),
      ]),
    );
  }

  // ─── Contact row ──────────────────────────────────────────────────────────

  Widget _contactRow(IconData icon, String text) => Row(children: [
    Container(
      width: 32, height: 32,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(icon, color: Colors.white, size: 16),
    ),
    const SizedBox(width: 12),
    Text(text, style: const TextStyle(fontSize: 14,
        color: Colors.white, fontWeight: FontWeight.w500)),
  ]);
}