import 'package:shared_preferences/shared_preferences.dart';

class PreferencesStore {
  PreferencesStore(this._prefs);

  final SharedPreferences _prefs;

  static const _kOnboarded = 'pulse_v1_onboarded';
  static const _kGoal = 'pulse_v1_goal';
  static const _kCompleted = 'pulse_v1_completed';
  static const _kTotalScore = 'pulse_v1_total_score';
  static const _kStreak = 'pulse_v1_streak';
  static const _kWorkouts = 'pulse_v1_workouts';
  static const _kDayCounted = 'pulse_v1_day_counted';
  static const _kHistory = 'pulse_v1_history';
  static const _kDate = 'pulse_v1_date';

  static Future<PreferencesStore> create() async {
    final prefs = await SharedPreferences.getInstance();
    return PreferencesStore(prefs);
  }

  bool get onboarded => _prefs.getBool(_kOnboarded) ?? false;
  Future<void> setOnboarded(bool value) => _prefs.setBool(_kOnboarded, value);

  String? get goal => _prefs.getString(_kGoal);
  Future<void> setGoal(String? value) async {
    if (value == null) {
      await _prefs.remove(_kGoal);
    } else {
      await _prefs.setString(_kGoal, value);
    }
  }

  Set<String> get completed => _prefs.getStringList(_kCompleted)?.toSet() ?? {};
  Future<void> setCompleted(Set<String> value) =>
      _prefs.setStringList(_kCompleted, value.toList());

  int get totalScore => _prefs.getInt(_kTotalScore) ?? 0;
  Future<void> setTotalScore(int value) => _prefs.setInt(_kTotalScore, value);

  int get streak => _prefs.getInt(_kStreak) ?? 0;
  Future<void> setStreak(int value) => _prefs.setInt(_kStreak, value);

  int get workouts => _prefs.getInt(_kWorkouts) ?? 0;
  Future<void> setWorkouts(int value) => _prefs.setInt(_kWorkouts, value);

  bool get dayCounted => _prefs.getBool(_kDayCounted) ?? false;
  Future<void> setDayCounted(bool value) => _prefs.setBool(_kDayCounted, value);

  Set<String> get history => _prefs.getStringList(_kHistory)?.toSet() ?? {};
  Future<void> setHistory(Set<String> value) =>
      _prefs.setStringList(_kHistory, value.toList());

  String? get date => _prefs.getString(_kDate);
  Future<void> setDate(String value) => _prefs.setString(_kDate, value);

  Future<void> clearAll() async {
    await _prefs.remove(_kOnboarded);
    await _prefs.remove(_kGoal);
    await _prefs.remove(_kCompleted);
    await _prefs.remove(_kTotalScore);
    await _prefs.remove(_kStreak);
    await _prefs.remove(_kWorkouts);
    await _prefs.remove(_kDayCounted);
    await _prefs.remove(_kHistory);
    await _prefs.remove(_kDate);
  }
}
