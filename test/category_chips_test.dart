import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mini_katalog/widgets/category_chips.dart';

void main() {
  testWidgets('kategori çipleri yatay kaydırılabilir', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: SizedBox(
              width: 220,
              child: CategoryChips(
                categories: const [
                  'All',
                  'iPhone',
                  'Mac',
                  'iPad',
                  'Watch',
                  'Audio',
                  'Other',
                ],
                selected: 'All',
                onSelected: (_) {},
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.drag(find.byType(ListView), const Offset(-500, 0));
    await tester.pumpAndSettle();

    expect(find.text('Diğer'), findsOneWidget);
  });
}
