import 'dart:ui' show Color;

import 'package:web/web.dart' as web;

String? _current;

/// Sets the color the browser shows around the app: the page background,
/// which shows behind the phone's status bar when the site is added to the
/// home screen, and the `theme-color` used by the browser's own bars.
void setWebChromeColor(Color color) {
  final css = _toCss(color);
  if (css == _current) return;
  _current = css;

  final root = web.document.documentElement as web.HTMLElement?;
  root?.style.backgroundColor = css;
  final body = web.document.body;
  body?.style.backgroundColor = css;
  // The splash screen's background image would otherwise cover the color.
  body?.style.backgroundImage = 'none';

  final metas = web.document.querySelectorAll('meta[name="theme-color"]');
  for (var i = 0; i < metas.length; i++) {
    final meta = metas.item(i) as web.Element?;
    meta?.setAttribute('content', css);
  }
}

String _toCss(Color c) {
  String hex(double v) =>
      (v * 255).round().clamp(0, 255).toRadixString(16).padLeft(2, '0');
  return '#${hex(c.r)}${hex(c.g)}${hex(c.b)}';
}
