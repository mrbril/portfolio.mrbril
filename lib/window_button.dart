import 'package:flutter/material.dart';

/// Circular macOS-style window control button
class WinBtn extends StatefulWidget {
  final Color color;
  final String icon;
  final VoidCallback onTap;

  const WinBtn({
    super.key,
    required this.color,
    required this.icon,
    required this.onTap,
  });

  @override
  State<WinBtn> createState() => WinBtnState();
}

class WinBtnState extends State<WinBtn> {
  bool _hov = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hov = true),
      onExit: (_) => setState(() => _hov = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 100),
          width: 13,
          height: 13,
          decoration: BoxDecoration(
            color: _hov ? widget.color : widget.color.withOpacity(0.65),
            shape: BoxShape.circle,
          ),
          child: _hov
              ? Center(
                  child: Text(
                    widget.icon,
                    style: const TextStyle(
                      fontSize: 8,
                      fontWeight: FontWeight.w900,
                      color: Color(0x99000000),
                      height: 1.1,
                    ),
                  ),
                )
              : null,
        ),
      ),
    );
  }
}
