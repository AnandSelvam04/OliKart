import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:olikart/app.dart';

void main() {
  testWidgets('App renders home screen with welcome text',
      (WidgetTester tester) async {
    await tester.pumpWidget(const OliKartApp());

    expect(find.text('Welcome to OliKart'), findsOneWidget);
    expect(find.byIcon(Icons.shopping_cart_outlined), findsOneWidget);
  });
}
