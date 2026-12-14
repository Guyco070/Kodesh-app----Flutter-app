import 'dart:async';
import 'dart:js_interop';

import 'package:web/web.dart' as web;

/// `Intl.DateTimeFormat`, to read the browser's time zone.
@JS('Intl.DateTimeFormat')
extension type _DateTimeFormat._(JSObject _) implements JSObject {
  external factory _DateTimeFormat();
  external _ResolvedOptions resolvedOptions();
}

extension type _ResolvedOptions._(JSObject _) implements JSObject {
  external String? get timeZone;
}

/// Asks the browser for the device's position and time zone. Returns null
/// when the user refuses or the position cannot be found.
///
/// Uses `package:web` (not `dart:html`) so it also works in the WebAssembly
/// build.
Future<({double lat, double lng, String tzid})?> requestGeolocation() {
  final completer = Completer<({double lat, double lng, String tzid})?>();
  try {
    web.window.navigator.geolocation.getCurrentPosition(
      ((web.GeolocationPosition pos) {
        if (completer.isCompleted) return;
        String tzid;
        try {
          tzid = _DateTimeFormat().resolvedOptions().timeZone ?? 'UTC';
        } catch (_) {
          tzid = 'UTC';
        }
        completer.complete((
          lat: pos.coords.latitude,
          lng: pos.coords.longitude,
          tzid: tzid,
        ));
      }).toJS,
      ((web.GeolocationPositionError _) {
        if (!completer.isCompleted) completer.complete(null);
      }).toJS,
    );
  } catch (_) {
    if (!completer.isCompleted) completer.complete(null);
  }
  return completer.future;
}
