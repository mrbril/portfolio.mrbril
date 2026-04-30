import 'package:flutter/material.dart';
import 'package:mrbril_portfolio/provider/os_provider.dart';
import 'package:mrbril_portfolio/textstyle.dart';
import 'package:provider/provider.dart';

import 'app_colors.dart';

/// CONTACT- form - social links

class ContactApp extends StatefulWidget {
  const ContactApp({super.key});

  @override
  State<ContactApp> createState() => _ContactAppState();
}

class _ContactAppState extends State<ContactApp> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _subject = TextEditingController();
  final _msg = TextEditingController();
  bool _sent = false;

  void _send() {
    if (_name.text.isEmpty || _email.text.isEmpty || _msg.text.isEmpty) {
      context.read<OSProvider>().notify(
        'Missing fields',
        'Please fill in name, email and message.',
      );
      return;
    }
    setState(() => _sent = true);
    context.read<OSProvider>().notify(
      'Message sent!',
      'Thanks ${_name.text}, I\'ll reply within 24 h.',
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Let's Build Something.", style: Textstyle.heading(24)),
          const SizedBox(height: 8),
          Text(
            'Open for freelance projects, collaborations, and interesting conversations. Average response time: <24 h.',
            style: Textstyle.body(13),
          ),
          const SizedBox(height: 28),

          if (_sent) ...[
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.green.withOpacity(0.08),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: AppColors.green.withOpacity(0.3),
                  width: 0.5,
                ),
              ),
              child: Row(
                children: [
                  Icon(Icons.check,size: 28,),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Message sent!',
                          style: Textstyle.heading(16, AppColors.green),
                        ),
                        Text(
                          'I will get back to you as soon as possible.',
                          style: Textstyle.body(13),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            TextButton(
              onPressed: () => setState(() {
                _sent = false;
                _name.clear();
                _email.clear();
                _subject.clear();
                _msg.clear();
              }),
              child: Text(
                'Send another message',
                style: Textstyle.mono(11, AppColors.gold2),
              ),
            ),
          ] else ...[
            _Field(label: 'Name', ctrl: _name, hint: 'Your name'),
            const SizedBox(height: 14),
            _Field(label: 'Email', ctrl: _email, hint: 'yourname@email.com'),
            const SizedBox(height: 14),
            _Field(
              label: 'Subject',
              ctrl: _subject,
              hint: 'Project idea, collaboration...',
            ),
            const SizedBox(height: 14),
            _Field(
              label: 'Message',
              ctrl: _msg,
              hint: 'Tell me about your project...',
              lines: 5,
            ),
            const SizedBox(height: 20),

            GestureDetector(
              onTap: _send,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 28,
                  vertical: 13,
                ),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.blue, AppColors.gold],
                  ),
                  borderRadius: BorderRadius.circular(11),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.gold.withOpacity(0.2),
                      blurRadius: 20,
                    ),
                  ],
                ),
                child: Text(
                  'Send Message ',
                  style: Textstyle.heading(
                    14,
                    Colors.white,
                  ).copyWith(letterSpacing: 0.4),
                ),
              ),
            ),
          ],

          const SizedBox(height: 28),

          Text("Or find me on.", style: Textstyle.heading(24)),
          const SizedBox(height: 14),

          _SocialRow(
            icon: Icon(Icons.device_hub),
            platform: 'GitHub',
            value: 'github.com/mrbril',
            color: AppColors.text2,
          ),
          const SizedBox(height: 10),
          _SocialRow(
            icon: Icon(Icons.contact_mail),
            platform: 'Email',
            value: 'mrbril@brillsinnovation.com',
            color: AppColors.blue2,
          ),
          const SizedBox(height: 10),
          _SocialRow(
            icon: Icon(Icons.link),
            platform: 'LinkedIn',
            value: 'https://www.linkedin.com/in/salifu-gebilila-041118137/',
            color: const Color(0xFF0A66C2),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _subject.dispose();
    _msg.dispose();
    super.dispose();
  }
}

///the fields,socials
class _Field extends StatelessWidget {
  final String label, hint;
  final TextEditingController ctrl;
  final int lines;

  const _Field({
    required this.label,
    required this.hint,
    required this.ctrl,
    this.lines = 1,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label.toUpperCase(), style: Textstyle.label()),
        const SizedBox(height: 5),
        Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(9),
            border: Border.all(color: AppColors.border2, width: 0.5),
          ),
          child: TextField(
            controller: ctrl,
            maxLines: lines,
            style: Textstyle.body(13, AppColors.text),
            decoration: InputDecoration(
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 11,
              ),
              border: InputBorder.none,
              hintText: hint,
              hintStyle: Textstyle.body(13),
            ),
          ),
        ),
      ],
    );
  }
}

class _SocialRow extends StatefulWidget {
  final String  platform, value;final Icon icon;
  final Color color;

  const _SocialRow({
    required this.icon,
    required this.platform,
    required this.value,
    required this.color,
  });

  @override
  State<_SocialRow> createState() => _SocialRowState();
}

class _SocialRowState extends State<_SocialRow> {
  bool _hov = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hov = true),
      onExit: (_) => setState(() => _hov = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: _hov ? AppColors.surface2 : AppColors.surface,
          borderRadius: BorderRadius.circular(11),
          border: Border.all(
            color: _hov ? widget.color.withOpacity(0.35) : AppColors.border,
            width: 0.5,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: widget.color.withOpacity(0.12),
                borderRadius: BorderRadius.circular(9),
                border: Border.all(
                  color: widget.color.withOpacity(0.2),
                  width: 0.5,
                ),
              ),
              child: Center(
                child: widget.icon,
              ),
            ),
            const SizedBox(width: 14),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.platform,
                  style: Textstyle.body(
                    13,
                    AppColors.text,
                  ).copyWith(fontWeight: FontWeight.w600, height: 1.3),
                ),
                Text(widget.value, style: Textstyle.mono(11)),
              ],
            ),
            const Spacer(),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 12,
              color: _hov ? widget.color : AppColors.text3,
            ),
          ],
        ),
      ),
    );
  }
}
