import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:crgs_planner/main.dart';
import 'package:crgs_planner/models.dart';
import 'package:crgs_planner/store.dart';
import 'package:crgs_planner/radio/radio_controller.dart';
import 'fakes.dart';

void main() {
  testWidgets('App loads successfully', (WidgetTester tester) async {
    final fakeRepo = FakeRepo([]);
    final fakeSpeaker = FakeSpeaker();
    final appStore = AppStore(AppData());

    final radioInstance = RadioController(
      repo: fakeRepo,
      speaker: fakeSpeaker,
      store: appStore,
    );

    await tester.pumpWidget(CrgsPlannerApp(
      store: appStore,
      radio: radioInstance,
    ));

    expect(find.byType(CrgsPlannerApp), findsOneWidget);
  });
}
