import 'package:flutter/material.dart';
import 'package:roomtime/core/config/app_page.dart';
import 'package:roomtime/core/licenses/app_licenses.dart';
import 'package:roomtime/core/utils/open_url.dart';
import 'package:roomtime/l10n/l10n.dart';
import 'package:roomtime/presentation/widgets/glass_button.dart';
import 'package:roomtime/presentation/widgets/glass_dialog.dart';

Future<void> showHomeAbout(
  BuildContext context, {
  required AppPageUrl pageUrl,
  OpenUrl openUrl = openExternalUrl,
}) {
  return showGlassDialog<void>(
    context: context,
    builder: (context) => HomeAboutDialog(pageUrl: pageUrl, openUrl: openUrl),
  );
}

class HomeAboutDialog extends StatefulWidget {
  final AppPageUrl pageUrl;
  final OpenUrl openUrl;

  const HomeAboutDialog({
    super.key,
    required this.pageUrl,
    this.openUrl = openExternalUrl,
  });

  @override
  State<HomeAboutDialog> createState() => _HomeAboutDialogState();
}

class _HomeAboutDialogState extends State<HomeAboutDialog> {
  bool _linkFailed = false;

  void _openLicenses() {
    showLicensePage(
      context: context,
      applicationName: context.l10n.appName,
      applicationLegalese: appLegalese,
    );
  }

  Future<void> _openPage(AppPage page) async {
    final opened = await widget.openUrl(widget.pageUrl(page));
    if (!mounted) {
      return;
    }
    setState(() {
      _linkFailed = !opened;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return GlassDialogContent(
      title: l10n.homeAbout,
      body: [
        GlassDialogButton(
          label: l10n.homeAboutLicenses,
          icon: Icons.description_outlined,
          onPressed: _openLicenses,
        ),
        const SizedBox(height: 12),
        GlassDialogButton(
          label: l10n.homeAboutPrivacy,
          icon: Icons.privacy_tip_outlined,
          onPressed: () => _openPage(AppPage.privacy),
        ),
        const SizedBox(height: 12),
        GlassDialogButton(
          label: l10n.homeAboutSupport,
          icon: Icons.support_agent,
          onPressed: () => _openPage(AppPage.support),
        ),
        if (_linkFailed) ...[
          const SizedBox(height: 12),
          GlassErrorText(l10n.homeAboutLinkFailed, textAlign: TextAlign.center),
        ],
      ],
      actions: [
        GlassDialogButton(
          label: l10n.roomClose,
          autofocus: true,
          onPressed: () => Navigator.of(context).pop(),
        ),
      ],
    );
  }
}
