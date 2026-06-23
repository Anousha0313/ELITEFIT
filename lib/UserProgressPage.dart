import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

// ── Colors ────────────────────────────────────────────────────────────────────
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
const _scoreRed      = Color(0xFFDC2626);
const _tealColor     = Color(0xFF00BCD4);

class UserProgressPage extends StatefulWidget {
  const UserProgressPage({super.key});

  @override
  State<UserProgressPage> createState() => _UserProgressPageState();
}

// Tab enum
enum _ProgressTab { overview, aiWorkout, trainer, history }

class _UserProgressPageState extends State<UserProgressPage>
    with SingleTickerProviderStateMixin {

  final _uid = FirebaseAuth.instance.currentUser?.uid;
  final _db  = FirebaseFirestore.instance;

  _ProgressTab _tab = _ProgressTab.overview;

  // Profile
  String _name   = '';
  String _goal   = '';
  String _weight = '';
  String _height = '';

  // Calendar
  DateTime _calendarMonth = DateTime.now();

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    if (_uid == null) return;
    final doc  = await _db.collection('users').doc(_uid).get();
    final data = doc.data() ?? {};
    if (mounted) setState(() {
      _name   = (data['name'] as String?)?.isNotEmpty == true
          ? data['name'] as String
          : (data['email'] as String? ?? 'Athlete');
      _goal   = data['goal']   as String? ?? 'Not set';
      _weight = '${data['weight'] ?? '--'}';
      _height = '${data['height'] ?? '--'}';
    });
  }

  String _todayKey() {
    final n = DateTime.now();
    return '${n.year}-${n.month.toString().padLeft(2,'0')}-${n.day.toString().padLeft(2,'0')}';
  }

  List<String> _last7Days() {
    final now = DateTime.now();
    return List.generate(7, (i) {
      final d = now.subtract(Duration(days: 6 - i));
      return '${d.year}-${d.month.toString().padLeft(2,'0')}-${d.day.toString().padLeft(2,'0')}';
    });
  }

  String _shortDay(String key) {
    final parts = key.split('-');
    final d = DateTime(int.parse(parts[0]), int.parse(parts[1]), int.parse(parts[2]));
    const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return days[d.weekday - 1];
  }

  int _calcScore({required bool workoutDone, required int mealScore, required int mealsTotal}) {
    final ws = workoutDone ? 100 : 0;
    return mealsTotal > 0 ? ((ws + mealScore) / 2).round() : ws;
  }

  // ── Build ─────────────────────────────────────────────────────────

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
          ? const Center(child: Text('Not logged in',
          style: TextStyle(color: _mutedLavender)))
          : Column(
        children: [
          _buildTabBar(),
          Expanded(child: _buildBody()),
        ],
      ),
    );
  }

  // ── Tab bar ───────────────────────────────────────────────────────

  Widget _buildTabBar() {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: _surfaceCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _surfaceBorder),
        boxShadow: [
          BoxShadow(
            color: _primaryPurple.withOpacity(0.06),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          _TabBtn('Overview', _ProgressTab.overview, Icons.dashboard_rounded),
          _TabBtn('AI Workout', _ProgressTab.aiWorkout, Icons.bolt_rounded),
          _TabBtn('Trainer', _ProgressTab.trainer, Icons.person_rounded),
          _TabBtn('History', _ProgressTab.history, Icons.calendar_month_rounded),
        ].map((t) => Expanded(child: _buildTabItem(t))).toList(),
      ),
    );
  }

  Widget _buildTabItem(_TabBtn t) {
    final isActive = _tab == t.tab;
    return GestureDetector(
      onTap: () => setState(() => _tab = t.tab),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? _primaryPurple : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(t.icon,
                size: 16,
                color: isActive ? Colors.white : _mutedLavender),
            const SizedBox(height: 3),
            Text(t.label,
                style: TextStyle(
                  fontSize: 9,
                  fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                  color: isActive ? Colors.white : _mutedLavender,
                )),
          ],
        ),
      ),
    );
  }

  // ── Body ──────────────────────────────────────────────────────────

  Widget _buildBody() {
    switch (_tab) {
      case _ProgressTab.overview:  return _buildOverview();
      case _ProgressTab.aiWorkout: return _buildAIWorkoutProgress();
      case _ProgressTab.trainer:   return _buildTrainerProgress();
      case _ProgressTab.history:   return _buildMonthlyCalendar();
    }
  }

  // ══════════════════════════════════════════════════════════════════
  // OVERVIEW TAB
  // ══════════════════════════════════════════════════════════════════

  Widget _buildOverview() {
    final today = _todayKey();
    final days  = _last7Days();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      children: [

        // Profile card
        _ProfileCard(name: _name, goal: _goal, weight: _weight, height: _height),
        const SizedBox(height: 20),

        // Today's overview
        _SectionLabel("Today's Overview"),
        const SizedBox(height: 10),

        StreamBuilder<DocumentSnapshot>(
          stream: _db.collection('users').doc(_uid)
              .collection('progress').doc(today).snapshots(),
          builder: (context, snap) {
            final data = snap.data?.data() as Map<String, dynamic>? ?? {};
            final workoutDone   = data['workoutCompleted'] as bool? ?? false;
            final mealsComplete = data['mealsCompleted']   as int?  ?? 0;
            final mealsTotal    = data['mealsTotal']       as int?  ?? 0;
            final mealScore     = data['mealScore']        as int?  ?? 0;
            final overallScore  = _calcScore(
              workoutDone: workoutDone,
              mealScore: mealScore,
              mealsTotal: mealsTotal,
            );

            return Column(
              children: [
                _ScoreRing(score: overallScore),
                const SizedBox(height: 16),
                Row(
                  children: [
                    _TodayStatCard(
                      icon: Icons.fitness_center_rounded,
                      label: 'Workout',
                      value: workoutDone ? 'Done ✓' : 'Pending',
                      color: workoutDone ? _scoreGreen : _mutedLavender,
                    ),
                    const SizedBox(width: 10),
                    _TodayStatCard(
                      icon: Icons.restaurant_menu_rounded,
                      label: 'Meals',
                      value: mealsTotal > 0 ? '$mealsComplete/$mealsTotal' : '--',
                      color: _scoreAmber,
                    ),
                    const SizedBox(width: 10),
                    _TodayStatCard(
                      icon: Icons.local_fire_department_rounded,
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

        // 7-day chart
        _SectionLabel('Last 7 Days'),
        const SizedBox(height: 10),

        StreamBuilder<QuerySnapshot>(
          stream: _db.collection('users').doc(_uid)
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
                boxShadow: [BoxShadow(
                  color: _primaryPurple.withOpacity(0.06),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                )],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: days.map((day) {
                  final d = docsMap[day];
                  final score = d != null ? _calcScore(
                    workoutDone: d['workoutCompleted'] as bool? ?? false,
                    mealScore: d['mealScore'] as int? ?? 0,
                    mealsTotal: d['mealsTotal'] as int? ?? 0,
                  ) : 0;
                  return _DayBar(
                    label: _shortDay(day),
                    score: score,
                    isToday: day == today,
                    hasData: d != null,
                  );
                }).toList(),
              ),
            );
          },
        ),

        const SizedBox(height: 24),

        // Weight logger
        _SectionLabel('Body Stats'),
        const SizedBox(height: 10),
        _BodyStatsCard(uid: _uid!, db: _db),
      ],
    );
  }

  // ══════════════════════════════════════════════════════════════════
  // AI WORKOUT PROGRESS TAB
  // ══════════════════════════════════════════════════════════════════

  Widget _buildAIWorkoutProgress() {
    return StreamBuilder<QuerySnapshot>(
      stream: _db.collection('users').doc(_uid)
          .collection('ai_sessions')
          .orderBy('completedAt', descending: true)
          .snapshots(),
      builder: (context, snap) {
        if (snap.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator(color: _primaryPurple));
        }

        final docs = snap.data?.docs ?? [];

        if (docs.isEmpty) {
          return _EmptyState(
            icon: Icons.bolt_rounded,
            title: 'No AI Workouts Yet',
            subtitle: 'Complete an AI workout session\nand your stats will appear here.',
          );
        }

        // Calculate totals
        int totalSessions = docs.length;
        int totalReps = 0;
        int totalCorrect = 0;
        int totalIncorrect = 0;
        Map<String, int> exerciseCounts = {};

        for (final doc in docs) {
          final d = doc.data() as Map<String, dynamic>;
          totalReps     += (d['totalReps']     as int? ?? 0);
          totalCorrect  += (d['correctReps']   as int? ?? 0);
          totalIncorrect+= (d['incorrectReps'] as int? ?? 0);
          final ex = d['exercise'] as String? ?? 'unknown';
          exerciseCounts[ex] = (exerciseCounts[ex] ?? 0) + 1;
        }

        final accuracy = totalReps > 0
            ? ((totalCorrect / totalReps) * 100).round()
            : 0;

        final bestExercise = exerciseCounts.isEmpty ? '--'
            : exerciseCounts.entries
            .reduce((a, b) => a.value > b.value ? a : b)
            .key;

        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
          children: [

            // Summary stats
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [_primaryPurple, _deepViolet],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(
                  color: _primaryPurple.withOpacity(0.35),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                )],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('AI Workout Summary',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      )),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      _StatPill('Sessions', '$totalSessions', Colors.white),
                      const SizedBox(width: 10),
                      _StatPill('Total Reps', '$totalReps', Colors.white),
                      const SizedBox(width: 10),
                      _StatPill('Accuracy', '$accuracy%', Colors.white),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      _StatPill('Correct', '$totalCorrect',
                          const Color(0xFF4ADE80)),
                      const SizedBox(width: 10),
                      _StatPill('Incorrect', '$totalIncorrect',
                          const Color(0xFFFCA5A5)),
                      const SizedBox(width: 10),
                      _StatPill('Top Exercise',
                          _formatExercise(bestExercise), Colors.white),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Exercise breakdown
            _SectionLabel('Exercise Breakdown'),
            const SizedBox(height: 10),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: _surfaceCard,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: _surfaceBorder),
                boxShadow: [BoxShadow(
                  color: _primaryPurple.withOpacity(0.06),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                )],
              ),
              child: Column(
                children: exerciseCounts.entries.map((e) {
                  final pct = totalSessions > 0
                      ? e.value / totalSessions
                      : 0.0;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(_formatExercise(e.key),
                                style: const TextStyle(
                                  color: _textDark,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                )),
                            Text('${e.value} sessions',
                                style: const TextStyle(
                                    color: _mutedLavender, fontSize: 11)),
                          ],
                        ),
                        const SizedBox(height: 6),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: LinearProgressIndicator(
                            value: pct,
                            minHeight: 7,
                            backgroundColor: _bgMid,
                            valueColor: const AlwaysStoppedAnimation<Color>(
                                _primaryPurple),
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 24),

            // Session history
            _SectionLabel('Session History'),
            const SizedBox(height: 10),

            ...docs.map((doc) {
              final d = doc.data() as Map<String, dynamic>;
              return _AISessionCard(data: d);
            }),
          ],
        );
      },
    );
  }

  // ══════════════════════════════════════════════════════════════════
  // TRAINER PROGRESS TAB
  // ══════════════════════════════════════════════════════════════════

  Widget _buildTrainerProgress() {
    return StreamBuilder<DocumentSnapshot>(
      stream: _db.collection('users').doc(_uid).snapshots(),
      builder: (context, userSnap) {
        final userData = userSnap.data?.data() as Map<String, dynamic>? ?? {};
        final trainerName = userData['trainer'] as String? ?? '';
        final trainerId   = userData['trainerId'] as String? ?? '';

        return StreamBuilder<QuerySnapshot>(
          stream: _db.collection('users').doc(_uid)
              .collection('trainer_sessions')
              .orderBy('date', descending: true)
              .snapshots(),
          builder: (context, snap) {
            if (snap.connectionState == ConnectionState.waiting) {
              return const Center(
                  child: CircularProgressIndicator(color: _primaryPurple));
            }

            final docs = snap.data?.docs ?? [];

            return ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
              children: [

                // Trainer info card
                if (trainerName.isNotEmpty)
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [_tealColor, Color(0xFF0097A7)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [BoxShadow(
                        color: _tealColor.withOpacity(0.3),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      )],
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.person_rounded,
                              color: Colors.white, size: 28),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Your Trainer',
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  )),
                              Text(trainerName,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w800,
                                  )),
                              Text('${docs.length} sessions logged',
                                  style: TextStyle(
                                    color: Colors.white.withOpacity(0.75),
                                    fontSize: 12,
                                  )),
                            ],
                          ),
                        ),
                      ],
                    ),
                  )
                else
                  _EmptyState(
                    icon: Icons.person_rounded,
                    title: 'No Trainer Assigned',
                    subtitle: 'Subscribe to Trainer Mode\nto get a personal trainer.',
                  ),

                if (trainerName.isNotEmpty) ...[
                  const SizedBox(height: 24),

                  // Stats row
                  if (docs.isNotEmpty) ...[
                    _buildTrainerStats(docs),
                    const SizedBox(height: 24),
                  ],

                  _SectionLabel('Session History'),
                  const SizedBox(height: 10),

                  if (docs.isEmpty)
                    _emptyCard('No trainer sessions yet.\nYour trainer will log sessions here.')
                  else
                    ...docs.map((doc) {
                      final d = doc.data() as Map<String, dynamic>;
                      return _TrainerSessionCard(data: d);
                    }),
                ],
              ],
            );
          },
        );
      },
    );
  }

  Widget _buildTrainerStats(List<QueryDocumentSnapshot> docs) {
    int totalSessions = docs.length;
    int totalExercises = 0;
    double totalDuration = 0;

    for (final doc in docs) {
      final d = doc.data() as Map<String, dynamic>;
      final exercises = d['exercises'] as List? ?? [];
      totalExercises += exercises.length;
      totalDuration  += (d['durationMinutes'] as num? ?? 0).toDouble();
    }

    return Row(
      children: [
        _QuickStatCard('Sessions', '$totalSessions',
            Icons.calendar_today_rounded, _tealColor),
        const SizedBox(width: 10),
        _QuickStatCard('Exercises', '$totalExercises',
            Icons.fitness_center_rounded, _primaryPurple),
        const SizedBox(width: 10),
        _QuickStatCard('Minutes', '${totalDuration.round()}',
            Icons.timer_rounded, _scoreAmber),
      ],
    );
  }

  // ══════════════════════════════════════════════════════════════════
  // MONTHLY CALENDAR TAB
  // ══════════════════════════════════════════════════════════════════

  Widget _buildMonthlyCalendar() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      children: [

        // Month navigation
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: _surfaceCard,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: _surfaceBorder),
          ),
          child: Row(
            children: [
              GestureDetector(
                onTap: () => setState(() {
                  _calendarMonth = DateTime(
                      _calendarMonth.year, _calendarMonth.month - 1);
                }),
                child: const Icon(Icons.chevron_left_rounded,
                    color: _primaryPurple, size: 28),
              ),
              Expanded(
                child: Text(
                  _monthName(_calendarMonth),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: _textDark,
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              GestureDetector(
                onTap: () => setState(() {
                  final now = DateTime.now();
                  final next = DateTime(
                      _calendarMonth.year, _calendarMonth.month + 1);
                  if (next.isBefore(DateTime(now.year, now.month + 1))) {
                    _calendarMonth = next;
                  }
                }),
                child: Icon(Icons.chevron_right_rounded,
                    color: _calendarMonth.month == DateTime.now().month &&
                        _calendarMonth.year == DateTime.now().year
                        ? _dimPurple
                        : _primaryPurple,
                    size: 28),
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        // Calendar grid
        StreamBuilder<QuerySnapshot>(
          stream: _db.collection('users').doc(_uid)
              .collection('ai_sessions')
              .where('monthKey', isEqualTo:
          '${_calendarMonth.year}-${_calendarMonth.month.toString().padLeft(2,'0')}')
              .snapshots(),
          builder: (context, aiSnap) {
            return StreamBuilder<QuerySnapshot>(
              stream: _db.collection('users').doc(_uid)
                  .collection('trainer_sessions')
                  .where('monthKey', isEqualTo:
              '${_calendarMonth.year}-${_calendarMonth.month.toString().padLeft(2,'0')}')
                  .snapshots(),
              builder: (context, trainerSnap) {

                // Build set of days with activity
                final aiDays = <int>{};
                final trainerDays = <int>{};

                for (final doc in aiSnap.data?.docs ?? []) {
                  final d = doc.data() as Map<String, dynamic>;
                  final ts = d['completedAt'] as Timestamp?;
                  if (ts != null) aiDays.add(ts.toDate().day);
                }

                for (final doc in trainerSnap.data?.docs ?? []) {
                  final d = doc.data() as Map<String, dynamic>;
                  final ts = d['date'] as Timestamp?;
                  if (ts != null) trainerDays.add(ts.toDate().day);
                }

                return _buildCalendarGrid(aiDays, trainerDays);
              },
            );
          },
        ),

        const SizedBox(height: 16),

        // Legend
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _LegendDot(color: _primaryPurple, label: 'AI Workout'),
            const SizedBox(width: 20),
            _LegendDot(color: _tealColor, label: 'Trainer'),
            const SizedBox(width: 20),
            _LegendDot(color: _scoreGreen, label: 'Both'),
          ],
        ),

        const SizedBox(height: 24),

        // Complete history
        _SectionLabel('Complete History'),
        const SizedBox(height: 10),

        _buildCompleteHistory(),
      ],
    );
  }

  Widget _buildCalendarGrid(Set<int> aiDays, Set<int> trainerDays) {
    final firstDay = DateTime(_calendarMonth.year, _calendarMonth.month, 1);
    final daysInMonth = DateTime(
        _calendarMonth.year, _calendarMonth.month + 1, 0).day;
    final startWeekday = firstDay.weekday; // 1=Mon, 7=Sun
    final today = DateTime.now();

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _surfaceCard,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _surfaceBorder),
        boxShadow: [BoxShadow(
          color: _primaryPurple.withOpacity(0.06),
          blurRadius: 12,
          offset: const Offset(0, 4),
        )],
      ),
      child: Column(
        children: [
          // Day headers
          Row(
            children: ['M', 'T', 'W', 'T', 'F', 'S', 'S'].map((d) =>
                Expanded(
                  child: Center(
                    child: Text(d,
                        style: const TextStyle(
                          color: _mutedLavender,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        )),
                  ),
                )
            ).toList(),
          ),
          const SizedBox(height: 10),

          // Calendar cells
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              childAspectRatio: 1,
              crossAxisSpacing: 4,
              mainAxisSpacing: 4,
            ),
            itemCount: (startWeekday - 1) + daysInMonth,
            itemBuilder: (context, index) {
              if (index < startWeekday - 1) return const SizedBox();

              final day = index - (startWeekday - 1) + 1;
              final isToday = today.year == _calendarMonth.year &&
                  today.month == _calendarMonth.month &&
                  today.day == day;
              final isFuture = DateTime(_calendarMonth.year,
                  _calendarMonth.month, day).isAfter(today);

              final hasAI      = aiDays.contains(day);
              final hasTrainer = trainerDays.contains(day);
              final hasBoth    = hasAI && hasTrainer;

              Color? dotColor;
              if (hasBoth)        dotColor = _scoreGreen;
              else if (hasAI)     dotColor = _primaryPurple;
              else if (hasTrainer) dotColor = _tealColor;

              return Container(
                decoration: BoxDecoration(
                  color: isToday
                      ? _primaryPurple.withOpacity(0.12)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                  border: isToday
                      ? Border.all(color: _primaryPurple, width: 1.5)
                      : null,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '$day',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: isToday
                            ? FontWeight.w800
                            : FontWeight.w500,
                        color: isFuture
                            ? _dimPurple
                            : isToday
                            ? _primaryPurple
                            : _textDark,
                      ),
                    ),
                    if (dotColor != null)
                      Container(
                        margin: const EdgeInsets.only(top: 3),
                        width: 6, height: 6,
                        decoration: BoxDecoration(
                          color: dotColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildCompleteHistory() {
    return StreamBuilder<QuerySnapshot>(
      stream: _db.collection('users').doc(_uid)
          .collection('ai_sessions')
          .orderBy('completedAt', descending: true)
          .snapshots(),
      builder: (context, aiSnap) {
        return StreamBuilder<QuerySnapshot>(
          stream: _db.collection('users').doc(_uid)
              .collection('trainer_sessions')
              .orderBy('date', descending: true)
              .snapshots(),
          builder: (context, trainerSnap) {

            // Combine and sort all sessions
            final List<Map<String, dynamic>> allSessions = [];

            for (final doc in aiSnap.data?.docs ?? []) {
              final d = doc.data() as Map<String, dynamic>;
              allSessions.add({...d, '_type': 'ai'});
            }

            for (final doc in trainerSnap.data?.docs ?? []) {
              final d = doc.data() as Map<String, dynamic>;
              allSessions.add({...d, '_type': 'trainer'});
            }

            // Sort by date descending
            allSessions.sort((a, b) {
              final aTs = (a['completedAt'] ?? a['date']) as Timestamp?;
              final bTs = (b['completedAt'] ?? b['date']) as Timestamp?;
              if (aTs == null && bTs == null) return 0;
              if (aTs == null) return 1;
              if (bTs == null) return -1;
              return bTs.compareTo(aTs);
            });

            if (allSessions.isEmpty) {
              return _emptyCard('No sessions yet.\nComplete a workout to see history here.');
            }

            return Column(
              children: allSessions.map((session) {
                if (session['_type'] == 'ai') {
                  return _AISessionCard(data: session);
                } else {
                  return _TrainerSessionCard(data: session);
                }
              }).toList(),
            );
          },
        );
      },
    );
  }

  // ── Helpers ───────────────────────────────────────────────────────

  String _monthName(DateTime d) {
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December',
    ];
    return '${months[d.month - 1]} ${d.year}';
  }

  String _formatExercise(String key) {
    return key.replaceAll('_', ' ')
        .split(' ')
        .map((w) => w.isNotEmpty
        ? '${w[0].toUpperCase()}${w.substring(1)}'
        : '')
        .join(' ');
  }

  Widget _emptyCard(String msg) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: _surfaceCard,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: _surfaceBorder),
    ),
    child: Text(msg,
        textAlign: TextAlign.center,
        style: const TextStyle(
            color: _mutedLavender, fontSize: 13, height: 1.5)),
  );
}

// ─── Tab button model ─────────────────────────────────────────────────────────

class _TabBtn {
  final String label;
  final _ProgressTab tab;
  final IconData icon;
  const _TabBtn(this.label, this.tab, this.icon);
}

// ─── AI Session Card ──────────────────────────────────────────────────────────

class _AISessionCard extends StatelessWidget {
  final Map<String, dynamic> data;
  const _AISessionCard({required this.data});

  @override
  Widget build(BuildContext context) {
    final ts         = (data['completedAt'] as Timestamp?)?.toDate();
    final exercise   = data['exercise']     as String? ?? 'Workout';
    final totalReps  = data['totalReps']    as int?    ?? 0;
    final correctReps= data['correctReps']  as int?    ?? 0;
    final avgSpeed   = (data['avgSpeed']    as num?    ?? 0).toDouble();
    final accuracy   = totalReps > 0
        ? ((correctReps / totalReps) * 100).round()
        : 0;

    final dateStr = ts != null
        ? '${ts.day}/${ts.month}/${ts.year} ${ts.hour.toString().padLeft(2,'0')}:${ts.minute.toString().padLeft(2,'0')}'
        : '--';

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _surfaceCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _surfaceBorder),
        boxShadow: [BoxShadow(
          color: _primaryPurple.withOpacity(0.05),
          blurRadius: 8,
          offset: const Offset(0, 2),
        )],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [_primaryPurple, _brightPurple],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.bolt_rounded,
                    color: Colors.white, size: 18),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _formatEx(exercise),
                      style: const TextStyle(
                        color: _textDark,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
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
                  color: _primaryPurple.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                      color: _primaryPurple.withOpacity(0.2)),
                ),
                child: Text('$accuracy%',
                    style: const TextStyle(
                      color: _primaryPurple,
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                    )),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _MiniStat('Total Reps', '$totalReps', _primaryPurple),
              const SizedBox(width: 8),
              _MiniStat('Correct', '$correctReps', _scoreGreen),
              const SizedBox(width: 8),
              _MiniStat('Incorrect',
                  '${totalReps - correctReps}', _scoreRed),
              const SizedBox(width: 8),
              _MiniStat('Avg Speed',
                  avgSpeed > 0 ? '${avgSpeed.toStringAsFixed(1)}s' : '--',
                  _scoreAmber),
            ],
          ),
        ],
      ),
    );
  }

  String _formatEx(String key) => key
      .replaceAll('_', ' ')
      .split(' ')
      .map((w) => w.isNotEmpty
      ? '${w[0].toUpperCase()}${w.substring(1)}'
      : '')
      .join(' ');
}

// ─── Trainer Session Card ─────────────────────────────────────────────────────

class _TrainerSessionCard extends StatelessWidget {
  final Map<String, dynamic> data;
  const _TrainerSessionCard({required this.data});

  @override
  Widget build(BuildContext context) {
    final ts          = (data['date'] as Timestamp?)?.toDate();
    final trainerName = data['trainerName']    as String? ?? 'Trainer';
    final notes       = data['notes']          as String? ?? '';
    final exercises   = (data['exercises']     as List?   ?? []).cast<String>();
    final duration    = data['durationMinutes'] as int?   ?? 0;

    final dateStr = ts != null
        ? '${ts.day}/${ts.month}/${ts.year}'
        : '--';

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _surfaceCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _surfaceBorder),
        boxShadow: [BoxShadow(
          color: _tealColor.withOpacity(0.05),
          blurRadius: 8,
          offset: const Offset(0, 2),
        )],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [_tealColor, Color(0xFF0097A7)],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.person_rounded,
                    color: Colors.white, size: 18),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('$trainerName Session',
                        style: const TextStyle(
                          color: _textDark,
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        )),
                    Text(dateStr,
                        style: const TextStyle(
                            color: _mutedLavender, fontSize: 11)),
                  ],
                ),
              ),
              if (duration > 0)
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: _tealColor.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                        color: _tealColor.withOpacity(0.2)),
                  ),
                  child: Text('$duration min',
                      style: const TextStyle(
                        color: _tealColor,
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                      )),
                ),
            ],
          ),

          if (exercises.isNotEmpty) ...[
            const SizedBox(height: 10),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: exercises.map((e) => Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: _tealColor.withOpacity(0.06),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                      color: _tealColor.withOpacity(0.2)),
                ),
                child: Text(e,
                    style: const TextStyle(
                      color: _tealColor,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    )),
              )).toList(),
            ),
          ],

          if (notes.isNotEmpty) ...[
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: _bgMid,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(notes,
                  style: const TextStyle(
                    color: _mutedLavender,
                    fontSize: 12,
                    height: 1.5,
                  )),
            ),
          ],
        ],
      ),
    );
  }
}

// ─── Empty state ──────────────────────────────────────────────────────────────

class _EmptyState extends StatelessWidget {
  final IconData icon;
  final String title, subtitle;
  const _EmptyState({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(32),
    decoration: BoxDecoration(
      color: _surfaceCard,
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: _surfaceBorder),
    ),
    child: Column(
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: _primaryPurple.withOpacity(0.08),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: _primaryPurple, size: 36),
        ),
        const SizedBox(height: 16),
        Text(title,
            style: const TextStyle(
              color: _textDark,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            )),
        const SizedBox(height: 8),
        Text(subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: _mutedLavender,
              fontSize: 13,
              height: 1.5,
            )),
      ],
    ),
  );
}

// ─── Stat pill ────────────────────────────────────────────────────────────────

class _StatPill extends StatelessWidget {
  final String label, value;
  final Color color;
  const _StatPill(this.label, this.value, this.color);

  @override
  Widget build(BuildContext context) => Expanded(
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(value,
              style: TextStyle(
                color: color,
                fontSize: 16,
                fontWeight: FontWeight.w800,
              )),
          const SizedBox(height: 2),
          Text(label,
              style: TextStyle(
                color: color.withOpacity(0.7),
                fontSize: 9,
                fontWeight: FontWeight.w600,
              )),
        ],
      ),
    ),
  );
}

// ─── Mini stat ────────────────────────────────────────────────────────────────

class _MiniStat extends StatelessWidget {
  final String label, value;
  final Color color;
  const _MiniStat(this.label, this.value, this.color);

  @override
  Widget build(BuildContext context) => Expanded(
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.06),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withOpacity(0.15)),
      ),
      child: Column(
        children: [
          Text(value,
              style: TextStyle(
                color: color,
                fontSize: 13,
                fontWeight: FontWeight.w800,
              )),
          Text(label,
              style: const TextStyle(
                color: _mutedLavender,
                fontSize: 9,
              )),
        ],
      ),
    ),
  );
}

// ─── Quick stat card ──────────────────────────────────────────────────────────

class _QuickStatCard extends StatelessWidget {
  final String label, value;
  final IconData icon;
  final Color color;
  const _QuickStatCard(this.label, this.value, this.icon, this.color);

  @override
  Widget build(BuildContext context) => Expanded(
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: _surfaceCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _surfaceBorder),
        boxShadow: [BoxShadow(
          color: color.withOpacity(0.06),
          blurRadius: 8,
          offset: const Offset(0, 2),
        )],
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(height: 6),
          Text(value,
              style: TextStyle(
                color: color,
                fontSize: 16,
                fontWeight: FontWeight.w800,
              )),
          Text(label,
              style: const TextStyle(
                color: _mutedLavender,
                fontSize: 10,
              )),
        ],
      ),
    ),
  );
}

// ─── Legend dot ───────────────────────────────────────────────────────────────

class _LegendDot extends StatelessWidget {
  final Color color;
  final String label;
  const _LegendDot({required this.color, required this.label});

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Container(
        width: 10, height: 10,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      ),
      const SizedBox(width: 6),
      Text(label,
          style: const TextStyle(
            color: _mutedLavender,
            fontSize: 11,
            fontWeight: FontWeight.w600,
          )),
    ],
  );
}

// ─── Profile Card ─────────────────────────────────────────────────────────────

class _ProfileCard extends StatelessWidget {
  final String name, goal, weight, height;
  const _ProfileCard({
    required this.name, required this.goal,
    required this.weight, required this.height,
  });

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      gradient: const LinearGradient(
        colors: [_primaryPurple, _brightPurple],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      borderRadius: BorderRadius.circular(20),
      boxShadow: [BoxShadow(
        color: _primaryPurple.withOpacity(0.35),
        blurRadius: 20,
        offset: const Offset(0, 8),
      )],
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
              Text(name.isNotEmpty ? name : 'Athlete',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  )),
              const SizedBox(height: 2),
              Text('Goal: $goal',
                  style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 12)),
            ],
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(weight != '--' ? '$weight kg' : '-- kg',
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w700)),
            Text(height != '--' ? '$height cm' : '-- cm',
                style: TextStyle(
                    color: Colors.white.withOpacity(0.75),
                    fontSize: 12)),
          ],
        ),
      ],
    ),
  );
}

// ─── Score Ring ───────────────────────────────────────────────────────────────

class _ScoreRing extends StatelessWidget {
  final int score;
  const _ScoreRing({required this.score});

  @override
  Widget build(BuildContext context) {
    final color = score >= 80 ? _scoreGreen
        : score >= 50 ? _scoreAmber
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
    required this.icon, required this.label,
    required this.value, required this.color,
  });

  @override
  Widget build(BuildContext context) => Expanded(
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
      decoration: BoxDecoration(
        color: _surfaceCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _surfaceBorder),
        boxShadow: [BoxShadow(
          color: _primaryPurple.withOpacity(0.05),
          blurRadius: 8,
          offset: const Offset(0, 2),
        )],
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

// ─── Day Bar ──────────────────────────────────────────────────────────────────

class _DayBar extends StatelessWidget {
  final String label;
  final int score;
  final bool isToday, hasData;
  const _DayBar({
    required this.label, required this.score,
    required this.isToday, required this.hasData,
  });

  @override
  Widget build(BuildContext context) {
    final color = score >= 80 ? _scoreGreen
        : score >= 50 ? _scoreAmber
        : hasData ? _primaryPurple
        : _surfaceBorder;

    return Column(
      children: [
        Text('$score%',
            style: TextStyle(
                color: hasData ? _textDark : _dimPurple,
                fontSize: 9,
                fontWeight: FontWeight.w600)),
        const SizedBox(height: 4),
        Container(
          width: 28, height: 60,
          decoration: BoxDecoration(
              color: _bgMid, borderRadius: BorderRadius.circular(8)),
          alignment: Alignment.bottomCenter,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 500),
            width: 28,
            height: hasData
                ? (60 * score / 100).clamp(4.0, 60.0)
                : 4,
            decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(8)),
          ),
        ),
        const SizedBox(height: 6),
        Text(label,
            style: TextStyle(
              color: isToday ? _primaryPurple : _mutedLavender,
              fontSize: 10,
              fontWeight:
              isToday ? FontWeight.w700 : FontWeight.w500,
            )),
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
    final key = '${today.year}-${today.month.toString().padLeft(2,'0')}-${today.day.toString().padLeft(2,'0')}';

    await widget.db.collection('users').doc(widget.uid)
        .collection('weight_logs').doc(key)
        .set({'weight': val, 'loggedAt': FieldValue.serverTimestamp()});

    await widget.db.collection('users').doc(widget.uid)
        .update({'weight': val.toString()});

    if (mounted) {
      setState(() => _saving = false);
      _weightCtrl.clear();
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: const Row(
          children: [
            Icon(Icons.check_circle_rounded, color: Colors.white, size: 16),
            SizedBox(width: 8),
            Text('Weight updated!'),
          ],
        ),
        backgroundColor: _primaryPurple,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ));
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
        boxShadow: [BoxShadow(
          color: _primaryPurple.withOpacity(0.06),
          blurRadius: 12,
          offset: const Offset(0, 4),
        )],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          StreamBuilder<QuerySnapshot>(
            stream: widget.db.collection('users').doc(widget.uid)
                .collection('weight_logs')
                .orderBy('loggedAt', descending: true)
                .limit(3)
                .snapshots(),
            builder: (context, snap) {
              final docs = snap.data?.docs ?? [];
              if (docs.isEmpty) {
                return const Text('No weight entries yet.',
                    style: TextStyle(color: _mutedLavender, fontSize: 12));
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
                          child: const Icon(Icons.monitor_weight_rounded,
                              color: _primaryPurple, size: 14),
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
                  style: const TextStyle(color: _textDark, fontSize: 14),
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
                    ),
                    color: _saving ? _surfaceBorder : null,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: _saving ? [] : [BoxShadow(
                      color: _primaryPurple.withOpacity(0.30),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    )],
                  ),
                  child: _saving
                      ? const SizedBox(
                      width: 18, height: 18,
                      child: CircularProgressIndicator(
                          strokeWidth: 2, color: Colors.white))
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
        color: _textDark, fontSize: 15, fontWeight: FontWeight.w700),
  );
}