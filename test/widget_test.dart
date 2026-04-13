import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:mindfire/main.dart';

void main() {
  testWidgets('MindfireApp builds', (WidgetTester tester) async {
    await tester.pumpWidget(const MindfireApp());
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
