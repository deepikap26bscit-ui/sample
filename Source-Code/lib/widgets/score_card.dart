import 'package:material_ui/material_ui.dart';

import '../models/word_item.dart';
import '../theme/speakora_theme.dart';

/// Inline feedback card displayed after scoring a pronunciation attempt.
class ScoreCard extends StatelessWidget {
  const ScoreCard({
    super.key,
    required this.result,
    required this.onRetry,
    required this.onNext,
  });

  final PracticeResult result;
  final VoidCallback onRetry;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final scoreColor = SpeakoraTheme.scoreColor(result.overallScore);
    final softColor = SpeakoraTheme.scoreSoftColor(result.overallScore);
    final badgeText = result.overallScore >= 90
        ? 'Mastered'
        : result.overallScore >= 80
            ? 'Great'
            : result.overallScore >= 68
                ? 'Good Try'
                : 'Keep Practicing';

    return Container(
      key: const Key('score-card'),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: SpeakoraTheme.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: scoreColor.withValues(alpha: 0.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              SizedBox(
                width: 64,
                height: 64,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    CircularProgressIndicator(
                      value: result.overallScore / 100,
                      strokeWidth: 7,
                      backgroundColor: softColor,
                      color: scoreColor,
                      strokeCap: StrokeCap.round,
                    ),
                    Center(
                      child: Text(
                        '${result.overallScore}%',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: scoreColor,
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
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: softColor,
                        borderRadius: BorderRadius.circular(99),
                      ),
                      child: Text(
                        badgeText,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: scoreColor,
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      result.feedback,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: SpeakoraTheme.ink,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            'Syllable breakdown',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: SpeakoraTheme.inkMuted,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: result.syllableScores.map((s) {
              final c = SpeakoraTheme.scoreColor(s.score);
              final bg = SpeakoraTheme.scoreSoftColor(s.score);
              return Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: bg,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: c.withValues(alpha: 0.3)),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      s.stressed ? s.text.toUpperCase() : s.text,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight:
                            s.stressed ? FontWeight.w800 : FontWeight.w600,
                        color: SpeakoraTheme.ink,
                      ),
                    ),
                    Text(
                      '${s.score}%',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: c,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: SpeakoraTheme.background,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.tips_and_updates_outlined,
                  size: 18,
                  color: SpeakoraTheme.primary,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    result.focusTip,
                    style: const TextStyle(
                      fontSize: 13,
                      height: 1.35,
                      color: SpeakoraTheme.ink,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: onRetry,
                  icon: const Icon(Icons.replay_rounded, size: 18),
                  label: const Text('Try again'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: onNext,
                  icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                  label: const Text('Next word'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
