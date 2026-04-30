import 'package:flutter/material.dart';
import 'package:mrbril_portfolio/provider/os_provider.dart';
import 'package:mrbril_portfolio/textstyle.dart';
import 'package:provider/provider.dart';

import 'app_colors.dart';
import 'model/window_model.dart';

/// Bottom taskbar with open window chips, clock, tile button

class Taskbar extends StatelessWidget {
  const Taskbar({super.key});

  @override
  Widget build(BuildContext context) {
    final os = context.watch<OSProvider>();
    final size = MediaQuery.of(context).size;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.glass2,
        border: const Border(
          top: BorderSide(color: AppColors.border, width: 0.5),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          const SizedBox(width: 60),
          const SizedBox(width: 8),

          /// Open window chips
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: os.windows.map((win) {
                  final focused = os.isFocused(win.id);
                  final minimized = win.minimized;
                  return TaskbarChip(
                    win: win,
                    focused: focused,
                    minimized: minimized,
                    onTap: () => minimized
                        ? os.restore(win.id)
                        : (focused ? os.minimize(win.id) : os.focus(win.id)),
                  );
                }).toList(),
              ),
            ),
          ),

          /// Tile windows button
          TaskbarAction(
            icon: Icons.grid_view_rounded,
            tooltip: 'Tile windows',
            onTap: () => os.tileWindows(size),
          ),

          /// Close-all button
          TaskbarAction(
            icon: Icons.close_rounded,
            tooltip: 'Close all',
            onTap: os.closeAll,
          ),

          const SizedBox(width: 8),

          /// Online dot
          Container(
            width: 6,
            height: 6,
            decoration: const BoxDecoration(
              color: AppColors.green,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 10),

          /// Live clock
          Consumer<OSProvider>(
            builder: (_, os, __) =>
                Text(os.clock, style: Textstyle.mono(11, AppColors.text2)),
          ),
          const SizedBox(width: 8),
        ],
      ),
    );
  }
}

class TaskbarChip extends StatelessWidget {
  final WindowModel win;
  final bool focused, minimized;
  final VoidCallback onTap;

  const TaskbarChip({super.key,
    required this.win,
    required this.focused,
    required this.minimized,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        margin: const EdgeInsets.symmetric(horizontal: 3),
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
        decoration: BoxDecoration(
          color: focused ? AppColors.gold.withOpacity(0.12) : AppColors.surface,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: focused ? AppColors.gold.withOpacity(0.4) : AppColors.border,
            width: 0.5,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            win.icon,
            const SizedBox(width: 6),
            Text(
              win.title.split('—').first.trim(),
              style: Textstyle.mono(
                10,
                focused ? AppColors.gold3 : AppColors.text2,
              ),
            ),
            if (minimized) ...[
              const SizedBox(width: 5),
              Container(
                width: 4,
                height: 4,
                decoration: const BoxDecoration(
                  color: AppColors.gold,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class TaskbarAction extends StatefulWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  const TaskbarAction({super.key,
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  @override
  State<TaskbarAction> createState() => _TaskbarActionState();
}

class _TaskbarActionState extends State<TaskbarAction> {
  bool _hov = false;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: widget.tooltip,
      child: MouseRegion(
        onEnter: (_) => setState(() => _hov = true),
        onExit: (_) => setState(() => _hov = false),
        child: GestureDetector(
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 130),
            width: 32,
            height: 32,
            margin: const EdgeInsets.symmetric(horizontal: 3),
            decoration: BoxDecoration(
              color: _hov ? AppColors.surface2 : Colors.transparent,
              borderRadius: BorderRadius.circular(7),
            ),
            child: Icon(
              widget.icon,
              size: 15,
              color: _hov ? AppColors.gold2 : AppColors.text3,
            ),
          ),
        ),
      ),
    );
  }
}
