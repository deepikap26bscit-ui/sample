# Speakora (Flutter source)

Speakora is a modern, mobile-first pronunciation coach built with Flutter and Material 3.

## Features

- **Home**: Speakora header with streak badge, daily word goal progress ring, **Word of the Day** spotlight card with US/UK IPA and syllable stress pills, and 6 pronunciation categories.
- **Library**: 30 curated commonly mispronounced words across Everyday, Tricky Sounds, Business, Travel, Food & Dining, and Technology. Search by word/phonetic hint/meaning, filter by category/saved/mastered/difficulty, bookmark words, and add custom hyphenated words.
- **Studio**: Interactive pronunciation stage featuring accent switcher (`US` / `UK`), playback speed (`0.6x` / `0.85x` / `1.0x`), tappable syllable stress tiles, IPA toggle, animated waveform bars, coaching tips, and a guided record-and-score flow with per-syllable feedback.
- **Drills**: Minimal pairs IPA quiz (`ship` vs. `sheep`, `light` vs. `right`, etc.), difficulty-tiered tongue twisters, and a 12-sound IPA phoneme placement guide.
- **Progress**: Streak, XP, mastered count, average accuracy, weekly practice bar chart, achievements grid, saved words shortcuts, daily goal & accent preferences, and local persistence via `shared_preferences`.

> **Note:** Playback and scoring currently run through the offline `PronunciationService` abstraction so every screen works immediately without microphone permissions or native speech plugins. You can plug in `flutter_tts` or `speech_to_text` behind `lib/services/pronunciation_service.dart` when ready.

## Project Structure

- `lib/main.dart` — App shell & 5-tab bottom navigation bar
- `lib/theme/speakora_theme.dart` — Material 3 theme and design tokens
- `lib/models/word_item.dart` — Word, syllable, result, drill, and phoneme models
- `lib/data/speakora_catalog.dart` — Curated word catalog, minimal pairs, twisters, and IPA guide
- `lib/services/pronunciation_service.dart` — Syllable-level evaluation service
- `lib/state/speakora_state.dart` — `ChangeNotifier` state with `shared_preferences` persistence
- `lib/screens/` — `home_screen.dart`, `practice_screen.dart`, `studio_screen.dart`, `drills_screen.dart`, `progress_screen.dart`
- `lib/widgets/` — `waveform_bars.dart`, `word_card.dart`, `score_card.dart`, `add_word_dialog.dart`
- `test/widget_test.dart` — Mobile viewport widget tests

## Run

```powershell
flutter pub get
flutter run
```

## Analyze & Test

```powershell
flutter analyze
flutter test
```

## Build an Android APK

```powershell
flutter build apk --release
```
