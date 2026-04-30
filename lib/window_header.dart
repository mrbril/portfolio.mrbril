import 'package:flutter/material.dart';
import 'package:mrbril_portfolio/provider/os_provider.dart';
import 'package:mrbril_portfolio/textstyle.dart';
import 'package:mrbril_portfolio/window_button.dart';
import 'package:provider/provider.dart';

import 'app_colors.dart';
import 'model/window_model.dart';

/// Window title bar with traffic-light buttons and drag support
class WinHeader extends StatelessWidget {
  final WindowModel win;
  final bool focused;

  const WinHeader({super.key, required this.win, required this.focused});

  @override
  Widget build(BuildContext context) {
    final os = context.read<OSProvider>();
    return GestureDetector(
      onPanUpdate: win.maximized ? null : (d) => os.moveWindow(win.id, d.delta),
      onPanStart: win.maximized ? null : (_) => os.focus(win.id),
      onDoubleTap: () => os.toggleMaximize(win.id),
      child: Container(
        height: 40,
        decoration: BoxDecoration(
          color: focused ? const Color(0x22FFFFFF) : const Color(0x0FFFFFFF),
          border: const Border(
            bottom: BorderSide(color: AppColors.border, width: 0.5),
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 14),
        child: Row(
          children: [
            /// Traffic lights
            WinBtn(
              color: AppColors.winClose,
              icon: '×',
              onTap: () => os.close(win.id),
            ),
            const SizedBox(width: 7),
            WinBtn(
              color: AppColors.winMin,
              icon: '−',
              onTap: () => os.minimize(win.id),
            ),
            const SizedBox(width: 7),
            WinBtn(
              color: AppColors.winMax,
              icon: '+',
              onTap: () => os.toggleMaximize(win.id),
            ),

            /// Centered title
            Expanded(
              child: Center(
                child: Text(
                  win.title,
                  style: Textstyle.mono(
                    10.5,
                    focused ? AppColors.text2 : AppColors.text3,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
            const SizedBox(width: 72),
          ],
        ),
      ),
    );
  }
}
