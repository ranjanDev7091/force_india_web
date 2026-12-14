

import 'dart:convert';
import 'dart:typed_data';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_riverpod/jaspr_riverpod.dart';
import '../core/api/api_endpoints.dart';
import '../core/api/api_response.dart';
import '../core/api/token_storage.dart';
import 'api_providers.dart';

class AuthState {
  final bool isLoading;
  final bool otpSent;
  final bool emailVerified;
  final String? token;
  final Map<String, dynamic>? userProfile;
  final String? errorMessage;
  final String? successMessage;

  const AuthState({
    this.isLoading = false,
    this.otpSent = false,
    this.emailVerified = false,
    this.token,
    this.userProfile,
    this.errorMessage,
    this.successMessage,
  });

  // bool get isLoggedIn => token != null && token!.isNotEmpty;
  // bool get isSubscribed => isLoggedIn && userProfile?['PR_SUBSCRIBED'] == true;

  static bool _isTruthy(dynamic value) {
    if (value is bool) return value;
    if (value is num) return value != 0;
    if (value is String) {
      final v = value.trim().toLowerCase();
      return v == 'true' || v == '1';
    }
    return false;
  }

  bool get isLoggedIn => token != null && token!.isNotEmpty;
  // bool get isSubscribed => isLoggedIn && userProfile?['PR_SUBSCRIBED'] == true;
  bool get isSubscribed =>
      isLoggedIn &&
          (_isTruthy(userProfile?['is_subscribed']) ||
              _isTruthy(userProfile?['PR_SUBSCRIBED']));
  // String get userName => (userProfile?['PR_NAME'] ?? '').toString();
  // String get profileImageUrl =>
  //     ApiEndpoints.mediaUrl(userProfile?['PR_PROFILE_IMAGE']?.toString());

  String get userName => (userProfile?['PR_NAME'] ?? '').toString();
  String get profileImageUrl =>
      ApiEndpoints.mediaUrl(userProfile?['PR_PROFILE_IMAGE']?.toString());
  String get userRole =>
      (userProfile?['PR_ROLE'] ?? userProfile?['role'] ?? '').toString().trim();
  bool get isAdminRole {
    // Temporarily disabled (backend /admin/dashboard token auto-login pending)
    // final role = userRole.toLowerCase();
    // return role == 'superuser' || role == 'admin';
    return false;
  }

  AuthState copyWith({
    bool? isLoading,
    bool? otpSent,
    bool? emailVerified,
    String? token,
    Map<String, dynamic>? userProfile,
    String? errorMessage,
    String? successMessage,
    bool clearMessages = false,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      otpSent: otpSent ?? this.otpSent,
      emailVerified: emailVerified ?? this.emailVerified,
      token: token ?? this.token,
      userProfile: userProfile ?? this.userProfile,
      errorMessage: clearMessages ? null : (errorMessage ?? this.errorMessage),
      successMessage:
      clearMessages ? null : (successMessage ?? this.successMessage),
    );
  }
}

class AuthNotifier extends Notifier<AuthState> {
  static const int _maxProfilePicBytes = 2 * 1024 * 1024; // 2 MB Django guard

  @override
  AuthState build() {
    if (!kIsWeb) {
      return const AuthState();
    }

    String? savedToken;
    Map<String, dynamic>? savedProfile;
    try {
      savedToken = TokenStorage.getToken();
      final rawUser = TokenStorage.getUserJson();
      if (rawUser != null) {
        savedProfile = jsonDecode(rawUser) as Map<String, dynamic>;
      }
    } catch (_) {}
    return AuthState(token: savedToken, userProfile: savedProfile);
  }

  // String? _extractToken(ApiResponse res) {
  //   final raw = res.raw;
  //   final data = res.data;
  //   final dynamic tokenVal = raw['PR_TOKEN'] ??
  //       raw['token'] ??
  //       (data is Map ? (data['PR_TOKEN'] ?? data['token']) : null);
  //   return tokenVal?.toString();
  // }

  //
  // String? _extractToken(ApiResponse res) {
  //   final raw = res.raw;
  //   final data = res.data;
  //   final dynamic tokenVal = raw['PR_TOKEN'] ??
  //       raw['token'] ??
  //       (data is Map ? (data['PR_TOKEN'] ?? data['token']) : null);
  //   return tokenVal?.toString();
  // }

  String? _extractToken(ApiResponse res) {
    final raw = res.raw;
    final data = res.data;
    final dynamic tokenVal = raw['PR_TOKEN'] ??
        raw['token'] ??
        (data is Map ? (data['PR_TOKEN'] ?? data['token']) : null);
    return tokenVal?.toString();
  }

  // String? _extractRole(ApiResponse res) {
  //   final raw = res.raw;
  //   final data = res.data;
  //   final dynamic roleVal = raw['PR_ROLE'] ??
  //       (data is Map ? data['PR_ROLE'] : null) ??
  //       raw['role'] ??
  //       (data is Map ? data['role'] : null);
  //   final role = roleVal?.toString().trim() ?? '';
  //   return role.isEmpty ? null : role;
  // }

  String? _extractRole(ApiResponse res) {
    String? findRole(dynamic node) {
      if (node is Map) {
        for (final entry in node.entries) {
          final k = entry.key.toString().trim().toLowerCase();
          if (k == 'pr_role' || k == 'role') {
            final v = entry.value?.toString().trim() ?? '';
            if (v.isNotEmpty) return v;
          }
        }
        for (final value in node.values) {
          final found = findRole(value);
          if (found != null) return found;
        }
      } else if (node is List) {
        for (final item in node) {
          final found = findRole(item);
          if (found != null) return found;
        }
      }
      return null;
    }

    return findRole(res.raw) ?? findRole(res.data);
  }

  bool? _extractIsSubscribed(ApiResponse res) {
    final raw = res.raw;
    final data = res.data;
    final dynamic val = raw['is_subscribed'] ??
        (data is Map ? data['is_subscribed'] : null) ??
        raw['PR_SUBSCRIBED'] ??
        (data is Map ? data['PR_SUBSCRIBED'] : null);
    if (val == null) return null;
    return AuthState._isTruthy(val);
  }

  Future<bool> sendEmailOtp(String email) async {
    if (!kIsWeb) return false;
    state = state.copyWith(isLoading: true, clearMessages: true);
    try {
      final res =
      await ref.read(forceApiRepoProvider).verifyEmail(email: email.trim());
      state = state.copyWith(
        isLoading: false,
        otpSent: res.success,
        successMessage: res.success
            ? (res.message.isEmpty ? 'OTP sent to your email.' : res.message)
            : null,
        errorMessage: res.success
            ? null
            : (res.message.isEmpty ? 'Failed to send OTP.' : res.message),
      );
      return res.success;
    } catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.toString());
      return false;
    }
  }

  Future<bool> verifyOtp(String otp) async {
    if (!kIsWeb) return false;
    state = state.copyWith(isLoading: true, clearMessages: true);
    try {
      final res =
      await ref.read(forceApiRepoProvider).verifyEmailOtp(otp: otp.trim());
      state = state.copyWith(
        isLoading: false,
        emailVerified: res.success,
        successMessage: res.success
            ? (res.message.isEmpty ? 'Email verified!' : res.message)
            : null,
        errorMessage: res.success
            ? null
            : (res.message.isEmpty ? 'Invalid OTP.' : res.message),
      );
      return res.success;
    } catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.toString());
      return false;
    }
  }

  Future<bool> register({
    required String firstName,
    required String lastName,
    required String phone,
    required String email,
    required String password,
    required String confirmPassword,
    required String address,
    Uint8List? profilePicBytes,
    String? profilePicName,
  }) async {
    if (!kIsWeb) return false;
    if (profilePicBytes != null &&
        profilePicBytes.lengthInBytes > _maxProfilePicBytes) {
      state = state.copyWith(
        errorMessage: 'Profile picture must be smaller than 2 MB.',
        successMessage: null,
      );
      return false;
    }

    state = state.copyWith(isLoading: true, clearMessages: true);
    try {
      final res = await ref.read(forceApiRepoProvider).registerUser(
        firstName: firstName.trim(),
        lastName: lastName.trim(),
        phone: phone.trim(),
        email: email.trim(),
        password: password,
        confirmPassword: confirmPassword,
        address: address.trim(),
        profilePicBytes: profilePicBytes,
        profilePicName: profilePicName,
      );
      final newToken = _extractToken(res);
      if (res.success && newToken != null && newToken.isNotEmpty) {
        TokenStorage.saveToken(newToken);
      }
      state = state.copyWith(
        isLoading: false,
        token: newToken ?? state.token,
        successMessage: res.success
            ? (res.message.isEmpty ? 'Registration successful!' : res.message)
            : null,
        errorMessage: res.success
            ? null
            : (res.message.isEmpty ? 'Registration failed.' : res.message),
      );
      return res.success;
    } catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.toString());
      return false;
    }
  }

  Future<bool> login({required String email, required String password}) async {
    if (!kIsWeb) return false;
    state = state.copyWith(isLoading: true, clearMessages: true);
    try {
      final res = await ref
          .read(forceApiRepoProvider)
          .userLogin(email: email.trim(), password: password);

      // final newToken = _extractToken(res);
      // Map<String, dynamic>? profile;
      //
      // if (res.success && newToken != null && newToken.isNotEmpty) {
      //   TokenStorage.saveToken(newToken);
      //   if (res.data is Map<String, dynamic>) {
      //     profile = Map<String, dynamic>.from(res.data as Map<String, dynamic>);
      //     TokenStorage.saveUserJson(jsonEncode(profile));
      //   }
      // }

      final newToken = _extractToken(res);
      final isSub = _extractIsSubscribed(res);
      Map<String, dynamic>? profile;

      if (res.success && newToken != null && newToken.isNotEmpty) {
        TokenStorage.saveToken(newToken);
        // Legacy:
        // if (res.data is Map<String, dynamic>) {
        //   profile = Map<String, dynamic>.from(res.data as Map<String, dynamic>);
        //   TokenStorage.saveUserJson(jsonEncode(profile));
        // }
        profile = res.data is Map
            ? Map<String, dynamic>.from(res.data as Map)
            : <String, dynamic>{};
        if (isSub != null) {
          profile['is_subscribed'] = isSub;
          profile['PR_SUBSCRIBED'] = isSub;
        }

        final role = _extractRole(res);
        if (role != null) {
          profile['PR_ROLE'] = role;
        }

        TokenStorage.saveUserJson(jsonEncode(profile));
      }

      state = state.copyWith(
        isLoading: false,
        token: (res.success && newToken != null) ? newToken : state.token,
        userProfile: profile ?? state.userProfile,
        successMessage: res.success
            ? (res.message.isEmpty ? 'Login successful!' : res.message)
            : null,
        errorMessage: res.success
            ? null
            : (res.message.isEmpty ? 'Invalid credentials.' : res.message),
      );

      if (res.success && state.isAdminRole) {
        redirectToExternalUrl(ApiEndpoints.adminDashboardUrl);
      }
      return res.success;
    } catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.toString());
      return false;
    }
  }

  Future<bool> forgetPassword(String email) async {
    if (!kIsWeb) return false;
    state = state.copyWith(isLoading: true, clearMessages: true);
    try {
      final res = await ref
          .read(forceApiRepoProvider)
          .forgetPassword(email: email.trim());
      state = state.copyWith(
        isLoading: false,
        otpSent: res.success,
        successMessage: res.success
            ? (res.message.isEmpty ? 'Reset OTP sent to email.' : res.message)
            : null,
        errorMessage: res.success
            ? null
            : (res.message.isEmpty ? 'Email not found.' : res.message),
      );
      return res.success;
    } catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.toString());
      return false;
    }
  }

  Future<bool> resetPassword({
    required String email,
    required String otp,
    required String newPassword,
  }) async {
    if (!kIsWeb) return false;
    state = state.copyWith(isLoading: true, clearMessages: true);
    try {
      final res = await ref.read(forceApiRepoProvider).resetPassword(
        email: email.trim(),
        otp: otp.trim(),
        newPassword: newPassword,
      );
      state = state.copyWith(
        isLoading: false,
        successMessage: res.success
            ? (res.message.isEmpty ? 'Password reset successfully!' : res.message)
            : null,
        errorMessage: res.success
            ? null
            : (res.message.isEmpty ? 'Password reset failed.' : res.message),
      );
      return res.success;
    } catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.toString());
      return false;
    }
  }

  Future<void> loadProfile() async {
    if (!kIsWeb || !state.isLoggedIn) return;
    state = state.copyWith(isLoading: true, clearMessages: true);
    try {
      final res = await ref
          .read(forceApiRepoProvider)
          .getUserProfile(token: state.token);

      // Map<String, dynamic>? updatedProfile = state.userProfile;
      // if (res.success && res.data is Map<String, dynamic>) {
      //   updatedProfile = {
      //     ...?state.userProfile,
      //     ...(res.data as Map<String, dynamic>),
      //   };
      //   TokenStorage.saveUserJson(jsonEncode(updatedProfile));
      // }

      Map<String, dynamic>? updatedProfile = state.userProfile;
      final isSub = _extractIsSubscribed(res);
      if (res.success && res.data is Map) {
        updatedProfile = {
          ...?state.userProfile,
          ...Map<String, dynamic>.from(res.data as Map),
          if (isSub != null) 'is_subscribed': isSub,
          if (isSub != null) 'PR_SUBSCRIBED': isSub,
        };
        TokenStorage.saveUserJson(jsonEncode(updatedProfile));
      } else if (res.success && isSub != null) {
        updatedProfile = {
          ...?state.userProfile,
          'is_subscribed': isSub,
          'PR_SUBSCRIBED': isSub,
        };
        TokenStorage.saveUserJson(jsonEncode(updatedProfile));
      }

      state = state.copyWith(
        isLoading: false,
        userProfile: updatedProfile,
        errorMessage: res.success ? null : res.message,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.toString());
    }
  }

  void logout() {
    if (kIsWeb) {
      TokenStorage.clearToken();
    }
    state = const AuthState();
  }
}

final authProvider = NotifierProvider<AuthNotifier, AuthState>(
  AuthNotifier.new,
);