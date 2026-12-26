import 'package:flutter/material.dart';

import 'screens/orders_screen.dart';
import 'utils/colors.dart';

void main() => runApp(const OrdersApp());

class OrdersApp extends StatelessWidget {
  const OrdersApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Заказы спецтехники',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: red),
        scaffoldBackgroundColor: background,
      ),
      // на широком экране приложение выглядит как телефон
      builder: (context, child) => ColoredBox(
        color: const Color(0xFFE9E9EE),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: child,
          ),
        ),
      ),
      home: const OrdersScreen(),
    );
  }
}
