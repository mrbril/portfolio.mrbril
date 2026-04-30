import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mrbril_portfolio/about_me.dart';
import 'package:mrbril_portfolio/projects.dart';
import 'package:mrbril_portfolio/provider/os_provider.dart';
import 'package:mrbril_portfolio/textstyle.dart';
import 'package:provider/provider.dart';

import 'app_colors.dart';
import 'contact.dart';

class TerminalApp extends StatefulWidget {
  const TerminalApp({super.key});

  @override
  State<TerminalApp> createState() => _TerminalAppState();
}

class _TerminalAppState extends State<TerminalApp> {
  final _ctrl = TextEditingController();
  final _scroll = ScrollController();
  final _focus = FocusNode();
  final List<_TermLine> _lines = [];
  final List<String> _history = [];
  int _histIdx = -1;

  @override
  void initState() {
    super.initState();
    _boot();
  }

  void _boot() {
    _add('  ____            __  ____     _ _  ', _TermStyle.accent);
    _add(' |  _ \\ ___  _ __/ /_| __ )  _(_) |_', _TermStyle.accent);
    _add(' | |_) / _ \\| \'__| \'_ \\___ \\ / / | __|', _TermStyle.accent);
    _add(' |  __/ (_) | |  | |_) |__) | | | | |_', _TermStyle.accent);
    _add(' |_|   \\___/|_|  |_.__/____/|_|_|\\__|', _TermStyle.accent);
    _add('', _TermStyle.dim);
    _add('Mr.Bril Terminal v1.0  -  Salifu Gebilila', _TermStyle.info);
    _add('Type \'help\' for available commands.', _TermStyle.normal);
    _add('', _TermStyle.dim);
  }

  void _add(String text, _TermStyle style) =>
      setState(() => _lines.add(_TermLine(text, style)));

  void _scrollEnd() => WidgetsBinding.instance.addPostFrameCallback((_) {
    if (_scroll.hasClients) _scroll.jumpTo(_scroll.position.maxScrollExtent);
  });

  void _submit() {
    final raw = _ctrl.text.trim();
    _ctrl.clear();
    if (raw.isEmpty) return;
    _history.insert(0, raw);
    _histIdx = -1;
    _add('mrbril@brillsinnovation.com:~\$ $raw', _TermStyle.cmd);
    _run(raw);
    _scrollEnd();
  }

  void _run(String raw) {
    final parts = raw.toLowerCase().trim().split(' ');
    final cmd = parts[0];
    final args = parts.sublist(1);

    switch (cmd) {
      case 'help':
        _add('', _TermStyle.dim);
        _add('Available commands:', _TermStyle.info);
        _add('  ls               - list projects', _TermStyle.normal);
        _add('  cat about.txt    - display bio', _TermStyle.normal);
        _add('  cat skills.txt   - list tech stack', _TermStyle.normal);
        _add('  cat contact.txt  - contact info', _TermStyle.normal);
        _add(
          '  open <app>          - about . projects . contact',
          _TermStyle.normal,
        );
        _add('  whoami           — identity', _TermStyle.normal);
        _add('  date             — current date/time', _TermStyle.normal);
        _add('  neofetch         — system info', _TermStyle.normal);
        _add('  clear            — clear terminal', _TermStyle.normal);
        _add('  exit             — close terminal', _TermStyle.normal);
        _add('', _TermStyle.dim);
        _add('  Try: flutter doctor  or  git log', _TermStyle.dim);
        _add('', _TermStyle.dim);

      case 'ls':
        _add('', _TermStyle.dim);
        _add('drwxr-xr-x  projects/', _TermStyle.info);
        _add(
          '  01_PastPro/        — Exam Preparation Platform',
          _TermStyle.normal,
        );
        _add('  02_BCodeAcademy/   — coding bootcamp', _TermStyle.normal);
        _add(
          '  03_SAESystems/     — System for Saudi Arabia Embassy(Ghana),DBA Madoors',
          _TermStyle.normal,
        );
        _add(
          '  04_PortfolioOS/       — this site (you are here)',
          _TermStyle.normal,
        );
        _add(
          '  05_JOAIM_Portal/   — Customer service and internal messaging app for J.O. Agyapong Com. Ltd',
          _TermStyle.normal,
        );
        _add(
          '  06_GSIS/           — Ghana Imigration Service System(Private contracted)',
          _TermStyle.normal,
        );
        _add(
          '  07_ATU-GAC/           — Guidance and Counselling system for Accra Technical University',
          _TermStyle.normal,
        );
        _add(
          '  08_Lift-Designs/           — System to manage a printing press(Lift Designs Multimedia concept)',
          _TermStyle.normal,
        );
        _add(
          '  09_XR-Academy/           — System to manage XR football Academy',
          _TermStyle.normal,
        );
        _add(
          '  010_JO-Payroll/           — Payroll System for J.O.Agyapong Company Ltd',
          _TermStyle.normal,
        );

        _add('', _TermStyle.dim);

      case 'cat':
        if (args.isEmpty) {
          _add('cat: missing operand', _TermStyle.err);
        } else if (args[0] == 'about.txt') {
          _add('', _TermStyle.dim);
          _add('name:    Salifu Gebilila Alias MrBril', _TermStyle.info);
          _add('role:    Flutter Developer & Educator', _TermStyle.normal);
          _add('stack:   Dart / Flutter', _TermStyle.normal);
          _add('exp:     4+ years', _TermStyle.normal);
          _add('loc:     Remote / Worldwide', _TermStyle.normal);
          _add('status:  Available for projects', _TermStyle.accent);
          _add('', _TermStyle.dim);
        } else if (args[0] == 'skills.txt') {
          _add('', _TermStyle.dim);
          _add('[ PRIMARY ]', _TermStyle.accent);
          _add('  Dart                       95%', _TermStyle.normal);
          _add('  Flutter                    95%', _TermStyle.normal);
          _add('  Flutter Web                88%', _TermStyle.normal);
          _add('', _TermStyle.dim);
          _add('[ SECONDARY ]', _TermStyle.info);
          _add('  PHP                        75%', _TermStyle.normal);
          _add('  Firebase                   85%', _TermStyle.normal);
          _add('  UI/UX Design               78%', _TermStyle.normal);
          _add('', _TermStyle.dim);
          _add('[ TOOLS ]', _TermStyle.dim);
          _add('  Git  Supabase  Postgres  Material 3', _TermStyle.normal);
          _add('', _TermStyle.dim);
        } else if (args[0] == 'contact.txt') {
          _add('', _TermStyle.dim);
          _add('email:    mrbril@brillsinnovation.com', _TermStyle.info);
          _add('github:   https://github.com/mrbril', _TermStyle.normal);
          _add(
            'linkedin: https://www.linkedin.com/in/salifu-gebilila-041118137/',
            _TermStyle.normal,
          );
          _add('', _TermStyle.dim);
        } else {
          _add('cat: ${args[0]}: No such file', _TermStyle.err);
          _add('Hint: about.txt · skills.txt · contact.txt', _TermStyle.dim);
        }

      case 'open':
        final app = args.isNotEmpty ? args[0] : '';
        final valid = ['about', 'projects', 'contact'];
        if (valid.contains(app)) {
          _add('Launching $app...', _TermStyle.info);
          Future.delayed(const Duration(milliseconds: 350), () {
            if (!mounted) return;
            final os = context.read<OSProvider>();
            if (app == 'about') {
              os.openApp(
                'about',
                'sys.info - about.txt',
                Icon(Icons.info),
                const AboutMe(),
              );
            }
            if (app == 'projects') {
              os.openApp(
                'projects',
                'sys.explorer - works',
                Icon(Icons.folder_copy_outlined),
                const ProjectsApp(),
              );
            }
            if (app == 'contact') {
              os.openApp(
                'contact',
                'sys.mail - contact',
                Icon(Icons.contact_mail),
                const ContactApp(),
              );
            }
          });
        } else {
          _add('open: unknown app "${args.join(' ')}"', _TermStyle.err);
          _add('Available: about · projects · contact', _TermStyle.dim);
        }

      case 'whoami':
        _add('mrbril - software engineer, educator, builder', _TermStyle.info);

      case 'date':
        _add(DateTime.now().toString(), _TermStyle.normal);

      case 'clear':
        setState(() => _lines.clear());
        return;

      case 'exit':
        _add('Closing terminal...', _TermStyle.dim);
        Future.delayed(const Duration(milliseconds: 600), () {
          if (!mounted) return;
          final os = context.read<OSProvider>();
          final win = os.windows
              .where((w) => w.appId == 'terminal')
              .firstOrNull;
          if (win != null) os.close(win.id);
        });

      case 'neofetch':
        _add('', _TermStyle.dim);
        _add('       ⬡⬡⬡⬡⬡     mrbril@portfolio', _TermStyle.accent);
        _add('      ⬡     ⬡    OS:    Portfolio OS 1.0', _TermStyle.accent);
        _add('     ⬡  ●●  ⬡   Shell: sys.terminal', _TermStyle.accent);
        _add('      ⬡     ⬡    Lang:  Dart / Flutter', _TermStyle.accent);
        _add('       ⬡⬡⬡⬡⬡     Theme: Navy + Gold', _TermStyle.accent);
        _add('                  Font:  Space Mono + Syne', _TermStyle.normal);
        _add('                  Stack: Flutter Web', _TermStyle.normal);
        _add('', _TermStyle.dim);

      case 'flutter':
        if (args.isNotEmpty && args[0] == 'doctor') {
          _add('', _TermStyle.dim);
          _add('Doctor summary:', _TermStyle.info);
          _add('[✓] Flutter (Channel stable, 3.x)', _TermStyle.accent);
          _add('[✓] Dart SDK: 3.3', _TermStyle.accent);
          _add('[✓] Chrome (web)', _TermStyle.accent);
          _add('[✓] Android Studio', _TermStyle.accent);
          _add('• No issues found!', _TermStyle.info);
          _add('', _TermStyle.dim);
        } else {
          _add('flutter: unknown command. Try: flutter doctor', _TermStyle.err);
        }

      case 'git':
        if (args.isNotEmpty && args[0] == 'log') {
          _add('', _TermStyle.dim);
          _add(
            'a7f3c2e (HEAD) feat: Portfolio OS v2 — navy + gold',
            _TermStyle.accent,
          );
          _add('b92d1a4 fix: responsive mobile shell', _TermStyle.normal);
          _add(
            'c441e9f feat: interactive terminal with history',
            _TermStyle.normal,
          );
          _add(
            'd33b0c1 style: glassmorphic sidebar redesign',
            _TermStyle.normal,
          );
          _add('e001f22 chore: initial commit', _TermStyle.dim);
          _add('', _TermStyle.dim);
        } else {
          _add('git: unknown subcommand. Try: git log', _TermStyle.err);
        }

      case 'sudo':
        if (args.join(' ') == 'make-coffee') {
          _add('[sudo] password for mrbril: ••••••••', _TermStyle.normal);
          Future.delayed(const Duration(milliseconds: 900), () {
            _add('Brewing... done! Enjoy your coffee.', _TermStyle.accent);
            _scrollEnd();
          });
        } else if (args.join(' ') == 'rm -rf /') {
          _add('Nice try. Portfolio is read-only.', _TermStyle.err);
        } else {
          _add('sudo: command not found', _TermStyle.err);
        }

      default:
        _add('bash: $cmd: command not found', _TermStyle.err);
        _add("Type 'help' for available commands.", _TermStyle.dim);
    }
    _add('', _TermStyle.dim);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF030810),
      child: Column(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => _focus.requestFocus(),
              child: ListView.builder(
                controller: _scroll,
                padding: const EdgeInsets.all(16),
                itemCount: _lines.length,
                itemBuilder: (_, i) => _TermLineWidget(line: _lines[i]),
              ),
            ),
          ),
          Container(height: 1, color: AppColors.border),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            child: Row(
              children: [
                Text(
                  'mrbril@portfolio:~\$  ',
                  style: Textstyle.mono(12, AppColors.green),
                ),
                Expanded(
                  child: RawKeyboardListener(
                    focusNode: FocusNode(),
                    onKey: (event) {
                      if (event is! RawKeyDownEvent) return;
                      if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
                        if (_histIdx < _history.length - 1) {
                          _histIdx++;
                          _ctrl.text = _history[_histIdx];
                          _ctrl.selection = TextSelection.collapsed(
                            offset: _ctrl.text.length,
                          );
                        }
                      } else if (event.logicalKey ==
                          LogicalKeyboardKey.arrowDown) {
                        if (_histIdx > 0) {
                          _histIdx--;
                          _ctrl.text = _history[_histIdx];
                        } else {
                          _histIdx = -1;
                          _ctrl.clear();
                        }
                        _ctrl.selection = TextSelection.collapsed(
                          offset: _ctrl.text.length,
                        );
                      }
                    },
                    child: TextField(
                      controller: _ctrl,
                      focusNode: _focus,
                      autofocus: true,
                      style: Textstyle.mono(12, AppColors.text),
                      cursorColor: AppColors.green,
                      decoration: const InputDecoration(
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                        border: InputBorder.none,
                        hintText: 'type a command...',
                        hintStyle: TextStyle(
                          fontFamily: 'Space Mono',
                          fontSize: 12,
                          color: Color(0xFF2A3D55),
                        ),
                      ),
                      onSubmitted: (_) {
                        _submit();
                        _focus.requestFocus();
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    _scroll.dispose();
    _focus.dispose();
    super.dispose();
  }
}

enum _TermStyle { normal, cmd, err, info, accent, dim }

class _TermLine {
  final String text;
  final _TermStyle style;

  const _TermLine(this.text, this.style);
}

class _TermLineWidget extends StatelessWidget {
  final _TermLine line;

  const _TermLineWidget({required this.line});

  Color get _color => switch (line.style) {
    _TermStyle.cmd => AppColors.green,
    _TermStyle.err => AppColors.red,
    _TermStyle.info => AppColors.cyan,
    _TermStyle.accent => AppColors.gold2,
    _TermStyle.dim => AppColors.text3,
    _TermStyle.normal => AppColors.text2,
  };

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 1),
    child: Text(
      line.text,
      style: Textstyle.mono(12, _color).copyWith(height: 1.7),
    ),
  );
}
