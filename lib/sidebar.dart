import 'package:flutter/material.dart';
import 'package:mrbril_portfolio/about_me.dart';
import 'package:mrbril_portfolio/projects.dart';
import 'package:mrbril_portfolio/provider/os_provider.dart';
import 'package:mrbril_portfolio/terminal.dart';
import 'package:mrbril_portfolio/textstyle.dart';
import 'package:provider/provider.dart';

import 'app_colors.dart';
import 'contact.dart';

/// Left glassmorphic sidebar with app launchers

class Sidebar extends StatelessWidget {
  const Sidebar({super.key});

  @override
  Widget build(BuildContext context) {
    final os = context.watch<OSProvider>();

    void open(String appId, String title, Icon icon, Widget w) =>
        os.openApp(appId, title, icon, w);

    return Container(
      decoration: BoxDecoration(
        color: AppColors.glass2,
        border: const Border(
          right: BorderSide(color: AppColors.border, width: 0.5),
        ),
      ),
      child: Column(
        children: [
          const SizedBox(height: 16),

          ShaderMask(
            shaderCallback: (b) => const LinearGradient(
              colors: [AppColors.blue2, AppColors.gold],
            ).createShader(b),
            child: Text(
              'B',
              style: Textstyle.display(26).copyWith(color: Colors.white),
            ),
          ),
          const SizedBox(height: 20),
          Container(height: 0.5, width: 32, color: AppColors.border2),
          const SizedBox(height: 12),
          _SideBtn(
            icon: Icon(Icons.info),
            label: 'info',
            active: os.isOpen('about'),
            onTap: () => open(
              'about',
              'sys.info - about.txt',
              Icon(Icons.info),
              const AboutMe(),
            ),
          ),
          _SideBtn(
            icon: Icon(Icons.folder_copy_outlined),
            label: 'works',
            active: os.isOpen('projects'),
            onTap: () => open(
              'projects',
              'sys.explorer - works',
              Icon(Icons.folder_copy_outlined),
              const ProjectsApp(),
            ),
          ),
          _SideBtn(
            icon: Icon(Icons.terminal),
            label: 'sys',
            active: os.isOpen('terminal'),
            onTap: () => open(
              'terminal',
              'sys.terminal — bash',
              Icon(Icons.terminal),
              const TerminalApp(),
            ),
          ),
          _SideBtn(
            icon: Icon(Icons.contact_mail),
            label: 'mail',
            active: os.isOpen('contact'),
            onTap: () => open(
              'contact',
              'sys.mail — contact',
              Icon(Icons.contact_mail),
              const ContactApp(),
            ),
          ),
        ],
      ),
    );
  }
}

class _SideBtn extends StatefulWidget {
  final Icon icon;
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _SideBtn({
    required this.icon,
    required this.label,
    required this.active,
    required this.onTap,
  });

  @override
  State<_SideBtn> createState() => _SideBtnState();
}

class _SideBtnState extends State<_SideBtn> {
  bool _hov = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hov = true),
      onExit: (_) => setState(() => _hov = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          width: 46,
          height: 46,
          margin: const EdgeInsets.symmetric(vertical: 3),
          decoration: BoxDecoration(
            color: widget.active
                ? AppColors.gold.withOpacity(0.12)
                : (_hov ? AppColors.surface2 : Colors.transparent),
            borderRadius: BorderRadius.circular(11),
            border: Border.all(
              color: widget.active
                  ? AppColors.gold.withOpacity(0.4)
                  : Colors.transparent,
              width: 0.5,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              widget.icon,
              const SizedBox(height: 2),
              Text(
                widget.label,
                style: Textstyle.label().copyWith(fontSize: 8),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
