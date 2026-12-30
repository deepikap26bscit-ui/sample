import 'package:material_ui/material_ui.dart';

import '../data/speakora_catalog.dart';
import '../models/word_item.dart';
import '../state/speakora_state.dart';
import '../theme/speakora_theme.dart';

/// Home discovery screen: daily goal, Word of the Day, and categories.
class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.state,
    required this.onOpenStudio,
    required this.onOpenCategory,
    required this.onOpenDrills,
  });

  final SpeakoraState state;
  final VoidCallback onOpenStudio;
  final ValueChanged<String> onOpenCategory;
  final VoidCallback onOpenDrills;

  @override
  Widget build(BuildContext context) {
    final wordOfDay = state.wordOfTheDay;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [SpeakoraTheme.primary, Color(0xFF7C3AED)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: const Icon(
                  Icons.graphic_eq_rounded,
                  color: Colors.white,
                  size: 22,
                ),
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Speakora',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.5,
                        color: SpeakoraTheme.ink,
                      ),
                    ),
                    Text(
                      'Speak clearly, every day',
                      style: TextStyle(
                        fontSize: 12,
                        color: SpeakoraTheme.inkMuted,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 11,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF7ED),
                  borderRadius: BorderRadius.circular(99),
                  border: Border.all(
                    color: SpeakoraTheme.accentCoral.withValues(alpha: 0.25),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.local_fire_department_rounded,
                      size: 16,
                      color: SpeakoraTheme.accentCoral,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${state.streakDays}d',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        color: SpeakoraTheme.accentCoral,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          _DailyGoalCard(state: state, onContinue: onOpenStudio),
          const SizedBox(height: 18),
          _WordOfDayCard(
            word: wordOfDay,
            accent: state.accent,
            showIpa: state.showIpa,
            onPractice: () {
              state.selectWord(wordOfDay);
              onOpenStudio();
            },
          ),
          const SizedBox(height: 22),
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Practice categories',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: SpeakoraTheme.ink,
                  ),
                ),
              ),
              Text(
                '${state.masteredCount}/${state.allWords.length} mastered',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: SpeakoraTheme.inkMuted,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: kSpeakoraCategories.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.24,
            ),
            itemBuilder: (context, index) {
              final cat = kSpeakoraCategories[index];
              final total = state.totalCountInCategory(cat.id);
              final done = state.masteredCountInCategory(cat.id);
              final ratio = total == 0 ? 0.0 : done / total;
              return _CategoryTile(
                category: cat,
                done: done,
                total: total,
                progress: ratio,
                onTap: () => onOpenCategory(cat.id),
              );
            },
          ),
          const SizedBox(height: 20),
          _DrillBanner(onOpenDrills: onOpenDrills),
        ],
      ),
    );
  }
}

class _DailyGoalCard extends StatelessWidget {
  const _DailyGoalCard({
    required this.state,
    required this.onContinue,
  });

  final SpeakoraState state;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    final progress = state.dailyProgress;
    final remaining = (state.dailyGoal - state.todayPracticed).clamp(0, 99);

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: SpeakoraTheme.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: SpeakoraTheme.border),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 66,
            height: 66,
            child: Stack(
              fit: StackFit.expand,
              children: [
                CircularProgressIndicator(
                  value: progress,
                  strokeWidth: 7,
                  backgroundColor: SpeakoraTheme.primarySoft,
                  color: progress >= 1
                      ? SpeakoraTheme.success
                      : SpeakoraTheme.primary,
                  strokeCap: StrokeCap.round,
                ),
                Center(
                  child: Text(
                    '${state.todayPracticed}/${state.dailyGoal}',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: SpeakoraTheme.ink,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Daily Goal',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: SpeakoraTheme.ink,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  remaining == 0
                      ? 'Goal complete! Keep your streak alive.'
                      : '$remaining more word${remaining == 1 ? '' : 's'} to reach today\'s goal',
                  style: const TextStyle(
                    fontSize: 13,
                    color: SpeakoraTheme.inkMuted,
                  ),
                ),
                const SizedBox(height: 10),
                GestureDetector(
                  onTap: onContinue,
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Open Studio',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: SpeakoraTheme.primary,
                        ),
                      ),
                      SizedBox(width: 4),
                      Icon(
                        Icons.arrow_forward_rounded,
                        size: 16,
                        color: SpeakoraTheme.primary,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _WordOfDayCard extends StatelessWidget {
  const _WordOfDayCard({
    required this.word,
    required this.accent,
    required this.showIpa,
    required this.onPractice,
  });

  final WordItem word;
  final Accent accent;
  final bool showIpa;
  final VoidCallback onPractice;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF4F46E5), Color(0xFF6D28D9)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: SpeakoraTheme.primary.withValues(alpha: 0.24),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: double.infinity,
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8,
              runSpacing: 6,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(99),
                  ),
                  child: const Text(
                    'WORD OF THE DAY',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.8,
                      color: Colors.white,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(99),
                  ),
                  child: Text(
                    '${accent.code} · ${word.difficulty.label}',
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Text(
            word.word,
            style: const TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.6,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            showIpa ? word.ipaFor(accent) : word.respelling,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Colors.white.withValues(alpha: 0.9),
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: word.syllables.map((s) {
              return Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: s.stressed
                      ? Colors.white
                      : Colors.white.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  s.stressed ? s.text.toUpperCase() : s.text,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: s.stressed ? FontWeight.w800 : FontWeight.w600,
                    color: s.stressed ? SpeakoraTheme.primary : Colors.white,
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 14),
          Text(
            word.meaning,
            style: TextStyle(
              fontSize: 13,
              height: 1.4,
              color: Colors.white.withValues(alpha: 0.92),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              key: const Key('practice-word-of-day'),
              onPressed: onPractice,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: SpeakoraTheme.primaryDark,
              ),
              icon: const Icon(Icons.mic_rounded, size: 19),
              label: const Text('Practice now'),
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({
    required this.category,
    required this.done,
    required this.total,
    required this.progress,
    required this.onTap,
  });

  final PronunciationCategory category;
  final int done;
  final int total;
  final double progress;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: SpeakoraTheme.surface,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: SpeakoraTheme.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: category.softColor,
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: Icon(category.icon, color: category.color, size: 20),
                  ),
                  const Spacer(),
                  Text(
                    '$done/$total',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: SpeakoraTheme.inkMuted,
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    category.name,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: SpeakoraTheme.ink,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    category.subtitle,
                    style: const TextStyle(
                      fontSize: 11,
                      color: SpeakoraTheme.inkMuted,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(99),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 5,
                      backgroundColor: category.softColor,
                      color: category.color,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DrillBanner extends StatelessWidget {
  const _DrillBanner({required this.onOpenDrills});

  final VoidCallback onOpenDrills;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: SpeakoraTheme.surface,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onOpenDrills,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: SpeakoraTheme.border),
          ),
          child: Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: const Color(0xFFF0F9FF),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.hearing_rounded,
                  color: SpeakoraTheme.secondary,
                  size: 24,
                ),
              ),
              const SizedBox(width: 14),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Minimal Pairs & Twisters',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: SpeakoraTheme.ink,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Train tricky contrasts like ship vs. sheep',
                      style: TextStyle(
                        fontSize: 12,
                        color: SpeakoraTheme.inkMuted,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.chevron_right_rounded,
                color: SpeakoraTheme.inkMuted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
