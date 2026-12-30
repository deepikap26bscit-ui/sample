import 'package:material_ui/material_ui.dart';

enum Accent {
  us('US', 'American'),
  uk('UK', 'British');

  const Accent(this.code, this.label);
  final String code;
  final String label;
}

enum Difficulty {
  beginner('Beginner', Color(0xFF10B981), Color(0xFFECFDF5)),
  intermediate('Intermediate', Color(0xFFF59E0B), Color(0xFFFFFBEB)),
  advanced('Advanced', Color(0xFFEF4444), Color(0xFFFEF2F2));

  const Difficulty(this.label, this.color, this.softColor);
  final String label;
  final Color color;
  final Color softColor;
}

class PronunciationCategory {
  const PronunciationCategory({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.softColor,
  });

  final String id;
  final String name;
  final String subtitle;
  final IconData icon;
  final Color color;
  final Color softColor;
}

class SyllablePart {
  const SyllablePart({
    required this.text,
    this.stressed = false,
  });

  final String text;
  final bool stressed;

  Map<String, dynamic> toJson() => {
        'text': text,
        'stressed': stressed,
      };

  factory SyllablePart.fromJson(Map<String, dynamic> json) => SyllablePart(
        text: json['text'] as String? ?? '',
        stressed: json['stressed'] as bool? ?? false,
      );
}

class WordItem {
  const WordItem({
    required this.id,
    required this.word,
    required this.categoryId,
    required this.difficulty,
    required this.ipaUs,
    required this.ipaUk,
    required this.respelling,
    required this.syllables,
    required this.meaning,
    required this.example,
    required this.tip,
    this.isCustom = false,
  });

  final String id;
  final String word;
  final String categoryId;
  final Difficulty difficulty;
  final String ipaUs;
  final String ipaUk;
  final String respelling;
  final List<SyllablePart> syllables;
  final String meaning;
  final String example;
  final String tip;
  final bool isCustom;

  String ipaFor(Accent accent) => accent == Accent.us ? ipaUs : ipaUk;

  Map<String, dynamic> toJson() => {
        'id': id,
        'word': word,
        'categoryId': categoryId,
        'difficulty': difficulty.name,
        'ipaUs': ipaUs,
        'ipaUk': ipaUk,
        'respelling': respelling,
        'syllables': syllables.map((s) => s.toJson()).toList(),
        'meaning': meaning,
        'example': example,
        'tip': tip,
        'isCustom': isCustom,
      };

  factory WordItem.fromJson(Map<String, dynamic> json) {
    final diffName = json['difficulty'] as String? ?? 'beginner';
    final difficulty =
        Difficulty.values.asNameMap()[diffName] ?? Difficulty.beginner;
    final rawSyllables = json['syllables'] as List<dynamic>? ?? const [];
    return WordItem(
      id: json['id'] as String? ?? '',
      word: json['word'] as String? ?? '',
      categoryId: json['categoryId'] as String? ?? 'everyday',
      difficulty: difficulty,
      ipaUs: json['ipaUs'] as String? ?? '',
      ipaUk: json['ipaUk'] as String? ?? '',
      respelling: json['respelling'] as String? ?? '',
      syllables: rawSyllables
          .whereType<Map>()
          .map((e) => SyllablePart.fromJson(Map<String, dynamic>.from(e)))
          .toList(),
      meaning: json['meaning'] as String? ?? '',
      example: json['example'] as String? ?? '',
      tip: json['tip'] as String? ?? '',
      isCustom: json['isCustom'] as bool? ?? false,
    );
  }
}

class SyllableScore {
  const SyllableScore({
    required this.text,
    required this.stressed,
    required this.score,
  });

  final String text;
  final bool stressed;
  final int score;
}

class PracticeResult {
  const PracticeResult({
    required this.wordId,
    required this.overallScore,
    required this.syllableScores,
    required this.feedback,
    required this.focusTip,
    required this.timestampMs,
  });

  final String wordId;
  final int overallScore;
  final List<SyllableScore> syllableScores;
  final String feedback;
  final String focusTip;
  final int timestampMs;
}

class MinimalPair {
  const MinimalPair({
    required this.id,
    required this.first,
    required this.firstIpa,
    required this.second,
    required this.secondIpa,
    required this.contrast,
    required this.tip,
  });

  final String id;
  final String first;
  final String firstIpa;
  final String second;
  final String secondIpa;
  final String contrast;
  final String tip;
}

class TongueTwister {
  const TongueTwister({
    required this.id,
    required this.text,
    required this.targetSound,
    required this.difficulty,
    required this.tip,
  });

  final String id;
  final String text;
  final String targetSound;
  final Difficulty difficulty;
  final String tip;
}

class PhonemeInfo {
  const PhonemeInfo({
    required this.symbol,
    required this.name,
    required this.group,
    required this.examples,
    required this.placement,
  });

  final String symbol;
  final String name;
  final String group;
  final List<String> examples;
  final String placement;
}
