import 'dart:js_interop';
import 'package:web/web.dart' as web;

class TokenStorage {
  static const String _key = 'fi_pr_token';
  static const String _userKey = 'fi_pr_user';

  static String? getToken() {
    final val = web.window.localStorage.getItem(_key);
    return (val == null || val.isEmpty) ? null : val;
  }

  static void saveToken(String token) {
    web.window.localStorage.setItem(_key, token);
  }

  static String? getUserJson() {
    final val = web.window.localStorage.getItem(_userKey);
    return (val == null || val.isEmpty) ? null : val;
  }

  static void saveUserJson(String json) {
    web.window.localStorage.setItem(_userKey, json);
  }

  static void clearToken() {
    web.window.localStorage.removeItem(_key);
    web.window.localStorage.removeItem(_userKey);
  }
}

@JS('fiOpenRazorpay')
external void _fiOpenRazorpay(
    JSString optionsJson,
    JSFunction onSuccess,
    JSFunction onDismiss,
    );

void openRazorpayCheckout({
  required String optionsJson,
  required void Function(String responseJson) onSuccess,
  required void Function(String reason) onDismiss,
}) {
  _fiOpenRazorpay(
    optionsJson.toJS,
    ((JSString responseJson) => onSuccess(responseJson.toDart)).toJS,
    ((JSString reason) => onDismiss(reason.toDart)).toJS,
  );
}

void redirectToExternalUrl(String url) {
  web.window.location.href = url;
}