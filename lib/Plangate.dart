import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

// ── Mode enum ──────────────────────────────────────────────────────────────────

enum AppMode { aiWorkout, mealPlanning, trainerAccess }

extension AppModeX on AppMode {
  String get label {
    switch (this) {
      case AppMode.aiWorkout:     return 'AI Workout';
      case AppMode.mealPlanning:  return 'Meal Planning';
      case AppMode.trainerAccess: return 'Trainer Access';
    }
  }

  IconData get icon {
    switch (this) {
      case AppMode.aiWorkout:     return Icons.bolt_rounded;
      case AppMode.mealPlanning:  return Icons.restaurant_menu_rounded;
      case AppMode.trainerAccess: return Icons.fitness_center_rounded;
    }
  }

  String get firestoreKey {
    switch (this) {
      case AppMode.aiWorkout:     return 'aiWorkout';
      case AppMode.mealPlanning:  return 'mealPlanning';
      case AppMode.trainerAccess: return 'trainerAccess';
    }
  }

  List<int> get unlockedBy {
    switch (this) {
      case AppMode.aiWorkout:     return [1, 2, 3]; // Pro+
      case AppMode.mealPlanning:  return [0, 1, 2, 3]; // Free+
      case AppMode.trainerAccess: return [2, 3]; // Elite+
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
  final int pkrPrice;

  const _PlanData({
    required this.name,
    required this.price,
    required this.period,
    this.badge,
    required this.color,
    required this.accent,
    required this.icon,
    required this.bullets,
    required this.pkrPrice,
  });

  bool isFree() => price == r'$0';
}

const _plans = <_PlanData>[
  _PlanData(
    name: 'Free',
    price: r'$0',
    period: '',
    pkrPrice: 0,
    color: Color(0xFF1A1630),
    accent: Color(0xFF8B7FC7),
    icon: Icons.person_outline_rounded,
    bullets: ['Basic library', 'Progress tracking', 'Meal Planning'],
  ),
  _PlanData(
    name: 'Pro',
    price: r'$9.99',
    period: '/mo',
    pkrPrice: 2780,
    badge: 'Popular',
    color: Color(0xFF2D1B69),
    accent: Color(0xFF9F6FF5),
    icon: Icons.bolt_rounded,
    bullets: ['AI Workouts', 'Meal Planning', 'Progress tracking'],
  ),
  _PlanData(
    name: 'Elite',
    price: r'$14.99',
    period: '/mo',
    pkrPrice: 4170,
    color: Color(0xFF1E1340),
    accent: Color(0xFFBA55D3),
    icon: Icons.star_rounded,
    bullets: ['AI Workouts', 'Trainer Access', 'All features'],
  ),
  _PlanData(
    name: 'Ultimate',
    price: r'$19.99',
    period: '/mo',
    pkrPrice: 5560,
    badge: 'Best Value',
    color: Color(0xFF251800),
    accent: Color(0xFFFFB703),
    icon: Icons.workspace_premium_rounded,
    bullets: ['Everything included', 'Priority support'],
  ),
];

const _bgMid   = Color(0xFF100D1E);
const _surface = Color(0xFF1A1630);
const _border  = Color(0xFF2E2850);
const _white   = Color(0xFFF8F5FF);
const _muted   = Color(0xFF8B7FC7);

// ══════════════════════════════════════════════════════════════════════════════
// Helper: Check if mode already unlocked in Firestore
// ══════════════════════════════════════════════════════════════════════════════

Future<bool> isModePurchased(AppMode mode) async {
  final uid = FirebaseAuth.instance.currentUser?.uid;
  if (uid == null) return false;

  try {
    final doc = await FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .get();
    final data = doc.data() ?? {};
    final unlockedModes =
        (data['unlockedModes'] as List?)?.cast<String>() ?? [];

    // Free mode always unlocked
    if (mode == AppMode.mealPlanning) return true;

    return unlockedModes.contains(mode.firestoreKey);
  } catch (_) {
    return false;
  }
}

// Save unlocked mode to Firestore
Future<void> savePurchasedMode(AppMode mode, String planName) async {
  final uid = FirebaseAuth.instance.currentUser?.uid;
  if (uid == null) return;
  try {
    await FirebaseFirestore.instance.collection('users').doc(uid).set({
      'unlockedModes': FieldValue.arrayUnion([mode.firestoreKey]),
      'subscription': {
        'plan':   planName,
        'paidAt': FieldValue.serverTimestamp(),
      },
    }, SetOptions(merge: true));
  } catch (_) {}
}

// ══════════════════════════════════════════════════════════════════════════════
// PlanGateSheet — shows only if NOT already purchased
// ══════════════════════════════════════════════════════════════════════════════

class PlanGateSheet extends StatefulWidget {
  final AppMode mode;
  final VoidCallback onUnlocked;

  const PlanGateSheet({
    super.key,
    required this.mode,
    required this.onUnlocked,
  });

  /// Smart show: checks Firestore first, skips gate if already purchased
  static Future<void> show(
      BuildContext context, {
        required AppMode mode,
        required VoidCallback onUnlocked,
      }) async {
    // Free mode — no gate
    if (mode == AppMode.mealPlanning) {
      onUnlocked();
      return;
    }

    // Already purchased — skip gate
    final purchased = await isModePurchased(mode);
    if (purchased) {
      onUnlocked();
      return;
    }

    // Show gate
    if (context.mounted) {
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (_) => PlanGateSheet(mode: mode, onUnlocked: onUnlocked),
      );
    }
  }

  @override
  State<PlanGateSheet> createState() => _PlanGateSheetState();
}

class _PlanGateSheetState extends State<PlanGateSheet> {
  int _selected = 1;

  void _onContinue() {
    final plan = _plans[_selected];

    if (plan.isFree()) {
      Navigator.pop(context);
      widget.onUnlocked();
      return;
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _PaymentSheet(
        plan: plan,
        mode: widget.mode,
        onSuccess: () {
          Navigator.pop(context);
          Navigator.pop(context);
          widget.onUnlocked();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final sh = MediaQuery.of(context).size.height;

    return Container(
      height: sh * 0.90,
      decoration: const BoxDecoration(
        color: _bgMid,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: Column(
        children: [
          const SizedBox(height: 12),
          Container(
            width: 40, height: 4,
            decoration: BoxDecoration(
                color: _border, borderRadius: BorderRadius.circular(2)),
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
                Text('Unlock ${widget.mode.label}',
                    style: const TextStyle(
                        color: _muted, fontSize: 13, fontWeight: FontWeight.w600)),
              ],
            ),
          ),

          const SizedBox(height: 16),
          const Text('Choose Your Plan',
              style: TextStyle(
                  color: _white, fontSize: 22, fontWeight: FontWeight.w800, letterSpacing: 0.3)),
          const SizedBox(height: 4),
          Text(
            widget.mode == AppMode.aiWorkout
                ? 'Requires Pro, Elite or Ultimate'
                : 'Requires Elite or Ultimate',
            style: const TextStyle(color: _muted, fontSize: 13),
          ),
          const SizedBox(height: 6),
          // One-time note
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 24),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFF0A2A1A),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFF25D366).withOpacity(0.4)),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.check_circle_rounded, color: Color(0xFF25D366), size: 14),
                SizedBox(width: 8),
                Text('One-time purchase — never asked again',
                    style: TextStyle(
                        color: Color(0xFF25D366), fontSize: 11, fontWeight: FontWeight.w600)),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Plan cards
          SizedBox(
            height: 310,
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
                          offset: const Offset(0, 8))]
                          : [],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (p.badge != null)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: p.accent.withOpacity(0.18),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(color: p.accent.withOpacity(0.4)),
                              ),
                              child: Text(p.badge!,
                                  style: TextStyle(
                                      color: p.accent,
                                      fontSize: 9,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: 0.5)),
                            )
                          else
                            const SizedBox(height: 20),

                          const SizedBox(height: 10),

                          Container(
                            width: 40, height: 40,
                            decoration: BoxDecoration(
                              color: p.accent.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(p.icon, color: p.accent, size: 22),
                          ),

                          const SizedBox(height: 12),

                          Text(p.name,
                              style: TextStyle(
                                  color: p.accent,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 1)),

                          const SizedBox(height: 2),

                          // USD price
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(p.price,
                                  style: const TextStyle(
                                      color: _white,
                                      fontSize: 22,
                                      fontWeight: FontWeight.w800,
                                      height: 1)),
                              if (p.period.isNotEmpty)
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 2),
                                  child: Text(p.period,
                                      style: const TextStyle(color: _muted, fontSize: 11)),
                                ),
                            ],
                          ),

                          // PKR price
                          if (p.pkrPrice > 0)
                            Text('≈ Rs ${p.pkrPrice}/mo',
                                style: TextStyle(
                                    color: p.accent.withOpacity(0.8),
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600)),

                          const SizedBox(height: 10),
                          Container(height: 1, color: p.accent.withOpacity(0.12)),
                          const SizedBox(height: 8),

                          ...p.bullets.map((b) => Padding(
                            padding: const EdgeInsets.only(bottom: 5),
                            child: Row(
                              children: [
                                Icon(
                                  unlocked ? Icons.check_circle_rounded : Icons.lock_outline_rounded,
                                  size: 13,
                                  color: unlocked ? p.accent : _muted.withOpacity(0.4),
                                ),
                                const SizedBox(width: 6),
                                Expanded(
                                  child: Text(b,
                                      style: TextStyle(
                                        color: unlocked ? _white : _muted.withOpacity(0.5),
                                        fontSize: 10,
                                        fontWeight: FontWeight.w500,
                                      ),
                                      overflow: TextOverflow.ellipsis),
                                ),
                              ],
                            ),
                          )),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 8),

          // Warning if plan doesn't unlock mode
          if (!widget.mode.unlockedBy.contains(_selected))
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: const Color(0xFF2A1010),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFF7C2020).withOpacity(0.5)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.lock_rounded, color: Color(0xFFEF4444), size: 16),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        widget.mode == AppMode.aiWorkout
                            ? 'AI Workout requires Pro plan or higher'
                            : 'Trainer Access requires Elite plan or higher',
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

          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 12),
            child: SizedBox(
              width: double.infinity,
              height: 54,
              child: _GradientButton(
                color: _plans[_selected].accent,
                label: _plans[_selected].isFree()
                    ? 'Continue Free →'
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
                Icon(Icons.lock_rounded, size: 12, color: _muted.withOpacity(0.6)),
                const SizedBox(width: 6),
                Text('Secure payment · One-time unlock · Never asked again',
                    style: TextStyle(color: _muted.withOpacity(0.6), fontSize: 11)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// _PaymentSheet
// ══════════════════════════════════════════════════════════════════════════════

class _PaymentSheet extends StatefulWidget {
  final _PlanData plan;
  final AppMode mode;
  final VoidCallback onSuccess;

  const _PaymentSheet({
    required this.plan,
    required this.mode,
    required this.onSuccess,
  });

  @override
  State<_PaymentSheet> createState() => _PaymentSheetState();
}

class _PaymentSheetState extends State<_PaymentSheet> {
  int  _method    = 0;
  bool _processing = false;
  bool _copied     = false;

  static const _bankName    = 'HBL (Habib Bank Limited)';
  static const _accountName = 'EliteFit Pvt. Ltd.';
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
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;

    // ✅ Save to Firestore so gate never shows again
    await savePurchasedMode(widget.mode, widget.plan.name);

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
            color: sel ? widget.plan.accent.withOpacity(0.15) : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: sel ? widget.plan.accent : _border,
              width: sel ? 1.5 : 1,
            ),
          ),
          child: Column(
            children: [
              Icon(icon, color: sel ? widget.plan.accent : _muted, size: 22),
              const SizedBox(height: 4),
              Text(label,
                  style: TextStyle(
                      color: sel ? widget.plan.accent : _muted,
                      fontSize: 11,
                      fontWeight: FontWeight.w700),
                  textAlign: TextAlign.center),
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
                    style: const TextStyle(color: _muted, fontSize: 11, fontWeight: FontWeight.w600)),
                const SizedBox(height: 2),
                Text(value,
                    style: const TextStyle(color: _white, fontSize: 14, fontWeight: FontWeight.w700)),
              ],
            ),
          ),
          if (copyable)
            GestureDetector(
              onTap: () => _copyToClipboard(value),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: _copied ? const Color(0xFF14532D) : _surface,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: _border),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      _copied ? Icons.check_rounded : Icons.copy_rounded,
                      size: 14,
                      color: _copied ? const Color(0xFF4ADE80) : _muted,
                    ),
                    const SizedBox(width: 4),
                    Text(_copied ? 'Copied' : 'Copy',
                        style: TextStyle(
                            color: _copied ? const Color(0xFF4ADE80) : _muted,
                            fontSize: 11,
                            fontWeight: FontWeight.w600)),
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
            Center(
              child: Container(
                width: 40, height: 4,
                decoration: BoxDecoration(color: _border, borderRadius: BorderRadius.circular(2)),
              ),
            ),

            const SizedBox(height: 20),

            // Plan summary
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: widget.plan.color,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: widget.plan.accent.withOpacity(0.4)),
              ),
              child: Row(
                children: [
                  Icon(widget.plan.icon, color: widget.plan.accent, size: 22),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('${widget.plan.name} Plan',
                            style: const TextStyle(
                                color: _white, fontWeight: FontWeight.w700, fontSize: 15)),
                        Text('Billed monthly · Cancel anytime',
                            style: TextStyle(color: _muted, fontSize: 11)),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text('${widget.plan.price}${widget.plan.period}',
                          style: TextStyle(
                              color: widget.plan.accent,
                              fontWeight: FontWeight.w800,
                              fontSize: 16)),
                      Text('≈ Rs ${widget.plan.pkrPrice}/mo',
                          style: TextStyle(
                              color: widget.plan.accent.withOpacity(0.75),
                              fontSize: 11,
                              fontWeight: FontWeight.w600)),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 22),

            const Text('Select Payment Method',
                style: TextStyle(color: _white, fontWeight: FontWeight.w700, fontSize: 15)),

            const SizedBox(height: 12),

            Row(
              children: [
                _methodTab(0, 'Bank\nTransfer', Icons.account_balance_rounded),
                const SizedBox(width: 10),
                _methodTab(1, 'Google\nPlay', Icons.shop_rounded),
              ],
            ),

            const SizedBox(height: 22),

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
                        const Text('Pakistani Bank Transfer',
                            style: TextStyle(color: _white, fontWeight: FontWeight.w700, fontSize: 14)),
                      ],
                    ),
                    const SizedBox(height: 18),
                    _infoRow('Bank', _bankName),
                    _infoRow('Account Name', _accountName),
                    _infoRow('Account No.', _accountNo, copyable: true),
                    _infoRow('IBAN', _iban, copyable: true),
                    // PKR amount
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: widget.plan.accent.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: widget.plan.accent.withOpacity(0.2)),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.currency_rupee_rounded,
                              color: widget.plan.accent, size: 16),
                          const SizedBox(width: 8),
                          Text('Transfer Amount: Rs ${widget.plan.pkrPrice}/month',
                              style: TextStyle(
                                  color: widget.plan.accent,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 14),

              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFF0A2A1A),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFF25D366).withOpacity(0.3)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.chat_rounded, color: Color(0xFF25D366), size: 20),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('After transfer, send screenshot to:',
                              style: TextStyle(color: _muted, fontSize: 11, fontWeight: FontWeight.w500)),
                          const SizedBox(height: 2),
                          GestureDetector(
                            onTap: () => _copyToClipboard(_whatsapp),
                            child: const Text(_whatsapp + '  (WhatsApp)',
                                style: TextStyle(
                                    color: Color(0xFF25D366),
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700)),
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
                    const Text('Google Play Billing',
                        style: TextStyle(color: _white, fontWeight: FontWeight.w700, fontSize: 16)),
                    const SizedBox(height: 8),
                    Text(
                      'Your subscription will be charged via Google Play.\n'
                          'Manage or cancel anytime from Play Store → Subscriptions.',
                      style: const TextStyle(color: _muted, fontSize: 12, height: 1.6),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0D0D1A),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: _border),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.currency_rupee_rounded, color: _muted, size: 16),
                          const SizedBox(width: 6),
                          Text('Rs ${widget.plan.pkrPrice}/mo',
                              style: const TextStyle(
                                  color: _white, fontWeight: FontWeight.w700, fontSize: 15)),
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
                Icon(Icons.verified_user_rounded, size: 13, color: _muted.withOpacity(0.6)),
                const SizedBox(width: 6),
                Text('Secure · One-time unlock · Never asked again',
                    style: TextStyle(color: _muted.withOpacity(0.6), fontSize: 11)),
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
}

// ── Gradient button ────────────────────────────────────────────────────────────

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
            : const LinearGradient(colors: [Color(0xFF2E2850), Color(0xFF2E2850)]),
        borderRadius: BorderRadius.circular(16),
        boxShadow: enabled
            ? [BoxShadow(color: color.withOpacity(0.35), blurRadius: 18, offset: const Offset(0, 6))]
            : [],
      ),
      child: ElevatedButton(
        onPressed: (enabled && !loading) ? onTap : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          disabledBackgroundColor: Colors.transparent,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        child: loading
            ? const SizedBox(
          width: 22, height: 22,
          child: CircularProgressIndicator(
              strokeWidth: 2.5,
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white)),
        )
            : Text(label,
            style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.2)),
      ),
    );
  }
}