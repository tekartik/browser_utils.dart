import 'package:web/web.dart' as web;

/// The session storage value of [key], null if none.
///
/// Throws a `SecurityError` when the browser blocks the storage.
String? webSessionStorageGet(String key) {
  return web.window.sessionStorage.getItem(key);
}

/// Set the session storage [key] to [value].
void webSessionStorageSet(String key, String value) {
  web.window.sessionStorage.setItem(key, value);
}

/// Remove [key] from the session storage.
void webSessionStorageRemove(String key) {
  web.window.sessionStorage.removeItem(key);
}

/// Set the local storage [key] to [value].
void webLocalStorageSet(String key, String value) =>
    web.window.localStorage.setItem(key, value);

/// The local storage value of [key], null if none.
///
/// Throws a `SecurityError` when the browser blocks the storage.
String? webLocalStorageGet(String key) => web.window.localStorage.getItem(key);

/// Remove [key] from the local storage
void webLocalStorageRemove(String key) {
  web.window.localStorage.removeItem(key);
}
