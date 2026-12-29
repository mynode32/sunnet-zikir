import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import '../models/dhikr.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';

class DhikrDetailScreen extends StatefulWidget {
  const DhikrDetailScreen({
    super.key,
    required this.dhikr,
    required this.appState,
  });

  final Dhikr dhikr;
  final AppState appState;

  @override
  State<DhikrDetailScreen> createState() => _DhikrDetailScreenState();
}

class _DhikrDetailScreenState extends State<DhikrDetailScreen> {
  bool _showTransliteration = true;
  bool _showMeaning = true;

  Future<void> _onTapCounter() async {
    final before = widget.appState.countFor(widget.dhikr.id);
    await widget.appState.increment(widget.dhikr);
    final after = before + 1;

    if (after == widget.dhikr.targetCount) {
      await HapticFeedback.heavyImpact();
    } else {
      await HapticFeedback.lightImpact();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListenableBuilder(
      listenable: widget.appState,
      builder: (context, _) {
        final count = widget.appState.countFor(widget.dhikr.id);
        final target = widget.dhikr.targetCount;
        final done = count >= target;
        final progress = (count / target).clamp(0.0, 1.0);

        return Scaffold(
          appBar: AppBar(
            title: Text(widget.dhikr.title),
            actions: [
              IconButton(
                tooltip: 'Sayacı sıfırla',
                onPressed: count == 0
                    ? null
                    : () => widget.appState.resetDhikr(widget.dhikr.id),
                icon: const Icon(Icons.refresh_rounded),
              ),
            ],
          ),
          body: SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(18, 8, 18, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Arabic card
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      '${widget.dhikr.slot.emoji} ${widget.dhikr.slot.title}',
                                      style:
                                          theme.textTheme.labelMedium?.copyWith(
                                        color: theme.colorScheme.primary,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    const Spacer(),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: AppTheme.gold
                                            .withValues(alpha: 0.14),
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Text(
                                        'Hedef: $target',
                                        style: theme.textTheme.labelMedium
                                            ?.copyWith(
                                          color: AppTheme.gold,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 18),
                                Directionality(
                                  textDirection: TextDirection.rtl,
                                  child: Text(
                                    widget.dhikr.arabic,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontSize: 27,
                                      height: 1.9,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        // Visibility chips
                        Wrap(
                          spacing: 8,
                          children: [
                            FilterChip(
                              label: const Text('Türkçe Okunuş'),
                              selected: _showTransliteration,
                              onSelected: (v) =>
                                  setState(() => _showTransliteration = v),
                            ),
                            FilterChip(
                              label: const Text('Türkçe Mana'),
                              selected: _showMeaning,
                              onSelected: (v) =>
                                  setState(() => _showMeaning = v),
                            ),
                          ],
                        ),
                        if (_showTransliteration) ...[
                          const SizedBox(height: 10),
                          Card(
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Türkçe Okunuşu',
                                    style: theme.textTheme.labelLarge?.copyWith(
                                      color: theme.colorScheme.primary,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    widget.dhikr.transliteration,
                                    style: theme.textTheme.bodyLarge?.copyWith(
                                      height: 1.5,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                        if (_showMeaning) ...[
                          const SizedBox(height: 10),
                          Card(
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Manası',
                                    style: theme.textTheme.labelLarge?.copyWith(
                                      color: theme.colorScheme.primary,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    widget.dhikr.meaning,
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      height: 1.55,
                                    ),
                                  ),
                                  const Divider(height: 22),
                                  Text(
                                    'Fazileti',
                                    style: theme.textTheme.labelLarge?.copyWith(
                                      color: AppTheme.gold,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    widget.dhikr.virtue,
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      height: 1.5,
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.menu_book_rounded,
                                        size: 16,
                                        color: theme.colorScheme.outline,
                                      ),
                                      const SizedBox(width: 6),
                                      Expanded(
                                        child: Text(
                                          'Kaynak: ${widget.dhikr.source}',
                                          style: theme.textTheme.bodySmall
                                              ?.copyWith(
                                            color: theme.colorScheme.outline,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                // Tactile Counter Dock
                Container(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surface,
                    border: Border(
                      top: BorderSide(
                        color: theme.colorScheme.outlineVariant
                            .withValues(alpha: 0.4),
                      ),
                    ),
                  ),
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: LinearProgressIndicator(
                          value: progress,
                          minHeight: 6,
                        ),
                      ),
                      const SizedBox(height: 14),
                      SizedBox(
                        width: double.infinity,
                        height: 76,
                        child: FilledButton(
                          onPressed: _onTapCounter,
                          style: FilledButton.styleFrom(
                            backgroundColor: done
                                ? AppTheme.emeraldLight
                                : theme.colorScheme.primary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              if (done) ...[
                                const Icon(Icons.check_circle_rounded, size: 28),
                                const SizedBox(width: 10),
                              ],
                              Text(
                                '$count / $target',
                                style: const TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 0.5,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Text(
                                done ? 'Tamamlandı' : 'Zikir Çek',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
