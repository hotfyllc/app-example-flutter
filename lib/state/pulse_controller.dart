import 'package:flutter/foundation.dart';
import 'package:hotfy_sdk/hotfy_sdk.dart';

import '../data/mock_exercises.dart';
import '../data/preferences_store.dart';
import '../domain/exercise.dart';
import '../domain/goal.dart';

const int kBonusPoints = 50;
const int kWeekMinScale = 60;

class PulseController extends ChangeNotifier {
  PulseController(this._store) {
    _load();
  }

  final PreferencesStore _store;

  bool _onboarded = false;
  Goal? _goal;
  Set<String> _completed = {};
  int _totalScore = 0;
  int _streak = 0;
  int _workouts = 0;
  bool _dayCounted = false;
  Map<String, int> _history = {};

  bool get onboarded => _onboarded;
  Goal? get goal => _goal;
  int get streak => _streak;
  int get workouts => _workouts;
  int get totalScore => _totalScore;

  List<Exercise> get exercises => _goal == null ? const [] : exercisesForGoal(_goal!);
  int get total => exercises.length;
  int get doneCount => exercises.where((e) => _completed.contains(e.id)).length;
  bool isDone(String id) => _completed.contains(id);
  bool get allDone => total > 0 && doneCount == total;

  double get fraction => total == 0 ? 0 : doneCount / total;
  int get percent => (fraction * 100).toInt();

  int get pointsToday {
    var pts = exercises
        .where((e) => _completed.contains(e.id))
        .fold<int>(0, (sum, e) => sum + e.points);
    if (_dayCounted) pts += kBonusPoints;
    return pts;
  }

  String get greeting {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 18) return 'Good afternoon';
    return 'Good evening';
  }

  String get headline {
    if (doneCount == 0) return 'Ready to move';
    if (allDone) return 'Crushed it';
    return 'Keep it going';
  }

  static String _today() {
    final now = DateTime.now();
    final m = now.month.toString().padLeft(2, '0');
    final d = now.day.toString().padLeft(2, '0');
    return '${now.year}-$m-$d';
  }

  void _load() {
    _onboarded = _store.onboarded;
    _goal = Goal.fromKey(_store.goal);
    _totalScore = _store.totalScore;
    _streak = _store.streak;
    _workouts = _store.workouts;
    _history = _parseHistory(_store.history);

    final storedDate = _store.date;
    final today = _today();
    if (storedDate != today) {
      _completed = {};
      _dayCounted = false;
      _store.setCompleted(_completed);
      _store.setDayCounted(false);
      _store.setDate(today);
    } else {
      _completed = _store.completed;
      _dayCounted = _store.dayCounted;
    }
    notifyListeners();
  }

  Map<String, int> _parseHistory(Set<String> raw) {
    final map = <String, int>{};
    for (final entry in raw) {
      final parts = entry.split('|');
      if (parts.length == 2) {
        map[parts[0]] = int.tryParse(parts[1]) ?? 0;
      }
    }
    return map;
  }

  Future<void> _persistHistory() async {
    final set = _history.entries.map((e) => '${e.key}|${e.value}').toSet();
    await _store.setHistory(set);
  }

  void finishOnboarding() {
    _onboarded = true;
    _store.setOnboarded(true);
    Hotfy.track('onboarding_concluido');
    notifyListeners();
  }

  void chooseGoal(Goal goal) {
    _goal = goal;
    _store.setGoal(goal.key);
    Hotfy.track('objetivo_escolhido', properties: {'goal': goal.key.toUpperCase()});
    notifyListeners();
  }

  Future<void> toggle(String id) async {
    if (_completed.contains(id)) {
      _completed = {..._completed}..remove(id);
    } else {
      _completed = {..._completed}..add(id);
    }
    await _store.setCompleted(_completed);
    Hotfy.track('exercicio_marcado', properties: {
      'exercise_id': id,
      'completed': _completed.contains(id),
    });

    if (allDone && !_dayCounted) {
      _dayCounted = true;
      _streak += 1;
      _workouts += 1;
      await _store.setDayCounted(true);
      await _store.setStreak(_streak);
      await _store.setWorkouts(_workouts);
      Hotfy.track('sessao_concluida', properties: {
        'streak': _streak,
        'workouts': _workouts,
      });
    }

    _history[_today()] = pointsToday;
    _totalScore = _history.values.fold<int>(0, (sum, v) => sum + v);
    await _store.setTotalScore(_totalScore);
    await _persistHistory();
    notifyListeners();
  }

  Future<void> resetAll() async {
    _onboarded = false;
    _goal = null;
    _completed = {};
    _totalScore = 0;
    _streak = 0;
    _workouts = 0;
    _dayCounted = false;
    _history = {};
    await _store.clearAll();
    Hotfy.track('progresso_resetado');
    notifyListeners();
  }

  List<DayBar> weekBars() {
    final now = DateTime.now();
    final bars = <DayBar>[];
    for (var i = 6; i >= 0; i--) {
      final day = DateTime(now.year, now.month, now.day).subtract(Duration(days: i));
      final key = '${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')}';
      bars.add(DayBar(
        points: _history[key] ?? 0,
        weekday: day.weekday,
        isToday: i == 0,
      ));
    }
    return bars;
  }
}

class DayBar {
  const DayBar({required this.points, required this.weekday, required this.isToday});

  final int points;
  final int weekday;
  final bool isToday;

  static const List<String> _letters = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];
  String get letter => _letters[weekday % 7];
}
