import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/reminder_settings.dart';

class StorageService {
  static const String _countsDateKey = 'counts_date_v1';
  static const String _countsMapKey = 'counts_map_v1';
  static const String _reminderSettingsKey = 'reminder_settings_v1';
  static const String _darkModeKey = 'dark_mode_v1';

  SharedPreferences? _prefs;

  Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  String todayKey([DateTime? now]) {
    final dt = now ?? DateTime.now();
    final y = dt.year.toString().padLeft(4, '0');
    final m = dt.month.toString().padLeft(2, '0');
    final d = dt.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  Map<String, int> loadTodayCounts([DateTime? now]) {
    final prefs = _prefs;
    if (prefs == null) return {};
    final savedDate = prefs.getString(_countsDateKey);
    final current = todayKey(now);
    if (savedDate != current) {
      return {};
    }
    final raw = prefs.getString(_countsMapKey);
    if (raw == null || raw.isEmpty) return {};
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return decoded.map((k, v) => MapEntry(k, (v as num).toInt()));
    } catch (_) {
      return {};
    }
  }

  Future<void> saveTodayCounts(Map<String, int> counts, [DateTime? now]) async {
    final prefs = _prefs;
    if (prefs == null) return;
    await prefs.setString(_countsDateKey, todayKey(now));
    await prefs.setString(_countsMapKey, jsonEncode(counts));
  }

  ReminderSettings loadReminderSettings() {
    final raw = _prefs?.getString(_reminderSettingsKey);
    if (raw == null || raw.isEmpty) return const ReminderSettings();
    return ReminderSettings.fromJson(raw);
  }

  Future<void> saveReminderSettings(ReminderSettings settings) async {
    await _prefs?.setString(_reminderSettingsKey, settings.toJson());
  }

  bool? loadDarkMode() => _prefs?.getBool(_darkModeKey);

  Future<void> saveDarkMode(bool? isDark) async {
    final prefs = _prefs;
    if (prefs == null) return;
    if (isDark == null) {
      await prefs.remove(_darkModeKey);
    } else {
      await prefs.setBool(_darkModeKey, isDark);
    }
  }
}
