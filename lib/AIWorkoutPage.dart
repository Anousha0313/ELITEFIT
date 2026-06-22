import 'package:flutter/material.dart';
import 'package:newproject/Plangate.dart';
import 'package:newproject/PostureCameraPage.dart';

class AIWorkoutPage extends StatelessWidget {
  // ─── Palette: matches app light theme ────────────────────────────
  static const Color _bgLight      = Color(0xFFF5F3FF);
  static const Color _bgMid        = Color(0xFFEDE9FE);
  static const Color _surfaceCard  = Color(0xFFFFFFFF);
  static const Color _surfaceBorder= Color(0xFFDDD6FE);
  static const Color _primaryPurple= Color(0xFF7C3AED);
  static const Color _brightPurple = Color(0xFF9F6FF5);
  static const Color _accentViolet = Color(0xFFB794F4);
  static const Color _deepViolet   = Color(0xFF5B21B6);
  static const Color _textDark     = Color(0xFF1E1B2E);
  static const Color _mutedLavender= Color(0xFF6D5FA6);
  static const Color _dimPurple    = Color(0xFFB8AEDD);

  const AIWorkoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [_bgLight, _bgMid, Color(0xFFF0EBFF), _bgLight],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ── Hero banner ──────────────────────────────────────
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [_primaryPurple, _brightPurple],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: _primaryPurple.withOpacity(0.35),
                    blurRadius: 28,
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
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.20),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(
                          Icons.self_improvement_rounded,
                          color: Colors.white,
                          size: 28,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('AI Workout',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                              )),
                          Text('Powered by MediaPipe',
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.75),
                                fontSize: 12,
                              )),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Real-time posture correction\nand form analysis using your camera.',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      height: 1.55,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 16),
                  // ── Supported exercises pills ─────────────────
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      '🏋️ Squat',
                      '💪 Push-Up',
                      '💪 Bicep Curl',
                      '🙆 Shoulder Press',
                      '🦵 Lunge',
                      '⭐ Jumping Jack',
                    ].map((e) => Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.18),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                            color: Colors.white.withOpacity(0.25)),
                      ),
                      child: Text(e,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          )),
                    )).toList(),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // ── Section label ────────────────────────────────────
            const Text('Features',
                style: TextStyle(
                  color: _textDark,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                )),

            const SizedBox(height: 12),

            // ── Feature tiles ────────────────────────────────────
            ...[
              (
              Icons.camera_alt_rounded,
              'Live Posture Detection',
              'AI analyses your form frame by frame in real-time',
              _primaryPurple,
              ),
              (
              Icons.warning_amber_rounded,
              'Instant Form Corrections',
              'Get audio and visual cues before injuries happen',
              const Color(0xFFD97706),
              ),
              (
              Icons.bar_chart_rounded,
              'Rep & Set Tracking',
              'Automatic rep counting via movement detection',
              const Color(0xFF059669),
              ),
              (
              Icons.feedback_rounded,
              'Detailed Feedback',
              'Per-rep scoring: Correct, Partial, or Incorrect',
              _brightPurple,
              ),
              (
              Icons.speed_rounded,
              'Speed Analytics',
              'Average rep speed and session history tracking',
              const Color(0xFF0097A7),
              ),
            ].map((f) => _FeatureTile(
                icon: f.$1,
                title: f.$2,
                subtitle: f.$3,
                iconColor: f.$4)),

            const SizedBox(height: 24),

            // ── How it works ─────────────────────────────────────
            const Text('How it works',
                style: TextStyle(
                  color: _textDark,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                )),
            const SizedBox(height: 12),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: _surfaceCard,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: _surfaceBorder, width: 1.2),
                boxShadow: [
                  BoxShadow(
                    color: _primaryPurple.withOpacity(0.06),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  _StepRow(
                    step: '1',
                    text: 'Make sure your PC is running the AI server on the same WiFi',
                    color: _primaryPurple,
                  ),
                  _dividerLine(),
                  _StepRow(
                    step: '2',
                    text: 'Select your exercise from the list',
                    color: _brightPurple,
                  ),
                  _dividerLine(),
                  _StepRow(
                    step: '3',
                    text: 'Point your phone camera at yourself and press Start',
                    color: _accentViolet,
                  ),
                  _dividerLine(),
                  _StepRow(
                    step: '4',
                    text: 'AI tracks your reps and gives form corrections live',
                    color: const Color(0xFF059669),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            // ── CTA button ───────────────────────────────────────
            GestureDetector(
              onTap: () {
                PlanGateSheet.show(
                  context,
                  mode: AppMode.aiWorkout,
                  onUnlocked: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => PostureCameraPage()),
                  ),
                );
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 18),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [_primaryPurple, _deepViolet],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: _primaryPurple.withOpacity(0.35),
                      blurRadius: 20,
                      spreadRadius: 1,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.play_arrow_rounded,
                        color: Colors.white, size: 24),
                    SizedBox(width: 10),
                    Text(
                      'Start AI Workout',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.info_outline_rounded,
                      size: 13, color: _dimPurple),
                  const SizedBox(width: 5),
                  Text(
                    'Requires camera permission & WiFi connection to AI server',
                    style: TextStyle(color: _mutedLavender, fontSize: 11),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _dividerLine() => Divider(
      color: _surfaceBorder, height: 1,
      indent: 12, endIndent: 12);
}

// ─── Feature Tile ─────────────────────────────────────────────────────────────

class _FeatureTile extends StatelessWidget {
  final IconData icon;
  final String   title;
  final String   subtitle;
  final Color    iconColor;

  const _FeatureTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.iconColor,
  });

  static const Color _surfaceCard  = Color(0xFFFFFFFF);
  static const Color _surfaceBorder= Color(0xFFDDD6FE);
  static const Color _textDark     = Color(0xFF1E1B2E);
  static const Color _mutedLavender= Color(0xFF6D5FA6);
  static const Color _primaryPurple= Color(0xFF7C3AED);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _surfaceCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _surfaceBorder, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: _primaryPurple.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.10),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        color: _textDark,
                        fontSize: 14,
                        fontWeight: FontWeight.w700)),
                const SizedBox(height: 2),
                Text(subtitle,
                    style: const TextStyle(
                        color: _mutedLavender, fontSize: 12,
                        height: 1.4)),
              ],
            ),
          ),
          Icon(Icons.chevron_right_rounded,
              color: _mutedLavender.withOpacity(0.5), size: 18),
        ],
      ),
    );
  }
}

// ─── Step Row ─────────────────────────────────────────────────────────────────

class _StepRow extends StatelessWidget {
  final String step;
  final String text;
  final Color  color;

  const _StepRow({
    required this.step,
    required this.text,
    required this.color,
  });

  static const Color _textDark     = Color(0xFF1E1B2E);
  static const Color _mutedLavender= Color(0xFF6D5FA6);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
      child: Row(
        children: [
          Container(
            width: 28, height: 28,
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              shape: BoxShape.circle,
              border: Border.all(color: color.withOpacity(0.3)),
            ),
            child: Center(
              child: Text(step,
                  style: TextStyle(
                    color: color,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                  )),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(text,
                style: const TextStyle(
                  color: _textDark,
                  fontSize: 13,
                  height: 1.4,
                )),
          ),
        ],
      ),
    );
  }
}