import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

class Textstyle {
  static TextStyle display(double sz) => GoogleFonts.syne(
    fontSize: sz, fontWeight: FontWeight.w800,
    color: AppColors.text, letterSpacing: -1,
  );
  static TextStyle heading(double sz, [Color? c]) => GoogleFonts.syne(
    fontSize: sz, fontWeight: FontWeight.w700, color: c ?? AppColors.text,
  );
  static TextStyle body(double sz, [Color? c]) => GoogleFonts.inter(
    fontSize: sz, color: c ?? AppColors.text2, height: 1.75,
  );
  static TextStyle mono(double sz, [Color? c]) => GoogleFonts.spaceMono(
    fontSize: sz, color: c ?? AppColors.text3,
  );
  static TextStyle label() => GoogleFonts.spaceMono(
    fontSize: 9, color: AppColors.text3, letterSpacing: 2,
  );
}