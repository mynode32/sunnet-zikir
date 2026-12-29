import 'package:material_ui/material_ui.dart';
import '../services/notification_service.dart';
import '../services/update_service.dart';
import '../state/app_state.dart';
import '../widgets/update_dialog.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key, required this.appState});

  final AppState appState;

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String _version = '...';
  bool _checkingUpdate = false;

  @override
  void initState() {
    super.initState();
    _loadVersion();
  }

  Future<void> _loadVersion() async {
    final v = await UpdateService.instance.getCurrentVersion();
    if (mounted) setState(() => _version = v);
  }

  String _formatTime(int hour, int minute) {
    final h = hour.toString().padLeft(2, '0');
    final m = minute.toString().padLeft(2, '0');
    return '$h:$m';
  }

  Future<void> _pickTime({
    required int initialHour,
    required int initialMinute,
    required Future<void> Function(int hour, int minute) onPicked,
  }) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: initialHour, minute: initialMinute),
    );
    if (picked != null) {
      await onPicked(picked.hour, picked.minute);
    }
  }

  Future<void> _checkUpdates() async {
    setState(() => _checkingUpdate = true);
    final info = await UpdateService.instance.checkForUpdate();
    if (!mounted) return;
    setState(() => _checkingUpdate = false);

    if (info != null) {
      await showDialog<void>(
        context: context,
        builder: (_) => UpdateDialog(info: info),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Uygulama güncel (v$_version).'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.appState,
      builder: (context, _) {
        final r = widget.appState.reminders;
        return Scaffold(
          appBar: AppBar(title: const Text('Hatırlatmalar & Ayarlar')),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _SectionTitle(title: 'Vakit Bazlı Hatırlatmalar'),
              Card(
                child: Column(
                  children: [
                    SwitchListTile(
                      title: const Text('☀️ Sabah Zikirleri'),
                      subtitle: Text('Saat: ${_formatTime(r.morningHour, r.morningMinute)}'),
                      value: r.morningEnabled,
                      onChanged: (v) => widget.appState
                          .updateReminders(r.copyWith(morningEnabled: v)),
                      secondary: IconButton(
                        tooltip: 'Saati değiştir',
                        icon: const Icon(Icons.access_time_rounded),
                        onPressed: () => _pickTime(
                          initialHour: r.morningHour,
                          initialMinute: r.morningMinute,
                          onPicked: (h, m) => widget.appState.updateReminders(
                            r.copyWith(morningHour: h, morningMinute: m),
                          ),
                        ),
                      ),
                    ),
                    const Divider(height: 1),
                    SwitchListTile(
                      title: const Text('🌇 Akşam Zikirleri'),
                      subtitle: Text('Saat: ${_formatTime(r.eveningHour, r.eveningMinute)}'),
                      value: r.eveningEnabled,
                      onChanged: (v) => widget.appState
                          .updateReminders(r.copyWith(eveningEnabled: v)),
                      secondary: IconButton(
                        tooltip: 'Saati değiştir',
                        icon: const Icon(Icons.access_time_rounded),
                        onPressed: () => _pickTime(
                          initialHour: r.eveningHour,
                          initialMinute: r.eveningMinute,
                          onPicked: (h, m) => widget.appState.updateReminders(
                            r.copyWith(eveningHour: h, eveningMinute: m),
                          ),
                        ),
                      ),
                    ),
                    const Divider(height: 1),
                    SwitchListTile(
                      title: const Text('🌙 Uyku Öncesi Zikirler'),
                      subtitle: Text('Saat: ${_formatTime(r.sleepHour, r.sleepMinute)}'),
                      value: r.sleepEnabled,
                      onChanged: (v) => widget.appState
                          .updateReminders(r.copyWith(sleepEnabled: v)),
                      secondary: IconButton(
                        tooltip: 'Saati değiştir',
                        icon: const Icon(Icons.access_time_rounded),
                        onPressed: () => _pickTime(
                          initialHour: r.sleepHour,
                          initialMinute: r.sleepMinute,
                          onPicked: (h, m) => widget.appState.updateReminders(
                            r.copyWith(sleepHour: h, sleepMinute: m),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              _SectionTitle(title: 'Gün İçi Aralıklı Zikir Hatırlatması'),
              Card(
                child: Column(
                  children: [
                    SwitchListTile(
                      title: const Text('🌿 Ara Ara Sünnet Zikri Hatırlat'),
                      subtitle: Text(
                        '${_formatTime(r.intervalStartHour, 0)} – ${_formatTime(r.intervalEndHour, 0)} arası her ${r.intervalHours} saatte bir',
                      ),
                      value: r.intervalEnabled,
                      onChanged: (v) => widget.appState
                          .updateReminders(r.copyWith(intervalEnabled: v)),
                    ),
                    if (r.intervalEnabled) ...[
                      const Divider(height: 1),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        child: Row(
                          children: [
                            const Text('Hatırlatma Aralığı:'),
                            const Spacer(),
                            SegmentedButton<int>(
                              segments: const [
                                ButtonSegment(value: 2, label: Text('2 sa')),
                                ButtonSegment(value: 3, label: Text('3 sa')),
                                ButtonSegment(value: 4, label: Text('4 sa')),
                              ],
                              selected: {r.intervalHours},
                              onSelectionChanged: (s) => widget.appState
                                  .updateReminders(
                                      r.copyWith(intervalHours: s.first)),
                            ),
                          ],
                        ),
                      ),
                    ],
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.notifications_active_outlined),
                      title: const Text('Test Bildirimi Gönder'),
                      subtitle: const Text('Bildirim izinlerini ve görünümünü dene'),
                      onTap: () async {
                        await NotificationService.instance.requestPermissions();
                        await NotificationService.instance
                            .showTestNotification();
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Test bildirimi gönderildi.'),
                            ),
                          );
                        }
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              _SectionTitle(title: 'Görünüm & Uygulama'),
              Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.brightness_6_outlined),
                      title: const Text('Tema'),
                      trailing: DropdownButton<ThemeMode>(
                        value: widget.appState.themeMode,
                        underline: const SizedBox.shrink(),
                        items: const [
                          DropdownMenuItem(
                            value: ThemeMode.system,
                            child: Text('Sistem'),
                          ),
                          DropdownMenuItem(
                            value: ThemeMode.light,
                            child: Text('Açık'),
                          ),
                          DropdownMenuItem(
                            value: ThemeMode.dark,
                            child: Text('Koyu'),
                          ),
                        ],
                        onChanged: (mode) {
                          if (mode != null) {
                            widget.appState.setThemeMode(mode);
                          }
                        },
                      ),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.system_update_rounded),
                      title: const Text('Güncelleme Kontrol Et'),
                      subtitle: Text('Mevcut sürüm: v$_version (GitHub Releases)'),
                      trailing: _checkingUpdate
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.chevron_right_rounded),
                      onTap: _checkingUpdate ? null : _checkUpdates,
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.restart_alt_rounded),
                      title: const Text('Bugünkü Sayaçları Sıfırla'),
                      onTap: () async {
                        await widget.appState.resetAllToday();
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Bugünkü tüm zikir sayaçları sıfırlandı.'),
                            ),
                          );
                        }
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
              color: Theme.of(context).colorScheme.primary,
            ),
      ),
    );
  }
}
