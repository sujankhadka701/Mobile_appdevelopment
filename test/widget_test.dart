import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('Recipe Explorer app starts', (WidgetTester tester) async {
    await tester.pumpWidget(const RecipeExplorerApp());

    expect(find.byType(RecipeExplorerApp), findsOneWidget);
    expect(find.byType(MainNavigationScreen), findsOneWidget);
  });
}
