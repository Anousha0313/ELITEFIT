import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

const _bgLight       = Color(0xFFF5F3FF);
const _bgMid         = Color(0xFFEDE9FE);
const _surfaceCard   = Color(0xFFFFFFFF);
const _surfaceBorder = Color(0xFFDDD6FE);
const _primaryPurple = Color(0xFF7C3AED);
const _brightPurple  = Color(0xFF9F6FF5);
const _deepViolet    = Color(0xFF5B21B6);
const _textDark      = Color(0xFF1E1B2E);
const _mutedLavender = Color(0xFF6D5FA6);
const _dimPurple     = Color(0xFFB8AEDD);
const _scoreGreen    = Color(0xFF059669);
const _scoreAmber    = Color(0xFFD97706);

class UserProgressPage extends StatefulWidget {
  const UserProgressPage({super.key});

  @override
  State<UserProgressPage> createState() => _UserProgressPageState();
}

class _UserProgressPageState extends State<UserProgressPage> {
  final _uid = FirebaseAuth.instance.currentUser?.uid;
  final _db  = FirebaseFirestore.instance;

  String _name   = '';
  String _goal   = '';
  String _weight = '';
  String _height = '';

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    if (_uid == null) return;
    final doc  = await _db.collection('users').doc(_uid).get();
    final data = doc.data() ?? {};
    if (mounted) {
      setState(() {
        // ── FIX 1: handle both String and num types ───────────────
        _name   = (data['name']   as String?)?.isNotEmpty == true
            ? data['name'] as String
            : (data['email'] as String? ?? 'Athlete');
        _goal   = data['goal']   as String? ?? 'Not set';
        // weight/height may be stored as int, double, or String
        final wRaw = data['weight'];
        final hRaw = data['height'];
        _weight = wRaw != null ? '$wRaw' : '--';
        _height = hRaw != null ? '$hRaw' : '--';
      });
    }
  }

  String _todayKey() {
    final now = DateTime.now();
    return '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
  }

  List<String> _last7Days() {
    final now = DateTime.now();
    return List.generate(7, (i) {
      final d = now.subtract(Duration(days: 6 - i));
      return '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
    });
  }

  String _shortDay(String key) {
    final parts = key.split('-');
    final d = DateTime(
        int.parse(parts[0]), int.parse(parts[1]), int.parse(parts[2]));
    const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return days[d.weekday - 1];
  }

  // ── shared score calculation ─────────────────────────────────────────────
  int _calcScore({
    required bool workoutDone,
    required int mealScore,
    required int mealsTotal,
  }) {
    final workoutScore = workoutDone ? 100 : 0;
    if (mealsTotal > 0) {
      return ((workoutScore + mealScore) / 2).round();
    }
    return workoutScore; // only workout counts when no meals tracked
  }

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
      child: _uid == null
          ? const Center(
          child: Text('Not logged in',
              style: TextStyle(color: _mutedLavender)))
          : _buildBody(),
    );
  }

  Widget _buildBody() {
    final today = _todayKey();
    final days  = _last7Days();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
      children: [

        // ── Profile card ─────────────────────────────────────────────
        _ProfileCard(
            name: _name, goal: _goal,
            weight: _weight, height: _height),

        const SizedBox(height: 20),

        // ── Today's overview ─────────────────────────────────────────
        const _SectionLabel("Today's Overview"),
        const SizedBox(height: 10),

        StreamBuilder<DocumentSnapshot>(
          stream: _db
              .collection('users').doc(_uid)
              .collection('progress').doc(today)
              .snapshots(),
          builder: (context, snap) {
            final data = snap.data?.data() as Map<String, dynamic>? ?? {};

            final workoutDone   = data['workoutCompleted'] as bool? ?? false;
            final mealsComplete = data['mealsCompleted']   as int?  ?? 0;
            final mealsTotal    = data['mealsTotal']       as int?  ?? 0;
            final mealScore     = data['mealScore']        as int?  ?? 0;

            final overallScore = _calcScore(
              workoutDone: workoutDone,
              mealScore:   mealScore,
              mealsTotal:  mealsTotal,
            );

            return Column(
              children: [
                _ScoreRing(score: overallScore),
                const SizedBox(height: 16),
                Row(
                  children: [
                    _TodayStatCard(
                      icon:  Icons.fitness_center_rounded,
                      label: 'Workout',
                      value: workoutDone ? 'Done ✓' : 'Pending',
                      color: workoutDone ? _scoreGreen : _mutedLavender,
                    ),
                    const SizedBox(width: 10),
                    _TodayStatCard(
                      icon:  Icons.restaurant_menu_rounded,
                      label: 'Meals',
                      value: mealsTotal > 0
                          ? '$mealsComplete / $mealsTotal'
                          : '--',
                      color: _scoreAmber,
                    ),
                    const SizedBox(width: 10),
                    _TodayStatCard(
                      icon:  Icons.local_fire_department_rounded,
                      label: 'Score',
                      value: '$overallScore%',
                      color: _primaryPurple,
                    ),
                  ],
                ),
              ],
            );
          },
        ),

        const SizedBox(height: 24),

        // ── 7-day history ────────────────────────────────────────────
        const _SectionLabel('Last 7 Days'),
        const SizedBox(height: 10),

        StreamBuilder<QuerySnapshot>(
          stream: _db
              .collection('users').doc(_uid)
              .collection('progress')
              .where(FieldPath.documentId, whereIn: days)
              .snapshots(),
          builder: (context, snap) {
            final docsMap = <String, Map<String, dynamic>>{};
            for (final doc in snap.data?.docs ?? []) {
              docsMap[doc.id] = doc.data() as Map<String, dynamic>;
            }

            return Container(
              padding: const EdgeInsets.all(16),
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
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: days.map((day) {
                  final d = docsMap[day];

                  final workoutDone = d?['workoutCompleted'] as bool? ?? false;
                  final mealScore   = d?['mealScore']        as int?  ?? 0;
                  final mealsTotal  = d?['mealsTotal']       as int?  ?? 0;

                  // ── FIX 2: use same score logic as today's overview ──
                  final score = d != null
                      ? _calcScore(
                    workoutDone: workoutDone,
                    mealScore:   mealScore,
                    mealsTotal:  mealsTotal,
                  )
                      : 0;

                  final isToday = day == _todayKey();

                  return _DayBar(
                    label:   _shortDay(day),
                    score:   score,
                    isToday: isToday,
                    hasData: d != null,
                  );
                }).toList(),
              ),
            );
          },
        ),

        const SizedBox(height: 24),

        // ── Workout log ──────────────────────────────────────────────
        const _SectionLabel('Workout Log'),
        const SizedBox(height: 10),

        StreamBuilder<QuerySnapshot>(
          stream: _db
              .collection('users').doc(_uid)
              .collection('workout_logs')
              .orderBy('completedAt', descending: true)
              .limit(5)
              .snapshots(),
          builder: (context, snap) {
            if (!snap.hasData || snap.data!.docs.isEmpty) {
              return _emptyCard(
                  'No workouts logged yet.\nComplete a session to see it here.');
            }
            return Column(
              children: snap.data!.docs.map((doc) {
                return _WorkoutLogCard(
                    data: doc.data() as Map<String, dynamic>);
              }).toList(),
            );
          },
        ),

        const SizedBox(height: 24),

        // ── Meal log ─────────────────────────────────────────────────
        const _SectionLabel('Meal Log'),
        const SizedBox(height: 10),

        StreamBuilder<QuerySnapshot>(
          stream: _db
              .collection('users').doc(_uid)
              .collection('meal_logs')
              .orderBy('updatedAt', descending: true)
              .limit(7)
              .snapshots(),
          builder: (context, snap) {
            if (!snap.hasData || snap.data!.docs.isEmpty) {
              return _emptyCard(
                  'No meals logged yet.\nCheck off meals in the Meal Planning page.');
            }
            return Column(
              children: snap.data!.docs.map((doc) {
                return _MealLogCard(
                    dateKey: doc.id,
                    data: doc.data() as Map<String, dynamic>);
              }).toList(),
            );
          },
        ),

        const SizedBox(height: 24),

        // ── Body stats ───────────────────────────────────────────────
        const _SectionLabel('Body Stats'),
        const SizedBox(height: 10),
        _BodyStatsCard(uid: _uid!, db: _db),
      ],
    );
  }

  Widget _emptyCard(String msg) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: _surfaceCard,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: _surfaceBorder),
      boxShadow: [
        BoxShadow(
          color: _primaryPurple.withOpacity(0.04),
          blurRadius: 8,
          offset: const Offset(0, 2),
        ),
      ],
    ),
    child: Text(msg,
        textAlign: TextAlign.center,
        style: const TextStyle(
            color: _mutedLavender, fontSize: 13, height: 1.5)),
  );
}

// ─── Profile Card ─────────────────────────────────────────────────────────────

class _ProfileCard extends StatelessWidget {
  final String name, goal, weight, height;
  const _ProfileCard({
    required this.name,  required this.goal,
    required this.weight, required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [_primaryPurple, _brightPurple],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: _primaryPurple.withOpacity(0.35),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 52, height: 52,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              shape: BoxShape.circle,
              border: Border.all(
                  color: Colors.white.withOpacity(0.4), width: 1.5),
            ),
            child: Center(
              child: Text(
                name.isNotEmpty ? name[0].toUpperCase() : '?',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name.isNotEmpty ? name : 'Athlete',
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 2),
                Text(
                  'Goal: ${goal.isNotEmpty ? goal : 'Not set'}',
                  style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 12),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                weight != '--' ? '$weight kg' : '-- kg',
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w700),
              ),
              Text(
                height != '--' ? '$height cm' : '-- cm',
                style: TextStyle(
                    color: Colors.white.withOpacity(0.75),
                    fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─── Score Ring ───────────────────────────────────────────────────────────────

class _ScoreRing extends StatelessWidget {
  final int score;
  const _ScoreRing({required this.score});

  @override
  Widget build(BuildContext context) {
    final color = score >= 80
        ? _scoreGreen
        : score >= 50
        ? _scoreAmber
        : _primaryPurple;

    return Center(
      child: SizedBox(
        width: 120, height: 120,
        child: Stack(
          alignment: Alignment.center,
          children: [
            CircularProgressIndicator(
              value: score / 100,
              strokeWidth: 10,
              backgroundColor: _surfaceBorder,
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('$score%',
                    style: TextStyle(
                        color: color,
                        fontSize: 26,
                        fontWeight: FontWeight.w800)),
                const Text('today',
                    style: TextStyle(
                        color: _mutedLavender, fontSize: 11)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Today Stat Card ──────────────────────────────────────────────────────────

class _TodayStatCard extends StatelessWidget {
  final IconData icon;
  final String label, value;
  final Color color;
  const _TodayStatCard({
    required this.icon,  required this.label,
    required this.value, required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
        decoration: BoxDecoration(
          color: _surfaceCard,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: _surfaceBorder),
          boxShadow: [
            BoxShadow(
              color: _primaryPurple.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withOpacity(0.10),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(height: 8),
            Text(value,
                style: TextStyle(
                    color: color,
                    fontSize: 14,
                    fontWeight: FontWeight.w800)),
            const SizedBox(height: 2),
            Text(label,
                style: const TextStyle(
                    color: _mutedLavender, fontSize: 10)),
          ],
        ),
      ),
    );
  }
}

// ─── Day Bar ──────────────────────────────────────────────────────────────────

class _DayBar extends StatelessWidget {
  final String label;
  final int score;
  final bool isToday, hasData;
  const _DayBar({
    required this.label,   required this.score,
    required this.isToday, required this.hasData,
  });

  @override
  Widget build(BuildContext context) {
    final color = score >= 80
        ? _scoreGreen
        : score >= 50
        ? _scoreAmber
        : hasData
        ? _primaryPurple
        : _surfaceBorder;

    return Column(
      children: [
        Text(
          '$score%',
          style: TextStyle(
              color: hasData ? _textDark : _dimPurple,
              fontSize: 9,
              fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 4),
        Container(
          width: 28, height: 60,
          decoration: BoxDecoration(
            color: _bgMid,
            borderRadius: BorderRadius.circular(8),
          ),
          alignment: Alignment.bottomCenter,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 500),
            width: 28,
            height: hasData ? (60 * score / 100).clamp(4.0, 60.0) : 4,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: TextStyle(
            color: isToday ? _primaryPurple : _mutedLavender,
            fontSize: 10,
            fontWeight: isToday ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
        if (isToday)
          Container(
            width: 4, height: 4,
            margin: const EdgeInsets.only(top: 2),
            decoration: const BoxDecoration(
                color: _primaryPurple, shape: BoxShape.circle),
          ),
      ],
    );
  }
}

// ─── Workout Log Card ─────────────────────────────────────────────────────────

class _WorkoutLogCard extends StatelessWidget {
  final Map<String, dynamic> data;
  const _WorkoutLogCard({required this.data});

  @override
  Widget build(BuildContext context) {
    final ts      = data['completedAt'] as Timestamp?;
    final dateStr = ts != null
        ? '${ts.toDate().day}/${ts.toDate().month}/${ts.toDate().year}'
        : '--';
    final duration = data['durationMinutes'] ?? '--';
    // ── show workoutName OR trainerName + exercise ───────────────
    final name = (data['workoutName'] as String?)?.isNotEmpty == true
        ? data['workoutName'] as String
        : (data['trainerName'] as String?)?.isNotEmpty == true
        ? '${data['trainerName']} Session'
        : 'Workout Session';

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _surfaceCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _surfaceBorder),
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
            width: 40, height: 40,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [_primaryPurple, _brightPurple],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.fitness_center_rounded,
                color: Colors.white, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    style: const TextStyle(
                        color: _textDark,
                        fontSize: 13,
                        fontWeight: FontWeight.w600)),
                const SizedBox(height: 2),
                Text(dateStr,
                    style: const TextStyle(
                        color: _mutedLavender, fontSize: 11)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(
                horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: _scoreGreen.withOpacity(0.10),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: _scoreGreen.withOpacity(0.25)),
            ),
            child: Text(
              duration == 0 || duration == '0'
                  ? '< 1 min'
                  : '$duration min',
              style: const TextStyle(
                  color: _scoreGreen,
                  fontSize: 11,
                  fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Meal Log Card ────────────────────────────────────────────────────────────

class _MealLogCard extends StatelessWidget {
  final String dateKey;
  final Map<String, dynamic> data;
  const _MealLogCard({required this.dateKey, required this.data});

  @override
  Widget build(BuildContext context) {
    final completed = data['completedMeals'] as int?    ?? 0;
    final total     = data['totalMeals']     as int?    ?? 0;
    final score     = data['mealScore']      as int?    ?? 0;
    final planName  = data['templateName']   as String? ?? 'Meal Plan';
    final progress  = total > 0 ? completed / total : 0.0;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _surfaceCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _surfaceBorder),
        boxShadow: [
          BoxShadow(
            color: _primaryPurple.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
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
                  color: _scoreAmber.withOpacity(0.10),
                  borderRadius: BorderRadius.circular(10),
                  border:
                  Border.all(color: _scoreAmber.withOpacity(0.25)),
                ),
                child: const Icon(Icons.restaurant_menu_rounded,
                    color: _scoreAmber, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(planName,
                        style: const TextStyle(
                            color: _textDark,
                            fontSize: 13,
                            fontWeight: FontWeight.w600)),
                    const SizedBox(height: 2),
                    Text(dateKey,
                        style: const TextStyle(
                            color: _mutedLavender, fontSize: 11)),
                  ],
                ),
              ),
              Text('$completed/$total meals',
                  style: const TextStyle(
                      color: _mutedLavender,
                      fontSize: 11,
                      fontWeight: FontWeight.w600)),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: _primaryPurple.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                      color: _primaryPurple.withOpacity(0.2)),
                ),
                child: Text('$score%',
                    style: const TextStyle(
                        color: _primaryPurple,
                        fontSize: 11,
                        fontWeight: FontWeight.w700)),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 5,
              backgroundColor: _bgMid,
              valueColor:
              const AlwaysStoppedAnimation<Color>(_scoreAmber),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Body Stats Card ──────────────────────────────────────────────────────────

class _BodyStatsCard extends StatefulWidget {
  final String uid;
  final FirebaseFirestore db;
  const _BodyStatsCard({required this.uid, required this.db});

  @override
  State<_BodyStatsCard> createState() => _BodyStatsCardState();
}

class _BodyStatsCardState extends State<_BodyStatsCard> {
  final _weightCtrl = TextEditingController();
  bool _saving = false;

  Future<void> _saveWeight() async {
    final val = double.tryParse(_weightCtrl.text.trim());
    if (val == null) return;
    setState(() => _saving = true);

    final today = DateTime.now();
    final key = '${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}';

    await widget.db
        .collection('users').doc(widget.uid)
        .collection('weight_logs').doc(key)
        .set({'weight': val, 'loggedAt': FieldValue.serverTimestamp()});

    await widget.db
        .collection('users').doc(widget.uid)
        .update({'weight': val.toString()});

    if (mounted) {
      setState(() => _saving = false);
      _weightCtrl.clear();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Row(
            children: [
              Icon(Icons.check_circle_rounded,
                  color: Colors.white, size: 16),
              SizedBox(width: 8),
              Text('Weight updated!'),
            ],
          ),
          backgroundColor: _primaryPurple,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12)),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          StreamBuilder<QuerySnapshot>(
            stream: widget.db
                .collection('users').doc(widget.uid)
                .collection('weight_logs')
                .orderBy('loggedAt', descending: true)
                .limit(3)
                .snapshots(),
            builder: (context, snap) {
              final docs = snap.data?.docs ?? [];
              if (docs.isEmpty) {
                return const Text('No weight entries yet.',
                    style: TextStyle(
                        color: _mutedLavender, fontSize: 12));
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: docs.map((doc) {
                  final d  = doc.data() as Map<String, dynamic>;
                  final wt = d['weight'];
                  final ts = d['loggedAt'] as Timestamp?;
                  final str = ts != null
                      ? '${ts.toDate().day}/${ts.toDate().month}'
                      : doc.id;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: _bgMid,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(
                              Icons.monitor_weight_rounded,
                              color: _primaryPurple,
                              size: 14),
                        ),
                        const SizedBox(width: 10),
                        Text('$wt kg',
                            style: const TextStyle(
                                color: _textDark,
                                fontSize: 13,
                                fontWeight: FontWeight.w600)),
                        const Spacer(),
                        Text(str,
                            style: const TextStyle(
                                color: _mutedLavender, fontSize: 11)),
                      ],
                    ),
                  );
                }).toList(),
              );
            },
          ),

          const SizedBox(height: 14),
          Divider(color: _surfaceBorder, height: 1),
          const SizedBox(height: 14),

          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _weightCtrl,
                  keyboardType: const TextInputType.numberWithOptions(
                      decimal: true),
                  style:
                  const TextStyle(color: _textDark, fontSize: 14),
                  decoration: InputDecoration(
                    hintText: 'Log today\'s weight (kg)',
                    hintStyle: const TextStyle(
                        color: _mutedLavender, fontSize: 13),
                    filled: true,
                    fillColor: _bgLight,
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 10),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none),
                    enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide:
                        const BorderSide(color: _surfaceBorder)),
                    focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(
                            color: _primaryPurple, width: 1.5)),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              GestureDetector(
                onTap: _saving ? null : _saveWeight,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    gradient: _saving
                        ? null
                        : const LinearGradient(
                      colors: [_primaryPurple, _brightPurple],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    color: _saving ? _surfaceBorder : null,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: _saving
                        ? []
                        : [
                      BoxShadow(
                        color: _primaryPurple.withOpacity(0.30),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: _saving
                      ? const SizedBox(
                      width: 18, height: 18,
                      child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white))
                      : const Text('Save',
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 13)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _weightCtrl.dispose();
    super.dispose();
  }
}

// ─── Section Label ────────────────────────────────────────────────────────────

class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: const TextStyle(
        color: _textDark,
        fontSize: 15,
        fontWeight: FontWeight.w700),
  );
}