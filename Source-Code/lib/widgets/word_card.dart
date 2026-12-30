import 'package:material_ui/material_ui.dart';

import '../data/speakora_catalog.dart';
import '../models/word_item.dart';
import '../theme/speakora_theme.dart';

/// Compact mobile card representing a word in the Practice library.
class WordCard extends StatelessWidget {
  const WordCard({
    super.key,
    required this.word,
    required this.accent,
    required this.showIpa,
    required this.isSaved,
    required this.onTap,
    required this.onToggleSave,
    this.bestScore,
    this.onDeleteCustom,
  });

  final WordItem word;
  final Accent accent;
  final bool showIpa;
  final bool isSaved;
  final int? bestScore;
  final VoidCallback onTap;
  final VoidCallback onToggleSave;
  final VoidCallback? onDeleteCustom;

  @override
  Widget build(BuildContext context) {
    final category = categoryById(word.categoryId);

    return Material(
      color: SpeakoraTheme.surface,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: SpeakoraTheme.border),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: category.softColor,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(category.icon, color: category.color, size: 22),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            word.word,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                              color: SpeakoraTheme.ink,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (word.isCustom) ...[
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 7,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: SpeakoraTheme.primarySoft,
                              borderRadius: BorderRadius.circular(99),
                            ),
                            child: const Text(
                              'Custom',
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                color: SpeakoraTheme.primary,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(
                      showIpa ? word.ipaFor(accent) : word.respelling,
                      style: const TextStyle(
                        fontSize: 13,
                        color: SpeakoraTheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: [
                        _MiniBadge(
                          label: word.difficulty.label,
                          color: word.difficulty.color,
                          background: word.difficulty.softColor,
                        ),
                        if (bestScore != null)
                          _MiniBadge(
                            label: '$bestScore% best',
                            color: SpeakoraTheme.scoreColor(bestScore!),
                            background:
                                SpeakoraTheme.scoreSoftColor(bestScore!),
                            icon: bestScore! >= 85
                                ? Icons.verified_rounded
                                : Icons.trending_up_rounded,
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              Column(
                children: [
                  IconButton(
                    onPressed: onToggleSave,
                    visualDensity: VisualDensity.compact,
                    tooltip: isSaved ? 'Remove bookmark' : 'Save word',
                    icon: Icon(
                      isSaved
                          ? Icons.bookmark_rounded
                          : Icons.bookmark_outline_rounded,
                      color: isSaved
                          ? SpeakoraTheme.primary
                          : SpeakoraTheme.inkMuted,
                    ),
                  ),
                  if (onDeleteCustom != null)
                    IconButton(
                      onPressed: onDeleteCustom,
                      visualDensity: VisualDensity.compact,
                      tooltip: 'Delete custom word',
                      icon: const Icon(
                        Icons.delete_outline_rounded,
                        color: SpeakoraTheme.danger,
                        size: 20,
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

class _MiniBadge extends StatelessWidget {
  const _MiniBadge({
    required this.label,
    required this.color,
    required this.background,
    this.icon,
  });

  final String label;
  final Color color;
  final Color background;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(99),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 12, color: color),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
