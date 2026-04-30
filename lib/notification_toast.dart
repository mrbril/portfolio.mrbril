


import 'package:flutter/material.dart';
import 'package:mrbril_portfolio/logo_painter.dart';
import 'package:mrbril_portfolio/provider/os_provider.dart';
import 'package:mrbril_portfolio/textstyle.dart';
import 'package:provider/provider.dart';

import 'app_colors.dart';

/// Slide-in notification toast (top-right)

class NotificationToast extends StatelessWidget {
  const NotificationToast({super.key});

  @override
  Widget build(BuildContext context) {
    final os = context.watch<OSProvider>();
    return Positioned(
      top: 14,
      right: 14,
      child: AnimatedSlide(
        offset: os.showNotif ? Offset.zero : const Offset(1.6, 0),
        duration: const Duration(milliseconds: 400),
        curve: os.showNotif ? Curves.elasticOut : Curves.easeIn,
        child: AnimatedOpacity(
          opacity: os.showNotif ? 1 : 0,
          duration: const Duration(milliseconds: 300),
          child: Container(
            width: 288,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.glass2,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: AppColors.gold.withOpacity(0.35),
                width: 0.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.gold.withOpacity(0.12),
                  blurRadius: 24,
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppColors.blue, AppColors.gold],
                    ),
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: Center(
                    child: MrBrilLogo(),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        os.notifTitle,
                        style: Textstyle.mono(11, AppColors.gold2),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        os.notifBody,
                        style: Textstyle.body(11),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
