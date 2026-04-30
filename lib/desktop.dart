import 'package:flutter/material.dart';
import 'package:mrbril_portfolio/desktop_background.dart';
import 'package:mrbril_portfolio/notification_toast.dart';
import 'package:mrbril_portfolio/sidebar.dart';
import 'package:mrbril_portfolio/taskbar.dart';
import 'package:mrbril_portfolio/welcome_hint.dart';
import 'package:mrbril_portfolio/windows_layer.dart';

import 'app_colors.dart';
import 'desktop_icon.dart';
import 'main.dart';

/// Main desktop: background + sidebar + windows + taskbar + notifications

class DesktopScreen extends StatelessWidget {
  const DesktopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 720;

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: isMobile
          ? const MobileShell()
          : Stack(
        children: [
          /// Painted background with grid + glows
          const Positioned.fill(child: DesktopBg()),

          /// Desktop icon column
          const Positioned(
            left: 84,
            top: 24,
            child: DesktopIconColumn(),
          ),

          /// Welcome hint shown when no windows are open
          const WelcomeHint(),

          /// All open windows rendered in z-order
          const WindowsLayer(),

          /// Left glassmorphic sidebar
          const Positioned(
            left: 0,
            top: 0,
            bottom: 52,
            width: 68,
            child: Sidebar(),
          ),

          /// Bottom taskbar
          const Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: 52,
            child: Taskbar(),
          ),

          /// Slide-in notification toast
          const NotificationToast(),
        ],
      ),
    );
  }
}
