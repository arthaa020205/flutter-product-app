import 'package:flutter_test/flutter_test.dart';
import 'package:tugas5mobile/main.dart';

void main() {
  testWidgets('App launches correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Kategori Produk'), findsOneWidget);
  });
}
