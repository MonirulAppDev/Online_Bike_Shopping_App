import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:online_bike_shopping_app/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const OnlineBikeShoppingApp());
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
