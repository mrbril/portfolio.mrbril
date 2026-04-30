import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'model/window_model.dart';

/// Bottom-right drag handle for resizing windows
class ResizeHandle extends StatelessWidget {
  final WindowModel win;
  final void Function(Offset) onDragStart;
  final void Function(Offset) onDragUpdate;

  const ResizeHandle({super.key,
    required this.win,
    required this.onDragStart,
    required this.onDragUpdate,
  });

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.resizeDownRight,
      child: GestureDetector(
        onPanStart: (d) => onDragStart(d.globalPosition),
        onPanUpdate: (d) => onDragUpdate(d.globalPosition),
        child: Container(
          height: 16,
          alignment: Alignment.bottomRight,
          padding: const EdgeInsets.only(right: 5, bottom: 5),
          child: const Icon(
            Icons.south_east_rounded,
            size: 10,
            color: AppColors.text3,
          ),
        ),
      ),
    );
  }
}
