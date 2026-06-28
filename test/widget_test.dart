import 'package:flutter_test/flutter_test.dart';
import 'package:quiz_app/quiz.dart';

void main() {
  testWidgets('shows the welcome screen and starts the quiz', (tester) async {
    await tester.pumpWidget(const Quiz());

    expect(find.text('Flutter Quiz'), findsOneWidget);
    expect(find.text('Start Quiz'), findsOneWidget);

    await tester.tap(find.text('Start Quiz'));
    await tester.pumpAndSettle();

    expect(
      find.textContaining('What are the main building blocks'),
      findsOneWidget,
    );
  });
}
