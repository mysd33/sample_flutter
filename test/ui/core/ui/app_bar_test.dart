import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sample_flutter/ui/core/ui/app_bar.dart';

void main() {
  testWidgets('shows the icon and title using the themed toolbar height', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(appBarTheme: const AppBarTheme(toolbarHeight: 72)),
        home: const Scaffold(appBar: CustomAppBar(title: 'Todo')),
      ),
    );

    expect(find.byIcon(Icons.check_circle), findsOneWidget);
    expect(find.text('Todo'), findsOneWidget);
    expect(tester.getSize(find.byType(AppBar)).height, 72);
  });
}
