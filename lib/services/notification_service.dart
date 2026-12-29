import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;
import '../data/dhikr_catalog.dart';
import '../models/reminder_settings.dart';

class NotificationService {
  NotificationService._();
  static final NotificationService instance = NotificationService._();

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  bool _initialized = false;

  static const String _channelId = 'sunnet_zikir_reminders';
  static const String _channelName = 'Zikir Hatırlatmaları';
  static const String _channelDesc =
      'Günlük vakit bazlı ve aralıklı sünnet zikir bildirimleri';

  Future<void> init() async {
    if (_initialized || kIsWeb) return;
    tzdata.initializeTimeZones();
    _configureLocalTimezone();

    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosInit = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    await _plugin.initialize(
      settings: const InitializationSettings(
        android: androidInit,
        iOS: iosInit,
      ),
    );
    _initialized = true;
  }

  void _configureLocalTimezone() {
    final offset = DateTime.now().timeZoneOffset;
    // Try Europe/Istanbul first when UTC+3, otherwise match by offset.
    if (offset == const Duration(hours: 3)) {
      tz.setLocalLocation(tz.getLocation('Europe/Istanbul'));
      return;
    }
    for (final entry in tz.timeZoneDatabase.locations.entries) {
      if (entry.value.currentTimeZone.offset == offset) {
        tz.setLocalLocation(entry.value);
        return;
      }
    }
    tz.setLocalLocation(tz.UTC);
  }

  Future<bool> requestPermissions() async {
    if (kIsWeb) return false;
    await init();
    final android = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    if (android != null) {
      final granted = await android.requestNotificationsPermission();
      return granted ?? true;
    }
    final ios = _plugin.resolvePlatformSpecificImplementation<
        IOSFlutterLocalNotificationsPlugin>();
    if (ios != null) {
      final granted = await ios.requestPermissions(
        alert: true,
        badge: true,
        sound: true,
      );
      return granted ?? false;
    }
    return true;
  }

  NotificationDetails get _details => const NotificationDetails(
        android: AndroidNotificationDetails(
          _channelId,
          _channelName,
          channelDescription: _channelDesc,
          importance: Importance.high,
          priority: Priority.high,
        ),
        iOS: DarwinNotificationDetails(),
      );

  Future<void> showTestNotification() async {
    if (kIsWeb) return;
    await init();
    await _plugin.show(
      id: 999,
      title: 'Sünnet Zikir Hatırlatması',
      body:
          "Sübhânallâhi ve bi-hamdihî, Sübhânallâhi'l-azîm — Dile hafif, mizanda ağır zikir.",
      notificationDetails: _details,
    );
  }

  Future<void> rescheduleAll(ReminderSettings settings) async {
    if (kIsWeb) return;
    await init();
    await _plugin.cancelAll();

    if (settings.morningEnabled) {
      await _scheduleDaily(
        id: 101,
        hour: settings.morningHour,
        minute: settings.morningMinute,
        title: '☀️ Sabah Zikirleri Vakti',
        body:
            'Seyyidü’l-İstiğfâr, korunma zikri ve sabah tesbihin seni bekliyor.',
      );
    }

    if (settings.eveningEnabled) {
      await _scheduleDaily(
        id: 102,
        hour: settings.eveningHour,
        minute: settings.eveningMinute,
        title: '🌇 Akşam Zikirleri Vakti',
        body:
            'Akşam korunma zikirlerini ve tesbihini okuyarak geceye huzurla gir.',
      );
    }

    if (settings.sleepEnabled) {
      await _scheduleDaily(
        id: 103,
        hour: settings.sleepHour,
        minute: settings.sleepMinute,
        title: '🌙 Uyku Öncesi Sünnet Zikirler',
        body:
            'Hz. Fâtıma tesbihi (33-33-34) ve uyku duasını okumayı unutma.',
      );
    }

    if (settings.intervalEnabled && settings.intervalHours >= 1) {
      final pool = kIntervalReminderDhikrs;
      if (pool.isNotEmpty) {
        int slotIndex = 0;
        for (int hour = settings.intervalStartHour;
            hour <= settings.intervalEndHour;
            hour += settings.intervalHours) {
          final dhikr = pool[slotIndex % pool.length];
          await _scheduleDaily(
            id: 200 + slotIndex,
            hour: hour,
            minute: 0,
            title: '🌿 Kısa Zikir Molası • ${dhikr.title}',
            body: dhikr.shortNotificationText ?? dhikr.meaning,
          );
          slotIndex++;
          if (slotIndex >= 12) break;
        }
      }
    }
  }

  Future<void> _scheduleDaily({
    required int id,
    required int hour,
    required int minute,
    required String title,
    required String body,
  }) async {
    final now = tz.TZDateTime.now(tz.local);
    var scheduled = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      hour,
      minute,
    );
    if (scheduled.isBefore(now)) {
      scheduled = scheduled.add(const Duration(days: 1));
    }
    await _plugin.zonedSchedule(
      id: id,
      title: title,
      body: body,
      scheduledDate: scheduled,
      notificationDetails: _details,
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time,
    );
  }
}
