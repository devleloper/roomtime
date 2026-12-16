import 'package:flutter/material.dart';
import 'package:roomtime/core/config/app_page.dart';
import 'package:roomtime/core/utils/open_url.dart';
import 'package:roomtime/l10n/l10n.dart';
import 'package:roomtime/presentation/features/home/widgets/about_dialog.dart';
import 'package:roomtime/presentation/theme/app_colors.dart';
import 'package:roomtime/presentation/theme/app_tokens.dart';
import 'package:roomtime/presentation/widgets/liquid_bounce_button.dart';

class HomeAboutButton extends StatelessWidget {
  final AppPageUrl pageUrl;
  final OpenUrl openUrl;
  final bool sidebar;

  const HomeAboutButton({
    super.key,
    required this.pageUrl,
    this.openUrl = openExternalUrl,
    this.sidebar = false,
  });

  @override
  Widget build(BuildContext context) {
    return LiquidBounceButton(
      onPressed: () =>
          showHomeAbout(context, pageUrl: pageUrl, openUrl: openUrl),
      icon: Icons.info_outline,
      bgColor: sidebar
          ? Colors.white.withValues(alpha: AppGlass.secondaryFillAlpha)
          : AppColors.surface.withValues(alpha: 0.4),
      size: sidebar ? 28 : 48,
      iconSize: sidebar ? 14 : 24,
      semanticLabel: context.l10n.homeAbout,
    );
  }
}
