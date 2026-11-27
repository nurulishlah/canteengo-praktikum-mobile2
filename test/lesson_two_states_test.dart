import 'package:canteengo/src/common/widgets/empty_state.dart';
import 'package:canteengo/src/common/widgets/error_state.dart';
import 'package:canteengo/src/common/widgets/skeleton.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('states display accessible information and retry', (
    tester,
  ) async {
    var retried = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Column(
            children: [
              const Skeleton(),
              const EmptyState(title: 'Kosong'),
              ErrorState(onRetry: () => retried = true),
            ],
          ),
        ),
      ),
    );
    expect(find.text('Kosong'), findsOneWidget);
    expect(find.bySemanticsLabel('Memuat'), findsOneWidget);
    await tester.tap(find.text('Coba lagi'));
    expect(retried, isTrue);
  });
}
