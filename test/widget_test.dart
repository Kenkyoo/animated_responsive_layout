import 'package:animated_responsive_layout/destinations.dart';
import 'package:animated_responsive_layout/main.dart';
import 'package:animated_responsive_layout/models/data.dart' as data;
import 'package:animated_responsive_layout/widgets/disappearing_bottom_navigation_bar.dart';
import 'package:animated_responsive_layout/widgets/disappearing_navigation_rail.dart';
import 'package:animated_responsive_layout/widgets/email_list_view.dart';
import 'package:animated_responsive_layout/widgets/email_widget.dart';
import 'package:animated_responsive_layout/widgets/star_button.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets(
    'Narrow screen shows DisappearingBottomNavigationBar and Scaffold FAB',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(500, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(const MainApp());

      expect(find.text('Search replies'), findsOneWidget);
      expect(find.text('Dinner Club'), findsOneWidget);
      expect(find.text('This food show is made for you'), findsOneWidget);

      expect(find.byType(DisappearingBottomNavigationBar), findsOneWidget);
      expect(find.byType(DisappearingNavigationRail), findsNothing);
      final Scaffold scaffold = tester.widget(find.byType(Scaffold));
      expect(scaffold.floatingActionButton, isNotNull);
      expect(scaffold.bottomNavigationBar, isNotNull);

      for (final destination in destinations) {
        expect(find.text(destination.label), findsOneWidget);
        expect(find.byIcon(destination.icon), findsOneWidget);
      }

      NavigationBar navBar = tester.widget(find.byType(NavigationBar));
      EmailListView listView = tester.widget(find.byType(EmailListView));
      expect(navBar.selectedIndex, 0);
      expect(listView.selectedIndex, 0);

      await tester.tap(find.text('Messages'));
      await tester.pumpAndSettle();

      navBar = tester.widget(find.byType(NavigationBar));
      listView = tester.widget(find.byType(EmailListView));
      expect(navBar.selectedIndex, 2);
      expect(listView.selectedIndex, 2);

      await tester.tap(find.text('Dinner Club'));
      await tester.pumpAndSettle();

      navBar = tester.widget(find.byType(NavigationBar));
      listView = tester.widget(find.byType(EmailListView));
      expect(navBar.selectedIndex, 1);
      expect(listView.selectedIndex, 1);
    },
  );

  testWidgets(
    'Wide screen shows DisappearingNavigationRail and hides bottom bar and Scaffold FAB',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(800, 600);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(const MainApp());

      expect(find.byType(DisappearingNavigationRail), findsOneWidget);
      expect(find.byType(DisappearingBottomNavigationBar), findsNothing);
      expect(find.byIcon(Icons.menu), findsOneWidget);
      expect(find.byIcon(Icons.add), findsOneWidget);

      final Scaffold scaffold = tester.widget(find.byType(Scaffold));
      expect(scaffold.floatingActionButton, isNull);
      expect(scaffold.bottomNavigationBar, isNull);

      NavigationRail rail = tester.widget(find.byType(NavigationRail));
      EmailListView listView = tester.widget(find.byType(EmailListView));
      expect(rail.groupAlignment, -0.85);
      expect(rail.selectedIndex, 0);
      expect(listView.selectedIndex, 0);

      await tester.tap(find.byIcon(Icons.group_outlined));
      await tester.pumpAndSettle();

      rail = tester.widget(find.byType(NavigationRail));
      listView = tester.widget(find.byType(EmailListView));
      expect(rail.selectedIndex, 3);
      expect(listView.selectedIndex, 3);
    },
  );

  testWidgets('StarButton toggles between outlined and filled star', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: StarButton())),
    );

    expect(find.byIcon(Icons.star_outline), findsOneWidget);
    expect(find.byIcon(Icons.star), findsNothing);

    await tester.tap(find.byType(StarButton));
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.star), findsOneWidget);
    expect(find.byIcon(Icons.star_outline), findsNothing);
  });

  testWidgets('EmailWidget adapts to narrow constraints and selection state', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: SizedBox(
              width: 150,
              child: EmailWidget(
                email: data.emails[1],
                isPreview: false,
                showHeadline: true,
                isSelected: true,
              ),
            ),
          ),
        ),
      ),
    );

    expect(find.byType(StarButton), findsNothing);
    expect(find.text('Reply'), findsOneWidget);
    expect(find.text('Reply All'), findsOneWidget);
    expect(find.byIcon(Icons.delete_outline), findsNothing);
  });
}
