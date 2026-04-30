import 'package:flutter/material.dart';
import 'package:mrbril_portfolio/provider/os_provider.dart';
import 'package:mrbril_portfolio/textstyle.dart';
import 'package:provider/provider.dart';

/// Welcome text shown when the desktop is empty

class WelcomeHint extends StatelessWidget {
  const WelcomeHint({super.key});

  @override
  Widget build(BuildContext context) {
    final empty = context.watch<OSProvider>().windows.isEmpty;
    return AnimatedOpacity(
      opacity: empty ? 1.0 : 0.0,
      duration: const Duration(milliseconds: 400),
      child: IgnorePointer(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ShaderMask(
                shaderCallback: (b) => LinearGradient(
                  colors: [
                    Colors.white.withOpacity(0.14),
                    Colors.white.withOpacity(0.04),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ).createShader(b),
                child: Text(
                  'MrBril\'s \nPortfolio OS',
                  style: Textstyle.display(
                    76,
                  ).copyWith(color: Colors.white, letterSpacing: -3),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'DOUBLE-CLICK ICONS  -   RIGHT-CLICK DESKTOP',
                style: Textstyle.label().copyWith(letterSpacing: 3),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
