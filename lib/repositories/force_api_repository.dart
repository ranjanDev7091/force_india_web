import 'dart:typed_data';
import 'package:dio/dio.dart';
import '../core/api/api_endpoints.dart';
import '../core/api/api_response.dart';
import '../core/api/dio_client.dart';
import '../core/api/token_storage.dart';

class ForceApiRepository {
  final DioClient _client;

  ForceApiRepository(this._client);

  String _resolveToken(String? token) => token ?? TokenStorage.getToken() ?? '';

  // =========================================================
  // 1. AUTH & USER PROFILE (7 APIs)
  // =========================================================

  Future<ApiResponse> verifyEmail({required String email}) {
    return _client.postJson(
      ApiEndpoints.verifyEmail,
      body: {'PR_EMAIL': email},
    );
  }

  Future<ApiResponse> verifyEmailOtp({required String otp}) {
    return _client.postJson(
      ApiEndpoints.verifyEmailOtp,
      body: {'PR_OTP': otp},
    );
  }

  Future<ApiResponse> registerUser({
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
    final map = <String, dynamic>{
      'PR_FIRST_NAME': firstName,
      'PR_LAST_NAME': lastName,
      'PR_PHONE': phone,
      'PR_EMAIL': email,
      'PR_PASSWORD': password,
      'PR_CONFIRM_PASSWORD': confirmPassword,
      'PR_ADDRESS': address,
    };

    if (profilePicBytes != null && profilePicBytes.isNotEmpty) {
      map['PR_PROFILE_PIC'] = MultipartFile.fromBytes(
        profilePicBytes,
        filename: profilePicName ?? 'profile.jpg',
      );
    }

    return _client.postMultipart(
      ApiEndpoints.registerUser,
      formData: FormData.fromMap(map),
    );
  }

  Future<ApiResponse> userLogin({
    required String email,
    required String password,
  }) {
    return _client.postJson(
      ApiEndpoints.userLogin,
      body: {
        'PR_EMAIL': email,
        'PR_PASSWORD': password,
      },
    );
  }

  Future<ApiResponse> forgetPassword({required String email}) {
    return _client.postJson(
      ApiEndpoints.forgetPassword,
      body: {'PR_EMAIL': email},
    );
  }

  Future<ApiResponse> resetPassword({
    required String email,
    required String otp,
    required String newPassword,
  }) {
    return _client.postJson(
      ApiEndpoints.resetPassword,
      body: {
        'PR_EMAIL': email,
        'PR_OTP': otp,
        'PR_NEW_PASSWORD': newPassword,
      },
    );
  }

  Future<ApiResponse> getUserProfile({String? token}) {
    return _client.postJson(
      ApiEndpoints.userProfile,
      body: {'PR_TOKEN': _resolveToken(token)},
    );
  }

  // =========================================================
  // 2. CATEGORIES, MENUS, BLOGS & EDITIONS (8 APIs)
  // =========================================================
  Future<ApiResponse> getHomePage() {
    return _client.postJson(ApiEndpoints.homePage, body: const {});
  }
  Future<ApiResponse> getMenu() {
    return _client.postJson(ApiEndpoints.menu, body: const {});
  }
  Future<ApiResponse> getCategoryPage({
    required String menuSlug,
    required String categorySlug,
  }) {
    return _client.postJson(
      ApiEndpoints.categoryPage,
      body: {
        'PR_MENU_SLUG': menuSlug,
        'PR_CATEGORY_SLUG': categorySlug,
      },
    );
  }

  Future<ApiResponse> getSidebarPage() {
    return _client.postJson(ApiEndpoints.sidebarPage, body: const {});
  }
  Future<ApiResponse> getInThisIssue() {
    return _client.postJson(ApiEndpoints.inThisIssue, body: const {});
  }
  Future<ApiResponse> getArchivePosts({required String editionId}) {
    return _client.postJson(
      ApiEndpoints.archivePosts,
      body: {'PR_PRINT_EDITION_ID': editionId},
    );
  }
  Future<ApiResponse> getCategoryPosts({required String slug}) {
    return _client.postJson(
      ApiEndpoints.categoryPosts,
      body: {'PR_SLUG': slug},
    );
  }

  Future<ApiResponse> getMenuPage({required String categorySlug}) {
    return _client.postJson(
      ApiEndpoints.menuPage,
      body: {'PR_CATEGORY_SLUG': categorySlug},
    );
  }

  Future<ApiResponse> getBlogDetail({required String slug, String? token}) {
    return _client.postJson(
      ApiEndpoints.blog,
      body: {
        'PR_TOKEN': _resolveToken(token),
        'PR_SLUG': slug,
      },
    );
  }

  Future<ApiResponse> trackBlogView({required String slug}) {
    return _client.postJson(
      ApiEndpoints.blogView,
      body: {'PR_SLUG': slug},
    );
  }



  Future<ApiResponse> getUserPosts({required String username}) {
    return _client.postJson(
      ApiEndpoints.userPosts,
      body: {'PR_USERNAME': username},
    );
  }
  Future<ApiResponse> searchPosts({required String query}) {
    return _client.postJson(
      ApiEndpoints.searchPosts,
      body: {'PR_SEARCH_QUERY': query},
    );
  }
  Future<ApiResponse> getOldEdition({required int year}) {
    return _client.postJson(
      ApiEndpoints.oldEdition,
      body: {'PR_YEAR': year},
    );
  }

  // =========================================================
  // 3. STATIC / CMS / EDITORIAL PAGES (10 APIs)
  // =========================================================

  Future<ApiResponse> getContactUs({String? token}) =>
      _client.postJson(ApiEndpoints.contactUs, body: {'PR_TOKEN': _resolveToken(token)});

  Future<ApiResponse> getTermsAndConditions({String? token}) =>
      _client.postJson(ApiEndpoints.termsAndConditions, body: {'PR_TOKEN': _resolveToken(token)});

  Future<ApiResponse> getPrivacyPolicy({String? token}) =>
      _client.postJson(ApiEndpoints.privacyPolicy, body: {'PR_TOKEN': _resolveToken(token)});

  Future<ApiResponse> getGallery({String? token}) =>
      _client.postJson(ApiEndpoints.gallery, body: {'PR_TOKEN': _resolveToken(token)});

  Future<ApiResponse> getAboutUs({String? token}) =>
      _client.postJson(ApiEndpoints.aboutUs, body: {'PR_TOKEN': _resolveToken(token)});

  Future<ApiResponse> getInterview({String? token}) =>
      _client.postJson(ApiEndpoints.interview, body: {'PR_TOKEN': _resolveToken(token)});

  Future<ApiResponse> getAboutEditor({String? token}) =>
      _client.postJson(ApiEndpoints.aboutEditor, body: {'PR_TOKEN': _resolveToken(token)});

  Future<ApiResponse> getPressReview({String? token}) =>
      _client.postJson(ApiEndpoints.pressReview, body: {'PR_TOKEN': _resolveToken(token)});

  Future<ApiResponse> getPraiseForForce({String? token}) =>
      _client.postJson(ApiEndpoints.praiseForForce, body: {'PR_TOKEN': _resolveToken(token)});

  Future<ApiResponse> getBlogs({String? token}) =>
      _client.postJson(ApiEndpoints.blogs, body: {'PR_TOKEN': _resolveToken(token)});

  Future<ApiResponse> getEditorialCalendar({String? token}) =>
      _client.postJson(ApiEndpoints.editorialCalendar, body: {'PR_TOKEN': _resolveToken(token)});

  // =========================================================
  // 4. SUBSCRIPTION & RAZORPAY (3 APIs)
  // =========================================================

  Future<ApiResponse> getSubscribeNow({String? token}) {
    return _client.postJson(
      ApiEndpoints.subscribeNow,
      body: {'PR_TOKEN': _resolveToken(token)},
    );
  }

  Future<ApiResponse> createRazorpayOrder({
    required String planId,
    required String currency,
    required String planType,
    String? token,
  }) {
    return _client.postJson(
      ApiEndpoints.createRazorpayOrder,
      body: {
        'PR_TOKEN': _resolveToken(token),
        'PR_PLAN_ID': planId,
        'PR_CURRENCY': currency,
        'PR_PLAN_TYPE': planType,
      },
    );
  }

  Future<ApiResponse> verifyRazorpayPayment({
    required String paymentId,
    required String orderId,
    required String signature,
    required String planId,
    required String currency,
    String? token,
  }) {
    return _client.postJson(
      ApiEndpoints.verifyRazorpayPayment,
      body: {
        'PR_TOKEN': _resolveToken(token),
        'PR_PAYMENT_ID': paymentId,
        'PR_ORDER_ID': orderId,
        'PR_SIGNATURE': signature,
        'PR_PLAN_ID': planId,
        'PR_CURRENCY': currency,
      },
    );
  }
}