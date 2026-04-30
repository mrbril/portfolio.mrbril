import 'package:flutter/material.dart';
import 'package:mrbril_portfolio/provider/os_provider.dart';
import 'package:mrbril_portfolio/resize_window_from_bottom_right.dart';
import 'package:mrbril_portfolio/window_header.dart';
import 'package:provider/provider.dart';

import 'app_colors.dart';
import 'model/window_model.dart';

/// Single window chrome: drag header, resize handle, traffic lights(min,max,res)

class WindowFrame extends StatefulWidget {
  final WindowModel win;

  const WindowFrame({super.key, required this.win});


  @override
  State<WindowFrame> createState() => WindowFrameState();
}

class WindowFrameState extends State<WindowFrame> {
  Offset _resizeStart = Offset.zero;
  Size _resizeSize = Size.zero;

  @override
  Widget build(BuildContext context) {
    final os = context.watch<OSProvider>();
    final focused = os.isFocused(widget.win.id);

    return GestureDetector(
      onTap: () => os.focus(widget.win.id),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: AppColors.glass,
          borderRadius: BorderRadius.circular(widget.win.maximized ? 0 : 18),
          border: Border.all(
            color: focused
                ? AppColors.gold.withOpacity(0.45)
                : AppColors.border2,
            width: focused ? 0.8 : 0.5,
          ),
          boxShadow: focused
              ? [
            BoxShadow(
              color: AppColors.gold.withOpacity(0.08),
              blurRadius: 48,
              spreadRadius: -6,
            ),
            BoxShadow(
              color: Colors.black.withOpacity(0.55),
              blurRadius: 64,
            ),
          ]
              : [
            BoxShadow(
              color: Colors.black.withOpacity(0.4),
              blurRadius: 40,
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(widget.win.maximized ? 0 : 18),
          child: Column(
            children: [
              WinHeader(win: widget.win, focused: focused),
              Expanded(
                child: Container(
                  color: AppColors.bg2.withOpacity(0.96),
                  child: widget.win.content,
                ),
              ),
              if (!widget.win.maximized)
                ResizeHandle(
                  win: widget.win,
                  onDragStart: (d) {
                    _resizeStart = d;
                    _resizeSize = widget.win.size;
                  },
                  onDragUpdate: (d) => context.read<OSProvider>().resizeWindow(
                    widget.win.id,
                    Size(
                      _resizeSize.width + (d.dx - _resizeStart.dx),
                      _resizeSize.height + (d.dy - _resizeStart.dy),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
