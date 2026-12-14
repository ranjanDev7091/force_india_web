// import 'dart:typed_data';

class FormValidators {
  static final RegExp _emailRegex =
  RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
  static final RegExp _nameRegex = RegExp(r"^[a-zA-Z][a-zA-Z\s'.-]{1,49}$");
  static final RegExp _otpRegex = RegExp(r'^\d{4,6}$');
  static final RegExp _indianPhoneRegex = RegExp(r'^[6-9]\d{9}$');

  // static const int maxProfilePicBytes = 2 * 1024 * 1024;
  // static const List<String> allowedImageExts = ['jpg', 'jpeg', 'png', 'webp'];

  static String? name(String value, {String label = 'Name'}) {
    final v = value.trim();
    if (v.isEmpty) return '$label is required.';
    if (v.length < 2) return '$label must be at least 2 characters.';
    if (!_nameRegex.hasMatch(v)) return 'Enter a valid $label (letters only).';
    return null;
  }

  static String? email(String value) {
    final v = value.trim();
    if (v.isEmpty) return 'Email address is required.';
    if (!_emailRegex.hasMatch(v)) return 'Please enter a valid email address.';
    return null;
  }

  static String? phone(String value) {
    final raw = value.trim();
    if (raw.isEmpty) return 'Mobile number is required.';
    var digits = raw.replaceAll(RegExp(r'[\s\-+()]'), '');
    if (digits.startsWith('91') && digits.length == 12) {
      digits = digits.substring(2);
    } else if (digits.startsWith('0') && digits.length == 11) {
      digits = digits.substring(1);
    }
    if (!_indianPhoneRegex.hasMatch(digits)) {
      return 'Enter a valid 10-digit mobile number.';
    }
    return null;
  }

  static String? otp(String value) {
    final v = value.trim();
    if (v.isEmpty) return 'OTP is required.';
    if (!_otpRegex.hasMatch(v)) return 'Enter a valid numeric OTP (6 digits).';
    return null;
  }

  static String? password(String value, {bool isLogin = false}) {
    if (value.isEmpty) return 'Password is required.';
    if (!isLogin && value.length < 6) {
      return 'Password must be at least 6 characters.';
    }
    return null;
  }

  static String? confirmPassword(String password, String confirm) {
    if (confirm.isEmpty) return 'Please confirm your password.';
    if (password != confirm) return 'Passwords do not match.';
    return null;
  }

  static String? address(String value) {
    final v = value.trim();
    if (v.isEmpty) return 'Address is required.';
    if (v.length < 5) return 'Please enter a complete address (min 5 chars).';
    return null;
  }

// static String? profilePic(Uint8List bytes, String fileName) {
//   final ext = fileName.contains('.')
//       ? fileName.split('.').last.toLowerCase()
//       : '';
//   if (!allowedImageExts.contains(ext)) {
//     return 'Only JPG, PNG, or WEBP images are allowed.';
//   }
//   if (bytes.lengthInBytes > maxProfilePicBytes) {
//     return 'Profile picture must be smaller than 2 MB.';
//   }
//   return null;
// }
}