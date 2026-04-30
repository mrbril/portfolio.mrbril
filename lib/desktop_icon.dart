import 'package:flutter/material.dart';
import 'package:mrbril_portfolio/about_me.dart';
import 'package:mrbril_portfolio/contact.dart';
import 'package:mrbril_portfolio/projects.dart';
import 'package:mrbril_portfolio/provider/os_provider.dart';
import 'package:mrbril_portfolio/terminal.dart';
import 'package:mrbril_portfolio/textstyle.dart';
import 'package:provider/provider.dart';

import 'app_colors.dart';

/// Desktop icon shortcuts (double-tap to open)

class DesktopIconColumn extends StatelessWidget {
  const DesktopIconColumn({super.key});

  static const _items = [
    (
      Icon(Icons.person, size: 15),
      'About',
      'about',
      [AppColors.blue, AppColors.cyan],
    ),
    (
      Icon(Icons.folder_copy_outlined, size: 15),
      'Works',
      'projects',
      [AppColors.green, AppColors.cyan],
    ),
    (
      Icon(Icons.terminal, size: 15),
      'Terminal',
      'terminal',
      [AppColors.bg3, AppColors.green],
    ),
    (
      Icon(Icons.contact_mail, size: 15),
      'Contact',
      'contact',
      [AppColors.gold, AppColors.red],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: _items.indexed.map((
        (int, (Icon, String, String, List<Color>)) e,
      ) {
        final (emoji, label, appId, colors) = e.$2;
        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: _DeskIcon(
            emoji: emoji,
            label: label,
            appId: appId,
            colors: colors,
          ),
        );
      }).toList(),
    );
  }
}

class _DeskIcon extends StatefulWidget {
  final String label, appId;
  final Icon emoji;
  final List<Color> colors;

  const _DeskIcon({
    required this.emoji,
    required this.label,
    required this.appId,
    required this.colors,
  });

  @override
  State<_DeskIcon> createState() => _DeskIconState();
}

class _DeskIconState extends State<_DeskIcon> {
  bool _hov = false;

  void _open() {
    final os = context.read<OSProvider>();
    switch (widget.appId) {
      case 'about':
        os.openApp(
          'about',
          'sys.info - about.txt',
          Icon(Icons.person),
          const AboutMe(),
        );
        break;
      case 'projects':
        os.openApp(
          'projects',
          'sys.explorer — works',
          Icon(Icons.folder_copy_outlined),
          const ProjectsApp(),
        );
        break;
      case 'terminal':
        os.openApp(
          'terminal',
          'sys.terminal — bash',
          Icon(Icons.terminal),
          const TerminalApp(),
        );
        break;
      case 'contact':
        os.openApp(
          'contact',
          'sys.mail - contact',
          Icon(Icons.contact_mail),
          const ContactApp(),
        );
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hov = true),
      onExit: (_) => setState(() => _hov = false),
      child: GestureDetector(
        onDoubleTap: _open,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          width: 72,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: _hov ? AppColors.surface2 : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: widget.colors
                        .map((c) => c.withOpacity(0.28))
                        .toList(),
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(13),
                  border: Border.all(
                    color: _hov ? AppColors.border2 : AppColors.border,
                    width: 0.5,
                  ),
                  boxShadow: _hov
                      ? [
                          BoxShadow(
                            color: widget.colors[0].withOpacity(0.25),
                            blurRadius: 14,
                          ),
                        ]
                      : [],
                ),
                child: Center(child: widget.emoji),
              ),
              const SizedBox(height: 5),
              Text(
                widget.label,
                style: Textstyle.mono(9, AppColors.text2),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
