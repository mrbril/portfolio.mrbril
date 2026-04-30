import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:mrbril_portfolio/textstyle.dart';

import 'app_colors.dart';

/// Animated boot/splash screen
class BootScreen extends StatefulWidget {
  const BootScreen({super.key});

  @override
  State<BootScreen> createState() => _BootScreenState();
}

class _BootScreenState extends State<BootScreen> {
  double _progress = 0;
  int _msgIdx = 0;
  static const _msgs = [
    'Initializing kernel...',
    'Loading UI modules...',
    'Mounting file system...',
    'Starting window manager...',
    'Loading assets...',
    'Booting Portfolio OS...',
  ];

  @override
  void initState() {
    super.initState();
    _step();
  }

  Future<void> _step() async {
    for (int i = 0; i < _msgs.length; i++) {
      await Future.delayed(Duration(milliseconds: 300 + i * 50));
      if (!mounted) return;
      setState(() {
        _msgIdx = i;
        _progress = (i + 1) / _msgs.length;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// Gradient logo
            ShaderMask(
              shaderCallback: (b) => const LinearGradient(
                colors: [AppColors.blue2, AppColors.gold],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ).createShader(b),
              child: Text(
                'MrBrill',
                style: Textstyle.display(64).copyWith(color: Colors.white),
              ),
            ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.2),

            const SizedBox(height: 8),
            Text(
              'MrBrill PORTFOLIO OS  v1.0',
              style: Textstyle.mono(11).copyWith(letterSpacing: 5),
            ).animate().fadeIn(delay: 200.ms, duration: 500.ms),

            const SizedBox(height: 52),

            /// Progress bar
            SizedBox(
              width: 220,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(2),
                    child: Stack(
                      children: [
                        Container(height: 2, color: const Color(0x18FFFFFF)),
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          height: 2,
                          width: 220 * _progress,
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              colors: [AppColors.blue, AppColors.gold],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    child: Text(
                      _msgs[_msgIdx],
                      key: ValueKey(_msgIdx),
                      style: Textstyle.mono(10).copyWith(letterSpacing: 1),
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(delay: 400.ms),
          ],
        ),
      ),
    );
  }
}
