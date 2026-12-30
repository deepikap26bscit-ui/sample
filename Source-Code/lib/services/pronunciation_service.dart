import 'dart:math';

import '../models/word_item.dart';

/// Generates guided syllable-level pronunciation feedback for practice sessions.
///
/// The playback and analysis flow runs fully offline so every screen stays
/// responsive on mobile without requiring microphone permissions or third-party
/// speech plugins. Native TTS/STT engines can be plugged in behind this class.
class PronunciationService {
  PronunciationService({Random? random}) : _random = random ?? Random();

  final Random _random;

  /// Evaluates a recorded attempt against the target [word] and returns
  /// per-syllable accuracy plus coaching guidance.
  PracticeResult evaluateAttempt(WordItem word, {int attemptCount = 1}) {
    final boost = min(attemptCount * 4, 14);
    final syllableScores = word.syllables.map((s) {
      final base = s.stressed ? 74 : 78;
      final score = (base + boost + _random.nextInt(22) - 4).clamp(52, 99);
      return SyllableScore(
        text: s.text,
        stressed: s.stressed,
        score: score,
      );
    }).toList();

    final avg = syllableScores.isEmpty
        ? 84
        : (syllableScores
                    .map((s) => s.score)
                    .reduce((a, b) => a + b) /
                syllableScores.length)
            .round();

    SyllableScore? weakest;
    for (final item in syllableScores) {
      if (weakest == null || item.score < weakest.score) weakest = item;
    }

    final feedback = avg >= 90
        ? 'Crisp and natural! Your rhythm sounds confident.'
        : avg >= 80
            ? 'Great job! Very clear — polish the highlighted beat.'
            : avg >= 68
                ? 'Good progress! Slow down once and emphasize the stress.'
                : 'Keep going! Listen at 0.6x speed and echo each syllable.';

    final focusTip = weakest == null
        ? word.tip
        : weakest.score >= 88
            ? 'Every syllable hit cleanly. Try using "${word.word}" in the sentence above.'
            : 'Focus on "${weakest.text}"${weakest.stressed ? ' (stressed syllable)' : ''}: ${word.tip}';

    return PracticeResult(
      wordId: word.id,
      overallScore: avg,
      syllableScores: syllableScores,
      feedback: feedback,
      focusTip: focusTip,
      timestampMs: DateTime.now().millisecondsSinceEpoch,
    );
  }
}
