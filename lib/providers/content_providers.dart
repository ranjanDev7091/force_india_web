//
// import 'dart:async';
// import 'package:jaspr/jaspr.dart';
// import 'package:jaspr_riverpod/jaspr_riverpod.dart';
// import '../core/api/api_response.dart';
// import 'api_providers.dart';
// import 'auth_provider.dart';
//
// Future<ApiResponse> _safeClientCall(Future<ApiResponse> Function() call) {
//   if (!kIsWeb) {
//     return Completer<ApiResponse>().future;
//   }
//   return () async {
//     try {
//       return await call();
//     } catch (e) {
//       return ApiResponse(success: false, message: e.toString());
//     }
//   }();
// }
//
// // 0. Home Page (short_takes, service_news, industry_news, column_users)
// final homePageProvider = FutureProvider<ApiResponse>((ref) {
//   final repo = ref.watch(forceApiRepoProvider);
//   return _safeClientCall(() => repo.getHomePage());
// });
//
// ApiResponse? _cachedSidebarRes;
//
// // Sidebar Page (current_print_edition, ads, old_print_editions, archive, categories, in_store)
// final sidebarPageProvider = FutureProvider<ApiResponse>((ref) {
//   if (_cachedSidebarRes != null && _cachedSidebarRes!.success) {
//     return Future.value(_cachedSidebarRes!);
//   }
//   final repo = ref.watch(forceApiRepoProvider);
//   return _safeClientCall(() async {
//     final res = await repo.getSidebarPage();
//     if (res.success) {
//       _cachedSidebarRes = res;
//     }
//     return res;
//   });
// });
//
// // 1. Category Page (menuSlug + categorySlug)
// final categoryPageProvider = FutureProvider.family<ApiResponse,
//     ({String menuSlug, String categorySlug})>((ref, args) {
//   final repo = ref.watch(forceApiRepoProvider);
//   return _safeClientCall(
//         () => repo.getCategoryPage(
//       menuSlug: args.menuSlug,
//       categorySlug: args.categorySlug,
//     ),
//   );
// });
//
// // 2. Category Posts (by slug)
// final categoryPostsProvider =
// FutureProvider.family<ApiResponse, String>((ref, slug) {
//   final repo = ref.watch(forceApiRepoProvider);
//   return _safeClientCall(() => repo.getCategoryPosts(slug: slug));
// });
//
// // 3. Menu Page (by categorySlug)
// final menuPageProvider =
// FutureProvider.family<ApiResponse, String>((ref, categorySlug) {
//   final repo = ref.watch(forceApiRepoProvider);
//   return _safeClientCall(() => repo.getMenuPage(categorySlug: categorySlug));
// });
//
// // 4. Blog Detail
// // Token ya PR_SUBSCRIBED change hone par hi auto-refresh hoga (premium unlock)
// final blogDetailProvider =
// FutureProvider.family<ApiResponse, String>((ref, slug) {
//   if (!kIsWeb) {
//     return Completer<ApiResponse>().future;
//   }
//   final repo = ref.watch(forceApiRepoProvider);
//   final auth = ref.watch(
//     authProvider.select((s) => (token: s.token, isSubscribed: s.isSubscribed)),
//   );
//   return _safeClientCall(
//         () => repo.getBlogDetail(slug: slug, token: auth.token),
//   );
// });
//
// // 5. Archive Posts (by editionId)
// final archivePostsProvider =
// FutureProvider.family<ApiResponse, String>((ref, editionId) {
//   final repo = ref.watch(forceApiRepoProvider);
//   return _safeClientCall(() => repo.getArchivePosts(editionId: editionId));
// });
//
// // 6. User Posts (by PR_USERNAME)
// final userPostsProvider =
// FutureProvider.family<ApiResponse, String>((ref, username) {
//   final repo = ref.watch(forceApiRepoProvider);
//   return _safeClientCall(() => repo.getUserPosts(username: username));
// });
//
//
// // 7. Old Edition (by year)
// final oldEditionProvider = FutureProvider.family<ApiResponse, int>((ref, year) {
//   final repo = ref.watch(forceApiRepoProvider);
//   return _safeClientCall(() => repo.getOldEdition(year: year));
// });
//
// // 8. Static / CMS / Editorial Pages (11 APIs unified cleanly)
// enum ForceCmsPage {
//   contactUs,
//   termsAndConditions,
//   gallery,
//   aboutUs,
//   interview,
//   aboutEditor,
//   pressReview,
//   praiseForForce,
//   blogs,
//   editorialCalendar,
//   subscribeNow,
// }
//
// final cmsPageProvider =
// FutureProvider.family<ApiResponse, ForceCmsPage>((ref, page) {
//   final repo = ref.watch(forceApiRepoProvider);
//   final auth = ref.watch(
//     authProvider.select((s) => (token: s.token, isSubscribed: s.isSubscribed)),
//   );
//   final token = auth.token;
//
//   return _safeClientCall(() {
//     return switch (page) {
//       ForceCmsPage.contactUs => repo.getContactUs(token: token),
//       ForceCmsPage.termsAndConditions => repo.getTermsAndConditions(token: token),
//       ForceCmsPage.gallery => repo.getGallery(token: token),
//       ForceCmsPage.aboutUs => repo.getAboutUs(token: token),
//       ForceCmsPage.interview => repo.getInterview(token: token),
//       ForceCmsPage.aboutEditor => repo.getAboutEditor(token: token),
//       ForceCmsPage.pressReview => repo.getPressReview(token: token),
//       ForceCmsPage.praiseForForce => repo.getPraiseForForce(token: token),
//       ForceCmsPage.blogs => repo.getBlogs(token: token),
//       ForceCmsPage.editorialCalendar => repo.getEditorialCalendar(token: token),
//       ForceCmsPage.subscribeNow => repo.getSubscribeNow(token: token),
//     };
//   });
// });
//
// // 9. Razorpay Order + Verification Notifier
// class PaymentState {
//   final bool isProcessing;
//   final Map<String, dynamic>? orderData;
//   final bool paymentVerified;
//   final String? message;
//
//   const PaymentState({
//     this.isProcessing = false,
//     this.orderData,
//     this.paymentVerified = false,
//     this.message,
//   });
// }
//
// class PaymentNotifier extends Notifier<PaymentState> {
//   @override
//   PaymentState build() => const PaymentState();
//
//   Future<ApiResponse> createOrder({
//     required String planId,
//     required String currency,
//     required String planType,
//   }) async {
//     state = const PaymentState(isProcessing: true);
//     final token = ref.read(authProvider).token;
//     final res = await ref.read(forceApiRepoProvider).createRazorpayOrder(
//       planId: planId,
//       currency: currency,
//       planType: planType,
//       token: token,
//     );
//     state = PaymentState(
//       isProcessing: false,
//       orderData: res.success && res.data is Map<String, dynamic>
//           ? res.data as Map<String, dynamic>
//           : null,
//       message: res.message,
//     );
//     return res;
//   }
//
//   Future<bool> verifyPayment({
//     required String paymentId,
//     required String orderId,
//     required String signature,
//     required String planId,
//     required String currency,
//   }) async {
//     state = PaymentState(isProcessing: true, orderData: state.orderData);
//     final token = ref.read(authProvider).token;
//     final res = await ref.read(forceApiRepoProvider).verifyRazorpayPayment(
//       paymentId: paymentId,
//       orderId: orderId,
//       signature: signature,
//       planId: planId,
//       currency: currency,
//       token: token,
//     );
//
//     if (res.success) {
//       await ref.read(authProvider.notifier).loadProfile();
//     }
//
//     state = PaymentState(
//       isProcessing: false,
//       orderData: state.orderData,
//       paymentVerified: res.success,
//       message: res.message,
//     );
//     return res.success;
//   }
// }
//
// final paymentProvider = NotifierProvider<PaymentNotifier, PaymentState>(
//   PaymentNotifier.new,
// );


import 'dart:async';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_riverpod/jaspr_riverpod.dart';
import '../core/api/api_response.dart';
import 'api_providers.dart';
import 'auth_provider.dart';

Future<ApiResponse> _safeClientCall(Future<ApiResponse> Function() call) {
  if (!kIsWeb) {
    return Completer<ApiResponse>().future;
  }
  return () async {
    try {
      return await call();
    } catch (e) {
      return ApiResponse(success: false, message: e.toString());
    }
  }();
}

bool _hasCategoryPosts(ApiResponse res) {
  if (!res.success || res.data == null) return false;
  if (res.data is List) return (res.data as List).isNotEmpty;
  if (res.data is Map) {
    final map = Map<String, dynamic>.from(res.data as Map);
    final inner = map['DATA'] is Map
        ? Map<String, dynamic>.from(map['DATA'] as Map)
        : (map['data'] is Map
        ? Map<String, dynamic>.from(map['data'] as Map)
        : map);
    for (final key in ['posts', 'category_posts', 'articles', 'blogs', 'items']) {
      if (inner[key] is List && (inner[key] as List).isNotEmpty) {
        return true;
      }
    }
  }
  return false;
}

// 0. Home Page (short_takes, service_news, industry_news, column_users)
final homePageProvider = FutureProvider<ApiResponse>((ref) {
  final repo = ref.watch(forceApiRepoProvider);
  return _safeClientCall(() => repo.getHomePage());
});
final inThisIssueProvider = FutureProvider<ApiResponse>((ref) {
  final repo = ref.watch(forceApiRepoProvider);
  return _safeClientCall(() => repo.getInThisIssue());
});

ApiResponse? _cachedSidebarRes;

// Sidebar Page (current_print_edition, ads, old_print_editions, archive, categories, in_store)
final sidebarPageProvider = FutureProvider<ApiResponse>((ref) {
  if (_cachedSidebarRes != null && _cachedSidebarRes!.success) {
    return Future.value(_cachedSidebarRes!);
  }
  final repo = ref.watch(forceApiRepoProvider);
  return _safeClientCall(() async {
    final res = await repo.getSidebarPage();
    if (res.success) {
      _cachedSidebarRes = res;
    }
    return res;
  });
});

// 1. Category Page (menuSlug + categorySlug -> Sub-menu categories)
final categoryPageProvider = FutureProvider.family<ApiResponse,
    ({String menuSlug, String categorySlug})>((ref, args) {
  final repo = ref.watch(forceApiRepoProvider);
  return _safeClientCall(
        () => repo.getCategoryPage(
      menuSlug: args.menuSlug,
      categorySlug: args.categorySlug,
    ),
  );
});

// 2. Category Posts (by slug)
final categoryPostsProvider =
FutureProvider.family<ApiResponse, String>((ref, slug) {
  final repo = ref.watch(forceApiRepoProvider);
  return _safeClientCall(() => repo.getCategoryPosts(slug: slug));
});

// 3. Menu Page (by categorySlug)
final menuPageProvider =
FutureProvider.family<ApiResponse, String>((ref, categorySlug) {
  final repo = ref.watch(forceApiRepoProvider);
  return _safeClientCall(() => repo.getMenuPage(categorySlug: categorySlug));
});

// 3B. Single-slug Category Resolver (Sidebar Categories + Top-Level Menu)
final resolvedCategoryProvider =
FutureProvider.family<ApiResponse, String>((ref, slug) {
  final repo = ref.watch(forceApiRepoProvider);
  return _safeClientCall(() async {
    // 1. Sidebar / Standalone Categories (/category-posts)
    final catRes = await repo.getCategoryPosts(slug: slug);
    if (_hasCategoryPosts(catRes)) return catRes;

    // 2. Top-level Menu Page (/menu-page)
    final menuRes = await repo.getMenuPage(categorySlug: slug);
    if (_hasCategoryPosts(menuRes)) return menuRes;

    // 3. Fallback (/category-page)
    return repo.getCategoryPage(menuSlug: slug, categorySlug: slug);
  });
});

// 4. Blog Detail
// Token ya PR_SUBSCRIBED change hone par hi auto-refresh hoga (premium unlock)
final blogDetailProvider =
FutureProvider.family<ApiResponse, String>((ref, slug) {
  if (!kIsWeb) {
    return Completer<ApiResponse>().future;
  }
  final repo = ref.watch(forceApiRepoProvider);
  final auth = ref.watch(
    authProvider.select((s) => (token: s.token, isSubscribed: s.isSubscribed)),
  );
  return _safeClientCall(
        () => repo.getBlogDetail(slug: slug, token: auth.token),
  );
});

// 5. Archive Posts (by editionId)
final archivePostsProvider =
FutureProvider.family<ApiResponse, String>((ref, editionId) {
  final repo = ref.watch(forceApiRepoProvider);
  return _safeClientCall(() => repo.getArchivePosts(editionId: editionId));
});

// 6. User Posts (by PR_USERNAME)
final userPostsProvider =
FutureProvider.family<ApiResponse, String>((ref, username) {
  final repo = ref.watch(forceApiRepoProvider);
  return _safeClientCall(() => repo.getUserPosts(username: username));
});

final searchPostsProvider =
FutureProvider.family<ApiResponse, String>((ref, query) {
  final repo = ref.watch(forceApiRepoProvider);
  return _safeClientCall(() => repo.searchPosts(query: query));
});

// 7. Old Edition (by year)
final oldEditionProvider =
FutureProvider.family<ApiResponse, int>((ref, year) {
  final repo = ref.watch(forceApiRepoProvider);
  return _safeClientCall(() => repo.getOldEdition(year: year));
});

// 8. Static / CMS / Editorial Pages (11 APIs unified cleanly)
enum ForceCmsPage {
  contactUs,
  termsAndConditions,
  gallery,
  aboutUs,
  interview,
  aboutEditor,
  pressReview,
  praiseForForce,
  blogs,
  editorialCalendar,
  subscribeNow,
  privacyPolicy
}

final cmsPageProvider =
FutureProvider.family<ApiResponse, ForceCmsPage>((ref, page) {
  final repo = ref.watch(forceApiRepoProvider);
  final auth = ref.watch(
    authProvider.select((s) => (token: s.token, isSubscribed: s.isSubscribed)),
  );
  final token = auth.token;

  return _safeClientCall(() {
    return switch (page) {
      ForceCmsPage.contactUs => repo.getContactUs(token: token),
      ForceCmsPage.termsAndConditions =>
          repo.getTermsAndConditions(token: token),
      ForceCmsPage.gallery => repo.getGallery(token: token),
      ForceCmsPage.aboutUs => repo.getAboutUs(token: token),
      ForceCmsPage.interview => repo.getInterview(token: token),
      ForceCmsPage.aboutEditor => repo.getAboutEditor(token: token),
      ForceCmsPage.pressReview => repo.getPressReview(token: token),
      ForceCmsPage.praiseForForce => repo.getPraiseForForce(token: token),
      ForceCmsPage.blogs => repo.getBlogs(token: token),
      ForceCmsPage.editorialCalendar => repo.getEditorialCalendar(token: token),
      ForceCmsPage.subscribeNow => repo.getSubscribeNow(token: token),
      ForceCmsPage.privacyPolicy => repo.getPrivacyPolicy(token: token),
    };
  });
});

// 9. Razorpay Order + Verification Notifier
class PaymentState {
  final bool isProcessing;
  final Map<String, dynamic>? orderData;
  final bool paymentVerified;
  final String? message;

  const PaymentState({
    this.isProcessing = false,
    this.orderData,
    this.paymentVerified = false,
    this.message,
  });
}

class PaymentNotifier extends Notifier<PaymentState> {
  @override
  PaymentState build() => const PaymentState();

  Future<ApiResponse> createOrder({
    required String planId,
    required String currency,
    required String planType,
  }) async {
    state = const PaymentState(isProcessing: true);
    final token = ref.read(authProvider).token;
    final res = await ref.read(forceApiRepoProvider).createRazorpayOrder(
      planId: planId,
      currency: currency,
      planType: planType,
      token: token,
    );
    state = PaymentState(
      isProcessing: false,
      orderData: res.success && res.data is Map<String, dynamic>
          ? res.data as Map<String, dynamic>
          : null,
      message: res.message,
    );
    return res;
  }

  Future<bool> verifyPayment({
    required String paymentId,
    required String orderId,
    required String signature,
    required String planId,
    required String currency,
  }) async {
    state = PaymentState(isProcessing: true, orderData: state.orderData);
    final token = ref.read(authProvider).token;
    final res = await ref.read(forceApiRepoProvider).verifyRazorpayPayment(
      paymentId: paymentId,
      orderId: orderId,
      signature: signature,
      planId: planId,
      currency: currency,
      token: token,
    );

    if (res.success) {
      await ref.read(authProvider.notifier).loadProfile();
    }

    state = PaymentState(
      isProcessing: false,
      orderData: state.orderData,
      paymentVerified: res.success,
      message: res.message,
    );
    return res.success;
  }
}

final paymentProvider = NotifierProvider<PaymentNotifier, PaymentState>(
  PaymentNotifier.new,
);