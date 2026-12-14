class TokenStorage {
  static String? _memoryToken;
  static String? _memoryUser;

  static String? getToken() => _memoryToken;
  static void saveToken(String token) => _memoryToken = token;

  static String? getUserJson() => _memoryUser;
  static void saveUserJson(String json) => _memoryUser = json;

  static void clearToken() {
    _memoryToken = null;
    _memoryUser = null;
  }
}

void openRazorpayCheckout({
  required String optionsJson,
  required void Function(String responseJson) onSuccess,
  required void Function(String reason) onDismiss,
}) {}



void redirectToExternalUrl(String url) {}