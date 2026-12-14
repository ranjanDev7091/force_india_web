

class AppRoutes {
  static const String home = '/';
  static const String newsDetail = '/blog/:id';
  static const String articleDetail = '/article/:category/:slug';
  static const String inThisIssue = '/in-this-issue';

  // Dynamic Archive & Old Editions Routes (Single clean pattern — matches live URLs)
  static const String archivePosts = '/archives/:archiveSlug';
  static const String oldEditionsBase = '/old-editions';
  static const String oldEditions = '/old-editions/:year';


  static const String oldCoverStories = '/old-cover-stories/:slug';
  static const String columns = '/category/columns';
  static const String categorySubNews = '/category/:menuSlug/:categorySlug';
  static const String categoryNews = '/category/:categoryId';
  static const String stories = '/stories/:slug';
  static const String userRegistration = '/user-registration';
  static const String userLogin = '/user-login';
  static const String forgotPassword = '/forgot-password';
  static const String advertise = '/advertise';
  static const String profile = '/profile';
  static const String banner = '/banner';
  static const String subscribe = '/subscribe';
  static const String guestColumn = '/guest-column/:username';
  static const String aboutUs = '/about-us';
  static const String editorialCalendar = '/editorial-calendar';
  static const String contactUs = '/contact-us';
  static const String interview = '/interview';
  static const String aboutEditors = '/about-the-editors';
  static const String praiseForForce = '/praise-for-force';
  static const String termsAndConditions = '/terms-and-conditions';
  static const String privacyPolicy = '/privacy-policy';
  static const String search = '/search';
  static const String wildcard = '/(.*)';
}