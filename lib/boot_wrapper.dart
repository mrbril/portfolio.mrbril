import 'package:flutter/material.dart';
import 'package:mrbril_portfolio/provider/os_provider.dart';
import 'package:provider/provider.dart';

import 'boot_screen.dart';
import 'desktop.dart';



/// Wraps BootScreen--- DesktopScreen transition

class BootWrapper extends StatefulWidget {
  const BootWrapper({super.key});
  @override State<BootWrapper> createState() => _BootWrapperState();
}

class _BootWrapperState extends State<BootWrapper> {
  bool _booted = false;

  @override
  void initState() {
    super.initState();
    /// Simulate boot sequence delay
    Future.delayed(const Duration(milliseconds: 3200), () {
      if (!mounted) return;
      setState(() => _booted = true);
      Future.delayed(const Duration(milliseconds: 500), () {
        if (!mounted) return;
        context.read<OSProvider>().notify(
          'Mr Bril\'s Portfolio OS v1.0',
          'Welcome - double-click icons to launch apps',
        );
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 700),
      transitionBuilder: (child, anim) => FadeTransition(opacity: anim, child: child),
      child: _booted
          ? const DesktopScreen(key: ValueKey('desktop'))
          : const BootScreen(key:    ValueKey('boot')),
    );
  }
}
