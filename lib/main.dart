import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mrbril_portfolio/about_me.dart';
import 'package:mrbril_portfolio/desktop_background_painter.dart';
import 'package:mrbril_portfolio/provider/os_provider.dart';
import 'package:mrbril_portfolio/textstyle.dart';
import 'package:provider/provider.dart';

import 'app_colors.dart';
import 'boot_wrapper.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => OSProvider(),
      child: const PortfolioOSApp(),
    ),
  );
}

/// Root application widget
class PortfolioOSApp extends StatelessWidget {
  const PortfolioOSApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MrBril - Portfolio OS',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: AppColors.bg,
        textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme),
      ),
      home: const BootWrapper(),
    );
  }
}

/// MOBILE SHELL - full adaptive layout for narrow screens
class MobileShell extends StatelessWidget {
  const MobileShell({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Stack(
        children: [
          CustomPaint(
            painter: DesktopBackgroundPainter(),
            child: const SizedBox.expand(),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 80),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 24),
                  ShaderMask(
                    shaderCallback: (b) => const LinearGradient(
                      colors: [AppColors.blue2, AppColors.gold],
                    ).createShader(b),
                    child: Text(
                      'MrBril',
                      style: Textstyle.display(
                        40,
                      ).copyWith(color: Colors.white),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '// Flutter Developer & Educator',
                    style: Textstyle.mono(12, AppColors.blue2),
                  ),
                  const SizedBox(height: 26),

                  /// App launcher grid
                  GridView.count(
                    crossAxisCount: 3,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 1,
                    children: const [
                      _MobileAppTile(
                        emoji: Icon(Icons.person),
                        label: 'About',
                        c1: AppColors.blue,
                        c2: AppColors.cyan,
                      ),
                      _MobileAppTile(
                        emoji: Icon(Icons.folder_copy_outlined),
                        label: 'Works',
                        c1: AppColors.green,
                        c2: AppColors.cyan,
                      ),
                      _MobileAppTile(
                        emoji: Icon(Icons.terminal),
                        label: 'Terminal',
                        c1: AppColors.bg3,
                        c2: AppColors.green,
                      ),
                      _MobileAppTile(
                        emoji: Icon(Icons.contact_mail),
                        label: 'Contact',
                        c1: AppColors.gold,
                        c2: AppColors.red,
                      ),
                      _MobileAppTile(
                        emoji: Icon(Icons.leaderboard),
                        label: 'Skills',
                        c1: AppColors.blue2,
                        c2: AppColors.gold2,
                      ),
                      _MobileAppTile(
                        emoji: Icon(Icons.timeline),
                        label: 'Timeline',
                        c1: AppColors.gold,
                        c2: AppColors.blue,
                      ),
                    ],
                  ),

                  const SizedBox(height: 18),
                  _MobileSection(
                    title: 'sys.info - about',
                    child: _buildMobileAbout(),
                  ),
                  const SizedBox(height: 14),
                  _MobileSection(
                    title: 'tech stack',
                    child: _buildMobileSkills(),
                  ),
                  const SizedBox(height: 14),
                  _MobileSection(
                    title: 'experience',
                    child: _buildMobileTimeline(),
                  ),
                ],
              ),
            ),
          ),

          /// Bottom nav bar
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 64,
              decoration: const BoxDecoration(
                color: AppColors.glass2,
                border: Border(
                  top: BorderSide(color: AppColors.border, width: 0.5),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: const [
                  _MobileNavItem(icon: Icons.info, label: 'About'),
                  _MobileNavItem(
                    icon: Icons.folder_copy_outlined,
                    label: 'Works',
                  ),
                  _MobileNavItem(icon: Icons.contact_mail, label: 'Contact'),
                  _MobileNavItem(icon: Icons.terminal, label: 'Terminal'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileAbout() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.blue, AppColors.gold],
              ),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Center(
              child: Text(
                'B',
                style: Textstyle.display(22).copyWith(color: Colors.white),
              ),
            ),
          ),
          const SizedBox(width: 14),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('MrBrill', style: Textstyle.heading(18)),
              Text(
                'Flutter Dev - Educator',
                style: Textstyle.mono(10, AppColors.blue2),
              ),
            ],
          ),
        ],
      ),
      const SizedBox(height: 14),
      Text(
        'Software engineer specialising in Flutter & Dart. '
        'Passionate about building high-performance apps and '
        'teaching the next generation.',
        style: Textstyle.body(13),
      ),
      const SizedBox(height: 14),
      Row(
        children: [
          Expanded(
            child: StatisticsBox(num: '4+', label: 'Yrs Exp'),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: StatisticsBox(num: '20+', label: 'Students'),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: StatisticsBox(num: '10+', label: 'Projects'),
          ),
        ],
      ),
    ],
  );

  Widget _buildMobileSkills() => Wrap(
    spacing: 8,
    runSpacing: 8,
    children:
        [
              'Dart',
              'Flutter',
              'Flutter Web',
              'Firebase',
              'Provider',
              'REST APIs',
              'UI/UX',
              'Php',
              'Material 3',
              'Git',
            ]
            .map(
              (s) => Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: AppColors.surface2,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.border2, width: 0.5),
                ),
                child: Text(s, style: Textstyle.mono(10, AppColors.text2)),
              ),
            )
            .toList(),
  );

  Widget _buildMobileTimeline() => Column(
    children: const [
      TimelineItem(
        dot: AppColors.gold,
        title: 'Flutter Developer & Lead',
        sub: 'PastPro',
        date: '2023 — Present',
      ),

      TimelineItem(
        dot: AppColors.amber,
        title: 'Sole Developer',
        sub: 'SAE Systems',
        date: '2026',
      ),

      TimelineItem(
        dot: AppColors.amber,
        title: 'Sole Developer',
        sub: 'JOAIM Portal',
        date: '2026',
      ),
      TimelineItem(
        dot: AppColors.amber,
        title: 'Sole Developer',
        sub: 'ATU Guidance and Counselling system',
        date: '2025',
      ),
      TimelineItem(
        dot: AppColors.amber,
        title: 'Lead Developer',
        sub: 'J.O.Agyapong Company Ltd',
        date: '2025',
        last: true,
      ),
    ],
  );
}

class _MobileAppTile extends StatelessWidget {
  final String label;
  final Icon emoji;
  final Color c1, c2;

  const _MobileAppTile({
    required this.emoji,
    required this.label,
    required this.c1,
    required this.c2,
  });

  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: [c1.withOpacity(0.15), c2.withOpacity(0.08)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: AppColors.border, width: 0.5),
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        emoji,
        const SizedBox(height: 6),
        Text(label, style: Textstyle.mono(9, AppColors.text3)),
      ],
    ),
  );
}

class _MobileNavItem extends StatelessWidget {
  final String label;
  final IconData icon;

  const _MobileNavItem({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) => Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Icon(icon, size: 24, color: AppColors.text3),
      const SizedBox(height: 2),
      Text(label, style: Textstyle.mono(8, AppColors.text3)),
    ],
  );
}

class _MobileSection extends StatelessWidget {
  final String title;
  final Widget child;

  const _MobileSection({required this.title, required this.child});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: AppColors.border, width: 0.5),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(title.toUpperCase(), style: Textstyle.label()),
            const SizedBox(width: 10),
            Expanded(child: Container(height: 0.5, color: AppColors.border)),
          ],
        ),
        const SizedBox(height: 14),
        child,
      ],
    ),
  );
}
