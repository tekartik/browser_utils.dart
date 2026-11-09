# tekartik_browser_utils

Small helpers for Dart web apps, on top of `package:web` (dart2js and
dart2wasm, Flutter web included): local and session storage, opening and
reloading pages, full screen, the navigator language, blob urls, the url
arguments, loading a javascript file or a stylesheet at runtime, and a `print`
that also writes in the page.

## Getting started

The package is not on pub.dev, add it as a git dependency:

```yaml
dependencies:
  tekartik_browser_utils:
    git:
      url: https://github.com/tekartik/browser_utils.dart
```

Then, in web code:

```dart
import 'package:tekartik_browser_utils/css_utils.dart';
import 'package:tekartik_browser_utils/js_loader_utils.dart';
import 'package:tekartik_browser_utils/storage_utils.dart';

Future<void> main() async {
  // Remember a value across reloads.
  var count = int.tryParse(webLocalStorageGet('visit_count') ?? '') ?? 0;
  webLocalStorageSet('visit_count', '${count + 1}');

  // Load a stylesheet and a script, completes once loaded (throws if not).
  await loadStylesheet('style.css');
  await loadJavascriptScript('my_lib.js');
}
```

## Platforms

Web only. The libraries marked "stub" below compile everywhere (VM, Flutter
mobile and desktop) and throw `UnsupportedError('<name> web only')` when
called off the web: guard shared code with `kDartIsWeb` from
`package:tekartik_common_utils/env_utils.dart`. The others import
`package:web` and must only be imported from web code.

| Import | What | Off the web |
|---|---|---|
| `storage_utils.dart` | `webLocalStorageGet/Set/Remove`, `webSessionStorageGet/Set/Remove` | stub |
| `window_utils.dart` | `webOpenInNewTab`, `webOpenInNewWindow`, `webOpenInSameTab`, `webReload` | stub |
| `full_screen_utils.dart` | `requestFullScreen`, `exitFullScreen`, `isFullScreen`, `isFullScreenSupported`, `onFullScreenChange` | stub |
| `language_utils.dart` | `webNavigatorLanguage` | stub |
| `blob_utils.dart` | `webBlobUrl` | stub |
| `universal_print.dart` | `print` also written in a `<pre id="output">` of the page | plain `print` |
| `js_loader_utils.dart` | `loadJavascriptScript`, `JavascriptScriptLoader` (load once) | web only |
| `css_utils.dart` | `loadStylesheet`, `StylesheetLoader` (load once) | web only |
| `location_info_utils.dart`, `arguments_option.dart` | `locationInfo` (host, path, url arguments), `ArgumentsOption` | web only |
| `console_utils.dart` | `printError` to the browser console | web only |

`element_utils.dart`, `js_map.dart` and `browser_utils_import.dart` are
deprecated (`dart:html`, `package:js`, not wasm compatible): use
`package:web` instead.

## Common pitfalls

* Storage: `localStorage` and `sessionStorage` throw a `SecurityError` when
  the browser blocks them (sandboxed iframe, some privacy settings); the
  helpers let it through, catch it if the page must work without storage.
* `loadJavascriptScript` and `loadStylesheet` add a new tag at each call:
  use a top-level `JavascriptScriptLoader`/`StylesheetLoader` to load once. A
  failed load leaves its tag in the head and the loader tries again on the
  next `load()`.
* Full screen and popups (`webOpenInNewWindow`) only work from a user
  gesture (a click handler).
* Revoke a `webBlobUrl` with `URL.revokeObjectURL` once used.
* `locationInfo.arguments` is read once, a later `history.pushState` does not
  change it.

A default favicon is shipped in `lib/img/`:
`<link rel="icon" href="packages/tekartik_browser_utils/img/favicon.png">`.

Runnable pages are in [example/](example), see
[example/example.md](example/example.md). Agent skills:
[skills/tekartik-browser-utils-platform](skills/tekartik-browser-utils-platform/SKILL.md)
and [skills/tekartik-browser-utils-loaders](skills/tekartik-browser-utils-loaders/SKILL.md).
