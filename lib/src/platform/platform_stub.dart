import 'dart:typed_data';

/// True when the browser allows full screen on this page, web only.
bool isFullScreenSupported() =>
    throw UnsupportedError('isFullScreenSupported web only');

/// Ask the browser for full screen (from a user gesture), web only.
Future<void> requestFullScreen() =>
    throw UnsupportedError('requestFullScreen web only');

/// Leave full screen, no-op when not full screen, web only.
Future<void> exitFullScreen() =>
    throw UnsupportedError('exitFullScreen web only');

/// True while the document is full screen, web only.
bool isFullScreen() => throw UnsupportedError('isFullScreen web only');

/// The new full screen state on each change, web only.
Stream<bool> get onFullScreenChange =>
    throw UnsupportedError('onFullScreenChange web only');

/// The session storage value of [key], null if none, web only.
///
/// Throws a `SecurityError` when the browser blocks the storage.
String? webSessionStorageGet(String key) =>
    throw UnsupportedError('webSessionStorageGet web only');

/// Set the session storage [key] to [value], web only.
void webSessionStorageSet(String key, String value) =>
    throw UnsupportedError('webSessionStorageSet web only');

/// Remove [key] from the session storage, web only.
void webSessionStorageRemove(String key) =>
    throw UnsupportedError('webSessionStorageRemove web only');

/// The local storage value of [key], null if none, web only.
///
/// Throws a `SecurityError` when the browser blocks the storage.
String? webLocalStorageGet(String key) =>
    throw UnsupportedError('webLocalStorageGet web only');

/// Set the local storage [key] to [value], web only.
void webLocalStorageSet(String key, String value) =>
    throw UnsupportedError('webLocalStorageSet web only');

/// Remove [key] from the local storage, web only.
void webLocalStorageRemove(String key) =>
    throw UnsupportedError('webLocalStorageRemove web only');

/// Navigator language (`en-US`), web only.
String get webNavigatorLanguage =>
    throw UnsupportedError('webNavigatorLanguage web only');

/// Open [uri] in a new tab, web only.
void webOpenInNewTab(Uri uri) {
  throw UnsupportedError('webOpenInNewTab web only');
}

/// Open [uri] in a new window (a popup, from a user gesture), web only.
void webOpenInNewWindow(Uri uri, {int? width, int? height}) {
  throw UnsupportedError('webOpenInNewWindow web only');
}

/// Open [uri] in the current tab, web only.
void webOpenInSameTab(Uri uri) {
  throw UnsupportedError('webOpenInSameTab web only');
}

/// Reload the page, or navigate to [uri] (resolved against the current url,
/// no history entry), web only.
void webReload({Uri? uri}) {
  throw UnsupportedError('webReload() web only');
}

/// An object url (`blob:`) for [bytes], to revoke once used, web only.
String webBlobUrl({required Uint8List bytes, required String mimeType}) =>
    throw UnsupportedError('webBlobUrl web only');
