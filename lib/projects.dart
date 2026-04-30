import 'package:flutter/material.dart';
import 'package:mrbril_portfolio/textstyle.dart';

import 'app_colors.dart';

class ProjectsApp extends StatelessWidget {
  const ProjectsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(26),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Works & Projects', style: Textstyle.heading(22)),
          const SizedBox(height: 4),
          Text('Projects  -  Flutter, Dart, UI/UX', style: Textstyle.mono(11)),
          const SizedBox(height: 20),

          /// Featured full-width card
          _ProjectCard(
            num: '01',
            tag: 'Platform',
            tagColor: AppColors.cyan,
            title: 'PastPro',
            desc:
                'A comprehensive exam preparation platform. Delivers personalised study '
                'plans, past-question banks, performance analytics, and adaptive quizzes. Architected with a scalable backend and real-time Firebase sync.',
            chips: const [
              'Flutter',
              'Dart',
              'Firebase',

              'Provider',
              'REST API',
            ],
            accent: AppColors.blue,
            featured: true,
          ),
          const SizedBox(height: 14),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _ProjectCard(
                  num: '02',
                  tag: 'Education',
                  tagColor: AppColors.green,
                  title: 'BCode Academy',
                  desc:
                      'Flutter & Dart bootcamp platform. Structured learning paths, live coding sessions, and project-based modules. 200+ students trained.',
                  chips: const [
                    'Flutter',
                    'Firebase',
                    'Photoshop',
                    'Material 3',
                  ],
                  accent: AppColors.green,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: _ProjectCard(
                  num: '03',
                  tag: 'Engineering',
                  tagColor: AppColors.amber,
                  title: 'SAE Systems',
                  desc:
                      'System to manage activities of doors for a new Saudi Arabia Embassy in Ghana- contracted by DBA Madoors',
                  chips: const ['Flutter', 'Dart', 'PHP', 'RestApi'],
                  accent: AppColors.amber,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _ProjectCard(
                  num: '04',
                  tag: 'Education',
                  tagColor: AppColors.green,
                  title: 'ATU-GAC',
                  desc:
                      'Guidance and Counselling System for Accra Technical University.',
                  chips: const [
                    'Flutter',
                    'PHP',
                    'MYSQL',
                    'Websockets',
                    'Material 3',
                  ],
                  accent: AppColors.green,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: _ProjectCard(
                  num: '05',
                  tag: 'Engineering',
                  tagColor: AppColors.amber,
                  title: 'SAE Systems',
                  desc:
                      'System to manage activities of door installations for a new Saudi Arabia Embassy in Ghana- contracted by DBA Madoors',
                  chips: const ['Flutter', 'Dart', 'PHP', 'RestApi'],
                  accent: AppColors.amber,
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          /// This site card
          _ProjectCard(
            num: '06',
            tag: 'This Site',
            tagColor: AppColors.gold,
            title: 'Portfolio OS',
            desc:
                'The desktop OS you are exploring. Built in Flutter Web - multi-window management, drag & resize, working terminal, glassmorphic sidebar, gold + blue theme, and full mobile adaptive UI.',
            chips: const [
              'Flutter Web',
              'Dart',
              'Provider',
              'flutter_animate',
              'google_fonts',
              'Material 3',
            ],
            accent: AppColors.gold,
            featured: true,
          ),
        ],
      ),
    );
  }
}

class _ProjectCard extends StatefulWidget {
  final String num, tag, title, desc;
  final Color tagColor, accent;
  final List<String> chips;
  final bool featured;

  const _ProjectCard({
    required this.num,
    required this.tag,
    required this.title,
    required this.desc,
    required this.chips,
    required this.tagColor,
    required this.accent,
    this.featured = false,
  });

  @override
  State<_ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<_ProjectCard> {
  bool _hov = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hov = true),
      onExit: (_) => setState(() => _hov = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        transform: Matrix4.translationValues(0, _hov ? -3 : 0, 0),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: _hov ? widget.accent.withOpacity(0.07) : AppColors.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: widget.featured
                ? widget.accent.withOpacity(0.35)
                : (_hov ? widget.accent.withOpacity(0.3) : AppColors.border),
            width: 0.5,
          ),
          boxShadow: _hov
              ? [
                  BoxShadow(
                    color: widget.accent.withOpacity(0.12),
                    blurRadius: 20,
                  ),
                ]
              : [],
        ),
        child: Stack(
          children: [
            /// Background number watermark
            Positioned(
              right: 0,
              top: -4,
              child: Text(
                widget.num,
                style: Textstyle.display(52).copyWith(
                  color: Colors.white.withOpacity(0.03),
                  letterSpacing: 0,
                ),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Tag pill
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: widget.tagColor.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: widget.tagColor.withOpacity(0.28),
                      width: 0.5,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 5,
                        height: 5,
                        margin: const EdgeInsets.only(right: 5),
                        decoration: BoxDecoration(
                          color: widget.tagColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                      Text(
                        widget.tag,
                        style: Textstyle.mono(
                          9,
                          widget.tagColor,
                        ).copyWith(letterSpacing: 0.5),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Text(widget.title, style: Textstyle.heading(18)),
                const SizedBox(height: 6),
                Text(widget.desc, style: Textstyle.body(12)),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: widget.chips
                      .map(
                        (c) => Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.surface2,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            c,
                            style: Textstyle.mono(9, AppColors.text3),
                          ),
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    _ProjBtn(
                      label:  ' Private',
                      primary: true,
                      accent: widget.accent,
                    ),
                    const SizedBox(width: 8),
                    //_ProjBtn(label: 'GitHub', accent: widget.accent),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ProjBtn extends StatefulWidget {
  final String label;
  final bool primary;
  final Color accent;

  const _ProjBtn({
    required this.label,
    this.primary = false,
    required this.accent,
  });

  @override
  State<_ProjBtn> createState() => _ProjBtnState();
}

class _ProjBtnState extends State<_ProjBtn> {
  bool _hov = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hov = true),
      onExit: (_) => setState(() => _hov = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 7),
        decoration: BoxDecoration(
          color: widget.primary
              ? widget.accent.withOpacity(_hov ? 0.22 : 0.15)
              : (_hov ? AppColors.surface2 : AppColors.surface),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: widget.primary
                ? widget.accent.withOpacity(0.5)
                : AppColors.border2,
            width: 0.5,
          ),
        ),
        child: Text(
          widget.label,
          style: Textstyle.mono(
            10,
            widget.primary ? widget.accent : AppColors.text2,
          ),
        ),
      ),
    );
  }
}
