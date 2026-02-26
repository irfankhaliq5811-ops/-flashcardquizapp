import 'package:flutter_test/flutter_test.dart';

import 'package:flashcardquizapp/main.dart';

void main() {
  testWidgets('App start and UI loads', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const FlashcardApp());

    // Verify that the title is present
    expect(find.text('Flashcard Quiz App'), findsOneWidget);

    // Verify that the empty state text is shown initially
    expect(find.text('No flashcards yet. Add some!'), findsOneWidget);
  });
}
