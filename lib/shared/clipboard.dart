import 'package:flutter/services.dart';

/// Copies [text] to the system clipboard.
Future<void> copyToClipboard(String text) {
  return Clipboard.setData(ClipboardData(text: text));
}
