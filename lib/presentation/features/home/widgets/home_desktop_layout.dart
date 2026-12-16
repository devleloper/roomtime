import 'package:flutter/material.dart';
import 'package:roomtime/core/config/app_page.dart';
import 'package:roomtime/l10n/l10n.dart';
import 'package:roomtime/presentation/features/home/widgets/about_button.dart';
import 'package:roomtime/presentation/features/home/widgets/home_actions.dart';
import 'package:roomtime/presentation/features/home/widgets/join_with_code_field.dart';
import 'package:roomtime/presentation/features/home/widgets/recent_rooms_list.dart';
import 'package:roomtime/presentation/theme/app_tokens.dart';
import 'package:roomtime/presentation/widgets/glass_surface.dart';
import 'package:roomtime/presentation/widgets/liquid_bounce_button.dart';

class HomeDesktopLayout extends StatelessWidget {
  final HomeCameraToggle? camera;
  final AppPageUrl pageUrl;

  const HomeDesktopLayout({
    super.key,
    required this.camera,
    required this.pageUrl,
  });

  // A 28dp circle sits centred in its 48dp tap target, so rows with an edge
  // button reach 10dp further than the rest to line the circle up with them.
  static const _edgeSlack = 10.0;

  static Widget _inset(Widget child) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: _edgeSlack),
      child: child,
    );
  }

  Widget? _buildCameraToggle(BuildContext context) {
    final toggle = camera;
    if (toggle == null) {
      return null;
    }

    return LiquidBounceButton(
      onPressed: toggle.onPressed,
      icon: toggle.on ? Icons.videocam : Icons.videocam_off,
      bgColor: Colors.white.withValues(alpha: AppGlass.secondaryFillAlpha),
      size: 28,
      iconSize: 14,
      semanticLabel: context.l10n.homeCameraPreview,
      toggled: toggle.on,
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final sidebarWidth = constraints.maxWidth > AppSizes.sidebarWidth
            ? AppSizes.sidebarWidth
            : constraints.maxWidth;

        return Row(
          children: [
            SizedBox(
              width: sidebarWidth,
              child: VideoVeil(
                child: SafeArea(
                  right: false,
                  child: ListView(
                    padding: const EdgeInsetsDirectional.fromSTEB(
                      24,
                      42,
                      24 - _edgeSlack,
                      24,
                    ),
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Semantics(
                              header: true,
                              child: Text(
                                context.l10n.appName,
                                style: const TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                  letterSpacing: -0.5,
                                ),
                              ),
                            ),
                          ),
                          HomeAboutButton(pageUrl: pageUrl, sidebar: true),
                        ],
                      ),
                      // Keeps Create Room in place now that the title row is 48dp tall.
                      const SizedBox(height: 16),
                      _inset(const CreateRoomButton(sidebar: true)),
                      const SizedBox(height: 24),
                      _inset(HomeSectionLabel(context.l10n.homeJoinWithCode)),
                      const SizedBox(height: 8),
                      _inset(const JoinWithCodeField()),
                      const SizedBox(height: 24),
                      HomeSectionLabel(
                        context.l10n.homeRecent,
                        trailing: _buildCameraToggle(context),
                      ),
                      _inset(
                        RecentRoomsList(
                          dividerColor: Colors.white.withValues(alpha: 0.1),
                          emptyFontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const Expanded(child: SizedBox.expand()),
          ],
        );
      },
    );
  }
}
