import 'dart:convert';

class ReminderSettings {
  const ReminderSettings({
    this.morningEnabled = true,
    this.morningHour = 7,
    this.morningMinute = 30,
    this.eveningEnabled = true,
    this.eveningHour = 18,
    this.eveningMinute = 30,
    this.sleepEnabled = true,
    this.sleepHour = 22,
    this.sleepMinute = 30,
    this.intervalEnabled = true,
    this.intervalHours = 3,
    this.intervalStartHour = 9,
    this.intervalEndHour = 21,
  });

  final bool morningEnabled;
  final int morningHour;
  final int morningMinute;

  final bool eveningEnabled;
  final int eveningHour;
  final int eveningMinute;

  final bool sleepEnabled;
  final int sleepHour;
  final int sleepMinute;

  final bool intervalEnabled;
  final int intervalHours;
  final int intervalStartHour;
  final int intervalEndHour;

  ReminderSettings copyWith({
    bool? morningEnabled,
    int? morningHour,
    int? morningMinute,
    bool? eveningEnabled,
    int? eveningHour,
    int? eveningMinute,
    bool? sleepEnabled,
    int? sleepHour,
    int? sleepMinute,
    bool? intervalEnabled,
    int? intervalHours,
    int? intervalStartHour,
    int? intervalEndHour,
  }) {
    return ReminderSettings(
      morningEnabled: morningEnabled ?? this.morningEnabled,
      morningHour: morningHour ?? this.morningHour,
      morningMinute: morningMinute ?? this.morningMinute,
      eveningEnabled: eveningEnabled ?? this.eveningEnabled,
      eveningHour: eveningHour ?? this.eveningHour,
      eveningMinute: eveningMinute ?? this.eveningMinute,
      sleepEnabled: sleepEnabled ?? this.sleepEnabled,
      sleepHour: sleepHour ?? this.sleepHour,
      sleepMinute: sleepMinute ?? this.sleepMinute,
      intervalEnabled: intervalEnabled ?? this.intervalEnabled,
      intervalHours: intervalHours ?? this.intervalHours,
      intervalStartHour: intervalStartHour ?? this.intervalStartHour,
      intervalEndHour: intervalEndHour ?? this.intervalEndHour,
    );
  }

  Map<String, dynamic> toMap() => {
        'morningEnabled': morningEnabled,
        'morningHour': morningHour,
        'morningMinute': morningMinute,
        'eveningEnabled': eveningEnabled,
        'eveningHour': eveningHour,
        'eveningMinute': eveningMinute,
        'sleepEnabled': sleepEnabled,
        'sleepHour': sleepHour,
        'sleepMinute': sleepMinute,
        'intervalEnabled': intervalEnabled,
        'intervalHours': intervalHours,
        'intervalStartHour': intervalStartHour,
        'intervalEndHour': intervalEndHour,
      };

  factory ReminderSettings.fromMap(Map<String, dynamic> map) {
    return ReminderSettings(
      morningEnabled: map['morningEnabled'] as bool? ?? true,
      morningHour: map['morningHour'] as int? ?? 7,
      morningMinute: map['morningMinute'] as int? ?? 30,
      eveningEnabled: map['eveningEnabled'] as bool? ?? true,
      eveningHour: map['eveningHour'] as int? ?? 18,
      eveningMinute: map['eveningMinute'] as int? ?? 30,
      sleepEnabled: map['sleepEnabled'] as bool? ?? true,
      sleepHour: map['sleepHour'] as int? ?? 22,
      sleepMinute: map['sleepMinute'] as int? ?? 30,
      intervalEnabled: map['intervalEnabled'] as bool? ?? true,
      intervalHours: map['intervalHours'] as int? ?? 3,
      intervalStartHour: map['intervalStartHour'] as int? ?? 9,
      intervalEndHour: map['intervalEndHour'] as int? ?? 21,
    );
  }

  String toJson() => jsonEncode(toMap());

  factory ReminderSettings.fromJson(String source) {
    try {
      return ReminderSettings.fromMap(
        jsonDecode(source) as Map<String, dynamic>,
      );
    } catch (_) {
      return const ReminderSettings();
    }
  }
}
