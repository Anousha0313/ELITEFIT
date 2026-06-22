import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

// ─── Models ───────────────────────────────────────────────────────────────────

class MealItem {
  final String id;
  final String name;
  final String description;
  final int calories;
  final int protein;
  final int carbs;
  final int fat;
  final String time;
  final IconData icon;

  const MealItem({
    required this.id,
    required this.name,
    required this.description,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.time,
    required this.icon,
  });
}

class MealTemplate {
  final String id;
  final String name;
  final String goal;
  final String description;
  final List<MealItem> meals;

  const MealTemplate({
    required this.id,
    required this.name,
    required this.goal,
    required this.description,
    required this.meals,
  });

  int get totalCalories => meals.fold(0, (s, m) => s + m.calories);
  int get totalProtein  => meals.fold(0, (s, m) => s + m.protein);
  int get totalCarbs    => meals.fold(0, (s, m) => s + m.carbs);
  int get totalFat      => meals.fold(0, (s, m) => s + m.fat);
}

// ─── Templates ────────────────────────────────────────────────────────────────

final List<MealTemplate> kMealTemplates = [
  MealTemplate(
    id: 'fat_loss', name: 'Fat Loss Plan', goal: 'Lose Weight',
    description: 'High protein, low carb — burns fat while preserving muscle',
    meals: [
      MealItem(id: 'fl_1', name: 'Breakfast',         description: 'Scrambled eggs (3) + avocado toast + black coffee',      calories: 420, protein: 28, carbs: 32, fat: 18, time: '8:00 AM',  icon: Icons.free_breakfast_rounded),
      MealItem(id: 'fl_2', name: 'Mid-Morning Snack', description: 'Greek yogurt + handful of almonds',                      calories: 210, protein: 14, carbs: 12, fat: 10, time: '10:30 AM', icon: Icons.apple_rounded),
      MealItem(id: 'fl_3', name: 'Lunch',             description: 'Grilled chicken breast + steamed broccoli + brown rice', calories: 520, protein: 45, carbs: 48, fat:  8, time: '1:00 PM',  icon: Icons.lunch_dining_rounded),
      MealItem(id: 'fl_4', name: 'Afternoon Snack',   description: 'Protein shake + banana',                                 calories: 280, protein: 25, carbs: 30, fat:  3, time: '4:00 PM',  icon: Icons.local_drink_rounded),
      MealItem(id: 'fl_5', name: 'Dinner',            description: 'Baked salmon + mixed salad + olive oil dressing',        calories: 480, protein: 40, carbs: 15, fat: 22, time: '7:00 PM',  icon: Icons.dinner_dining_rounded),
    ],
  ),
  MealTemplate(
    id: 'muscle_gain', name: 'Muscle Gain Plan', goal: 'Gain Muscle',
    description: 'High calorie, high protein — maximises muscle growth',
    meals: [
      MealItem(id: 'mg_1', name: 'Breakfast',   description: 'Oatmeal + 4 eggs + whole milk + banana',         calories: 720, protein: 42, carbs: 80, fat: 22, time: '7:30 AM',  icon: Icons.free_breakfast_rounded),
      MealItem(id: 'mg_2', name: 'Mid-Morning', description: 'Peanut butter sandwich + protein shake',         calories: 480, protein: 30, carbs: 52, fat: 18, time: '10:00 AM', icon: Icons.apple_rounded),
      MealItem(id: 'mg_3', name: 'Lunch',       description: 'Beef rice bowl + lentils + whole wheat bread',   calories: 780, protein: 55, carbs: 88, fat: 20, time: '1:00 PM',  icon: Icons.lunch_dining_rounded),
      MealItem(id: 'mg_4', name: 'Pre-Workout', description: 'Rice cakes + whey protein + coffee',             calories: 340, protein: 28, carbs: 42, fat:  4, time: '4:30 PM',  icon: Icons.fitness_center_rounded),
      MealItem(id: 'mg_5', name: 'Dinner',      description: 'Chicken thighs + sweet potato + vegetables',    calories: 680, protein: 52, carbs: 65, fat: 16, time: '7:30 PM',  icon: Icons.dinner_dining_rounded),
      MealItem(id: 'mg_6', name: 'Night Snack', description: 'Cottage cheese + casein shake',                  calories: 320, protein: 38, carbs: 18, fat:  6, time: '10:00 PM', icon: Icons.nightlight_round),
    ],
  ),
  MealTemplate(
    id: 'maintain', name: 'Maintenance Plan', goal: 'Maintain',
    description: 'Balanced macros — keeps weight stable and energy high',
    meals: [
      MealItem(id: 'mn_1', name: 'Breakfast', description: 'Overnight oats + berries + boiled eggs',        calories: 480, protein: 28, carbs: 55, fat: 14, time: '8:00 AM',  icon: Icons.free_breakfast_rounded),
      MealItem(id: 'mn_2', name: 'Snack',     description: 'Mixed nuts + fruit',                            calories: 220, protein:  8, carbs: 24, fat: 12, time: '10:30 AM', icon: Icons.apple_rounded),
      MealItem(id: 'mn_3', name: 'Lunch',     description: 'Grilled fish + quinoa + garden salad',          calories: 560, protein: 38, carbs: 52, fat: 14, time: '1:00 PM',  icon: Icons.lunch_dining_rounded),
      MealItem(id: 'mn_4', name: 'Snack',     description: 'Protein bar + green tea',                       calories: 200, protein: 18, carbs: 22, fat:  5, time: '4:00 PM',  icon: Icons.local_drink_rounded),
      MealItem(id: 'mn_5', name: 'Dinner',    description: 'Turkey mince stir-fry + brown rice + veggies', calories: 540, protein: 42, carbs: 58, fat: 12, time: '7:00 PM',  icon: Icons.dinner_dining_rounded),
    ],
  ),
];

// ─── Palette: matches app light theme ────────────────────────────────────────

const _bgLight      = Color(0xFFF5F3FF);
const _bgMid        = Color(0xFFEDE9FE);
const _surfaceCard  = Color(0xFFFFFFFF);
const _surfaceBorder= Color(0xFFDDD6FE);
const _primaryPurple= Color(0xFF7C3AED);
const _brightPurple = Color(0xFF9F6FF5);
const _deepViolet   = Color(0xFF5B21B6);
const _textDark     = Color(0xFF1E1B2E);
const _mutedLavender= Color(0xFF6D5FA6);
const _dimPurple    = Color(0xFFB8AEDD);

// ─── MealPlanningPage — no Scaffold, embedded inline ─────────────────────────

class MealPlanningPage extends StatefulWidget {
  const MealPlanningPage({super.key});

  @override
  State<MealPlanningPage> createState() => _MealPlanningPageState();
}

class _MealPlanningPageState extends State<MealPlanningPage> {
  final String? _uid = FirebaseAuth.instance.currentUser?.uid;
  final _db          = FirebaseFirestore.instance;

  MealTemplate? _activeTemplate;
  String _userGoal = 'Lose Weight';
  bool _loading    = true;
  Map<String, bool> _checkedMeals = {};

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  String _todayKey() {
    final n = DateTime.now();
    return '${n.year}-${n.month.toString().padLeft(2,'0')}-${n.day.toString().padLeft(2,'0')}';
  }

  int    get _total    => _activeTemplate?.meals.length ?? 0;
  int    get _done     => _checkedMeals.values.where((v) => v).length;
  double get _progress => _total > 0 ? _done / _total : 0.0;

  Future<void> _loadData() async {
    if (_uid == null) { setState(() => _loading = false); return; }

    final userDoc  = await _db.collection('users').doc(_uid).get();
    _userGoal      = (userDoc.data()?['goal'] as String?) ?? 'Lose Weight';
    _activeTemplate = kMealTemplates.firstWhere(
            (t) => t.goal == _userGoal, orElse: () => kMealTemplates.first);

    final checkDoc = await _db
        .collection('users').doc(_uid)
        .collection('meal_logs').doc(_todayKey()).get();

    final saved = Map<String, bool>.from(
        ((checkDoc.data()?['meals'] as Map<String, dynamic>?) ?? {})
            .map((k, v) => MapEntry(k, v as bool)));

    if (mounted) setState(() { _checkedMeals = saved; _loading = false; });
  }

  Future<void> _toggle(String mealId, bool value) async {
    if (_uid == null || _activeTemplate == null) return;
    setState(() => _checkedMeals[mealId] = value);

    final today     = _todayKey();
    final completed = _checkedMeals.values.where((v) => v).length;
    final total     = _activeTemplate!.meals.length;
    final score     = total > 0 ? (completed / total * 100).round() : 0;

    await _db.collection('users').doc(_uid)
        .collection('meal_logs').doc(today)
        .set({
      'meals': _checkedMeals, 'templateId': _activeTemplate!.id,
      'templateName': _activeTemplate!.name, 'totalMeals': total,
      'completedMeals': completed, 'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));

    await _db.collection('users').doc(_uid)
        .collection('progress').doc(today)
        .set({
      'date': today, 'mealsCompleted': completed,
      'mealsTotal': total, 'mealScore': score,
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  void _showPicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: _surfaceCard,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => Padding(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40, height: 4,
                decoration: BoxDecoration(
                    color: _surfaceBorder,
                    borderRadius: BorderRadius.circular(2)),
              ),
            ),
            const SizedBox(height: 16),
            const Text('Switch Plan',
                style: TextStyle(
                    color: _textDark,
                    fontSize: 18,
                    fontWeight: FontWeight.w700)),
            const SizedBox(height: 14),
            ...kMealTemplates.map((t) {
              final isActive = t.id == _activeTemplate?.id;
              return GestureDetector(
                onTap: () {
                  setState(() { _activeTemplate = t; _checkedMeals = {}; });
                  Navigator.pop(context);
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: isActive
                        ? _primaryPurple.withOpacity(0.08)
                        : _bgLight,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                        color: isActive ? _primaryPurple : _surfaceBorder,
                        width: isActive ? 1.5 : 1),
                  ),
                  child: Row(children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(t.name,
                              style: const TextStyle(
                                  color: _textDark,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14)),
                          const SizedBox(height: 2),
                          Text(t.description,
                              style: const TextStyle(
                                  color: _mutedLavender, fontSize: 12)),
                        ],
                      ),
                    ),
                    if (isActive)
                      const Icon(Icons.check_circle_rounded,
                          color: _primaryPurple, size: 20),
                  ]),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Center(
          child: CircularProgressIndicator(color: _primaryPurple));
    }
    if (_activeTemplate == null) {
      return const Center(
          child: Text('No plan found',
              style: TextStyle(color: _mutedLavender)));
    }

    final t = _activeTemplate!;

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [_bgLight, _bgMid, Color(0xFFF0EBFF), _bgLight],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        children: [
          // ── Switch button row ──────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Align(
              alignment: Alignment.centerRight,
              child: GestureDetector(
                onTap: _showPicker,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: _surfaceCard,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: _surfaceBorder, width: 1.5),
                    boxShadow: [
                      BoxShadow(
                        color: _primaryPurple.withOpacity(0.08),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.swap_horiz_rounded,
                          color: _primaryPurple, size: 16),
                      SizedBox(width: 6),
                      Text('Switch Plan',
                          style: TextStyle(
                              color: _primaryPurple,
                              fontSize: 12,
                              fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
              ),
            ),
          ),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
              children: [
                // ── Header card ──────────────────────────────────
                Container(
                  margin: const EdgeInsets.only(bottom: 16),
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
                          offset: const Offset(0, 8)),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(t.name,
                                  style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.w800)),
                              const SizedBox(height: 4),
                              Text(t.description,
                                  style: TextStyle(
                                      color: Colors.white.withOpacity(0.8),
                                      fontSize: 12)),
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text('${t.totalCalories}',
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 28,
                                    fontWeight: FontWeight.w800)),
                            const Text('kcal / day',
                                style: TextStyle(
                                    color: Colors.white70, fontSize: 11)),
                          ],
                        ),
                      ]),
                      const SizedBox(height: 16),
                      Row(children: [
                        Text('$_done / $_total meals done',
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 13,
                                fontWeight: FontWeight.w600)),
                        const Spacer(),
                        Text('${(_progress * 100).round()}%',
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 13,
                                fontWeight: FontWeight.w700)),
                      ]),
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: LinearProgressIndicator(
                          value: _progress,
                          minHeight: 8,
                          backgroundColor: Colors.white.withOpacity(0.25),
                          valueColor: const AlwaysStoppedAnimation<Color>(
                              Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),

                // ── Macro chips ───────────────────────────────────
                Row(children: [
                  _macroChip('Protein', '${t.totalProtein}g', _primaryPurple),
                  const SizedBox(width: 8),
                  _macroChip('Carbs', '${t.totalCarbs}g', _brightPurple),
                  const SizedBox(width: 8),
                  _macroChip('Fat', '${t.totalFat}g', _deepViolet),
                ]),

                const SizedBox(height: 20),

                const Text("Today's Meals",
                    style: TextStyle(
                        color: _textDark,
                        fontSize: 15,
                        fontWeight: FontWeight.w700)),
                const SizedBox(height: 12),

                ...t.meals.map((meal) => _MealCard(
                  meal: meal,
                  isChecked: _checkedMeals[meal.id] ?? false,
                  onToggle: (v) => _toggle(meal.id, v),
                )),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _macroChip(String label, String value, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: _surfaceCard,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: color.withOpacity(0.25), width: 1.2),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.06),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(children: [
          Text(value,
              style: TextStyle(
                  color: color,
                  fontSize: 16,
                  fontWeight: FontWeight.w800)),
          const SizedBox(height: 2),
          Text(label,
              style: const TextStyle(
                  color: _mutedLavender, fontSize: 11)),
        ]),
      ),
    );
  }
}

// ─── Meal Card ────────────────────────────────────────────────────────────────

class _MealCard extends StatelessWidget {
  final MealItem meal;
  final bool     isChecked;
  final ValueChanged<bool> onToggle;

  const _MealCard({
    required this.meal,
    required this.isChecked,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: isChecked
            ? _primaryPurple.withOpacity(0.06)
            : _surfaceCard,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isChecked
              ? _primaryPurple.withOpacity(0.35)
              : _surfaceBorder,
          width: isChecked ? 1.5 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: _primaryPurple.withOpacity(isChecked ? 0.08 : 0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Icon ──────────────────────────────────────────────
            Container(
              width: 44, height: 44,
              decoration: BoxDecoration(
                gradient: isChecked
                    ? const LinearGradient(
                  colors: [_primaryPurple, _brightPurple],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
                    : null,
                color: isChecked ? null : _bgMid,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(meal.icon,
                  color: isChecked ? Colors.white : _mutedLavender,
                  size: 22),
            ),
            const SizedBox(width: 14),

            // ── Info ──────────────────────────────────────────────
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    Expanded(
                      child: Text(meal.name,
                          style: const TextStyle(
                              color: _textDark,
                              fontSize: 14,
                              fontWeight: FontWeight.w700)),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: _bgMid,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                            color: _surfaceBorder, width: 1),
                      ),
                      child: Text(meal.time,
                          style: const TextStyle(
                              color: _mutedLavender,
                              fontSize: 10,
                              fontWeight: FontWeight.w600)),
                    ),
                  ]),
                  const SizedBox(height: 4),
                  Text(meal.description,
                      style: const TextStyle(
                          color: _mutedLavender,
                          fontSize: 12,
                          height: 1.4)),
                  const SizedBox(height: 8),

                  // ── Macro pills ───────────────────────────────
                  Row(children: [
                    _pill('${meal.calories} kcal', _brightPurple),
                    const SizedBox(width: 6),
                    _pill('P: ${meal.protein}g', _primaryPurple),
                    const SizedBox(width: 6),
                    _pill('C: ${meal.carbs}g', _deepViolet),
                  ]),
                ],
              ),
            ),

            const SizedBox(width: 10),

            // ── Checkbox ──────────────────────────────────────────
            GestureDetector(
              onTap: () => onToggle(!isChecked),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 26, height: 26,
                decoration: BoxDecoration(
                  gradient: isChecked
                      ? const LinearGradient(
                    colors: [_primaryPurple, _brightPurple],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  )
                      : null,
                  color: isChecked ? null : Colors.transparent,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isChecked ? _primaryPurple : _dimPurple,
                    width: 2,
                  ),
                ),
                child: isChecked
                    ? const Icon(Icons.check_rounded,
                    color: Colors.white, size: 16)
                    : null,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _pill(String text, Color color) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
    decoration: BoxDecoration(
      color: color.withOpacity(0.10),
      borderRadius: BorderRadius.circular(6),
      border: Border.all(color: color.withOpacity(0.20)),
    ),
    child: Text(text,
        style: TextStyle(
            color: color,
            fontSize: 10,
            fontWeight: FontWeight.w600)),
  );
}