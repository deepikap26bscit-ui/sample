import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:speakora/main.dart';
import 'package:speakora/services/pronunciation_service.dart';
import 'package:speakora/state/speakora_state.dart';

void configurePhoneViewport(WidgetTester tester) {
  tester.view.physicalSize = const Size(400, 844);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(() => tester.view.resetPhysicalSize());
}

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('Home loads Speakora and opens Studio with scoring feedback',
      (tester) async {
    configurePhoneViewport(tester);
    final state = SpeakoraState(service: PronunciationService(random: Random(7)));
    await state.load();
    await tester.pumpWidget(SpeakoraApp(state: state));

    expect(find.text('Speakora'), findsOneWidget);
    expect(find.text('WORD OF THE DAY'), findsOneWidget);

    await tester.tap(find.byKey(const Key('practice-word-of-day')));
    await tester.pumpAndSettle();

    expect(find.text('Studio'), findsWidgets);

    // Start and stop recording to trigger guided scoring feedback.
    await tester.tap(find.byKey(const Key('studio-mic-btn')));
    await tester.pump(const Duration(milliseconds: 200));
    await tester.tap(find.byKey(const Key('studio-mic-btn')));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('score-card')), findsOneWidget);
    expect(find.text('Syllable breakdown'), findsOneWidget);
    expect(state.bestScores, isNotEmpty);
  });

  testWidgets('User can search and add a custom word in Library',
      (tester) async {
    configurePhoneViewport(tester);
    final state = SpeakoraState();
    await state.load();
    await tester.pumpWidget(SpeakoraApp(state: state));

    await tester.tap(find.text('Library'));
    await tester.pumpAndSettle();

    expect(find.text('Word Library'), findsOneWidget);

    await tester.tap(find.byKey(const Key('fab-add-word')));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const Key('custom-word-input')),
      'Ser-en-dip-i-ty',
    );
    await tester.enterText(
      find.byKey(const Key('custom-respelling-input')),
      'sair-en-DIP-ih-tee',
    );
    await tester.tap(find.byKey(const Key('save-custom-word')));
    await tester.pumpAndSettle();

    expect(state.customWords, hasLength(1));
    expect(state.selectedWord.word, 'Serendipity');
    expect(find.text('Serendipity'), findsOneWidget);
  });

  testWidgets('Drills minimal pair quiz updates score and Progress renders',
      (tester) async {
    configurePhoneViewport(tester);
    final state = SpeakoraState();
    await state.load();
    await tester.pumpWidget(SpeakoraApp(state: state));

    await tester.tap(find.text('Drills'));
    await tester.pumpAndSettle();

    expect(find.text('Sound Drills'), findsOneWidget);
    await tester.tap(find.byKey(const Key('pair-option-0')));
    await tester.pumpAndSettle();

    expect(state.quizTotal, 1);
    expect(find.text('Next pair'), findsOneWidget);

    await tester.tap(find.text('Progress'));
    await tester.pumpAndSettle();

    expect(find.text('Your Progress'), findsOneWidget);
    expect(find.text('Weekly practice'), findsOneWidget);
    expect(find.text('Achievements'), findsOneWidget);
  });
}
