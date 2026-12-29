import 'package:material_ui/material_ui.dart';
import '../data/dhikr_catalog.dart';
import '../models/dhikr.dart';
import '../models/reminder_settings.dart';
import '../services/notification_service.dart';
import '../services/storage_service.dart';

class AppState extends ChangeNotifier {
  AppState({
    StorageService? storage,
    NotificationService? notifications,
  })  : _storage = storage ?? StorageService(),
        _notifications = notifications ?? NotificationService.instance;

  final StorageService _storage;
  final NotificationService _notifications;

  Map<String, int> _counts = {};
  ReminderSettings _reminders = const ReminderSettings();
  ThemeMode _themeMode = ThemeMode.system;
  bool _ready = false;

  bool get ready => _ready;
  ReminderSettings get reminders => _reminders;
  ThemeMode get themeMode => _themeMode;

  Future<void> init({bool scheduleNotifications = true}) async {
    await _storage.init();
    _counts = _storage.loadTodayCounts();
    _reminders = _storage.loadReminderSettings();
    final savedDark = _storage.loadDarkMode();
    if (savedDark != null) {
      _themeMode = savedDark ? ThemeMode.dark : ThemeMode.light;
    }
    _ready = true;
    notifyListeners();

    if (scheduleNotifications) {
      try {
        await _notifications.init();
        await _notifications.rescheduleAll(_reminders);
      } catch (_) {
        // Ignore on unsupported platforms or tests
      }
    }
  }

  int countFor(String dhikrId) => _counts[dhikrId] ?? 0;

  bool isCompleted(Dhikr dhikr) => countFor(dhikr.id) >= dhikr.targetCount;

  int get completedDhikrCount =>
      kDhikrCatalog.where((d) => isCompleted(d)).length;

  int get totalDhikrCount => kDhikrCatalog.length;

  double get dailyProgress =>
      totalDhikrCount == 0 ? 0 : completedDhikrCount / totalDhikrCount;

  List<Dhikr> dhikrsForSlot(DhikrTimeSlot slot) =>
      kDhikrCatalog.where((d) => d.slot == slot).toList(growable: false);

  Future<void> increment(Dhikr dhikr) async {
    final current = countFor(dhikr.id);
    _counts[dhikr.id] = current + 1;
    notifyListeners();
    await _storage.saveTodayCounts(_counts);
  }

  Future<void> resetDhikr(String dhikrId) async {
    _counts.remove(dhikrId);
    notifyListeners();
    await _storage.saveTodayCounts(_counts);
  }

  Future<void> resetAllToday() async {
    _counts.clear();
    notifyListeners();
    await _storage.saveTodayCounts(_counts);
  }

  Future<void> updateReminders(ReminderSettings next) async {
    _reminders = next;
    notifyListeners();
    await _storage.saveReminderSettings(next);
    try {
      await _notifications.requestPermissions();
      await _notifications.rescheduleAll(next);
    } catch (_) {
      // Ignore on unsupported platforms
    }
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    notifyListeners();
    if (mode == ThemeMode.system) {
      await _storage.saveDarkMode(null);
    } else {
      await _storage.saveDarkMode(mode == ThemeMode.dark);
    }
  }
}
