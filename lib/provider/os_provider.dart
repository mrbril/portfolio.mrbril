import 'dart:async';

import 'package:flutter/material.dart';

import '../model/window_model.dart';

/// Central OS state, windows, focus, clock, notifications

class OSProvider extends ChangeNotifier {
  final List<WindowModel> _windows = [];
  String? _focusedId;
  int _zCounter = 100;
  String _clock = '';
  Timer? _clockTimer;

  /// Pending notification data
  String notifTitle = '';
  String notifBody  = '';
  bool   showNotif  = false;
  Timer? _notifTimer;

  OSProvider() {
    _startClock();
  }

  List<WindowModel> get windows    => List.unmodifiable(_windows);
  String?          get focusedId  => _focusedId;
  String           get clock      => _clock;

  /// Returns the window on top (last in list = highest z-order)
  WindowModel? get focusedWindow =>
      _windows.where((w) => w.id == _focusedId).firstOrNull;

  bool isOpen(String appId)     => _windows.any((w) => w.appId == appId);
  bool isFocused(String id)     => _focusedId == id;
  bool isMinimized(String id)   => _windows.where((w) => w.id == id).firstOrNull?.minimized ?? false;

  /// Opens an app or focuses/restores it if already open
  void openApp(String appId, String title, Icon icon, Widget content) {
    final existing = _windows.where((w) => w.appId == appId).firstOrNull;
    if (existing != null) {
      existing.minimized ? restore(existing.id) : focus(existing.id);
      return;
    }

    final id = '${appId}_${DateTime.now().millisecondsSinceEpoch}';
    final offset = _windows.length * 32.0;

    _windows.add(WindowModel(
      id: id, appId: appId, title: title, icon: icon, content: content,
      position: Offset(148 + offset, 60 + offset),
      size: _defaultSize(appId),
      zIndex: ++_zCounter,
    ));
    _focusedId = id;
    notifyListeners();
  }

  /// Bring window to front
  void focus(String id) {
    _focusedId = id;
    final w = _windows.where((w) => w.id == id).firstOrNull;
    if (w != null) w.zIndex = ++_zCounter;
    notifyListeners();
  }

  /// Close and remove window
  void close(String id) {
    _windows.removeWhere((w) => w.id == id);
    if (_focusedId == id) {
      _focusedId = _windows.isNotEmpty ? _windows.last.id : null;
    }
    notifyListeners();
  }

  /// Slide window off screen (keeps it in taskbar)
  void minimize(String id) {
    final w = _windows.where((w) => w.id == id).firstOrNull;
    if (w == null) return;
    w.minimized = true;
    if (_focusedId == id) _focusedId = null;
    notifyListeners();
  }

  /// Un-minimize and refocus
  /// brings it back to screen
  void restore(String id) {
    final w = _windows.where((w) => w.id == id).firstOrNull;
    if (w == null) return;
    w.minimized = false;
    focus(id);
  }

  /// Toggle fullscreen within desktop area
  void toggleMaximize(String id) {
    final w = _windows.where((w) => w.id == id).firstOrNull;
    if (w == null) return;
    if (!w.maximized) {
      w.lastPos  = w.position;
      w.lastSize = w.size;
      w.maximized = true;
    } else {
      w.position  = w.lastPos  ?? const Offset(148, 60);
      w.size      = w.lastSize ?? const Size(720, 560);
      w.maximized = false;
    }
    notifyListeners();
  }

  /// Move by delta (drag)
  void moveWindow(String id, Offset delta) {
    final w = _windows.where((w) => w.id == id).firstOrNull;
    if (w == null || w.maximized) return;
    w.position += delta;
    notifyListeners();
  }

  /// Resize, clamped to minimum
  void resizeWindow(String id, Size s) {
    final w = _windows.where((w) => w.id == id).firstOrNull;
    if (w == null) return;
    final min = _minSize(w.appId);
    w.size = Size(s.width.clamp(min.width, 1400), s.height.clamp(min.height, 1000));
    notifyListeners();
  }

  /// Tile all open windows in a grid
  void tileWindows(Size desktop) {
    final visible = _windows.where((w) => !w.minimized).toList();
    if (visible.isEmpty) return;
    const sidebarW = 68.0;
    const taskbarH = 52.0;
    final cols = visible.length <= 2 ? visible.length : 2;
    final rows = (visible.length / cols).ceil();
    final cw = (desktop.width - sidebarW) / cols;
    final ch = (desktop.height - taskbarH) / rows;
    for (int i = 0; i < visible.length; i++) {
      visible[i].maximized = false;
      visible[i].position  = Offset(sidebarW + (i % cols) * cw + 4, (i ~/ cols) * ch + 4);
      visible[i].size      = Size(cw - 8, ch - 8);
    }
    notifyListeners();
  }

  /// Close every open window
  void closeAll() {
    _windows.clear();
    _focusedId = null;
    notifyListeners();
  }

  /// Show a slide-in toast notification
  void notify(String title, String body) {
    notifTitle = title;
    notifBody  = body;
    showNotif  = true;
    notifyListeners();
    _notifTimer?.cancel();
    _notifTimer = Timer(const Duration(seconds: 4), () {
      showNotif = false;
      notifyListeners();
    });
  }

  void _startClock() {
    _updateClock();
    _clockTimer = Timer.periodic(const Duration(seconds: 1), (_) => _updateClock());
  }

  void _updateClock() {
    final n = DateTime.now();
    final h = n.hour.toString().padLeft(2, '0');
    final m = n.minute.toString().padLeft(2, '0');
    final s = n.second.toString().padLeft(2, '0');
    _clock = '$h:$m:$s';
    notifyListeners();
  }

  Size _defaultSize(String appId) {
    return switch (appId) {
      'about'    => const Size(680, 600),
      'projects' => const Size(820, 620),
      'terminal' => const Size(600, 460),
      'contact'  => const Size(520, 640),
      _          => const Size(720, 560),
    };
  }

  Size _minSize(String appId) {
    return switch (appId) {
      'about'    => const Size(420, 360),
      'projects' => const Size(520, 420),
      'terminal' => const Size(380, 260),
      'contact'  => const Size(380, 440),
      _          => const Size(400, 300),
    };
  }

  @override
  void dispose() {
    _clockTimer?.cancel();
    _notifTimer?.cancel();
    super.dispose();
  }
}
