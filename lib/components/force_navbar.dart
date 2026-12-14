//
//
// import 'package:force_india_web/providers/api_providers.dart';
// import 'package:force_india_web/providers/auth_provider.dart';
// import 'package:force_india_web/providers/content_providers.dart';
// import 'package:intl/intl.dart';
// import 'package:jaspr/dom.dart';
// import 'package:jaspr/jaspr.dart';
// import 'package:jaspr_riverpod/jaspr_riverpod.dart';
// import 'package:jaspr_router/jaspr_router.dart';
//
// import '../core/api/api_endpoints.dart';
// import '../model/nav_menu_model.dart';
// import '../widgets/style/rs_t_i_b.dart';
//
// class FiNavbar extends StatefulComponent {
//   final String activePath;
//   final String? dateText;
//   final String? latestHeadline;
//   final String? latestUrl;
//   final String? initialSearchQuery;
//   final Function(String query)? onSearch;
//
//   const FiNavbar({
//     this.activePath = '/',
//     this.dateText,
//     this.latestHeadline,
//     this.latestUrl,
//     this.initialSearchQuery,
//     this.onSearch,
//     super.key,
//   });
//
//   @override
//   State<FiNavbar> createState() => _FiNavbarState();
// }
//
// class _FiNavbarState extends State<FiNavbar> {
//   static List<NavMenuItem> _cachedMenuItems = const <NavMenuItem>[];
//   static final List<String> _recentSearches = <String>[];
//
//   bool _mobileMenuOpen = false;
//   bool _showSearchDropdown = false;
//   bool _filterRecents = false;
//   final TextEditingController _searchCtrl = TextEditingController();
//
//   @override
//   void initState() {
//     super.initState();
//     final initial = (component.initialSearchQuery ?? '').trim();
//     _searchCtrl.text = initial;
//     if (initial.isNotEmpty) {
//       _saveRecentSearch(initial);
//     }
//
//     if (kIsWeb) {
//       Future.microtask(() {
//         if (!mounted) return;
//         final auth = context.read(authProvider);
//         if (auth.isLoggedIn && auth.userName.isEmpty && !auth.isLoading) {
//           context.read(authProvider.notifier).loadProfile();
//         }
//       });
//     }
//   }
//
//   @override
//   void didUpdateComponent(covariant FiNavbar oldComponent) {
//     super.didUpdateComponent(oldComponent);
//     if (oldComponent.initialSearchQuery != component.initialSearchQuery) {
//       final updated = (component.initialSearchQuery ?? '').trim();
//       _searchCtrl.text = updated;
//       if (updated.isNotEmpty) {
//         _saveRecentSearch(updated);
//       }
//     }
//   }
//
//   void _saveRecentSearch(String raw) {
//     final q = raw.trim();
//     if (q.isEmpty) return;
//     _recentSearches.removeWhere((e) => e.toLowerCase() == q.toLowerCase());
//     _recentSearches.insert(0, q);
//     if (_recentSearches.length > 6) {
//       _recentSearches.removeRange(6, _recentSearches.length);
//     }
//   }
//
//   void _removeRecentSearch(String item) {
//     setState(() {
//       _recentSearches.remove(item);
//       if (_recentSearches.isEmpty) {
//         _showSearchDropdown = false;
//       }
//     });
//   }
//
//   void _clearRecentSearches() {
//     setState(() {
//       _recentSearches.clear();
//       _showSearchDropdown = false;
//     });
//   }
//
//   void _onSearchFocus() {
//     setState(() {
//       _filterRecents = false;
//       _showSearchDropdown = _recentSearches.isNotEmpty;
//     });
//   }
//
//   void _onSearchBlur() {
//     Future.delayed(const Duration(milliseconds: 160), () {
//       if (!mounted) return;
//       setState(() => _showSearchDropdown = false);
//     });
//   }
//
//   void _onSearchInput(String raw) {
//     _searchCtrl.text = raw;
//     final q = raw.trim();
//     setState(() {
//       _filterRecents = q.isNotEmpty;
//       _showSearchDropdown = _getVisibleRecents().isNotEmpty;
//     });
//   }
//
//   List<String> _getVisibleRecents() {
//     if (_recentSearches.isEmpty) return const <String>[];
//     if (!_filterRecents) return _recentSearches;
//     final q = _searchCtrl.text.trim().toLowerCase();
//     if (q.isEmpty) return _recentSearches;
//     return _recentSearches
//         .where((item) => item.toLowerCase().contains(q))
//         .toList();
//   }
//
//   void _handleSearch([String? forcedQuery]) {
//     final query = (forcedQuery ?? _searchCtrl.text).trim();
//     if (query.isEmpty) return;
//
//     _searchCtrl.text = query;
//     _saveRecentSearch(query);
//
//     setState(() {
//       _showSearchDropdown = false;
//       _filterRecents = false;
//       _mobileMenuOpen = false;
//     });
//
//     if (component.onSearch != null) {
//       component.onSearch!(query);
//       return;
//     }
//
//     Router.of(context).push('/search?q=${Uri.encodeQueryComponent(query)}');
//   }
//
//   void _handleLogout() {
//     context.read(authProvider.notifier).logout();
//     setState(() => _mobileMenuOpen = false);
//     Router.of(context).push('/');
//   }
//
//   String _formatTodayDate() {
//     return DateFormat('EEEE, MMMM d, y').format(DateTime.now());
//   }
//
//   String _resolveActivePath() {
//     final propPath = component.activePath.trim();
//     if (kIsWeb) {
//       final browserPath = Uri.base.path.trim();
//       if (browserPath.isNotEmpty) {
//         if (propPath.isEmpty || propPath == '/') {
//           return browserPath;
//         }
//         final cleanProp = propPath.replaceAll(RegExp(r'^/+|/+$'), '');
//         final cleanBrowser = browserPath.replaceAll(RegExp(r'^/+|/+$'), '');
//         if (cleanBrowser.startsWith('$cleanProp/')) {
//           return browserPath;
//         }
//       }
//     }
//     return propPath;
//   }
//
//   String _normalizePath(String raw) {
//     final withoutQuery =
//     raw.split('?').first.split('#').first.trim().toLowerCase();
//     return withoutQuery.replaceAll(RegExp(r'^/+|/+$'), '');
//   }
//
//   String _slugify(String raw) {
//     return raw
//         .trim()
//         .toLowerCase()
//         .replaceAll('&', 'and')
//         .replaceAll(RegExp(r'[^a-z0-9]+'), '-')
//         .replaceAll(RegExp(r'^-+|-+$'), '');
//   }
//
//   String _stripCategorySuffix(String value) {
//     return value
//         .replaceAll('_', '-')
//         .replaceFirst(RegExp(r'-(news|articles|posts|updates)$'), '');
//   }
//
//   bool _isNavItemMatch(
//       String activePath,
//       String href,
//       String slug,
//       String name,
//       ) {
//     final cleanActive = _normalizePath(activePath);
//     final cleanHref = _normalizePath(href);
//
//     if (cleanHref.isEmpty) {
//       return cleanActive.isEmpty;
//     }
//     if (cleanActive.isEmpty) {
//       return false;
//     }
//
//     if (cleanActive == cleanHref || cleanActive.startsWith('$cleanHref/')) {
//       return true;
//     }
//
//     final activeSeg = cleanActive.split('/').last.replaceAll('_', '-');
//     if (activeSeg.isEmpty) return false;
//     final activeBase = _stripCategorySuffix(activeSeg);
//
//     final candidates = <String>{
//       cleanHref.split('/').last.replaceAll('_', '-'),
//       _normalizePath(slug).split('/').last.replaceAll('_', '-'),
//       _slugify(name),
//     }..removeWhere((e) => e.isEmpty);
//
//     for (final c in candidates) {
//       if (activeSeg == c) return true;
//       final cBase = _stripCategorySuffix(c);
//       if (cBase.isNotEmpty && activeBase == cBase) return true;
//     }
//
//     return false;
//   }
//
//   Map<String, dynamic> _unwrapMap(dynamic raw) {
//     if (raw is! Map) return const <String, dynamic>{};
//     final map = Map<String, dynamic>.from(raw);
//     if (map['DATA'] is Map) return _unwrapMap(map['DATA']);
//     if (map['data'] is Map) return _unwrapMap(map['data']);
//     return map;
//   }
//
//   ({String title, String url}) _extractLatestNews(dynamic rawData) {
//     final map = _unwrapMap(rawData);
//     const candidateKeys = [
//       'latest_news',
//       'breaking_news',
//       'short_takes',
//       'service_news',
//       'industry_news',
//       'posts',
//     ];
//
//     for (final key in candidateKeys) {
//       final list = map[key];
//       if (list is List && list.isNotEmpty) {
//         for (final item in list) {
//           if (item is Map) {
//             final title =
//             (item['PR_TITLE'] ?? item['title'] ?? '').toString().trim();
//             final slug =
//             (item['PR_SLUG'] ?? item['slug'] ?? '').toString().trim();
//             if (title.isNotEmpty) {
//               return (
//               title: title,
//               url: slug.isNotEmpty ? '/blog/$slug' : '/',
//               );
//             }
//           }
//         }
//       }
//     }
//     return (title: '', url: '/');
//   }
//
//   Component _buildRecentSearchDropdown(List<String> items) {
//     return div(
//       classes: 'fi-search-dropdown',
//       events: {
//         'mousedown': (e) => e.preventDefault(),
//       },
//       [
//         div(classes: 'fi-search-dd-header', [
//           span([text('Recent Searches')]),
//           button(
//             type: ButtonType.button,
//             classes: 'fi-search-dd-clear',
//             onClick: _clearRecentSearches,
//             [text('Clear')],
//           ),
//         ]),
//         for (final recent in items)
//           div(classes: 'fi-search-recent-row', [
//             button(
//               type: ButtonType.button,
//               classes: 'fi-search-recent-btn',
//               onClick: () => _handleSearch(recent),
//               [
//                 span(
//                   classes: 'material-symbols-outlined fi-search-dd-icon',
//                   [text('history')],
//                 ),
//                 span(classes: 'fi-search-recent-text', [text(recent)]),
//               ],
//             ),
//             button(
//               type: ButtonType.button,
//               classes: 'fi-search-recent-remove',
//               attributes: {'aria-label': 'Remove'},
//               onClick: () => _removeRecentSearch(recent),
//               [text('×')],
//             ),
//           ]),
//       ],
//     );
//   }
//
//   @override
//   Component build(BuildContext context) {
//     final auth = context.watch(authProvider);
//     final menuAsync = context.watch(menuProvider);
//     final homeAsync = context.watch(homePageProvider);
//
//     final fetchedItems = menuAsync.maybeWhen<List<NavMenuItem>>(
//       data: (list) => list.reversed
//           .map((e) => NavMenuItem.fromApi(e))
//           .where((item) => item.name.isNotEmpty)
//           .toList(),
//       orElse: () => const <NavMenuItem>[],
//     );
//
//     if (fetchedItems.isNotEmpty) {
//       _cachedMenuItems = fetchedItems;
//     }
//
//     final dynamicItems =
//     fetchedItems.isNotEmpty ? fetchedItems : _cachedMenuItems;
//
//     final hasHomeFromApi =
//     dynamicItems.any((item) => item.name.trim().toLowerCase() == 'home');
//     final navItems = <NavMenuItem>[
//       if (!hasHomeFromApi) const NavMenuItem(name: 'Home', slug: ''),
//       ...dynamicItems,
//     ];
//
//     final resolvedDate = (component.dateText ?? '').trim().isNotEmpty
//         ? component.dateText!.trim()
//         : _formatTodayDate();
//
//     final apiLatest = homeAsync.maybeWhen(
//       data: (res) => res.success
//           ? _extractLatestNews(res.data)
//           : (title: '', url: '/'),
//       orElse: () => (title: '', url: '/'),
//     );
//
//     final resolvedLatestHeadline =
//     (component.latestHeadline ?? '').trim().isNotEmpty
//         ? component.latestHeadline!.trim()
//         : apiLatest.title;
//     final resolvedLatestUrl = (component.latestUrl ?? '').trim().isNotEmpty
//         ? component.latestUrl!.trim()
//         : apiLatest.url;
//
//     final currentPath = _resolveActivePath();
//
//     final isAuthRoute = currentPath == '/user-login' ||
//         currentPath == '/user-registration' ||
//         currentPath == '/forgot-password';
//     final isProfileRoute = currentPath == '/profile';
//     final displayName =
//     auth.userName.trim().isNotEmpty ? auth.userName.trim() : 'My Account';
//
//     final visibleRecents = _getVisibleRecents();
//     final shouldShowDropdown =
//         _showSearchDropdown && visibleRecents.isNotEmpty;
//
//     return header(classes: 'fi-header-wrap', [
//       // 1. COMPACT TOP UTILITY BAR
//       div(classes: 'fi-topbar', [
//         div(classes: 'fi-container fi-topbar-inner', [
//           span(classes: 'fi-date-text', [text(resolvedDate)]),
//           if (resolvedLatestHeadline.isNotEmpty)
//             div(classes: 'fi-latest-strip', [
//               span(classes: 'fi-latest-label', [
//                 span(classes: 'fi-latest-dot', []),
//                 text('Latest'),
//               ]),
//               Link(
//                 to: resolvedLatestUrl,
//                 classes: 'fi-latest-link',
//                 children: [text(resolvedLatestHeadline)],
//               ),
//             ]),
//         ]),
//       ]),
//
//       // 2. COMPACT MIDDLE BRAND BAR
//       div(classes: 'fi-brand-bar', [
//         div(classes: 'fi-container fi-brand-grid', [
//           div(classes: 'fi-social-row', [
//             // New X (Twitter) Logo
//             a(
//               href: 'https://x.com/FORCEmagazine',
//               target: Target.blank,
//               classes: 'fi-social-icon',
//               attributes: {'aria-label': 'X (Twitter)'},
//               [
//                 svg(attributes: {'viewBox': '0 0 24 24'}, [
//                   path(attributes: {
//                     'd':
//                     'M18.244 2.25h3.308l-7.227 8.26 8.502 11.24H16.17l-5.214-6.817L4.99 21.75H1.68l7.73-8.835L1.254 2.25H8.08l4.713 6.231zm-1.161 17.52h1.833L7.084 4.126H5.117z'
//                   }, []),
//                 ]),
//               ],
//             ),
//             a(
//               href: 'https://www.facebook.com/FORCEmagazine',
//               target: Target.blank,
//               classes: 'fi-social-icon',
//               attributes: {'aria-label': 'Facebook'},
//               [
//                 svg(attributes: {'viewBox': '0 0 24 24'}, [
//                   path(attributes: {
//                     'd':
//                     'M15.12 5.32H17V2.14A26.11 26.11 0 0 0 14.26 2c-2.72 0-4.58 1.66-4.58 4.7v2.62H6.61v3.56h3.07V22h3.68v-9.12h3.06l.46-3.56h-3.52V7.05c0-1.05.29-1.73 1.76-1.73z'
//                   }, []),
//                 ]),
//               ],
//             ),
//             a(
//               href: 'https://www.instagram.com/force.magazine/',
//               target: Target.blank,
//               classes: 'fi-social-icon',
//               attributes: {'aria-label': 'Instagram'},
//               [
//                 svg(attributes: {'viewBox': '0 0 24 24'}, [
//                   path(attributes: {
//                     'd':
//                     'M7.8 2h8.4C19.4 2 22 4.6 22 7.8v8.4a5.8 5.8 0 0 1-5.8 5.8H7.8C4.6 22 2 19.4 2 16.2V7.8A5.8 5.8 0 0 1 7.8 2zm-.2 2A3.6 3.6 0 0 0 4 7.6v8.8C4 18.39 5.61 20 7.6 20h8.8a3.6 3.6 0 0 0 3.6-3.6V7.6C20 5.61 18.39 4 16.4 4H7.6zm9.65 1.5a1.25 1.25 0 0 1 1.25 1.25A1.25 1.25 0 0 1 17.25 8 1.25 1.25 0 0 1 16 6.75a1.25 1.25 0 0 1 1.25-1.25zM12 7a5 5 0 0 1 5 5 5 5 0 0 1-5 5 5 5 0 0 1-5-5 5 5 0 0 1 5-5zm0 2a3 3 0 0 0-3 3 3 3 0 0 0 3 3 3 3 0 0 0 3-3 3 3 0 0 0-3-3z'
//                   }, []),
//                 ]),
//               ],
//             ),
//             a(
//               href: 'https://www.youtube.com/channel/UCW2BKQiTJRp7GqdVFIn4ZaQ',
//               target: Target.blank,
//               classes: 'fi-social-icon',
//               attributes: {'aria-label': 'YouTube'},
//               [
//                 svg(attributes: {'viewBox': '0 0 24 24'}, [
//                   path(attributes: {
//                     'd':
//                     'M23.5 6.19a3.02 3.02 0 0 0-2.12-2.14C19.5 3.5 12 3.5 12 3.5s-7.5 0-9.38.55A3.02 3.02 0 0 0 .5 6.19C0 8.07 0 12 0 12s0 3.93.5 5.81a3.02 3.02 0 0 0 2.12 2.14c1.88.55 9.38.55 9.38.55s7.5 0 9.38-.55a3.02 3.02 0 0 0 2.12-2.14C24 15.93 24 12 24 12s0-3.93-.5-5.81zM9.54 15.57V8.43L15.82 12l-6.28 3.57z'
//                   }, []),
//                 ]),
//               ],
//             ),
//           ]),
//
//           Link(
//             to: '/',
//             classes: 'fi-logo-link',
//             children: [
//               img(
//                 src: '/logos/force_logo.gif',
//                 alt: 'FORCE - National Security and Aerospace Newsmagazine',
//                 classes: 'fi-logo-img',
//               ),
//             ],
//           ),
//
//           form(
//             classes: 'fi-search-wrap',
//             events: {
//               'submit': (e) {
//                 e.preventDefault();
//                 _handleSearch();
//               },
//             },
//             [
//               input(
//                 type: InputType.text,
//                 classes: 'fi-search-input',
//                 value: _searchCtrl.text,
//                 attributes: {
//                   'placeholder': 'Search Posts',
//                   'autocomplete': 'off',
//                 },
//                 onInput: (value) => _onSearchInput((value ?? '').toString()),
//                 onChange: (value) => _onSearchInput((value ?? '').toString()),
//                 events: {
//                   'focus': (_) => _onSearchFocus(),
//                   'blur': (_) => _onSearchBlur(),
//                 },
//               ),
//               button(
//                 type: ButtonType.submit,
//                 classes: 'fi-search-btn',
//                 [
//                   span(
//                     classes: 'material-symbols-outlined',
//                     attributes: {'style': 'font-size: 16px;'},
//                     [text('search')],
//                   ),
//                 ],
//               ),
//               if (shouldShowDropdown) _buildRecentSearchDropdown(visibleRecents),
//             ],
//           ),
//         ]),
//       ]),
//
//       // 3. STICKY NAVIGATION PATTI / BAND
//       nav(classes: 'fi-navbar', [
//         div(classes: 'fi-container', [
//           button(
//             classes: 'fi-mobile-toggle',
//             events: {
//               'click': (_) =>
//                   setState(() => _mobileMenuOpen = !_mobileMenuOpen),
//             },
//             [
//               span(
//                 classes: 'material-symbols-outlined',
//                 [text(_mobileMenuOpen ? 'close' : 'menu')],
//               ),
//               text('MENU'),
//             ],
//           ),
//           ul(classes: 'fi-nav-list ${_mobileMenuOpen ? 'open' : ''}', [
//             for (final item in navItems)
//               li(classes: 'fi-nav-item', [
//                 if (item.subItems.isNotEmpty)
//                 // Parent with submenu: Hover-only (no click)
//                   span(
//                     classes:
//                     'fi-nav-link fi-nav-parent ${(_isNavItemMatch(currentPath, item.href, item.slug, item.name) || item.subItems.any((s) => _isNavItemMatch(currentPath, s.href, s.slug, s.name))) ? 'active' : ''}',
//                     [
//                       text(item.name),
//                       span(classes: 'fi-caret', [text('▾')]),
//                     ],
//                   )
//                 else
//                   Link(
//                     to: item.href,
//                     classes:
//                     'fi-nav-link ${_isNavItemMatch(currentPath, item.href, item.slug, item.name) ? 'active' : ''}',
//                     children: [text(item.name)],
//                   ),
//                 if (item.subItems.isNotEmpty)
//                   div(classes: 'fi-dropdown', [
//                     for (final sub in item.subItems)
//                       Link(
//                         to: sub.href,
//                         classes:
//                         'fi-dropdown-item ${_isNavItemMatch(currentPath, sub.href, sub.slug, sub.name) ? 'active' : ''}',
//                         children: [text(sub.name)],
//                       ),
//                   ]),
//               ]),
//
//             // Dynamic Auth Menu: Hover-only parent, clickable submenu
//             if (auth.isLoggedIn)
//               li(classes: 'fi-nav-item fi-auth-nav-item', [
//                 span(
//                   classes:
//                   'fi-nav-link fi-nav-parent fi-nav-user-trigger ${isProfileRoute ? 'active' : ''}',
//                   [
//                     if (auth.profileImageUrl.isNotEmpty)
//                       img(
//                         src: auth.profileImageUrl,
//                         alt: displayName,
//                         classes: 'fi-nav-avatar',
//                       )
//                     else
//                       span(
//                         classes: 'material-symbols-outlined fi-nav-user-icon',
//                         [text('account_circle')],
//                       ),
//                     text(displayName),
//                     span(classes: 'fi-caret', [text('▾')]),
//                   ],
//                 ),
//                 div(classes: 'fi-dropdown', [
//                   Link(
//                     to: '/profile',
//                     classes:
//                     'fi-dropdown-item ${isProfileRoute ? 'active' : ''}',
//                     children: [text('My Profile')],
//                   ),
//                   button(
//                     type: ButtonType.button,
//                     classes: 'fi-dropdown-item fi-dropdown-btn fi-logout-btn',
//                     onClick: _handleLogout,
//                     [text('Logout')],
//                   ),
//                 ]),
//               ])
//             else
//               li(classes: 'fi-nav-item fi-auth-nav-item', [
//                 span(
//                   classes:
//                   'fi-nav-link fi-nav-parent ${isAuthRoute ? 'active' : ''}',
//                   [
//                     text('Register / Login'),
//                     span(classes: 'fi-caret', [text('▾')]),
//                   ],
//                 ),
//                 div(classes: 'fi-dropdown', [
//                   Link(
//                     to: '/user-registration',
//                     classes:
//                     'fi-dropdown-item ${currentPath == '/user-registration' ? 'active' : ''}',
//                     children: [text('Register')],
//                   ),
//                   Link(
//                     to: '/user-login',
//                     classes:
//                     'fi-dropdown-item ${currentPath == '/user-login' ? 'active' : ''}',
//                     children: [text('Login')],
//                   ),
//                   a(
//                     href: ApiEndpoints.adminDashboardUrl,
//                     target: Target.blank,
//                     attributes: {'rel': 'noopener noreferrer'},
//                     classes: 'fi-dropdown-item',
//                     [text('Admin Login')],
//                   ),
//                 ]),
//               ]),
//           ]),
//         ]),
//       ]),
//     ]);
//   }
// }

import 'package:force_india_web/providers/api_providers.dart';
import 'package:force_india_web/providers/auth_provider.dart';
import 'package:force_india_web/providers/content_providers.dart';
import 'package:intl/intl.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_riverpod/jaspr_riverpod.dart';
import 'package:jaspr_router/jaspr_router.dart';

import '../core/api/api_endpoints.dart';
import '../model/nav_menu_model.dart';
import '../widgets/style/rs_t_i_b.dart';

class FiNavbar extends StatefulComponent {
  final String activePath;
  final String? dateText;
  final String? latestHeadline;
  final String? latestUrl;
  final String? initialSearchQuery;
  final Function(String query)? onSearch;

  const FiNavbar({
    this.activePath = '/',
    this.dateText,
    this.latestHeadline,
    this.latestUrl,
    this.initialSearchQuery,
    this.onSearch,
    super.key,
  });

  @override
  State<FiNavbar> createState() => _FiNavbarState();
}

class _FiNavbarState extends State<FiNavbar> {
  static List<NavMenuItem> _cachedMenuItems = const <NavMenuItem>[];
  static final List<String> _recentSearches = <String>[];

  bool _mobileMenuOpen = false;
  String? _openMobileDropdown;
  bool _userToggledDropdown = false;
  bool _showSearchDropdown = false;
  bool _filterRecents = false;
  final TextEditingController _searchCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    final initial = (component.initialSearchQuery ?? '').trim();
    _searchCtrl.text = initial;
    if (initial.isNotEmpty) {
      _saveRecentSearch(initial);
    }

    if (kIsWeb) {
      Future.microtask(() {
        if (!mounted) return;
        final auth = context.read(authProvider);
        if (auth.isLoggedIn && auth.userName.isEmpty && !auth.isLoading) {
          context.read(authProvider.notifier).loadProfile();
        }
      });
    }
  }

  @override
  void didUpdateComponent(covariant FiNavbar oldComponent) {
    super.didUpdateComponent(oldComponent);
    if (oldComponent.activePath != component.activePath) {
      _mobileMenuOpen = false;
      _userToggledDropdown = false;
      _openMobileDropdown = null;
    }
    if (oldComponent.initialSearchQuery != component.initialSearchQuery) {
      final updated = (component.initialSearchQuery ?? '').trim();
      _searchCtrl.text = updated;
      if (updated.isNotEmpty) {
        _saveRecentSearch(updated);
      }
    }
  }

  void _saveRecentSearch(String raw) {
    final q = raw.trim();
    if (q.isEmpty) return;
    _recentSearches.removeWhere((e) => e.toLowerCase() == q.toLowerCase());
    _recentSearches.insert(0, q);
    if (_recentSearches.length > 6) {
      _recentSearches.removeRange(6, _recentSearches.length);
    }
  }

  void _removeRecentSearch(String item) {
    setState(() {
      _recentSearches.remove(item);
      if (_recentSearches.isEmpty) {
        _showSearchDropdown = false;
      }
    });
  }

  void _clearRecentSearches() {
    setState(() {
      _recentSearches.clear();
      _showSearchDropdown = false;
    });
  }

  void _onSearchFocus() {
    setState(() {
      _filterRecents = false;
      _showSearchDropdown = _recentSearches.isNotEmpty;
    });
  }

  void _onSearchBlur() {
    Future.delayed(const Duration(milliseconds: 160), () {
      if (!mounted) return;
      setState(() => _showSearchDropdown = false);
    });
  }

  void _onSearchInput(String raw) {
    _searchCtrl.text = raw;
    final q = raw.trim();
    setState(() {
      _filterRecents = q.isNotEmpty;
      _showSearchDropdown = _getVisibleRecents().isNotEmpty;
    });
  }

  List<String> _getVisibleRecents() {
    if (_recentSearches.isEmpty) return const <String>[];
    if (!_filterRecents) return _recentSearches;
    final q = _searchCtrl.text.trim().toLowerCase();
    if (q.isEmpty) return _recentSearches;
    return _recentSearches
        .where((item) => item.toLowerCase().contains(q))
        .toList();
  }

  void _handleSearch([String? forcedQuery]) {
    final query = (forcedQuery ?? _searchCtrl.text).trim();
    if (query.isEmpty) return;

    _searchCtrl.text = query;
    _saveRecentSearch(query);

    setState(() {
      _showSearchDropdown = false;
      _filterRecents = false;
      _mobileMenuOpen = false;
      _userToggledDropdown = false;
      _openMobileDropdown = null;
    });

    if (component.onSearch != null) {
      component.onSearch!(query);
      return;
    }

    Router.of(context).push('/search?q=${Uri.encodeQueryComponent(query)}');
  }

  void _handleLogout() {
    context.read(authProvider.notifier).logout();
    setState(() {
      _mobileMenuOpen = false;
      _userToggledDropdown = false;
      _openMobileDropdown = null;
    });
    Router.of(context).push('/');
  }

  void _closeMobileMenu() {
    if (!_mobileMenuOpen &&
        !_userToggledDropdown &&
        _openMobileDropdown == null) {
      return;
    }
    setState(() {
      _mobileMenuOpen = false;
      _userToggledDropdown = false;
      _openMobileDropdown = null;
    });
  }

  void _toggleMobileDropdown(String key, String? currentOpenKey) {
    setState(() {
      _userToggledDropdown = true;
      _openMobileDropdown = (currentOpenKey == key) ? null : key;
    });
  }

  String? _findActiveDropdownKey(
      List<NavMenuItem> navItems,
      String currentPath,
      bool isLoggedIn,
      bool isProfileRoute,
      bool isAuthRoute,
      ) {
    for (final item in navItems) {
      if (item.subItems.isNotEmpty &&
          (_isNavItemMatch(currentPath, item.href, item.slug, item.name) ||
              item.subItems.any(
                    (s) => _isNavItemMatch(currentPath, s.href, s.slug, s.name),
              ))) {
        return 'nav:${item.name}';
      }
    }
    if (isLoggedIn && isProfileRoute) return 'auth:user';
    if (!isLoggedIn && isAuthRoute) return 'auth:guest';
    return null;
  }

  String _formatTodayDate() {
    return DateFormat('EEEE, MMMM d, y').format(DateTime.now());
  }

  String _resolveActivePath() {
    final propPath = component.activePath.trim();
    if (kIsWeb) {
      final browserPath = Uri.base.path.trim();
      if (browserPath.isNotEmpty) {
        if (propPath.isEmpty || propPath == '/') {
          return browserPath;
        }
        final cleanProp = propPath.replaceAll(RegExp(r'^/+|/+$'), '');
        final cleanBrowser = browserPath.replaceAll(RegExp(r'^/+|/+$'), '');
        if (cleanBrowser.startsWith('$cleanProp/')) {
          return browserPath;
        }
      }
    }
    return propPath;
  }

  String _normalizePath(String raw) {
    final withoutQuery =
    raw.split('?').first.split('#').first.trim().toLowerCase();
    return withoutQuery.replaceAll(RegExp(r'^/+|/+$'), '');
  }

  String _slugify(String raw) {
    return raw
        .trim()
        .toLowerCase()
        .replaceAll('&', 'and')
        .replaceAll(RegExp(r'[^a-z0-9]+'), '-')
        .replaceAll(RegExp(r'^-+|-+$'), '');
  }

  String _stripCategorySuffix(String value) {
    return value
        .replaceAll('_', '-')
        .replaceFirst(RegExp(r'-(news|articles|posts|updates)$'), '');
  }

  bool _isNavItemMatch(
      String activePath,
      String href,
      String slug,
      String name,
      ) {
    final cleanActive = _normalizePath(activePath);
    final cleanHref = _normalizePath(href);

    if (cleanHref.isEmpty) {
      return cleanActive.isEmpty;
    }
    if (cleanActive.isEmpty) {
      return false;
    }

    if (cleanActive == cleanHref || cleanActive.startsWith('$cleanHref/')) {
      return true;
    }

    final activeSeg = cleanActive.split('/').last.replaceAll('_', '-');
    if (activeSeg.isEmpty) return false;
    final activeBase = _stripCategorySuffix(activeSeg);

    final candidates = <String>{
      cleanHref.split('/').last.replaceAll('_', '-'),
      _normalizePath(slug).split('/').last.replaceAll('_', '-'),
      _slugify(name),
    }..removeWhere((e) => e.isEmpty);

    for (final c in candidates) {
      if (activeSeg == c) return true;
      final cBase = _stripCategorySuffix(c);
      if (cBase.isNotEmpty && activeBase == cBase) return true;
    }

    return false;
  }

  Map<String, dynamic> _unwrapMap(dynamic raw) {
    if (raw is! Map) return const <String, dynamic>{};
    final map = Map<String, dynamic>.from(raw);
    if (map['DATA'] is Map) return _unwrapMap(map['DATA']);
    if (map['data'] is Map) return _unwrapMap(map['data']);
    return map;
  }

  ({String title, String url}) _extractLatestNews(dynamic rawData) {
    final map = _unwrapMap(rawData);
    const candidateKeys = [
      'latest_news',
      'breaking_news',
      'short_takes',
      'service_news',
      'industry_news',
      'posts',
    ];

    for (final key in candidateKeys) {
      final list = map[key];
      if (list is List && list.isNotEmpty) {
        for (final item in list) {
          if (item is Map) {
            final title =
            (item['PR_TITLE'] ?? item['title'] ?? '').toString().trim();
            final slug =
            (item['PR_SLUG'] ?? item['slug'] ?? '').toString().trim();
            if (title.isNotEmpty) {
              return (
              title: title,
              url: slug.isNotEmpty ? '/blog/$slug' : '/',
              );
            }
          }
        }
      }
    }
    return (title: '', url: '/');
  }

  Component _buildRecentSearchDropdown(List<String> items) {
    return div(
      classes: 'fi-search-dropdown',
      events: {
        'mousedown': (e) => e.preventDefault(),
      },
      [
        div(classes: 'fi-search-dd-header', [
          span([text('Recent Searches')]),
          button(
            type: ButtonType.button,
            classes: 'fi-search-dd-clear',
            onClick: _clearRecentSearches,
            [text('Clear')],
          ),
        ]),
        for (final recent in items)
          div(classes: 'fi-search-recent-row', [
            button(
              type: ButtonType.button,
              classes: 'fi-search-recent-btn',
              onClick: () => _handleSearch(recent),
              [
                span(
                  classes: 'material-symbols-outlined fi-search-dd-icon',
                  [text('history')],
                ),
                span(classes: 'fi-search-recent-text', [text(recent)]),
              ],
            ),
            button(
              type: ButtonType.button,
              classes: 'fi-search-recent-remove',
              attributes: {'aria-label': 'Remove'},
              onClick: () => _removeRecentSearch(recent),
              [text('×')],
            ),
          ]),
      ],
    );
  }

  @override
  Component build(BuildContext context) {
    final auth = context.watch(authProvider);
    final menuAsync = context.watch(menuProvider);
    final homeAsync = context.watch(homePageProvider);

    final fetchedItems = menuAsync.maybeWhen<List<NavMenuItem>>(
      data: (list) => list.reversed
          .map((e) => NavMenuItem.fromApi(e))
          .where((item) => item.name.isNotEmpty)
          .toList(),
      orElse: () => const <NavMenuItem>[],
    );

    if (fetchedItems.isNotEmpty) {
      _cachedMenuItems = fetchedItems;
    }

    final dynamicItems =
    fetchedItems.isNotEmpty ? fetchedItems : _cachedMenuItems;

    final hasHomeFromApi =
    dynamicItems.any((item) => item.name.trim().toLowerCase() == 'home');
    final navItems = <NavMenuItem>[
      if (!hasHomeFromApi) const NavMenuItem(name: 'Home', slug: ''),
      ...dynamicItems,
    ];

    final resolvedDate = (component.dateText ?? '').trim().isNotEmpty
        ? component.dateText!.trim()
        : _formatTodayDate();

    final apiLatest = homeAsync.maybeWhen(
      data: (res) => res.success
          ? _extractLatestNews(res.data)
          : (title: '', url: '/'),
      orElse: () => (title: '', url: '/'),
    );

    final resolvedLatestHeadline =
    (component.latestHeadline ?? '').trim().isNotEmpty
        ? component.latestHeadline!.trim()
        : apiLatest.title;
    final resolvedLatestUrl = (component.latestUrl ?? '').trim().isNotEmpty
        ? component.latestUrl!.trim()
        : apiLatest.url;

    final currentPath = _resolveActivePath();
    final cleanCurrentPath = _normalizePath(currentPath);

    final isAuthRoute = cleanCurrentPath == 'user-login' ||
        cleanCurrentPath == 'user-registration' ||
        cleanCurrentPath == 'forgot-password';
    final isProfileRoute = cleanCurrentPath == 'profile';
    final displayName =
    auth.userName.trim().isNotEmpty ? auth.userName.trim() : 'My Account';

    final visibleRecents = _getVisibleRecents();
    final shouldShowDropdown =
        _showSearchDropdown && visibleRecents.isNotEmpty;

    final activeDropdownKey = _findActiveDropdownKey(
      navItems,
      currentPath,
      auth.isLoggedIn,
      isProfileRoute,
      isAuthRoute,
    );
    final effectiveOpenDropdown =
    _userToggledDropdown ? _openMobileDropdown : activeDropdownKey;

    return header(classes: 'fi-header-wrap', [
      // 1. COMPACT TOP UTILITY BAR
      div(classes: 'fi-topbar', [
        div(classes: 'fi-container fi-topbar-inner', [
          span(classes: 'fi-date-text', [text(resolvedDate)]),
          if (resolvedLatestHeadline.isNotEmpty)
            div(classes: 'fi-latest-strip', [
              span(classes: 'fi-latest-label', [
                span(classes: 'fi-latest-dot', []),
                text('Latest'),
              ]),
              Link(
                to: resolvedLatestUrl,
                classes: 'fi-latest-link',
                children: [text(resolvedLatestHeadline)],
              ),
            ]),
        ]),
      ]),

      // 2. COMPACT MIDDLE BRAND BAR
      div(classes: 'fi-brand-bar', [
        div(classes: 'fi-container fi-brand-grid', [
          div(classes: 'fi-social-row', [
            // New X (Twitter) Logo
            a(
              href: 'https://x.com/FORCEmagazine',
              target: Target.blank,
              classes: 'fi-social-icon',
              attributes: {'aria-label': 'X (Twitter)'},
              [
                svg(attributes: {'viewBox': '0 0 24 24'}, [
                  path(attributes: {
                    'd':
                    'M18.244 2.25h3.308l-7.227 8.26 8.502 11.24H16.17l-5.214-6.817L4.99 21.75H1.68l7.73-8.835L1.254 2.25H8.08l4.713 6.231zm-1.161 17.52h1.833L7.084 4.126H5.117z'
                  }, []),
                ]),
              ],
            ),
            a(
              href: 'https://www.facebook.com/FORCEmagazine',
              target: Target.blank,
              classes: 'fi-social-icon',
              attributes: {'aria-label': 'Facebook'},
              [
                svg(attributes: {'viewBox': '0 0 24 24'}, [
                  path(attributes: {
                    'd':
                    'M15.12 5.32H17V2.14A26.11 26.11 0 0 0 14.26 2c-2.72 0-4.58 1.66-4.58 4.7v2.62H6.61v3.56h3.07V22h3.68v-9.12h3.06l.46-3.56h-3.52V7.05c0-1.05.29-1.73 1.76-1.73z'
                  }, []),
                ]),
              ],
            ),
            a(
              href: 'https://www.instagram.com/force.magazine/',
              target: Target.blank,
              classes: 'fi-social-icon',
              attributes: {'aria-label': 'Instagram'},
              [
                svg(attributes: {'viewBox': '0 0 24 24'}, [
                  path(attributes: {
                    'd':
                    'M7.8 2h8.4C19.4 2 22 4.6 22 7.8v8.4a5.8 5.8 0 0 1-5.8 5.8H7.8C4.6 22 2 19.4 2 16.2V7.8A5.8 5.8 0 0 1 7.8 2zm-.2 2A3.6 3.6 0 0 0 4 7.6v8.8C4 18.39 5.61 20 7.6 20h8.8a3.6 3.6 0 0 0 3.6-3.6V7.6C20 5.61 18.39 4 16.4 4H7.6zm9.65 1.5a1.25 1.25 0 0 1 1.25 1.25A1.25 1.25 0 0 1 17.25 8 1.25 1.25 0 0 1 16 6.75a1.25 1.25 0 0 1 1.25-1.25zM12 7a5 5 0 0 1 5 5 5 5 0 0 1-5 5 5 5 0 0 1-5-5 5 5 0 0 1 5-5zm0 2a3 3 0 0 0-3 3 3 3 0 0 0 3 3 3 3 0 0 0 3-3 3 3 0 0 0-3-3z'
                  }, []),
                ]),
              ],
            ),
            a(
              href: 'https://www.youtube.com/channel/UCW2BKQiTJRp7GqdVFIn4ZaQ',
              target: Target.blank,
              classes: 'fi-social-icon',
              attributes: {'aria-label': 'YouTube'},
              [
                svg(attributes: {'viewBox': '0 0 24 24'}, [
                  path(attributes: {
                    'd':
                    'M23.5 6.19a3.02 3.02 0 0 0-2.12-2.14C19.5 3.5 12 3.5 12 3.5s-7.5 0-9.38.55A3.02 3.02 0 0 0 .5 6.19C0 8.07 0 12 0 12s0 3.93.5 5.81a3.02 3.02 0 0 0 2.12 2.14c1.88.55 9.38.55 9.38.55s7.5 0 9.38-.55a3.02 3.02 0 0 0 2.12-2.14C24 15.93 24 12 24 12s0-3.93-.5-5.81zM9.54 15.57V8.43L15.82 12l-6.28 3.57z'
                  }, []),
                ]),
              ],
            ),
          ]),

          Link(
            to: '/',
            classes: 'fi-logo-link',
            children: [
              img(
                src: '/logos/force_logo.gif',
                alt: 'FORCE - National Security and Aerospace Newsmagazine',
                classes: 'fi-logo-img',
              ),
            ],
          ),

          form(
            classes: 'fi-search-wrap',
            events: {
              'submit': (e) {
                e.preventDefault();
                _handleSearch();
              },
            },
            [
              input(
                type: InputType.text,
                classes: 'fi-search-input',
                value: _searchCtrl.text,
                attributes: {
                  'placeholder': 'Search Posts',
                  'autocomplete': 'off',
                },
                onInput: (value) => _onSearchInput((value ?? '').toString()),
                onChange: (value) => _onSearchInput((value ?? '').toString()),
                events: {
                  'focus': (_) => _onSearchFocus(),
                  'blur': (_) => _onSearchBlur(),
                },
              ),
              button(
                type: ButtonType.submit,
                classes: 'fi-search-btn',
                [
                  span(
                    classes: 'material-symbols-outlined',
                    attributes: {'style': 'font-size: 16px;'},
                    [text('search')],
                  ),
                ],
              ),
              if (shouldShowDropdown) _buildRecentSearchDropdown(visibleRecents),
            ],
          ),
        ]),
      ]),

      // 3. STICKY NAVIGATION PATTI / BAND
      nav(classes: 'fi-navbar', [
        div(classes: 'fi-container', [
          button(
            type: ButtonType.button,
            classes: 'fi-mobile-toggle',
            events: {
              'click': (_) => setState(() {
                _mobileMenuOpen = !_mobileMenuOpen;
                _userToggledDropdown = false;
                _openMobileDropdown = null;
              }),
            },
            [
              span(
                classes: 'material-symbols-outlined',
                [text(_mobileMenuOpen ? 'close' : 'menu')],
              ),
              text('MENU'),
            ],
          ),
          ul(classes: 'fi-nav-list ${_mobileMenuOpen ? 'open' : ''}', [
            for (final item in navItems)
              li(
                classes:
                'fi-nav-item ${item.subItems.isNotEmpty && effectiveOpenDropdown == 'nav:${item.name}' ? 'mobile-open' : ''}',
                events: item.subItems.isEmpty
                    ? {'click': (_) => _closeMobileMenu()}
                    : null,
                [
                  if (item.subItems.isNotEmpty)
                    span(
                      classes:
                      'fi-nav-link fi-nav-parent ${(_isNavItemMatch(currentPath, item.href, item.slug, item.name) || item.subItems.any((s) => _isNavItemMatch(currentPath, s.href, s.slug, s.name))) ? 'active' : ''}',
                      events: {
                        'click': (_) => _toggleMobileDropdown(
                          'nav:${item.name}',
                          effectiveOpenDropdown,
                        ),
                      },
                      [
                        text(item.name),
                        span(classes: 'fi-caret', [text('▾')]),
                      ],
                    )
                  else
                    Link(
                      to: item.href,
                      classes:
                      'fi-nav-link ${_isNavItemMatch(currentPath, item.href, item.slug, item.name) ? 'active' : ''}',
                      children: [text(item.name)],
                    ),
                  if (item.subItems.isNotEmpty)
                    div(
                      classes: 'fi-dropdown',
                      events: {'click': (_) => _closeMobileMenu()},
                      [
                        for (final sub in item.subItems)
                          Link(
                            to: sub.href,
                            classes:
                            'fi-dropdown-item ${_isNavItemMatch(currentPath, sub.href, sub.slug, sub.name) ? 'active' : ''}',
                            children: [text(sub.name)],
                          ),
                      ],
                    ),
                ],
              ),

            // Dynamic Auth Menu: Desktop hover | Mobile click accordion
            if (auth.isLoggedIn)
              li(
                classes:
                'fi-nav-item fi-auth-nav-item ${effectiveOpenDropdown == 'auth:user' ? 'mobile-open' : ''}',
                [
                  span(
                    classes:
                    'fi-nav-link fi-nav-parent fi-nav-user-trigger ${isProfileRoute ? 'active' : ''}',
                    events: {
                      'click': (_) => _toggleMobileDropdown(
                        'auth:user',
                        effectiveOpenDropdown,
                      ),
                    },
                    [
                      if (auth.profileImageUrl.isNotEmpty)
                        img(
                          src: auth.profileImageUrl,
                          alt: displayName,
                          classes: 'fi-nav-avatar',
                        )
                      else
                        span(
                          classes: 'material-symbols-outlined fi-nav-user-icon',
                          [text('account_circle')],
                        ),
                      text(displayName),
                      span(classes: 'fi-caret', [text('▾')]),
                    ],
                  ),
                  div(
                    classes: 'fi-dropdown',
                    events: {'click': (_) => _closeMobileMenu()},
                    [
                      Link(
                        to: '/profile',
                        classes:
                        'fi-dropdown-item ${isProfileRoute ? 'active' : ''}',
                        children: [text('My Profile')],
                      ),
                      button(
                        type: ButtonType.button,
                        classes:
                        'fi-dropdown-item fi-dropdown-btn fi-logout-btn',
                        onClick: _handleLogout,
                        [text('Logout')],
                      ),
                    ],
                  ),
                ],
              )
            else
              li(
                classes:
                'fi-nav-item fi-auth-nav-item ${effectiveOpenDropdown == 'auth:guest' ? 'mobile-open' : ''}',
                [
                  span(
                    classes:
                    'fi-nav-link fi-nav-parent ${isAuthRoute ? 'active' : ''}',
                    events: {
                      'click': (_) => _toggleMobileDropdown(
                        'auth:guest',
                        effectiveOpenDropdown,
                      ),
                    },
                    [
                      text('Register / Login'),
                      span(classes: 'fi-caret', [text('▾')]),
                    ],
                  ),
                  div(
                    classes: 'fi-dropdown',
                    events: {'click': (_) => _closeMobileMenu()},
                    [
                      Link(
                        to: '/user-registration',
                        classes:
                        'fi-dropdown-item ${cleanCurrentPath == 'user-registration' ? 'active' : ''}',
                        children: [text('Register')],
                      ),
                      Link(
                        to: '/user-login',
                        classes:
                        'fi-dropdown-item ${cleanCurrentPath == 'user-login' ? 'active' : ''}',
                        children: [text('Login')],
                      ),
                      a(
                        href: ApiEndpoints.siteBaseUrl,
                        target: Target.blank,
                        attributes: {'rel': 'noopener noreferrer'},
                        classes: 'fi-dropdown-item',
                        [text('Admin Login')],
                      ),
                    ],
                  ),
                ],
              ),
          ]),
        ]),
      ]),
    ]);
  }
}