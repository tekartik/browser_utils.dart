# Examples

Each folder of `example/` is a small web page (an `index.html` and its
`main.dart`) using one library: `storage_utils`, `window_utils`,
`full_screen_utils`, `location_info`, `css`, `info` (navigator language) and
`print`. Serve them from a checkout of the repository:

```sh
dart pub get
dart run build_runner serve example:8080
```

then open http://localhost:8080 (the list of the pages).

A page that keeps a counter in the session storage, prints it in the page and
reloads itself with the counter as a url argument:

```dart
import 'package:tekartik_browser_utils/location_info_utils.dart';
import 'package:tekartik_browser_utils/storage_utils.dart';
import 'package:tekartik_browser_utils/universal_print.dart';
import 'package:tekartik_browser_utils/window_utils.dart';
import 'package:web/web.dart' as web;

void main() {
  print('arguments: ${locationInfo!.arguments}');
  var button = web.HTMLButtonElement()..textContent = 'Reload';
  button.onClick.listen((_) {
    var count = int.tryParse(webSessionStorageGet('count') ?? '') ?? 0;
    webSessionStorageSet('count', '${++count}');
    webReload(uri: Uri.base.replace(queryParameters: {'count': '$count'}));
  });
  web.document.body!.append(button);
}
```
