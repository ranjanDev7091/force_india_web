import 'dart:js_interop';
import 'dart:typed_data';
import 'package:web/web.dart' as web;

Future<({Uint8List bytes, String name})?> readPickedFile(dynamic event) async {
  try {
    final e = event as web.Event;
    final target = e.target;
    if (target == null) return null;
    final input = target as web.HTMLInputElement;
    final files = input.files;
    if (files == null || files.length == 0) return null;
    final file = files.item(0);
    if (file == null) return null;
    final arrayBuffer = await file.arrayBuffer().toDart;
    return (bytes: arrayBuffer.toDart.asUint8List(), name: file.name);
  } catch (_) {
    return null;
  }
}