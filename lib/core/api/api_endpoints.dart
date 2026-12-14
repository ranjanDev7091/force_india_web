import 'package:jaspr/jaspr.dart' show kIsWeb;

class ApiEndpoints {
  //static const String siteBaseUrl = 'https://forceindia.net';
  static const String siteBaseUrl = 'https://panel.forceindia.net';
  static const String upstreamBaseUrl = '$siteBaseUrl/website-apis';
  // static const String baseUrl = kIsWeb ? '/api-proxy' : upstreamBaseUrl;
  static const String baseUrl = kIsWeb ? '/website-apis' : upstreamBaseUrl;
  static const String adminDashboard = '/admin/dashboard';
  static const String adminDashboardUrl = '$siteBaseUrl$adminDashboard';

  static String mediaUrl(String? path) {
    if (path == null || path.trim().isEmpty) return '';
    if (path.startsWith('http://') || path.startsWith('https://')) return path;
    final clean = path.startsWith('/') ? path.substring(1) : path;
    return '$siteBaseUrl/$clean';
  }

  // 1. Auth & Profile (7 APIs)
  static const String verifyEmail = '/verify-email';
  static const String verifyEmailOtp = '/verify-email-otp';
  static const String registerUser = '/registration-submit';
  static const String userLogin = '/user-login';
  static const String forgetPassword = '/forget-password';
  static const String resetPassword = '/reset-password';
  static const String userProfile = '/user-profile';

  // 2. Categories, Menus, Blogs & Editions (8 APIs)
  static const String homePage = '/home-page';
  static const String menu = '/menu';
  static const String sidebarPage = '/sidebar-page';
  static const String inThisIssue = '/in-this-issue';
  static const String categoryPage = '/category-page';
  static const String categoryPosts = '/category-posts';
  static const String menuPage = '/menu-page';
  static const String blog = '/blog';
  static const String blogView = '/blog-view';
  static const String archivePosts = '/archive-posts'; // exact backend spelling
  static const String userPosts = '/user-posts';
  static const String oldEdition = '/old-edition';
  static const String searchPosts = '/search-posts';


  // 3. Static / CMS / Editorial Pages (10 APIs)
  static const String contactUs = '/contact-us';
  static const String termsAndConditions = '/terms-and-conditions';
  static const String privacyPolicy = '/privacy-policy';
  static const String gallery = '/gallery';
  static const String aboutUs = '/about-us';
  static const String interview = '/interview';
  static const String aboutEditor = '/about-editor';
  static const String pressReview = '/press-review';
  static const String praiseForForce = '/praise-for-force';
  static const String blogs = '/blogs';
  static const String editorialCalendar = '/editional-calendar'; // exact backend spelling

  // 4. Subscription & Razorpay (3 APIs)
  static const String subscribeNow = '/subscribe-now';
  static const String createRazorpayOrder = '/create-razorpay-order';
  static const String verifyRazorpayPayment = '/verify-razorpay-payment';
}