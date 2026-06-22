import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// ── Mode enum ──────────────────────────────────────────────────────────────────

enum AppMode { aiWorkout, mealPlanning, trainerAccess }

extension AppModeX on AppMode {
  String get label {
    switch (this) {
      case AppMode.aiWorkout:      return 'AI Workout';
      case AppMode.mealPlanning:   return 'Meal Planning';
      case AppMode.trainerAccess:  return 'Trainer Access';
    }
  }

  IconData get icon {
    switch (this) {
      case AppMode.aiWorkout:      return Icons.bolt_rounded;
      case AppMode.mealPlanning:   return Icons.restaurant_menu_rounded;
      case AppMode.trainerAccess:  return Icons.fitness_center_rounded;
    }
  }

  /// Which plan indices (0=Free,1=Pro,2=Elite,3=Ultimate) unlock this mode
  List<int> get unlockedBy {
    switch (this) {
      case AppMode.aiWorkout:      return [0, 1, 2, 3]; // Free+ (Pro+Meals)
      case AppMode.mealPlanning:   return [0, 1, 2, 3]; // Free+ (Pro+Meals)
      case AppMode.trainerAccess:  return [0, 1, 2, 3];        // Elite+
    }
  }
}

// ── Plan data ──────────────────────────────────────────────────────────────────

class _PlanData {
  final String name, price, period;
  final String? badge;
  final Color color, accent;
  final IconData icon;
  final List<String> bullets;

  const _PlanData({
    required this.name,
    required this.price,
    required this.period,
    this.badge,
    required this.color,
    required this.accent,
    required this.icon,
    required this.bullets,
  });

  bool isFree() => price == r'$0';
}

const _plans = <_PlanData>[
  _PlanData(
    name: 'Free',
    price: r'$0',
    period: '',
    color: Color(0xFF1A1630),
    accent: Color(0xFF8B7FC7),
    icon: Icons.person_outline_rounded,
    bullets: ['Basic library', 'Progress tracking'],
  ),
  _PlanData(
    name: 'Pro',
    price: r'$9.99',
    period: '/mo',
    badge: 'Popular',
    color: Color(0xFF2D1B69),
    accent: Color(0xFF9F6FF5),
    icon: Icons.bolt_rounded,
    bullets: ['AI Workouts', 'Meal Planning'],
  ),
  _PlanData(
    name: 'Elite',
    price: r'$14.99',
    period: '/mo',
    color: Color(0xFF1E1340),
    accent: Color(0xFFBA55D3),
    icon: Icons.star_rounded,
    bullets: ['Meal Planning', 'Trainer Access'],
  ),
  _PlanData(
    name: 'Ultimate',
    price: r'$19.99',
    period: '/mo',
    badge: 'Best Value',
    color: Color(0xFF251800),
    accent: Color(0xFFFFB703),
    icon: Icons.workspace_premium_rounded,
    bullets: ['Everything included'],
  ),
];

// ── Theme constants ────────────────────────────────────────────────────────────

const _bgMid        = Color(0xFF100D1E);
const _surface      = Color(0xFF1A1630);
const _border       = Color(0xFF2E2850);
const _white        = Color(0xFFF8F5FF);
const _muted        = Color(0xFF8B7FC7);

// ══════════════════════════════════════════════════════════════════════════════
// PlanGateSheet — Step 1: pick a plan
// ══════════════════════════════════════════════════════════════════════════════

class PlanGateSheet extends StatefulWidget {
  final AppMode mode;
  final VoidCallback onUnlocked;

  const PlanGateSheet({
    super.key,
    required this.mode,
    required this.onUnlocked,
  });

  /// Convenience: show as bottom sheet
  static void show(
      BuildContext context, {
        required AppMode mode,
        required VoidCallback onUnlocked,
      }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => PlanGateSheet(mode: mode, onUnlocked: onUnlocked),
    );
  }

  @override
  State<PlanGateSheet> createState() => _PlanGateSheetState();
}

class _PlanGateSheetState extends State<PlanGateSheet> {
  int _selected = 1; // default Pro

  void _onContinue() {
    final plan = _plans[_selected];

    if (plan.isFree()) {
      // Free → close sheet, go directly to mode
      Navigator.pop(context);
      widget.onUnlocked();
      return;
    }

    // Paid → open payment sheet on top
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _PaymentSheet(
        plan: plan,
        onSuccess: () {
          Navigator.pop(context); // close payment sheet
          Navigator.pop(context); // close plan sheet
          widget.onUnlocked();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final sh = MediaQuery.of(context).size.height;

    return Container(
      height: sh * 0.88,
      decoration: const BoxDecoration(
        color: _bgMid,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: Column(
        children: [
          // Handle
          const SizedBox(height: 12),
          Container(
            width: 40, height: 4,
            decoration: BoxDecoration(
              color: _border,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 20),

          // Mode badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: _surface,
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: _border),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(widget.mode.icon, color: _muted, size: 16),
                const SizedBox(width: 8),
                Text(
                  'Unlock ${widget.mode.label}',
                  style: const TextStyle(
                    color: _muted,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          const Text(
            'Choose Your Plan',
            style: TextStyle(
              color: _white,
              fontSize: 22,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.3,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Cancel anytime · No hidden fees',
            style: TextStyle(color: _muted, fontSize: 13),
          ),

          const SizedBox(height: 20),

          // Plan cards — horizontal scroll
          SizedBox(
            height: 300,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: _plans.length,
              itemBuilder: (context, i) {
                final p = _plans[i];
                final sel = i == _selected;
                final unlocked = widget.mode.unlockedBy.contains(i);

                return GestureDetector(
                  onTap: () => setState(() => _selected = i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 260),
                    curve: Curves.easeInOut,
                    width: 168,
                    margin: const EdgeInsets.only(right: 12, bottom: 6, top: 4),
                    decoration: BoxDecoration(
                      color: p.color,
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(
                        color: sel ? p.accent : _border,
                        width: sel ? 2.5 : 1,
                      ),
                      boxShadow: sel
                          ? [BoxShadow(
                        color: p.accent.withOpacity(0.35),
                        blurRadius: 22,
                        offset: const Offset(0, 8),
                      )]
                          : [],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Badge or spacer
                          if (p.badge != null)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: p.accent.withOpacity(0.18),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                    color: p.accent.withOpacity(0.4)),
                              ),
                              child: Text(
                                p.badge!,
                                style: TextStyle(
                                  color: p.accent,
                                  fontSize: 9,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            )
                          else
                            const SizedBox(height: 20),

                          const SizedBox(height: 10),

                          // Icon
                          Container(
                            width: 40, height: 40,
                            decoration: BoxDecoration(
                              color: p.accent.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(p.icon, color: p.accent, size: 22),
                          ),

                          const SizedBox(height: 12),

                          // Name
                          Text(
                            p.name,
                            style: TextStyle(
                              color: p.accent,
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1,
                            ),
                          ),

                          const SizedBox(height: 2),

                          // Price
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                p.price,
                                style: const TextStyle(
                                  color: _white,
                                  fontSize: 24,
                                  fontWeight: FontWeight.w800,
                                  height: 1,
                                ),
                              ),
                              if (p.period.isNotEmpty)
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 2),
                                  child: Text(
                                    p.period,
                                    style: const TextStyle(
                                        color: _muted, fontSize: 12),
                                  ),
                                ),
                            ],
                          ),

                          const SizedBox(height: 12),
                          Container(height: 1,
                              color: p.accent.withOpacity(0.12)),
                          const SizedBox(height: 10),

                          // Features
                          ...p.bullets.map((b) => Padding(
                            padding: const EdgeInsets.only(bottom: 6),
                            child: Row(
                              children: [
                                Icon(Icons.check_circle_rounded,
                                    size: 13, color: p.accent),
                                const SizedBox(width: 6),
                                Expanded(
                                  child: Text(
                                    b,
                                    style: const TextStyle(
                                      color: _white,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          )),

                          // Lock indicator if this plan doesn't unlock the mode
                          if (!unlocked) ...[
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                Icon(Icons.lock_outline_rounded,
                                    size: 12,
                                    color: _muted.withOpacity(0.5)),
                                const SizedBox(width: 4),
                                Text(
                                  'No trainer',
                                  style: TextStyle(
                                    color: _muted.withOpacity(0.5),
                                    fontSize: 10,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 16),

          // Unlock warning for incompatible plan
          if (!widget.mode.unlockedBy.contains(_selected))
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: const Color(0xFF2A1010),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                      color: const Color(0xFF7C2020).withOpacity(0.5)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.lock_rounded,
                        color: Color(0xFFEF4444), size: 16),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        '${widget.mode.label} requires Elite or Ultimate',
                        style: const TextStyle(
                            color: Color(0xFFEF4444),
                            fontSize: 12,
                            fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
              ),
            ),

          const Spacer(),

          // CTA
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 12),
            child: SizedBox(
              width: double.infinity,
              height: 54,
              child: _GradientButton(
                color: _plans[_selected].accent,
                label: _plans[_selected].isFree()
                    ? 'Start Free Trial →'
                    : 'Continue with ${_plans[_selected].name} →',
                enabled: widget.mode.unlockedBy.contains(_selected),
                onTap: _onContinue,
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(bottom: 28),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.lock_rounded,
                    size: 12, color: _muted.withOpacity(0.6)),
                const SizedBox(width: 6),
                Text(
                  'Secure payment · Cancel anytime',
                  style: TextStyle(
                      color: _muted.withOpacity(0.6), fontSize: 11),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// _PaymentSheet — Step 2: pay (Pakistani bank / Google Play)
// ══════════════════════════════════════════════════════════════════════════════

class _PaymentSheet extends StatefulWidget {
  final _PlanData plan;
  final VoidCallback onSuccess;

  const _PaymentSheet({required this.plan, required this.onSuccess});

  @override
  State<_PaymentSheet> createState() => _PaymentSheetState();
}

class _PaymentSheetState extends State<_PaymentSheet> {
  // 0 = Pakistani Bank Transfer, 1 = Google Play
  int _method = 0;
  bool _processing = false;
  bool _copied = false;

  // ── Pakistani bank details (edit as needed) ────────────────────────────────
  static const _bankName    = 'HBL (Habib Bank Limited)';
  static const _accountName = 'FitApp Pvt. Ltd.';
  static const _accountNo   = '0123-4567890-001';
  static const _iban        = 'PK36HABB0000123456780001';
  static const _whatsapp    = '+92 300 1234567';

  void _copyToClipboard(String text) {
    Clipboard.setData(ClipboardData(text: text));
    setState(() => _copied = true);
    Future.delayed(const Duration(seconds: 2),
            () { if (mounted) setState(() => _copied = false); });
  }

  Future<void> _confirm() async {
    setState(() => _processing = true);
    await Future.delayed(const Duration(seconds: 2)); // 🔌 replace with real payment SDK
    if (!mounted) return;
    setState(() => _processing = false);
    widget.onSuccess();
  }

  Widget _methodTab(int index, String label, IconData icon) {
    final sel = _method == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _method = index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: sel
                ? widget.plan.accent.withOpacity(0.15)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: sel ? widget.plan.accent : _border,
              width: sel ? 1.5 : 1,
            ),
          ),
          child: Column(
            children: [
              Icon(icon,
                  color: sel ? widget.plan.accent : _muted, size: 22),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  color: sel ? widget.plan.accent : _muted,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoRow(String label, String value, {bool copyable = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: const TextStyle(
                        color: _muted, fontSize: 11,
                        fontWeight: FontWeight.w600)),
                const SizedBox(height: 2),
                Text(value,
                    style: const TextStyle(
                        color: _white, fontSize: 14,
                        fontWeight: FontWeight.w700)),
              ],
            ),
          ),
          if (copyable)
            GestureDetector(
              onTap: () => _copyToClipboard(value),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(
                    horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: _copied
                      ? const Color(0xFF14532D)
                      : _surface,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: _border),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      _copied
                          ? Icons.check_rounded
                          : Icons.copy_rounded,
                      size: 14,
                      color: _copied
                          ? const Color(0xFF4ADE80)
                          : _muted,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      _copied ? 'Copied' : 'Copy',
                      style: TextStyle(
                        color: _copied
                            ? const Color(0xFF4ADE80)
                            : _muted,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: _bgMid,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom + 28,
        left: 24, right: 24, top: 20,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Handle
            Center(
              child: Container(
                width: 40, height: 4,
                decoration: BoxDecoration(
                    color: _border,
                    borderRadius: BorderRadius.circular(2)),
              ),
            ),

            const SizedBox(height: 20),

            // Plan pill
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                  horizontal: 18, vertical: 14),
              decoration: BoxDecoration(
                color: widget.plan.color,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                    color: widget.plan.accent.withOpacity(0.4)),
              ),
              child: Row(
                children: [
                  Icon(widget.plan.icon,
                      color: widget.plan.accent, size: 22),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${widget.plan.name} Plan',
                          style: const TextStyle(
                              color: _white,
                              fontWeight: FontWeight.w700,
                              fontSize: 15),
                        ),
                        Text(
                          'Billed monthly · Cancel anytime',
                          style: TextStyle(
                              color: _muted, fontSize: 11),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    '${widget.plan.price}${widget.plan.period}',
                    style: TextStyle(
                        color: widget.plan.accent,
                        fontWeight: FontWeight.w800,
                        fontSize: 18),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 22),

            const Text(
              'Select Payment Method',
              style: TextStyle(
                  color: _white,
                  fontWeight: FontWeight.w700,
                  fontSize: 15),
            ),

            const SizedBox(height: 12),

            // Method tabs
            Row(
              children: [
                _methodTab(0, 'Bank\nTransfer', Icons.account_balance_rounded),
                const SizedBox(width: 10),
                _methodTab(1, 'Google\nPlay', Icons.shop_rounded),
              ],
            ),

            const SizedBox(height: 22),

            // ── Bank Transfer ──────────────────────────────────────────────
            if (_method == 0) ...[
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: _surface,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: _border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: const Color(0xFF00A651).withOpacity(0.15),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(Icons.account_balance_rounded,
                              color: Color(0xFF00A651), size: 20),
                        ),
                        const SizedBox(width: 12),
                        const Text(
                          'Pakistani Bank Transfer',
                          style: TextStyle(
                              color: _white,
                              fontWeight: FontWeight.w700,
                              fontSize: 14),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    _infoRow('Bank', _bankName),
                    _infoRow('Account Name', _accountName),
                    _infoRow('Account No.', _accountNo, copyable: true),
                    _infoRow('IBAN', _iban, copyable: true),
                  ],
                ),
              ),

              const SizedBox(height: 14),

              // WhatsApp confirmation note
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFF0A2A1A),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                      color: const Color(0xFF25D366).withOpacity(0.3)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.chat_rounded,
                        color: Color(0xFF25D366), size: 20),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'After transfer, send screenshot to:',
                            style: TextStyle(
                                color: _muted,
                                fontSize: 11,
                                fontWeight: FontWeight.w500),
                          ),
                          const SizedBox(height: 2),
                          GestureDetector(
                            onTap: () =>
                                _copyToClipboard(_whatsapp),
                            child: const Text(
                              _whatsapp + '  (WhatsApp)',
                              style: TextStyle(
                                  color: Color(0xFF25D366),
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 22),

              SizedBox(
                width: double.infinity,
                height: 54,
                child: _GradientButton(
                  color: widget.plan.accent,
                  label: 'I\'ve Sent the Payment ✓',
                  onTap: _confirm,
                  loading: _processing,
                ),
              ),
            ],

            // ── Google Play ────────────────────────────────────────────────
            if (_method == 1) ...[
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: _surface,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: _border),
                ),
                child: Column(
                  children: [
                    // Google Play logo colours
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _gplayDot(const Color(0xFFEA4335)),
                        _gplayDot(const Color(0xFFFBBC04)),
                        _gplayDot(const Color(0xFF34A853)),
                        _gplayDot(const Color(0xFF4285F4)),
                      ],
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Google Play Billing',
                      style: TextStyle(
                          color: _white,
                          fontWeight: FontWeight.w700,
                          fontSize: 16),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Your subscription will be charged via Google Play.\n'
                          'Manage or cancel anytime from Play Store → Subscriptions.',
                      style: const TextStyle(
                          color: _muted, fontSize: 12, height: 1.6),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0D0D1A),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: _border),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.currency_rupee_rounded,
                              color: _muted, size: 16),
                          const SizedBox(width: 6),
                          Text(
                            '≈ PKR ${_usdToPkr(widget.plan.price)}/mo',
                            style: const TextStyle(
                              color: _white,
                              fontWeight: FontWeight.w700,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 22),

              SizedBox(
                width: double.infinity,
                height: 54,
                child: _GradientButton(
                  color: const Color(0xFF4285F4),
                  label: 'Subscribe via Google Play',
                  onTap: _confirm,
                  loading: _processing,
                ),
              ),
            ],

            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.verified_user_rounded,
                    size: 13, color: _muted.withOpacity(0.6)),
                const SizedBox(width: 6),
                Text(
                  'Secure · Encrypted · No auto-renewal surprises',
                  style: TextStyle(
                      color: _muted.withOpacity(0.6), fontSize: 11),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _gplayDot(Color c) => Container(
    width: 14, height: 14,
    margin: const EdgeInsets.symmetric(horizontal: 3),
    decoration: BoxDecoration(color: c, shape: BoxShape.circle),
  );

  String _usdToPkr(String usd) {
    final num = double.tryParse(usd.replaceAll(r'$', '')) ?? 0;
    return (num * 278).toStringAsFixed(0); // update rate as needed
  }
}

// ── Shared gradient button ─────────────────────────────────────────────────────

class _GradientButton extends StatelessWidget {
  final Color color;
  final String label;
  final VoidCallback onTap;
  final bool loading;
  final bool enabled;

  const _GradientButton({
    required this.color,
    required this.label,
    required this.onTap,
    this.loading = false,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: enabled
            ? LinearGradient(colors: [color, color.withOpacity(0.7)])
            : const LinearGradient(
            colors: [Color(0xFF2E2850), Color(0xFF2E2850)]),
        borderRadius: BorderRadius.circular(16),
        boxShadow: enabled
            ? [BoxShadow(
          color: color.withOpacity(0.35),
          blurRadius: 18,
          offset: const Offset(0, 6),
        )]
            : [],
      ),
      child: ElevatedButton(
        onPressed: (enabled && !loading) ? onTap : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          disabledBackgroundColor: Colors.transparent,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16)),
        ),
        child: loading
            ? const SizedBox(
          width: 22, height: 22,
          child: CircularProgressIndicator(
            strokeWidth: 2.5,
            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
          ),
        )
            : Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 15,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.2,
          ),
        ),
      ),
    );
  }
}
