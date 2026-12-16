import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:roomtime/core/config/app_page.dart';
import 'package:roomtime/l10n/app_localizations.dart';
import 'package:roomtime/presentation/features/home/widgets/about_button.dart';
import 'package:roomtime/presentation/widgets/glass_button.dart';

import '../feature_harness.dart';

final l10n = lookupAppLocalizations(const Locale('en'));

Uri pageUrl(AppPage page) => Uri.parse('https://rooms.test${page.path}');

void main() {
  late List<Uri> opened;
  late bool openResult;

  setUp(() {
    opened = [];
    openResult = true;
  });

  Future<bool> openUrl(Uri url) async {
    opened.add(url);
    return openResult;
  }

  Future<void> pumpButton(WidgetTester tester) => pumpRouterApp(
    tester,
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => Scaffold(
          backgroundColor: Colors.black,
          body: Center(
            child: HomeAboutButton(pageUrl: pageUrl, openUrl: openUrl),
          ),
        ),
      ),
    ],
  );

  Finder dialogButton(String label) =>
      find.byWidgetPredicate((w) => w is GlassDialogButton && w.label == label);

  Future<void> openAbout(WidgetTester tester) async {
    await tester.tap(find.byType(HomeAboutButton));
    await tester.pumpAndSettle();
  }

  testWidgets('the i button is a labelled button with a tooltip', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await pumpButton(tester);

    expect(
      tester.getSemantics(find.bySemanticsLabel(l10n.homeAbout)),
      isSemantics(isButton: true, hasTapAction: true),
    );
    expect(find.byTooltip(l10n.homeAbout), findsOneWidget);
    expect(find.byIcon(Icons.info_outline), findsOneWidget);
    semantics.dispose();
  });

  testWidgets('opens About with three links and a focused Close', (
    tester,
  ) async {
    await pumpButton(tester);
    await openAbout(tester);

    expect(find.text(l10n.homeAbout), findsOneWidget);
    expect(dialogButton(l10n.homeAboutLicenses), findsOneWidget);
    expect(dialogButton(l10n.homeAboutPrivacy), findsOneWidget);
    expect(dialogButton(l10n.homeAboutSupport), findsOneWidget);
    expect(
      tester.widget<GlassDialogButton>(dialogButton(l10n.roomClose)).autofocus,
      isTrue,
    );

    await tester.tap(dialogButton(l10n.roomClose));
    await tester.pumpAndSettle();
    expect(find.text(l10n.homeAboutLicenses), findsNothing);
  });

  testWidgets('Enter opens About; Esc closes it and returns the focus', (
    tester,
  ) async {
    await pumpButton(tester);
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(find.text(l10n.homeAboutLicenses), findsOneWidget);

    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.text(l10n.homeAboutLicenses), findsNothing);
    final focused = FocusManager.instance.primaryFocus!.context!;
    expect(focused.findAncestorWidgetOfExactType<HomeAboutButton>(), isNotNull);
  });

  testWidgets('licenses open the license page with the app name', (
    tester,
  ) async {
    await pumpButton(tester);
    await openAbout(tester);
    await tester.tap(dialogButton(l10n.homeAboutLicenses));
    await tester.pumpAndSettle();

    expect(find.byType(LicensePage), findsOneWidget);
    expect(find.text(l10n.appName), findsWidgets);
    expect(find.textContaining('AGPL-3.0'), findsOneWidget);
  });

  testWidgets('privacy and support open their pages on the app host', (
    tester,
  ) async {
    await pumpButton(tester);
    await openAbout(tester);
    await tester.tap(dialogButton(l10n.homeAboutPrivacy));
    await tester.pumpAndSettle();
    await tester.tap(dialogButton(l10n.homeAboutSupport));
    await tester.pumpAndSettle();

    expect(opened, [
      Uri.parse('https://rooms.test/privacy'),
      Uri.parse('https://rooms.test/support'),
    ]);
    expect(find.text(l10n.homeAboutLinkFailed), findsNothing);
  });

  testWidgets('a link that cannot open shows an inline error', (tester) async {
    openResult = false;
    await pumpButton(tester);
    await openAbout(tester);
    await tester.tap(dialogButton(l10n.homeAboutPrivacy));
    await tester.pumpAndSettle();

    expect(find.text(l10n.homeAboutLinkFailed), findsOneWidget);
  });
}
