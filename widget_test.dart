import 'package:flutter_test/flutter_test.dart';
import 'package:orders_app/main.dart';

void main() {
  testWidgets('открывается список заказов', (tester) async {
    await tester.pumpWidget(const OrdersApp());
    expect(find.text('Текущие заказы 16'), findsOneWidget);
    expect(find.text('Плановые 10'), findsOneWidget);
  });
}
