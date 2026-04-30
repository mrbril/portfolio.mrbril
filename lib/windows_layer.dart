import 'package:flutter/material.dart';
import 'package:mrbril_portfolio/provider/os_provider.dart';
import 'package:mrbril_portfolio/window_frame.dart';
import 'package:provider/provider.dart';

/// Stacked windows layer- renders in z-order
class WindowsLayer extends StatelessWidget {
  const WindowsLayer({super.key});

  @override
  Widget build(BuildContext context) {
    final os = context.watch<OSProvider>();

    /// Sort by zIndex so highest renders on top
    final sorted = [...os.windows]
      ..sort((a, b) => a.zIndex.compareTo(b.zIndex));
    final screen = MediaQuery.of(context).size;

    return Stack(
      children: sorted.map((win) {
        final double left = win.maximized ? 68 : win.position.dx;
        final double top = win.maximized ? 0 : win.position.dy;
        final double width = win.maximized ? screen.width - 68 : win.size.width;
        final double height = win.maximized
            ? screen.height - 52
            : win.size.height;

        return AnimatedPositioned(
          key: ValueKey(win.id),
          duration: win.maximized
              ? const Duration(milliseconds: 240)
              : Duration.zero,
          curve: Curves.easeOutCubic,
          left: left,
          top: top,
          width: width,
          height: height,
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 200),
            opacity: win.minimized ? 0 : 1,
            child: IgnorePointer(
              ignoring: win.minimized,
              child: WindowFrame(win: win),
            ),
          ),
        );
      }).toList(),
    );
  }
}
