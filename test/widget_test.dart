
import 'package:flutter_test/flutter_test.dart';
import 'package:sujan_kitchen/main.dart';

void main() {
  testWidgets(
    'Sujan Kitchen app starts successfully',
    (WidgetTester tester) async {
      await tester.pumpWidget(const RecipeExplorerApp());

      expect(find.byType(RecipeExplorerApp), findsOneWidget);
      expect(find.byType(MainNavigationScreen), findsOneWidget);
    },
  );
}
