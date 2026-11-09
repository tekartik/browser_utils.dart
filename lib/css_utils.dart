library;

import 'dart:async';

import 'package:tekartik_common_utils/async_utils.dart';
import 'package:web/web.dart' as web;

import 'src/loader_utils.dart' show loaderAppendToHead;

/// Append a `<link rel="stylesheet">` of [src] to the document head, completes
/// once loaded, fails with an [Exception] if it cannot be loaded (the tag
/// stays). Each call adds a tag: use [StylesheetLoader] to load once.
Future<void> loadStylesheet(String src) {
  var link = web.HTMLLinkElement();
  link.type = 'text/css';
  link.href = src;
  link.rel = 'stylesheet';
  return loaderAppendToHead(link, errorMessage: 'stylesheet $src not loaded');
}

/// Helper to load a stylesheet only once ([load] retries after a failure).
class StylesheetLoader extends AsyncOnceRunner {
  StylesheetLoader(String src) : super(() => loadStylesheet(src));
  bool get loaded => done;
  FutureOr load() => run();
}
