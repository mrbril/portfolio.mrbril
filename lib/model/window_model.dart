import 'package:flutter/material.dart';

class WindowModel {
  final String id;
  final String appId;
  final String title;
  final Icon icon;
  Widget content;
  Offset position;
  Size size;
  bool minimized;
  bool maximized;
  Offset? lastPos;
  Size? lastSize;
  int zIndex;

  WindowModel({
    required this.id,
    required this.appId,
    required this.title,
    required this.icon,
    required this.content,
    this.position = const Offset(120, 70),
    this.size = const Size(720, 560),
    this.minimized = false,
    this.maximized = false,
    this.zIndex = 100,
  });
}
