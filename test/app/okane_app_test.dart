import 'package:flutter_test/flutter_test.dart';
import 'package:jocaaguraarchetype/jocaaguraarchetype.dart';
import 'package:material_ui/material_ui.dart';
import 'package:okane/app/env.dart';
import 'package:okane/app/okane_app.dart';
import 'package:okane/ui/theme/global_theme.dart';
import 'package:okane/ui/ui_constants.dart';
import 'package:okane/ui/views/my_home_view.dart';
import 'package:okane/ui/views/splash_screen_view.dart';
import 'package:okane/ui/views/views.dart';
import 'package:okane/ui/widgets/bars_chart_widget.dart';
import 'package:okane/ui/widgets/movement_widget.dart';

void main() {
  Future<AppManager> launchOkane(WidgetTester tester) async {
    final AppManager manager = AppManager(OkaneEnv.build(AppEnvironment.dev));
    addTearDown(manager.dispose);
    await tester.pumpWidget(
      OkaneApp(
        appManager: manager,
        registry: pageRegistry,
        initialLocation: SplashScreenView.pageModel.toUriString(),
        lightScheme: lightColorScheme,
        darkScheme: darkColorScheme,
      ),
    );
    await tester.pump();
    expect(find.byType(SplashScreenView), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    expect(find.byType(MyHomeView), findsOneWidget);
    return manager;
  }

  testWidgets('Jocaagura applies the Okane palettes and scales Roboto once', (
    WidgetTester tester,
  ) async {
    final AppManager manager = await launchOkane(tester);
    ThemeData homeTheme() => Theme.of(tester.element(find.byType(MyHomeView)));
    expect(homeTheme().colorScheme.primary, lightColorScheme.primary);
    expect(homeTheme().textTheme.bodyMedium!.fontFamily, 'Roboto');
    final double size = homeTheme().textTheme.bodyMedium!.fontSize!;

    await manager.theme.setMode(ThemeMode.dark);
    await manager.theme.setTextScale(1.1);
    expect(manager.theme.error, isNull);
    expect(manager.theme.stateOrDefault.textScale, 1.1);
    await tester.pump();
    await tester.pumpAndSettle();
    expect(homeTheme().colorScheme.primary, darkColorScheme.primary);
    expect(
      homeTheme().textTheme.bodyMedium!.fontSize,
      closeTo(size * 1.1, 0.01),
    );
  });

  testWidgets('Material routes open ledger forms, movements and reports', (
    WidgetTester tester,
  ) async {
    await launchOkane(tester);
    await tester.tap(find.text(kIncomes));
    await tester.pumpAndSettle();
    expect(find.text(kAddIncome), findsOneWidget);
    await tester.tap(find.bySemanticsLabel('Monto'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('5'));
    await tester.pump();
    await tester.tap(find.bySemanticsLabel('Confirmar cantidad'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(JocaaguraAutocompleteInputWidget, kIncomeCategory),
      'Venta',
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text(kSaveButtonLabel));
    await tester.pumpAndSettle();
    expect(find.text(kSaveIncomeSuccessMessage), findsOneWidget);

    await tester.tap(find.text(kExpenses));
    await tester.pumpAndSettle();
    expect(find.text(kAddExpense), findsOneWidget);
    await tester.tap(find.text(kCancelButtonLabel));
    await tester.pumpAndSettle();

    await tester.tap(find.text(kMovements));
    await tester.pumpAndSettle();
    expect(find.byType(MovementWidget), findsWidgets);
    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.text('Informes'));
    await tester.pumpAndSettle();
    expect(find.byType(BarsChartWidget), findsOneWidget);
  });

  testWidgets(
    'Material dialogs and Jocaagura notifications share the app shell',
    (WidgetTester tester) async {
      final AppManager manager = await launchOkane(tester);
      final BuildContext context = tester.element(find.byType(Scaffold));
      expect(MaterialLocalizations.of(context).okButtonLabel, isNotEmpty);
      expect(ScaffoldMessenger.maybeOf(context), isNotNull);
      final Future<void> dialog = showDialog<void>(
        context: context,
        builder: (BuildContext context) => AlertDialog(
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('OK'),
            ),
          ],
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();
      await dialog;

      manager.notifications.showToast('Prueba de notificación');
      await tester.pumpAndSettle();
      final Finder message = find.text('Prueba de notificación');
      expect(message, findsOneWidget);
      expect(tester.getSize(message).width, greaterThan(0));
    },
  );
}
