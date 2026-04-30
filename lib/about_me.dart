import 'package:flutter/material.dart';
import 'package:mrbril_portfolio/textstyle.dart';

import 'app_colors.dart';

class AboutMe extends StatelessWidget {
  const AboutMe({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Avatar + name row
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 84,
                height: 84,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.blue, AppColors.gold],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Center(
                  child: Text(
                    'S',
                    style: Textstyle.display(38).copyWith(color: Colors.white),
                  ),
                ),
              ),
              const SizedBox(width: 22),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Salifu Gebilila', style: Textstyle.display(30)),
                    const SizedBox(height: 3),
                    Text(
                      '// Flutter Developer & Educator',
                      style: Textstyle.mono(12, AppColors.blue2),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Software engineer specialised in Flutter & Dart. '
                      'I build high-performance apps, '
                      'teach the next generation of developers,'
                      ' and solve real-world problems through elegant architecture.',
                      style: Textstyle.body(13),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          /// Stats row
          Row(
            children: const [
              StatisticsBox(num: '4+', label: 'Years Exp'),
              SizedBox(width: 12),
              StatisticsBox(num: '200+', label: 'Students'),
              SizedBox(width: 12),
              StatisticsBox(num: '10+', label: 'Projects'),
              SizedBox(width: 12),
              StatisticsBox(num: '100k+', label: 'Lines of Code'),
            ],
          ),

          const SizedBox(height: 28),
          SectionHeader(title: 'Experience'),
          const SizedBox(height: 14),

          TimelineItem(
            dot: AppColors.gold,
            title: 'J.O.Agyapong Company Ltd.',
            sub: 'Contract Developer',
            date: '2020 — Present',
          ),TimelineItem(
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
          const SizedBox(height: 28),
          SectionHeader(title: 'Tech Stack'),
          const SizedBox(height: 14),

          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: const [
              _Chip('Dart', hl: true),
              _Chip('Flutter', hl: true),
              _Chip('Flutter Web', hl: true),
              _Chip('PHP'),
              _Chip('Firebase', hl: true),
              _Chip('Provider'),
              _Chip('Riverpod'),
              _Chip('REST APIs', hl: true),
              _Chip('UI/UX Design'),
              _Chip('GoRouter', hl: true),
              _Chip('Material 3', hl: true),
              _Chip('Git / GitHub'),
              _Chip('Glassmorphism'),
              _Chip('Vercel'),
            ],
          ),

          const SizedBox(height: 28),
          SectionHeader(title: 'Education'),
          const SizedBox(height: 12),

          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.border2, width: 0.5),
            ),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.blue.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Center(child: Icon(Icons.catching_pokemon)),
                ),
                const SizedBox(width: 14),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'HND. Computer Science',
                      style: Textstyle.body(
                        14,
                        AppColors.text,
                      ).copyWith(fontWeight: FontWeight.w600),
                    ),
                    Text(
                      'Graduated with Second Class Upper Division',
                      style: Textstyle.body(12),
                    ),
                    Text('2017 - 2020', style: Textstyle.mono(10)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.border2, width: 0.5),
            ),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.blue.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Center(child: Icon(Icons.catching_pokemon)),
                ),
                const SizedBox(width: 14),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Victoria College Senior High School',
                      style: Textstyle.body(
                        14,
                        AppColors.text,
                      ).copyWith(fontWeight: FontWeight.w600),
                    ),
                    Text(
                      'Studied Business as course',
                      style: Textstyle.body(12),
                    ),
                    Text('2014 - 2016', style: Textstyle.mono(10)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 10,),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.border2, width: 0.5),
            ),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.blue.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Center(child: Icon(Icons.catching_pokemon)),
                ),
                const SizedBox(width: 14),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Monalisa International School ',
                      style: Textstyle.body(
                        14,
                        AppColors.text,
                      ).copyWith(fontWeight: FontWeight.w600),
                    ),
                    Text('Basic Education-JHS', style: Textstyle.body(12)),
                    Text('Childhood - 2013', style: Textstyle.mono(10)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class StatisticsBox extends StatelessWidget {
  final String num, label;

  const StatisticsBox({super.key, required this.num, required this.label});

  @override
  Widget build(BuildContext context) => Expanded(
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border, width: 0.5),
      ),
      child: Column(
        children: [
          Text(num, style: Textstyle.heading(22)),
          const SizedBox(height: 3),
          Text(label.toUpperCase(), style: Textstyle.label()),
        ],
      ),
    ),
  );
}

class TimelineItem extends StatelessWidget {
  final Color dot;
  final String title, sub, date;
  final bool last;

  const TimelineItem({super.key,
    required this.dot,
    required this.title,
    required this.sub,
    required this.date,
    this.last = false,
  });

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 16),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 9,
              height: 9,
              margin: const EdgeInsets.only(top: 4),
              decoration: BoxDecoration(color: dot, shape: BoxShape.circle),
            ),
            if (!last) Container(width: 1, height: 52, color: AppColors.border),
          ],
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Textstyle.body(
                  13,
                  AppColors.text,
                ).copyWith(fontWeight: FontWeight.w600, height: 1.4),
              ),
              Text(sub, style: Textstyle.body(12)),
              Text(date, style: Textstyle.mono(10)),
            ],
          ),
        ),
      ],
    ),
  );
}

class SectionHeader extends StatelessWidget {
  final String title;

  const SectionHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Text(
        title.toUpperCase(),
        style: Textstyle.label().copyWith(letterSpacing: 2.5),
      ),
      const SizedBox(width: 12),
      Expanded(child: Container(height: 0.5, color: AppColors.border)),
    ],
  );
}

class _Chip extends StatefulWidget {
  final String label;
  final bool hl;

  const _Chip(this.label, {this.hl = false});

  @override
  State<_Chip> createState() => _ChipState();
}

class _ChipState extends State<_Chip> {
  bool _hov = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hov = true),
      onExit: (_) => setState(() => _hov = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
        decoration: BoxDecoration(
          color: widget.hl || _hov
              ? AppColors.gold.withOpacity(0.10)
              : AppColors.surface2,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: widget.hl || _hov
                ? AppColors.gold.withOpacity(0.4)
                : AppColors.border2,
            width: 0.5,
          ),
        ),
        child: Text(
          widget.label,
          style: Textstyle.mono(
            10,
            widget.hl || _hov ? AppColors.gold2 : AppColors.text2,
          ),
        ),
      ),
    );
  }
}
