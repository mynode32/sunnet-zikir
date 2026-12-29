import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sunnet_zikir/data/dhikr_catalog.dart';
import 'package:sunnet_zikir/main.dart';
import 'package:sunnet_zikir/services/update_service.dart';
import 'package:sunnet_zikir/state/app_state.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('UpdateService semantic version comparison works accurately', () {
    expect(UpdateService.isNewerVersion('1.0.1', '1.0.0'), isTrue);
    expect(UpdateService.isNewerVersion('1.1.0', '1.0.9'), isTrue);
    expect(UpdateService.isNewerVersion('2.0.0', '1.9.9'), isTrue);
    expect(UpdateService.isNewerVersion('1.0.0', '1.0.0'), isFalse);
    expect(UpdateService.isNewerVersion('0.9.9', '1.0.0'), isFalse);
  });

  test('AppState increments, completes, and resets dhikr counts', () async {
    final state = AppState();
    await state.init(scheduleNotifications: false);

    final waking = kDhikrCatalog.first;
    expect(state.countFor(waking.id), 0);
    expect(state.isCompleted(waking), isFalse);

    await state.increment(waking);
    expect(state.countFor(waking.id), 1);
    expect(state.isCompleted(waking), isTrue);

    await state.resetDhikr(waking.id);
    expect(state.countFor(waking.id), 0);
  });

  testWidgets('HomeScreen displays dhikrs and opens counter screen',
      (WidgetTester tester) async {
    final state = AppState();
    await state.init(scheduleNotifications: false);

    await tester.pumpWidget(SunnetZikirApp(appState: state));
    await tester.pump();

    expect(find.text('Sünnet Zikir'), findsOneWidget);
    expect(find.text('Uyanma Hamdi'), findsOneWidget);

    await tester.tap(find.text('Uyanma Hamdi'));
    await tester.pumpAndSettle();

    expect(find.text('Zikir Çek'), findsOneWidget);
    await tester.tap(find.text('Zikir Çek'));
    await tester.pump();

    expect(find.text('1 / 1'), findsOneWidget);
    expect(find.text('Tamamlandı'), findsOneWidget);
  });
}
