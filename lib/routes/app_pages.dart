
// import 'package:jaspr/jaspr.dart';
// import 'package:jaspr_router/jaspr_router.dart';
// import '../components/search_page.dart';
// import '../footer_content_page/editorial_cms_page.dart';
// import '../pages/column/guest_column_page.dart';
// import '../pages/subscribe/subscribe_page.dart';
// import '../pages/advertisement/advertise_page.dart';
// import '../pages/auth/forgot_password_page.dart';
// import '../pages/auth/login_page.dart';
// import '../pages/auth/profile_page.dart';
// import '../pages/auth/register_page.dart';
// import '../pages/editions/archived_page.dart';
// import '../pages/editions/categories_page.dart';
// import '../pages/editions/columns_page.dart';
// import '../pages/editions/current_print_edition_page.dart';
// import '../pages/editions/old_print_edition_page.dart';
// import '../pages/editions/stories_page.dart';
// import '../pages/home/banner_page.dart';
// import '../pages/home/home_page.dart';
// import '../pages/news_details/news_detail_page.dart';
// import '../providers/content_providers.dart';
// import 'app_routes.dart';
//
// class AppPages {
//   static final List<Route> routes = [
//     Route(
//       path: AppRoutes.home,
//       title: 'FORCE - National Security and Aerospace Newsmagazine',
//       builder: (context, state) => const HomePage(),
//     ),
//     Route(
//       path: AppRoutes.guestColumn,
//       title: 'FORCE - Guest Column',
//       builder: (context, state) {
//         final username = state.params['username'] ?? '';
//         return GuestColumnPage(
//           key: ValueKey('guest_col_$username'),
//           username: username,
//         );
//       },
//     ),
//     Route(
//       path: AppRoutes.newsDetail,
//       title: 'FORCE - News Detail',
//       builder: (context, state) {
//         final slug = state.params['id'] ?? 'force-news';
//         return NewsDetailPage(
//           key: ValueKey('news_$slug'),
//           slug: slug,
//         );
//       },
//     ),
//     Route(
//       path: AppRoutes.articleDetail,
//       title: 'FORCE - Article Detail',
//       builder: (context, state) {
//         final slug = state.params['slug'] ?? 'force-article';
//         return NewsDetailPage(
//           key: ValueKey('article_$slug'),
//           slug: slug,
//         );
//       },
//     ),
//
//     // Current Print Edition (/in-this-issue)
//     Route(
//       path: AppRoutes.inThisIssue,
//       title: 'FORCE - Current Print Edition',
//       builder: (context, state) => const CurrentPrintEditionPage(),
//     ),
//
//     // Old Print Edition Posts (/archives/archives-post-:id)
//     Route(
//       path: AppRoutes.archivePosts,
//       title: 'FORCE - Print Edition',
//       builder: (context, state) {
//         final raw = state.params['archiveSlug'] ?? '';
//         final id = raw.replaceFirst(RegExp(r'^archives?-post-'), '').trim();
//         return OldPrintEditionPage(
//           key: ValueKey('archive_post_$id'),
//           editionId: id,
//         );
//       },
//     ),
//
//     // Old Editions Grid (/old-editions & /old-editions/:year)
//     Route(
//       path: AppRoutes.oldEditionsBase,
//       title: 'Old Editions - FORCE',
//       builder: (context, state) => const ArchivePage(
//         key: ValueKey('old_editions_default'),
//       ),
//     ),
//     Route(
//       path: AppRoutes.oldEditions,
//       title: 'Old Editions - FORCE',
//       builder: (context, state) {
//         final year = state.params['year'] ?? '';
//         return ArchivePage(
//           key: ValueKey('old_editions_$year'),
//           initialYear: year,
//         );
//       },
//     ),
//
//     Route(
//       path: AppRoutes.columns,
//       title: 'FORCE - Columns',
//       builder: (context, state) => const CategoriesPage(
//         key: ValueKey('cat_column'),
//         categorySlug: 'column',
//         categoryTitle: 'Columns',
//       ),
//     ),
//     Route(
//       path: AppRoutes.categorySubNews,
//       title: 'FORCE - Categories',
//       builder: (context, state) {
//         final menu = state.params['menuSlug'] ?? '';
//         final cat = state.params['categorySlug'] ?? '';
//         return CategoriesPage(
//           key: ValueKey('cat_${menu}_$cat'),
//           menuSlug: menu,
//           categorySlug: cat,
//           categoryTitle: _formatSlug(cat),
//         );
//       },
//     ),
//     Route(
//       path: AppRoutes.aboutUs,
//       title: 'About Us - FORCE',
//       builder: (context, state) => const EditorialCmsPage(
//         key: ValueKey('cms_about_us'),
//         page: ForceCmsPage.aboutUs,
//         fallbackTitle: 'About Us',
//         activePath: AppRoutes.aboutUs,
//       ),
//     ),
//     Route(
//       path: AppRoutes.editorialCalendar,
//       title: 'Editorial Calendar - FORCE',
//       builder: (context, state) => const EditorialCmsPage(
//         key: ValueKey('cms_editorial_calendar'),
//         page: ForceCmsPage.editorialCalendar,
//         fallbackTitle: 'Editorial Calendar',
//         activePath: AppRoutes.editorialCalendar,
//         showSubscribeBox: true,
//       ),
//     ),
//     Route(
//       path: AppRoutes.contactUs,
//       title: 'Contact Us - FORCE',
//       builder: (context, state) => const EditorialCmsPage(
//         key: ValueKey('cms_contact_us'),
//         page: ForceCmsPage.contactUs,
//         fallbackTitle: 'Contact Us',
//         activePath: AppRoutes.contactUs,
//         showSubscribeBox: true,
//       ),
//     ),
//
//     Route(
//       path: AppRoutes.interview,
//       title: 'Interview - FORCE',
//       builder: (context, state) => const EditorialCmsPage(
//         key: ValueKey('cms_interview'),
//         page: ForceCmsPage.interview,
//         fallbackTitle: 'Interview',
//         activePath: AppRoutes.interview,
//         showSubscribeBox: true,
//       ),
//     ),
//     Route(
//       path: AppRoutes.aboutEditors,
//       title: 'About the Editors - FORCE',
//       builder: (context, state) => const EditorialCmsPage(
//         key: ValueKey('cms_about_editors'),
//         page: ForceCmsPage.aboutEditor,
//         fallbackTitle: 'About the Editors',
//         activePath: AppRoutes.aboutEditors,
//         showSubscribeBox: true,
//       ),
//     ),
//     Route(
//       path: AppRoutes.praiseForForce,
//       title: 'Praise for Force - FORCE',
//       builder: (context, state) => const EditorialCmsPage(
//         key: ValueKey('cms_praise_for_force'),
//         page: ForceCmsPage.praiseForForce,
//         fallbackTitle: 'Praise for Force',
//         activePath: AppRoutes.praiseForForce,
//       ),
//     ),
//     Route(
//       path: AppRoutes.termsAndConditions,
//       title: 'Terms and Conditions - FORCE',
//       builder: (context, state) => const EditorialCmsPage(
//         key: ValueKey('cms_terms_and_conditions'),
//         page: ForceCmsPage.termsAndConditions,
//         fallbackTitle: 'Terms and Conditions',
//         activePath: AppRoutes.termsAndConditions,
//         showSubscribeBox: true,
//       ),
//     ),
//
//     Route(
//       path: AppRoutes.privacyPolicy,
//       title: 'Privacy Policy - FORCE',
//       builder: (context, state) => const EditorialCmsPage(
//         key: ValueKey('cms_privacy_policy'),
//         page: ForceCmsPage.privacyPolicy,
//         fallbackTitle: 'Privacy Policy',
//         activePath: AppRoutes.privacyPolicy,
//       ),
//     ),
//     // Single-Slug Category Route (/category/books, /category/industry-news)
//     Route(
//       path: AppRoutes.categoryNews,
//       title: 'FORCE - Categories',
//       builder: (context, state) {
//         final cat = state.params['categoryId'] ?? 'industry-news';
//         return CategoriesPage(
//           key: ValueKey('cat_$cat'),
//           menuSlug: cat,
//           categorySlug: cat,
//           categoryTitle: _formatSlug(cat),
//         );
//       },
//     ),
//     Route(
//       path: AppRoutes.stories,
//       title: 'FORCE - Cover Stories',
//       builder: (context, state) {
//         final slug = state.params['slug'] ?? 'operation-safed-sagar';
//         return StoriesPage(
//           key: ValueKey('story_$slug'),
//           slug: slug,
//         );
//       },
//     ),
//     Route(
//       path: AppRoutes.advertise,
//       title: 'Advertise With Us - FORCE',
//       builder: (context, state) => const AdvertisePage(),
//     ),
//     Route(
//       path: AppRoutes.userRegistration,
//       title: 'FORCE - Register',
//       builder: (context, state) => const RegisterPage(),
//     ),
//     Route(
//       path: AppRoutes.userLogin,
//       title: 'FORCE - Login',
//       builder: (context, state) => const LoginPage(),
//     ),
//     Route(
//       path: AppRoutes.forgotPassword,
//       title: 'FORCE - Reset Your Password',
//       builder: (context, state) => const ForgotPasswordPage(),
//     ),
//     Route(
//       path: AppRoutes.profile,
//       title: 'My Profile - FORCE',
//       builder: (context, state) => const ProfilePage(),
//     ),
//     Route(
//       path: AppRoutes.banner,
//       title: 'Banner - FORCE',
//       builder: (context, state) => const BannerPage(),
//     ),
//     Route(
//       path: AppRoutes.subscribe,
//       title: 'Subscribe Now - FORCE',
//       builder: (context, state) => const SubscribePage(),
//     ),
//     Route(
//       path: AppRoutes.search,
//       title: 'Search - FORCE',
//       builder: (context, state) {
//         final query = (state.queryParams['q'] ?? '').trim();
//         return SearchPage(
//           key: ValueKey('search_$query'),
//           query: query,
//         );
//       },
//     ),
//     Route(
//       path: AppRoutes.search,
//       title: 'Search - FORCE',
//       builder: (context, state) {
//         final query = (state.queryParams['q'] ?? '').trim();
//         return SearchPage(
//           key: ValueKey('search_$query'),
//           query: query,
//         );
//       },
//     ),
//     Route(
//       path: AppRoutes.wildcard,
//       title: 'FORCE - National Security and Aerospace Newsmagazine',
//       builder: (context, state) => const HomePage(),
//     ),
//   ];
//
//   static String _formatSlug(String slug) {
//     return slug
//         .split('-')
//         .where((w) => w.isNotEmpty)
//         .map((w) => '${w[0].toUpperCase()}${w.substring(1)}')
//         .join(' ');
//   }
// }

import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';
import '../components/search_page.dart';
import '../footer_content_page/editorial_cms_page.dart';
import '../pages/column/guest_column_page.dart';
import '../pages/subscribe/subscribe_page.dart';
import '../pages/advertisement/advertise_page.dart';
import '../pages/auth/forgot_password_page.dart';
import '../pages/auth/login_page.dart';
import '../pages/auth/profile_page.dart';
import '../pages/auth/register_page.dart';
import '../pages/editions/archived_page.dart';
import '../pages/editions/categories_page.dart';
import '../pages/editions/columns_page.dart';
import '../pages/editions/current_print_edition_page.dart';
import '../pages/editions/old_print_edition_page.dart';
import '../pages/editions/stories_page.dart';
import '../pages/home/banner_page.dart';
import '../pages/home/home_page.dart';
import '../pages/news_details/news_detail_page.dart';
import '../providers/content_providers.dart';
import 'app_routes.dart';

class AppPages {
  static final List<Route> routes = [
    Route(
      path: AppRoutes.home,
      title: 'Force India | National Security and Aerospace Newsmagazine',
      builder: (context, state) => const HomePage(),
    ),
    Route(
      path: AppRoutes.guestColumn,
      builder: (context, state) {
        final username = state.params['username'] ?? '';
        return GuestColumnPage(
          key: ValueKey('guest_col_$username'),
          username: username,
        );
      },
    ),
    Route(
      path: AppRoutes.newsDetail,
      builder: (context, state) {
        final slug = state.params['id'] ?? 'force-news';
        return NewsDetailPage(
          key: ValueKey('news_$slug'),
          slug: slug,
        );
      },
    ),
    Route(
      path: AppRoutes.articleDetail,
      builder: (context, state) {
        final slug = state.params['slug'] ?? 'force-article';
        return NewsDetailPage(
          key: ValueKey('article_$slug'),
          slug: slug,
        );
      },
    ),

    // Current Print Edition (/in-this-issue)
    Route(
      path: AppRoutes.inThisIssue,
      title: 'Force India | In This Issue',
      builder: (context, state) => const CurrentPrintEditionPage(),
    ),

    // Old Print Edition Posts (/archives/archives-post-:id)
    Route(
      path: AppRoutes.archivePosts,
      builder: (context, state) {
        final raw = state.params['archiveSlug'] ?? '';
        final id = raw.replaceFirst(RegExp(r'^archives?-post-'), '').trim();
        return OldPrintEditionPage(
          key: ValueKey('archive_post_$id'),
          editionId: id,
        );
      },
    ),

    // Old Editions Grid (/old-editions & /old-editions/:year)
    Route(
      path: AppRoutes.oldEditionsBase,
      title: 'Force India | Old Editions',
      builder: (context, state) => const ArchivePage(
        key: ValueKey('old_editions_default'),
      ),
    ),
    Route(
      path: AppRoutes.oldEditions,
      builder: (context, state) {
        final year = state.params['year'] ?? '';
        return ArchivePage(
          key: ValueKey('old_editions_$year'),
          initialYear: year,
        );
      },
    ),

    Route(
      path: AppRoutes.columns,
      title: 'Force India | Columns',
      builder: (context, state) => const CategoriesPage(
        key: ValueKey('cat_column'),
        categorySlug: 'column',
        categoryTitle: 'Columns',
      ),
    ),
    Route(
      path: AppRoutes.categorySubNews,
      builder: (context, state) {
        final menu = state.params['menuSlug'] ?? '';
        final cat = state.params['categorySlug'] ?? '';
        return CategoriesPage(
          key: ValueKey('cat_${menu}_$cat'),
          menuSlug: menu,
          categorySlug: cat,
          categoryTitle: _formatSlug(cat),
        );
      },
    ),
    Route(
      path: AppRoutes.aboutUs,
      title: 'Force India | About Us',
      builder: (context, state) => const EditorialCmsPage(
        key: ValueKey('cms_about_us'),
        page: ForceCmsPage.aboutUs,
        fallbackTitle: 'About Us',
        activePath: AppRoutes.aboutUs,
      ),
    ),
    Route(
      path: AppRoutes.editorialCalendar,
      title: 'Force India | Editorial Calendar',
      builder: (context, state) => const EditorialCmsPage(
        key: ValueKey('cms_editorial_calendar'),
        page: ForceCmsPage.editorialCalendar,
        fallbackTitle: 'Editorial Calendar',
        activePath: AppRoutes.editorialCalendar,
        showSubscribeBox: true,
      ),
    ),
    Route(
      path: AppRoutes.contactUs,
      title: 'Force India | Contact Us',
      builder: (context, state) => const EditorialCmsPage(
        key: ValueKey('cms_contact_us'),
        page: ForceCmsPage.contactUs,
        fallbackTitle: 'Contact Us',
        activePath: AppRoutes.contactUs,
        showSubscribeBox: true,
      ),
    ),
    Route(
      path: AppRoutes.interview,
      title: 'Force India | Interview',
      builder: (context, state) => const EditorialCmsPage(
        key: ValueKey('cms_interview'),
        page: ForceCmsPage.interview,
        fallbackTitle: 'Interview',
        activePath: AppRoutes.interview,
        showSubscribeBox: true,
      ),
    ),
    Route(
      path: AppRoutes.aboutEditors,
      title: 'Force India | About the Editors',
      builder: (context, state) => const EditorialCmsPage(
        key: ValueKey('cms_about_editors'),
        page: ForceCmsPage.aboutEditor,
        fallbackTitle: 'About the Editors',
        activePath: AppRoutes.aboutEditors,
        showSubscribeBox: true,
      ),
    ),
    Route(
      path: AppRoutes.praiseForForce,
      title: 'Force India | Praise for Force',
      builder: (context, state) => const EditorialCmsPage(
        key: ValueKey('cms_praise_for_force'),
        page: ForceCmsPage.praiseForForce,
        fallbackTitle: 'Praise for Force',
        activePath: AppRoutes.praiseForForce,
      ),
    ),
    Route(
      path: AppRoutes.termsAndConditions,
      title: 'Force India | Terms and Conditions',
      builder: (context, state) => const EditorialCmsPage(
        key: ValueKey('cms_terms_and_conditions'),
        page: ForceCmsPage.termsAndConditions,
        fallbackTitle: 'Terms and Conditions',
        activePath: AppRoutes.termsAndConditions,
        showSubscribeBox: true,
      ),
    ),
    Route(
      path: AppRoutes.privacyPolicy,
      title: 'Force India | Privacy Policy',
      builder: (context, state) => const EditorialCmsPage(
        key: ValueKey('cms_privacy_policy'),
        page: ForceCmsPage.privacyPolicy,
        fallbackTitle: 'Privacy Policy',
        activePath: AppRoutes.privacyPolicy,
      ),
    ),

    // Single-Slug Category Route (/category/books, /category/industry-news)
    Route(
      path: AppRoutes.categoryNews,
      builder: (context, state) {
        final cat = state.params['categoryId'] ?? 'industry-news';
        return CategoriesPage(
          key: ValueKey('cat_$cat'),
          menuSlug: cat,
          categorySlug: cat,
          categoryTitle: _formatSlug(cat),
        );
      },
    ),
    Route(
      path: AppRoutes.stories,
      builder: (context, state) {
        final slug = state.params['slug'] ?? 'operation-safed-sagar';
        return StoriesPage(
          key: ValueKey('story_$slug'),
          slug: slug,
        );
      },
    ),
    Route(
      path: AppRoutes.advertise,
      title: 'Force India | Advertise With Us',
      builder: (context, state) => const AdvertisePage(),
    ),
    Route(
      path: AppRoutes.userRegistration,
      title: 'Force India | Register',
      builder: (context, state) => const RegisterPage(),
    ),
    Route(
      path: AppRoutes.userLogin,
      title: 'Force India | Login',
      builder: (context, state) => const LoginPage(),
    ),
    Route(
      path: AppRoutes.forgotPassword,
      title: 'Force India | Reset Your Password',
      builder: (context, state) => const ForgotPasswordPage(),
    ),
    Route(
      path: AppRoutes.profile,
      title: 'Force India | My Profile',
      builder: (context, state) => const ProfilePage(),
    ),
    Route(
      path: AppRoutes.banner,
      title: 'Force India | Banner',
      builder: (context, state) => const BannerPage(),
    ),
    Route(
      path: AppRoutes.subscribe,
      title: 'Force India | Subscribe Now',
      builder: (context, state) => const SubscribePage(),
    ),
    Route(
      path: AppRoutes.search,
      builder: (context, state) {
        final query = (state.queryParams['q'] ?? '').trim();
        return SearchPage(
          key: ValueKey('search_$query'),
          query: query,
        );
      },
    ),
    Route(
      path: AppRoutes.wildcard,
      title: 'Force India | National Security and Aerospace Newsmagazine',
      builder: (context, state) => const HomePage(),
    ),
  ];

  static String _formatSlug(String slug) {
    return slug
        .split('-')
        .where((w) => w.isNotEmpty)
        .map((w) => '${w[0].toUpperCase()}${w.substring(1)}')
        .join(' ');
  }
}