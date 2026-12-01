import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hotel_booking/main.dart';
import 'package:hotel_booking/stay.dart';

void main() {
  testWidgets('Validates signup and lets a guest select both stay dates',
      (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(430, 900);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const RimbaHouse());
    await tester.tap(find.widgetWithText(FilledButton, 'Sign up'));
    await tester.pumpAndSettle();
    expect(find.text('Enter your email address.'), findsOneWidget);

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'Jordan Lee');
    await tester.enterText(fields.at(1), 'guest@example.com');
    await tester.enterText(fields.at(2), 'Demo1234');
    await tester.enterText(fields.at(3), 'Demo1234');
    await tester.ensureVisible(find.widgetWithText(FilledButton, 'Sign up'));
    await tester.tap(find.widgetWithText(FilledButton, 'Sign up'));
    await tester.pumpAndSettle();
    expect(find.text('Hello, Jordan Lee'), findsOneWidget);

    final arrival = find.widgetWithText(OutlinedButton, 'Check-in');
    await tester.ensureVisible(arrival);
    await tester.tap(arrival);
    await tester.pumpAndSettle();
    expect(find.byType(DatePickerDialog), findsOneWidget);
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();

    final departure = find.widgetWithText(OutlinedButton, 'Check-out');
    await tester.tap(departure);
    await tester.pumpAndSettle();
    final picker =
        tester.widget<DatePickerDialog>(find.byType(DatePickerDialog));
    expect(
        picker.firstDate.isAfter(DateUtils.dateOnly(DateTime.now())), isTrue);
  });

  testWidgets(
      'Filters rooms by price, facilities and type, and opens room details',
      (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(430, 900);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const RimbaHouse());
    await tester.tap(find.text('Already have an account? Log in'));
    await tester.pumpAndSettle();
    expect(find.text('Welcome back'), findsOneWidget);
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'Jordan');
    await tester.enterText(fields.at(1), 'Preview1234');
    await tester.tap(find.widgetWithText(FilledButton, 'Log in'));
    await tester.pumpAndSettle();
    final explore = find.text('Explore rooms');
    await tester.ensureVisible(explore);
    await tester.tap(explore);
    await tester.pumpAndSettle();
    expect(find.text('3 rooms'), findsOneWidget);

    final slider = tester.widget<Slider>(find.byType(Slider));
    slider.onChanged!(450);
    await tester.pumpAndSettle();
    expect(find.text('2 rooms'), findsOneWidget);
    await tester.tap(find.byType(Checkbox).at(1));
    await tester.pumpAndSettle();
    expect(find.text('1 room'), findsOneWidget);
    final suite = find.byWidgetPredicate((widget) =>
        widget is Radio<RoomType> && widget.value == RoomType.suite);
    await tester.tap(suite);
    await tester.pumpAndSettle();
    expect(tester.widget<Radio<RoomType>>(suite).groupValue, RoomType.suite);

    final room = find.text('Riverstone Suite');
    await tester.ensureVisible(room);
    await tester.tap(room);
    await tester.pumpAndSettle();
    expect(find.textContaining('A roomy suite with'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
