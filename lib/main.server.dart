//
//
// library;
//
// import 'dart:async';
// import 'dart:io';
//
// import 'package:jaspr/dom.dart';
// import 'package:jaspr/server.dart';
// import 'package:shelf/shelf.dart';
// import 'package:shelf/shelf_io.dart' as shelf_io;
//
// import 'app.dart';
// import 'core/api/api_proxy_handler.dart';
// import 'main.server.options.dart';
//
// HttpServer? _activeServer;
//
// const _kHomeTitle =
//     'Force India | National Security and Aerospace Newsmagazine';
// const _kSmallWords = {
//   'of',
//   'the',
//   'for',
//   'and',
//   'in',
//   'on',
//   'to',
//   'a',
//   'an',
//   'with',
// };
// const _kStaticRouteTitles = <String, String>{
//   '/': _kHomeTitle,
//   '/in-this-issue': 'Force India | In This Issue',
//   '/old-editions': 'Force India | Old Editions',
//   '/category/columns': 'Force India | Columns',
//   '/about-us': 'Force India | About Us',
//   '/editorial-calendar': 'Force India | Editorial Calendar',
//   '/contact-us': 'Force India | Contact Us',
//   '/interview': 'Force India | Interview',
//   '/about-the-editors': 'Force India | About the Editors',
//   '/praise-for-force': 'Force India | Praise for Force',
//   '/terms-and-conditions': 'Force India | Terms and Conditions',
//   '/privacy-policy': 'Force India | Privacy Policy',
//   '/advertise': 'Force India | Advertise With Us',
//   '/user-registration': 'Force India | Register',
//   '/user-login': 'Force India | Login',
//   '/forgot-password': 'Force India | Reset Your Password',
//   '/profile': 'Force India | My Profile',
//   '/banner': 'Force India | Banner',
//   '/subscribe': 'Force India | Subscribe Now',
// };
//
// String _resolvePageTitle(Uri uri) {
//   final normalized = '/${uri.path}'
//       .replaceAll(RegExp(r'/+'), '/')
//       .replaceFirst(RegExp(r'/$'), '');
//   final path = normalized.isEmpty ? '/' : normalized;
//
//   final exact = _kStaticRouteTitles[path];
//   if (exact != null) return exact;
//
//   if (path == '/search') {
//     final q = (uri.queryParameters['q'] ?? '').trim();
//     return q.isNotEmpty ? 'Force India | Search: $q' : 'Force India | Search';
//   }
//   if (path.startsWith('/archives/')) {
//     return 'Force India | Print Edition';
//   }
//   if (path.startsWith('/old-editions/')) {
//     final parts = path.split('/').where((p) => p.isNotEmpty).toList();
//     final year = parts.isNotEmpty ? parts.last : '';
//     return year.isNotEmpty
//         ? 'Force India | Old Editions $year'
//         : 'Force India | Old Editions';
//   }
//
//   final parts = path.split('/').where((p) => p.isNotEmpty).toList();
//   if (parts.isEmpty) return _kHomeTitle;
//
//   var decoded = parts.last;
//   try {
//     decoded = Uri.decodeComponent(decoded);
//   } catch (_) {}
//
//   final words = decoded
//       .replaceAll(RegExp(r'[-_]+'), ' ')
//       .trim()
//       .split(RegExp(r'\s+'))
//       .where((w) => w.isNotEmpty)
//       .toList();
//
//   if (words.isEmpty) return _kHomeTitle;
//
//   final formatted = [
//     for (var i = 0; i < words.length; i++)
//       (i > 0 && _kSmallWords.contains(words[i].toLowerCase()))
//           ? words[i].toLowerCase()
//           : '${words[i][0].toUpperCase()}${words[i].substring(1).toLowerCase()}',
//   ].join(' ');
//
//   return 'Force India | $formatted';
// }
//
// Future<void> main() async {
//   Jaspr.initializeApp(
//     options: defaultServerOptions,
//   );
//
//   final jasprHandler = serveApp((request, render) {
//     return render(
//       Document(
//         title: _resolvePageTitle(request.url),
//       head: [
//       // Google tag (gtag.js)
//       script(
//       src: 'https://www.googletagmanager.com/gtag/js?id=G-8Z0M3TF4DV',
//         attributes: {'async': ''},
//       ),
//         script(content: r'''
//             window.dataLayer = window.dataLayer || [];
//             function gtag(){dataLayer.push(arguments);}
//             gtag('js', new Date());
//             gtag('config', 'G-8Z0M3TF4DV');
//           '''),
//         meta(
//           name: 'viewport',
//           content: 'width=device-width, initial-scale=1.0',
//         ),
//           meta(
//             name: 'viewport',
//             content: 'width=device-width, initial-scale=1.0',
//           ),
//           link(
//             rel: 'icon',
//             href: '/logos/?v=2',
//             attributes: {'type': 'image/gif'},
//           ),
//           link(
//             rel: 'shortcut icon',
//             href: '/logos/force_favicon.png?v=2',
//             attributes: {'type': 'image/gif'},
//           ),
//           link(
//             rel: 'apple-touch-icon',
//             href: '/logos/force_favicon.pngf?v=2',
//           ),
//           link(rel: 'preconnect', href: 'https://fonts.googleapis.com'),
//           link(
//             rel: 'preconnect',
//             href: 'https://fonts.gstatic.com',
//             attributes: {'crossorigin': ''},
//           ),
//           link(
//             rel: 'stylesheet',
//             href:
//             'https://fonts.googleapis.com/css2?family=Merriweather:wght@400;700;900&family=Open+Sans:wght@400;500;600;700&family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap',
//           ),
//           link(
//             rel: 'stylesheet',
//             href:
//             'https://fonts.googleapis.com/css2?family=Merriweather:wght@400;700;900&family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap',
//           ),
//           link(
//             rel: 'stylesheet',
//             href:
//             'https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@24,400,0,0',
//           ),
//
//           // Modular CSS Files (Keep responsive_scale.css first)
//           link(rel: 'stylesheet', href: '/css/responsive_scale.css'),
//           link(rel: 'stylesheet', href: '/css/fi_navbar.css'),
//           link(rel: 'stylesheet', href: '/css/fi_categories.css'),
//           link(rel: 'stylesheet', href: '/css/fi_sidebar.css'),
//           link(rel: 'stylesheet', href: '/css/fi_footer.css'),
//           link(rel: 'stylesheet', href: '/css/force_news_widgets.css'),
//           link(rel: 'stylesheet', href: '/css/fi_home.css'),
//           link(rel: 'stylesheet', href: '/css/fi_detail.css'),
//           link(rel: 'stylesheet', href: '/css/fi_current_print_edition.css'),
//           link(rel: 'stylesheet', href: '/css/fi_old_print_edition.css'),
//           link(rel: 'stylesheet', href: '/css/fi_archived.css'),
//           link(rel: 'stylesheet', href: '/css/fi_stories.css'),
//           link(rel: 'stylesheet', href: '/css/fi_auth.css'),
//           link(rel: 'stylesheet', href: '/css/fi_advertise.css'),
//           link(rel: 'stylesheet', href: '/css/fi_subscribe_box.css'),
//           link(rel: 'stylesheet', href: '/css/fi_subscribe.css'),
//           script(src: 'https://checkout.razorpay.com/v1/checkout.js'),
//           script(src: '/js/fi_razorpay.js'),
//           script(content: r'''
//             (function() {
//               var BASE = 'Force India';
//               var HOME_TITLE = 'Force India | National Security and Aerospace Newsmagazine';
//               var SMALL = { of: 1, the: 1, for: 1, and: 1, in: 1, on: 1, to: 1, a: 1, an: 1, with: 1 };
//               var ROUTE_TITLES = {
//                 '/': HOME_TITLE,
//                 '/in-this-issue': 'Force India | In This Issue',
//                 '/old-editions': 'Force India | Old Editions',
//                 '/category/columns': 'Force India | Columns',
//                 '/about-us': 'Force India | About Us',
//                 '/editorial-calendar': 'Force India | Editorial Calendar',
//                 '/contact-us': 'Force India | Contact Us',
//                 '/interview': 'Force India | Interview',
//                 '/about-the-editors': 'Force India | About the Editors',
//                 '/praise-for-force': 'Force India | Praise for Force',
//                 '/terms-and-conditions': 'Force India | Terms and Conditions',
//                 '/privacy-policy': 'Force India | Privacy Policy',
//                 '/advertise': 'Force India | Advertise With Us',
//                 '/user-registration': 'Force India | Register',
//                 '/user-login': 'Force India | Login',
//                 '/forgot-password': 'Force India | Reset Your Password',
//                 '/profile': 'Force India | My Profile',
//                 '/banner': 'Force India | Banner',
//                 '/subscribe': 'Force India | Subscribe Now'
//               };
//
//               function slugToTitle(raw) {
//                 var decoded = raw;
//                 try { decoded = decodeURIComponent(raw); } catch (_) {}
//                 return decoded
//                   .replace(/[-_]+/g, ' ')
//                   .trim()
//                   .split(/\s+/)
//                   .filter(Boolean)
//                   .map(function(w, i) {
//                     var low = w.toLowerCase();
//                     if (i > 0 && SMALL[low]) return low;
//                     return low.charAt(0).toUpperCase() + low.slice(1);
//                   })
//                   .join(' ');
//               }
//
//               function syncTitle() {
//                 var path = window.location.pathname.replace(/\/+$/, '') || '/';
//                 if (ROUTE_TITLES[path]) {
//                   document.title = ROUTE_TITLES[path];
//                   return;
//                 }
//                 if (path === '/search') {
//                   var q = (new URLSearchParams(window.location.search).get('q') || '').trim();
//                   document.title = q ? (BASE + ' | Search: ' + q) : (BASE + ' | Search');
//                   return;
//                 }
//                 if (path.indexOf('/archives/') === 0) {
//                   document.title = BASE + ' | Print Edition';
//                   return;
//                 }
//                 if (path.indexOf('/old-editions/') === 0) {
//                   var year = path.split('/').filter(Boolean).pop() || '';
//                   document.title = year ? (BASE + ' | Old Editions ' + year) : (BASE + ' | Old Editions');
//                   return;
//                 }
//                 var parts = path.split('/').filter(Boolean);
//                 var last = parts.length ? parts[parts.length - 1] : '';
//                 document.title = last ? (BASE + ' | ' + slugToTitle(last)) : HOME_TITLE;
//               }
//
//              try {
//                 if ('scrollRestoration' in history) {
//                   history.scrollRestoration = 'manual';
//                 }
//               } catch (_) {}
//
//               var SCROLL_PREFIX = 'fi_scroll_v2:';
//               var INNER_SELECTOR =
//                 '.fi-cat-scroll-area, .fi-arc-scroll-area, [class*="-scroll-area"]';
//               var scrollMem = {};
//               var currentUrl = window.location.pathname + window.location.search;
//               var isRestoring = false;
//               var restoreTimer = null;
//               var restoreDeadline = null;
//               var restoreObserver = null;
//
//               function getUrlKey() {
//                 return window.location.pathname + window.location.search;
//               }
//
//               function getScrollY() {
//                 return window.scrollY || window.pageYOffset || 0;
//               }
//
//               function getInnerEl() {
//                 return document.querySelector(INNER_SELECTOR);
//               }
//
//               function getInnerY(el) {
//                 return el ? (el.scrollTop || 0) : 0;
//               }
//
//               function instantWindowScroll(y) {
//                 var target = Math.max(0, Math.round(y || 0));
//                 var root = document.documentElement;
//                 var prev = root ? root.style.scrollBehavior : '';
//                 if (root) root.style.scrollBehavior = 'auto';
//                 try {
//                   window.scrollTo({ top: target, left: 0, behavior: 'instant' });
//                 } catch (_) {
//                   window.scrollTo(0, target);
//                 }
//                 if (root) root.style.scrollBehavior = prev;
//               }
//
//               function resetAllScrollTop() {
//                 instantWindowScroll(0);
//                 var inner = getInnerEl();
//                 if (inner) inner.scrollTop = 0;
//               }
//
//               function saveScroll(url, winY, innerY) {
//                 if (!url) return;
//                 var state = {
//                   winY: Math.max(0, Math.round(winY || 0)),
//                   innerY: Math.max(0, Math.round(innerY || 0))
//                 };
//                 scrollMem[url] = state;
//                 try {
//                   sessionStorage.setItem(SCROLL_PREFIX + url, JSON.stringify(state));
//                 } catch (_) {}
//               }
//
//               function saveCurrentScroll(url) {
//                 saveScroll(url, getScrollY(), getInnerY(getInnerEl()));
//               }
//
//               function readScroll(url) {
//                 if (scrollMem[url]) {
//                   return scrollMem[url];
//                 }
//                 try {
//                   var raw = sessionStorage.getItem(SCROLL_PREFIX + url);
//                   if (raw) {
//                     var parsed = JSON.parse(raw);
//                     if (parsed && typeof parsed === 'object') {
//                       return {
//                         winY: Math.max(0, parseInt(parsed.winY, 10) || 0),
//                         innerY: Math.max(0, parseInt(parsed.innerY, 10) || 0)
//                       };
//                     }
//                   }
//                 } catch (_) {}
//                 return { winY: 0, innerY: 0 };
//               }
//
//               function cancelRestore() {
//                 isRestoring = false;
//                 if (restoreTimer) {
//                   clearInterval(restoreTimer);
//                   restoreTimer = null;
//                 }
//                 if (restoreDeadline) {
//                   clearTimeout(restoreDeadline);
//                   restoreDeadline = null;
//                 }
//                 if (restoreObserver) {
//                   try { restoreObserver.disconnect(); } catch (_) {}
//                   restoreObserver = null;
//                 }
//               }
//
//               function restoreScrollTo(saved) {
//                 cancelRestore();
//                 var targetWin = saved ? (saved.winY || 0) : 0;
//                 var targetInner = saved ? (saved.innerY || 0) : 0;
//
//                 if (targetWin <= 0 && targetInner <= 0) {
//                   resetAllScrollTop();
//                   return;
//                 }
//
//                 isRestoring = true;
//                 var minWaitUntil = Date.now() + 450;
//                 var settledCount = 0;
//
//                 function attempt() {
//                   if (!isRestoring) return;
//
//                   var winOk = true;
//                   if (targetWin > 0) {
//                     var maxWin = Math.max(
//                       0,
//                       document.documentElement.scrollHeight - window.innerHeight
//                     );
//                     if (maxWin >= targetWin - 4) {
//                       instantWindowScroll(targetWin);
//                       winOk = Math.abs(getScrollY() - targetWin) <= 4;
//                     } else {
//                       winOk = false;
//                     }
//                   } else {
//                     if (getScrollY() > 4) instantWindowScroll(0);
//                     winOk = getScrollY() <= 4;
//                   }
//
//                   var innerOk = true;
//                   if (targetInner > 0) {
//                     var inner = getInnerEl();
//                     if (inner) {
//                       var maxInner = Math.max(
//                         0,
//                         inner.scrollHeight - inner.clientHeight
//                       );
//                       if (maxInner >= targetInner - 4) {
//                         inner.scrollTop = targetInner;
//                         innerOk = Math.abs((inner.scrollTop || 0) - targetInner) <= 4;
//                       } else {
//                         innerOk = false;
//                       }
//                     } else {
//                       innerOk = false;
//                     }
//                   }
//
//                   if (winOk && innerOk && Date.now() >= minWaitUntil) {
//                     settledCount++;
//                     if (settledCount >= 3) {
//                       cancelRestore();
//                     }
//                   } else {
//                     settledCount = 0;
//                   }
//                 }
//
//                 requestAnimationFrame(attempt);
//                 restoreTimer = setInterval(attempt, 60);
//                 try {
//                   if (window.MutationObserver && document.body) {
//                     restoreObserver = new MutationObserver(attempt);
//                     restoreObserver.observe(document.body, {
//                       childList: true,
//                       subtree: true
//                     });
//                   }
//                 } catch (_) {}
//
//                 restoreDeadline = setTimeout(function() {
//                   if (isRestoring) {
//                     if (targetWin > 0) instantWindowScroll(targetWin);
//                     var inner = getInnerEl();
//                     if (inner && targetInner > 0) {
//                       inner.scrollTop = targetInner;
//                     }
//                     cancelRestore();
//                   }
//                 }, 3000);
//               }
//
//               document.addEventListener('scroll', function() {
//                 if (isRestoring) return;
//                 saveCurrentScroll(currentUrl);
//               }, true);
//
//               window.addEventListener('wheel', cancelRestore, { passive: true });
//               window.addEventListener('touchstart', cancelRestore, { passive: true });
//               window.addEventListener('keydown', function(e) {
//                 var k = e && e.key;
//                 if (
//                   k === 'ArrowDown' ||
//                   k === 'ArrowUp' ||
//                   k === 'PageDown' ||
//                   k === 'PageUp' ||
//                   k === 'Home' ||
//                   k === 'End' ||
//                   k === ' '
//                 ) {
//                   cancelRestore();
//                 }
//               });
//
//               function onForwardRoute() {
//                 cancelRestore();
//                 saveScroll(currentUrl, 0, 0);
//                 resetAllScrollTop();
//                 syncTitle();
//                 setTimeout(function() {
//                   if (!isRestoring) resetAllScrollTop();
//                   syncTitle();
//                 }, 0);
//                 setTimeout(syncTitle, 100);
//               }
//
//               function onPopRoute() {
//                 var nextUrl = getUrlKey();
//                 currentUrl = nextUrl;
//                 var saved = readScroll(nextUrl);
//                 syncTitle();
//                 setTimeout(syncTitle, 0);
//                 setTimeout(syncTitle, 100);
//                 restoreScrollTo(saved);
//               }
//
//               var origPush = history.pushState;
//               history.pushState = function() {
//                 saveCurrentScroll(currentUrl);
//                 origPush.apply(history, arguments);
//                 currentUrl = getUrlKey();
//                 onForwardRoute();
//               };
//
//               var origReplace = history.replaceState;
//               history.replaceState = function() {
//                 origReplace.apply(history, arguments);
//                 var nextUrl = getUrlKey();
//                 var changed = nextUrl !== currentUrl;
//                 currentUrl = nextUrl;
//                 if (changed && !isRestoring) {
//                   onForwardRoute();
//                 } else {
//                   syncTitle();
//                 }
//               };
//
//               window.addEventListener('popstate', onPopRoute);
//               window.addEventListener('DOMContentLoaded', syncTitle);
//               syncTitle();
//             })();
//           '''),
//         ],
//         body: const App(),
//       ),
//     );
//   });
//
//   FutureOr<Response> rootHandler(Request request) {
//     // if (request.url.path.startsWith('api-proxy/')) {
//     //   final subPath = request.url.path.substring('api-proxy/'.length);
//     //   return handleForceApiProxy(request, subPath);
//     // }
//     if (request.url.path.startsWith('website-apis/')) {
//       final subPath = request.url.path.substring('website-apis/'.length);
//       return handleForceApiProxy(request, subPath);
//     }
//     return jasprHandler(request);
//   }
//
//   final port = int.parse(Platform.environment['PORT'] ?? '8089');
//   await _activeServer?.close(force: true);
//   // final server = await shelf_io.serve(rootHandler, InternetAddress.anyIPv4, port);
//   final server = await shelf_io.serve(
//     rootHandler,
//     InternetAddress.anyIPv4,
//     port,
//     shared: true,
//   );
//   _activeServer = server;
//   print('Serving at http://${server.address.host}:${server.port}');
// }

library;

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:jaspr/dom.dart';
import 'package:jaspr/server.dart';
import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart' as shelf_io;

import 'app.dart';
import 'core/api/api_endpoints.dart';
import 'core/api/api_proxy_handler.dart';
import 'main.server.options.dart';

HttpServer? _activeServer;

const _kHomeTitle =
    'Force India | National Security and Aerospace Newsmagazine';
const _kSmallWords = {
  'of',
  'the',
  'for',
  'and',
  'in',
  'on',
  'to',
  'a',
  'an',
  'with',
};
const _kStaticRouteTitles = <String, String>{
  '/': _kHomeTitle,
  '/in-this-issue': 'Force India | In This Issue',
  '/old-editions': 'Force India | Old Editions',
  '/category/columns': 'Force India | Columns',
  '/about-us': 'Force India | About Us',
  '/editorial-calendar': 'Force India | Editorial Calendar',
  '/contact-us': 'Force India | Contact Us',
  '/interview': 'Force India | Interview',
  '/about-the-editors': 'Force India | About the Editors',
  '/praise-for-force': 'Force India | Praise for Force',
  '/terms-and-conditions': 'Force India | Terms and Conditions',
  '/privacy-policy': 'Force India | Privacy Policy',
  '/advertise': 'Force India | Advertise With Us',
  '/user-registration': 'Force India | Register',
  '/user-login': 'Force India | Login',
  '/forgot-password': 'Force India | Reset Your Password',
  '/profile': 'Force India | My Profile',
  '/banner': 'Force India | Banner',
  '/subscribe': 'Force India | Subscribe Now',
};

String _resolvePageTitle(Uri uri) {
  final normalized = '/${uri.path}'
      .replaceAll(RegExp(r'/+'), '/')
      .replaceFirst(RegExp(r'/$'), '');
  final path = normalized.isEmpty ? '/' : normalized;

  final exact = _kStaticRouteTitles[path];
  if (exact != null) return exact;

  if (path == '/search') {
    final q = (uri.queryParameters['q'] ?? '').trim();
    return q.isNotEmpty ? 'Force India | Search: $q' : 'Force India | Search';
  }
  if (path.startsWith('/archives/')) {
    return 'Force India | Print Edition';
  }
  if (path.startsWith('/old-editions/')) {
    final parts = path.split('/').where((p) => p.isNotEmpty).toList();
    final year = parts.isNotEmpty ? parts.last : '';
    return year.isNotEmpty
        ? 'Force India | Old Editions $year'
        : 'Force India | Old Editions';
  }

  final parts = path.split('/').where((p) => p.isNotEmpty).toList();
  if (parts.isEmpty) return _kHomeTitle;

  var decoded = parts.last;
  try {
    decoded = Uri.decodeComponent(decoded);
  } catch (_) {}

  final words = decoded
      .replaceAll(RegExp(r'[-_]+'), ' ')
      .trim()
      .split(RegExp(r'\s+'))
      .where((w) => w.isNotEmpty)
      .toList();

  if (words.isEmpty) return _kHomeTitle;

  final formatted = [
    for (var i = 0; i < words.length; i++)
      (i > 0 && _kSmallWords.contains(words[i].toLowerCase()))
          ? words[i].toLowerCase()
          : '${words[i][0].toUpperCase()}${words[i].substring(1).toLowerCase()}',
  ].join(' ');

  return 'Force India | $formatted';
}

const _kPublicOrigin = 'https://forceindia.net';
const _kDefaultMetaDesc =
    'FORCE - National Security and Aerospace Newsmagazine. Incisive reports on defence, aerospace, and national security in India.';
const _kDefaultMetaImage = 'https://forceindia.net/images/banner.jpeg';

class _SocialMeta {
  final String pageTitle;
  final String ogTitle;
  final String description;
  final String imageUrl;
  final String pageUrl;
  final bool isArticle;

  const _SocialMeta({
    required this.pageTitle,
    required this.ogTitle,
    required this.description,
    required this.imageUrl,
    required this.pageUrl,
    required this.isArticle,
  });
}

class _CachedBlogMeta {
  final String title;
  final String description;
  final String imageUrl;
  final DateTime expiresAt;

  const _CachedBlogMeta({
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.expiresAt,
  });
}

final Map<String, _CachedBlogMeta> _blogMetaCache = {};

String _cleanMetaText(String raw, {int maxLength = 220}) {
  final cleaned = raw
      .replaceAll(RegExp(r'<img[^>]*>', caseSensitive: false), ' ')
      .replaceAll(RegExp(r'<[^>]*>'), ' ')
      .replaceAll('&nbsp;', ' ')
      .replaceAll('&amp;', '&')
      .replaceAll('&quot;', '"')
      .replaceAll('&#39;', "'")
      .replaceAll('&rsquo;', '’')
      .replaceAll('&lsquo;', '‘')
      .replaceAll('&rdquo;', '”')
      .replaceAll('&ldquo;', '“')
      .replaceAll('&ndash;', '–')
      .replaceAll('&mdash;', '—')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();
  if (cleaned.length <= maxLength) return cleaned;
  return '${cleaned.substring(0, maxLength - 3).trimRight()}...';
}

Map<String, dynamic> _extractMetaPayload(dynamic rawData) {
  if (rawData is! Map) return const <String, dynamic>{};
  final map = Map<String, dynamic>.from(rawData);
  if (map['main'] is Map || map.containsKey('post_content')) {
    return map;
  }
  if (map['data'] is Map) {
    return _extractMetaPayload(map['data']);
  }
  if (map['DATA'] is Map) {
    return _extractMetaPayload(map['DATA']);
  }
  return map;
}

String _extractFirstImageFromHtml(String html) {
  if (html.isEmpty) return '';
  final matches = RegExp(
    r'''<img\b[^>]*\bsrc\s*=\s*["']([^"']+)["']''',
    caseSensitive: false,
  ).allMatches(html);
  for (final match in matches) {
    final src = (match.group(1) ?? '').trim();
    if (src.isEmpty ||
        src.startsWith('data:') ||
        src.contains('default-image.png')) {
      continue;
    }
    return ApiEndpoints.mediaUrl(src);
  }
  return '';
}

Future<_CachedBlogMeta?> _fetchBlogMeta(String slug) async {
  final now = DateTime.now();
  final cached = _blogMetaCache[slug];
  if (cached != null && now.isBefore(cached.expiresAt)) {
    return cached;
  }

  final client = HttpClient()
    ..connectionTimeout = const Duration(seconds: 6);

  try {
    final apiUri =
    Uri.parse('${ApiEndpoints.upstreamBaseUrl}${ApiEndpoints.blog}');
    final req =
    await client.postUrl(apiUri).timeout(const Duration(seconds: 6));

    // Exact Content-Length ke saath JSON body bhejein (Django safe)
    final payloadBytes =
    utf8.encode(jsonEncode({'PR_TOKEN': '', 'PR_SLUG': slug}));
    req.headers.set(
      HttpHeaders.contentTypeHeader,
      'application/json; charset=utf-8',
    );
    req.headers.set(HttpHeaders.acceptHeader, 'application/json');
    req.contentLength = payloadBytes.length;
    req.add(payloadBytes);

    final res = await req.close().timeout(const Duration(seconds: 6));
    final resBytes = await res
        .fold<List<int>>(<int>[], (acc, chunk) {
      acc.addAll(chunk);
      return acc;
    })
        .timeout(const Duration(seconds: 6));

    if (res.statusCode < 200 || res.statusCode >= 300) {
      print('[META ERR] $slug -> HTTP ${res.statusCode}');
      return null;
    }

    final body = utf8.decode(resBytes, allowMalformed: true);
    final decoded = jsonDecode(body);
    final payload = _extractMetaPayload(decoded);
    final mainPost = payload['main'] is Map
        ? Map<String, dynamic>.from(payload['main'] as Map)
        : null;

    if (mainPost == null &&
        (payload['post_content'] ?? '').toString().trim().isEmpty) {
      print('[META WARN] $slug -> empty payload, keys: ${payload.keys.toList()}');
      return null;
    }

    final title = _cleanMetaText(
      (mainPost?['PR_TITLE'] ?? '').toString(),
      maxLength: 140,
    );
    final rawDesc = (mainPost?['PR_DESCRIPTION'] ?? '').toString().trim();
    final rawHtml = (payload['post_content'] ?? mainPost?['PR_CONTENT'] ?? '')
        .toString()
        .trim();
    final desc = _cleanMetaText(rawDesc.isNotEmpty ? rawDesc : rawHtml);

    final rawThumb = (mainPost?['PR_THUMBNAIL'] ?? '').toString().trim();
    var imageUrl =
    (rawThumb.isNotEmpty && !rawThumb.contains('default-image.png'))
        ? ApiEndpoints.mediaUrl(rawThumb)
        : '';
    if (imageUrl.isEmpty) {
      imageUrl = _extractFirstImageFromHtml(rawHtml);
    }
    if (imageUrl.isEmpty) {
      imageUrl = _kDefaultMetaImage;
    }
    imageUrl = imageUrl.replaceAll(' ', '%20');

    final result = _CachedBlogMeta(
      title: title,
      description: desc.isNotEmpty ? desc : _kDefaultMetaDesc,
      imageUrl: imageUrl,
      expiresAt: now.add(const Duration(minutes: 5)),
    );

    if (_blogMetaCache.length >= 200) {
      _blogMetaCache.clear();
    }
    _blogMetaCache[slug] = result;
    return result;
  } catch (e) {
    print('[META ERR] $slug -> $e');
    return null;
  } finally {
    client.close(force: true);
  }
}

Future<_SocialMeta> _resolveSocialMeta(Request request) async {
  final normalized = '/${request.url.path}'
      .replaceAll(RegExp(r'/+'), '/')
      .replaceFirst(RegExp(r'/$'), '');
  final cleanPath = normalized.isEmpty ? '/' : normalized;

  final rawHost = (request.headers['x-forwarded-host'] ??
      request.headers['host'] ??
      '')
      .split(',')
      .first
      .trim();
  final origin =
  (rawHost.isNotEmpty && rawHost.toLowerCase().contains('forceindia.net'))
      ? 'https://$rawHost'
      : _kPublicOrigin;
  final pageUrl = cleanPath == '/' ? '$origin/' : '$origin$cleanPath';
  final fallbackPageTitle = _resolvePageTitle(request.url);

  final segments = cleanPath.split('/').where((s) => s.isNotEmpty).toList();
  String blogSlug = '';
  if (segments.length >= 2 &&
      (segments[0] == 'blog' || segments[0] == 'news')) {
    blogSlug = segments[1].trim();
    try {
      blogSlug = Uri.decodeComponent(blogSlug);
    } catch (_) {}
  }

  if (blogSlug.isNotEmpty) {
    final metaData = await _fetchBlogMeta(blogSlug);
    if (metaData != null) {
      final ogTitle =
      metaData.title.isNotEmpty ? metaData.title : fallbackPageTitle;
      final pageTitle = metaData.title.isNotEmpty
          ? 'Force India | ${metaData.title}'
          : fallbackPageTitle;
      return _SocialMeta(
        pageTitle: pageTitle,
        ogTitle: ogTitle,
        description: metaData.description,
        imageUrl: metaData.imageUrl,
        pageUrl: pageUrl,
        isArticle: true,
      );
    }
  }

  return _SocialMeta(
    pageTitle: fallbackPageTitle,
    ogTitle: fallbackPageTitle,
    description: _kDefaultMetaDesc,
    imageUrl: _kDefaultMetaImage,
    pageUrl: pageUrl,
    isArticle: blogSlug.isNotEmpty,
  );
}

List<Component> _buildSocialMetaTags(_SocialMeta m) {
  return [
    meta(name: 'description', content: m.description),
    meta(attributes: {
      'property': 'og:type',
      'content': m.isArticle ? 'article' : 'website',
    }),
    meta(attributes: {
      'property': 'og:site_name',
      'content': 'FORCE Magazine',
    }),
    meta(attributes: {'property': 'og:title', 'content': m.ogTitle}),
    meta(attributes: {
      'property': 'og:description',
      'content': m.description,
    }),
    meta(attributes: {'property': 'og:url', 'content': m.pageUrl}),
    meta(attributes: {'property': 'og:image', 'content': m.imageUrl}),
    meta(name: 'twitter:card', content: 'summary_large_image'),
    meta(name: 'twitter:site', content: '@FORCEmagazine'),
    meta(name: 'twitter:title', content: m.ogTitle),
    meta(name: 'twitter:description', content: m.description),
    meta(name: 'twitter:image', content: m.imageUrl),
  ];
}

Future<void> main() async {
  Jaspr.initializeApp(
    options: defaultServerOptions,
  );

  final jasprHandler = serveApp((request, render) async {
    final socialMeta = await _resolveSocialMeta(request);
    return render(
      Document(
        title: socialMeta.pageTitle,
        head: [
          ..._buildSocialMetaTags(socialMeta),
          // Google tag (gtag.js)
          script(
            src: 'https://www.googletagmanager.com/gtag/js?id=G-8Z0M3TF4DV',
            attributes: {'async': ''},
          ),
          script(content: r'''
            window.dataLayer = window.dataLayer || [];
            function gtag(){dataLayer.push(arguments);}
            gtag('js', new Date());
            gtag('config', 'G-8Z0M3TF4DV');
          '''),
          meta(
            name: 'viewport',
            content: 'width=device-width, initial-scale=1.0',
          ),
          meta(
            name: 'viewport',
            content: 'width=device-width, initial-scale=1.0',
          ),
          link(
            rel: 'icon',
            href: '/logos/?v=2',
            attributes: {'type': 'image/gif'},
          ),
          link(
            rel: 'shortcut icon',
            href: '/logos/force_favicon.png?v=2',
            attributes: {'type': 'image/gif'},
          ),
          link(
            rel: 'apple-touch-icon',
            href: '/logos/force_favicon.pngf?v=2',
          ),
          link(rel: 'preconnect', href: 'https://fonts.googleapis.com'),
          link(
            rel: 'preconnect',
            href: 'https://fonts.gstatic.com',
            attributes: {'crossorigin': ''},
          ),
          link(
            rel: 'stylesheet',
            href:
            'https://fonts.googleapis.com/css2?family=Merriweather:wght@400;700;900&family=Open+Sans:wght@400;500;600;700&family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap',
          ),
          link(
            rel: 'stylesheet',
            href:
            'https://fonts.googleapis.com/css2?family=Merriweather:wght@400;700;900&family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap',
          ),
          link(
            rel: 'stylesheet',
            href:
            'https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@24,400,0,0',
          ),

          // Modular CSS Files (Keep responsive_scale.css first)
          link(rel: 'stylesheet', href: '/css/responsive_scale.css'),
          link(rel: 'stylesheet', href: '/css/fi_navbar.css'),
          link(rel: 'stylesheet', href: '/css/fi_categories.css'),
          link(rel: 'stylesheet', href: '/css/fi_sidebar.css'),
          link(rel: 'stylesheet', href: '/css/fi_footer.css'),
          link(rel: 'stylesheet', href: '/css/force_news_widgets.css'),
          link(rel: 'stylesheet', href: '/css/fi_home.css'),
          link(rel: 'stylesheet', href: '/css/fi_detail.css'),
          link(rel: 'stylesheet', href: '/css/fi_current_print_edition.css'),
          link(rel: 'stylesheet', href: '/css/fi_old_print_edition.css'),
          link(rel: 'stylesheet', href: '/css/fi_archived.css'),
          link(rel: 'stylesheet', href: '/css/fi_stories.css'),
          link(rel: 'stylesheet', href: '/css/fi_auth.css'),
          link(rel: 'stylesheet', href: '/css/fi_advertise.css'),
          link(rel: 'stylesheet', href: '/css/fi_subscribe_box.css'),
          link(rel: 'stylesheet', href: '/css/fi_subscribe.css'),
          script(src: 'https://checkout.razorpay.com/v1/checkout.js'),
          script(src: '/js/fi_razorpay.js'),
          script(content: r'''
            (function() {
              var BASE = 'Force India';
              var HOME_TITLE = 'Force India | National Security and Aerospace Newsmagazine';
              var SMALL = { of: 1, the: 1, for: 1, and: 1, in: 1, on: 1, to: 1, a: 1, an: 1, with: 1 };
              var ROUTE_TITLES = {
                '/': HOME_TITLE,
                '/in-this-issue': 'Force India | In This Issue',
                '/old-editions': 'Force India | Old Editions',
                '/category/columns': 'Force India | Columns',
                '/about-us': 'Force India | About Us',
                '/editorial-calendar': 'Force India | Editorial Calendar',
                '/contact-us': 'Force India | Contact Us',
                '/interview': 'Force India | Interview',
                '/about-the-editors': 'Force India | About the Editors',
                '/praise-for-force': 'Force India | Praise for Force',
                '/terms-and-conditions': 'Force India | Terms and Conditions',
                '/privacy-policy': 'Force India | Privacy Policy',
                '/advertise': 'Force India | Advertise With Us',
                '/user-registration': 'Force India | Register',
                '/user-login': 'Force India | Login',
                '/forgot-password': 'Force India | Reset Your Password',
                '/profile': 'Force India | My Profile',
                '/banner': 'Force India | Banner',
                '/subscribe': 'Force India | Subscribe Now'
              };

              function slugToTitle(raw) {
                var decoded = raw;
                try { decoded = decodeURIComponent(raw); } catch (_) {}
                return decoded
                  .replace(/[-_]+/g, ' ')
                  .trim()
                  .split(/\s+/)
                  .filter(Boolean)
                  .map(function(w, i) {
                    var low = w.toLowerCase();
                    if (i > 0 && SMALL[low]) return low;
                    return low.charAt(0).toUpperCase() + low.slice(1);
                  })
                  .join(' ');
              }

              function syncTitle() {
                var path = window.location.pathname.replace(/\/+$/, '') || '/';
                if (ROUTE_TITLES[path]) {
                  document.title = ROUTE_TITLES[path];
                  return;
                }
                if (path === '/search') {
                  var q = (new URLSearchParams(window.location.search).get('q') || '').trim();
                  document.title = q ? (BASE + ' | Search: ' + q) : (BASE + ' | Search');
                  return;
                }
                if (path.indexOf('/archives/') === 0) {
                  document.title = BASE + ' | Print Edition';
                  return;
                }
                if (path.indexOf('/old-editions/') === 0) {
                  var year = path.split('/').filter(Boolean).pop() || '';
                  document.title = year ? (BASE + ' | Old Editions ' + year) : (BASE + ' | Old Editions');
                  return;
                }
                var parts = path.split('/').filter(Boolean);
                var last = parts.length ? parts[parts.length - 1] : '';
                document.title = last ? (BASE + ' | ' + slugToTitle(last)) : HOME_TITLE;
              }

             try {
                if ('scrollRestoration' in history) {
                  history.scrollRestoration = 'manual';
                }
              } catch (_) {}

              var SCROLL_PREFIX = 'fi_scroll_v2:';
              var INNER_SELECTOR =
                '.fi-cat-scroll-area, .fi-arc-scroll-area, [class*="-scroll-area"]';
              var scrollMem = {};
              var currentUrl = window.location.pathname + window.location.search;
              var isRestoring = false;
              var restoreTimer = null;
              var restoreDeadline = null;
              var restoreObserver = null;

              function getUrlKey() {
                return window.location.pathname + window.location.search;
              }

              function getScrollY() {
                return window.scrollY || window.pageYOffset || 0;
              }

              function getInnerEl() {
                return document.querySelector(INNER_SELECTOR);
              }

              function getInnerY(el) {
                return el ? (el.scrollTop || 0) : 0;
              }

              function instantWindowScroll(y) {
                var target = Math.max(0, Math.round(y || 0));
                var root = document.documentElement;
                var prev = root ? root.style.scrollBehavior : '';
                if (root) root.style.scrollBehavior = 'auto';
                try {
                  window.scrollTo({ top: target, left: 0, behavior: 'instant' });
                } catch (_) {
                  window.scrollTo(0, target);
                }
                if (root) root.style.scrollBehavior = prev;
              }

              function resetAllScrollTop() {
                instantWindowScroll(0);
                var inner = getInnerEl();
                if (inner) inner.scrollTop = 0;
              }

              function saveScroll(url, winY, innerY) {
                if (!url) return;
                var state = {
                  winY: Math.max(0, Math.round(winY || 0)),
                  innerY: Math.max(0, Math.round(innerY || 0))
                };
                scrollMem[url] = state;
                try {
                  sessionStorage.setItem(SCROLL_PREFIX + url, JSON.stringify(state));
                } catch (_) {}
              }

              function saveCurrentScroll(url) {
                saveScroll(url, getScrollY(), getInnerY(getInnerEl()));
              }

              function readScroll(url) {
                if (scrollMem[url]) {
                  return scrollMem[url];
                }
                try {
                  var raw = sessionStorage.getItem(SCROLL_PREFIX + url);
                  if (raw) {
                    var parsed = JSON.parse(raw);
                    if (parsed && typeof parsed === 'object') {
                      return {
                        winY: Math.max(0, parseInt(parsed.winY, 10) || 0),
                        innerY: Math.max(0, parseInt(parsed.innerY, 10) || 0)
                      };
                    }
                  }
                } catch (_) {}
                return { winY: 0, innerY: 0 };
              }

              function cancelRestore() {
                isRestoring = false;
                if (restoreTimer) {
                  clearInterval(restoreTimer);
                  restoreTimer = null;
                }
                if (restoreDeadline) {
                  clearTimeout(restoreDeadline);
                  restoreDeadline = null;
                }
                if (restoreObserver) {
                  try { restoreObserver.disconnect(); } catch (_) {}
                  restoreObserver = null;
                }
              }

              function restoreScrollTo(saved) {
                cancelRestore();
                var targetWin = saved ? (saved.winY || 0) : 0;
                var targetInner = saved ? (saved.innerY || 0) : 0;

                if (targetWin <= 0 && targetInner <= 0) {
                  resetAllScrollTop();
                  return;
                }

                isRestoring = true;
                var minWaitUntil = Date.now() + 450;
                var settledCount = 0;

                function attempt() {
                  if (!isRestoring) return;

                  var winOk = true;
                  if (targetWin > 0) {
                    var maxWin = Math.max(
                      0,
                      document.documentElement.scrollHeight - window.innerHeight
                    );
                    if (maxWin >= targetWin - 4) {
                      instantWindowScroll(targetWin);
                      winOk = Math.abs(getScrollY() - targetWin) <= 4;
                    } else {
                      winOk = false;
                    }
                  } else {
                    if (getScrollY() > 4) instantWindowScroll(0);
                    winOk = getScrollY() <= 4;
                  }

                  var innerOk = true;
                  if (targetInner > 0) {
                    var inner = getInnerEl();
                    if (inner) {
                      var maxInner = Math.max(
                        0,
                        inner.scrollHeight - inner.clientHeight
                      );
                      if (maxInner >= targetInner - 4) {
                        inner.scrollTop = targetInner;
                        innerOk = Math.abs((inner.scrollTop || 0) - targetInner) <= 4;
                      } else {
                        innerOk = false;
                      }
                    } else {
                      innerOk = false;
                    }
                  }

                  if (winOk && innerOk && Date.now() >= minWaitUntil) {
                    settledCount++;
                    if (settledCount >= 3) {
                      cancelRestore();
                    }
                  } else {
                    settledCount = 0;
                  }
                }

                requestAnimationFrame(attempt);
                restoreTimer = setInterval(attempt, 60);
                try {
                  if (window.MutationObserver && document.body) {
                    restoreObserver = new MutationObserver(attempt);
                    restoreObserver.observe(document.body, {
                      childList: true,
                      subtree: true
                    });
                  }
                } catch (_) {}

                restoreDeadline = setTimeout(function() {
                  if (isRestoring) {
                    if (targetWin > 0) instantWindowScroll(targetWin);
                    var inner = getInnerEl();
                    if (inner && targetInner > 0) {
                      inner.scrollTop = targetInner;
                    }
                    cancelRestore();
                  }
                }, 3000);
              }

              document.addEventListener('scroll', function() {
                if (isRestoring) return;
                saveCurrentScroll(currentUrl);
              }, true);

              window.addEventListener('wheel', cancelRestore, { passive: true });
              window.addEventListener('touchstart', cancelRestore, { passive: true });
              window.addEventListener('keydown', function(e) {
                var k = e && e.key;
                if (
                  k === 'ArrowDown' ||
                  k === 'ArrowUp' ||
                  k === 'PageDown' ||
                  k === 'PageUp' ||
                  k === 'Home' ||
                  k === 'End' ||
                  k === ' '
                ) {
                  cancelRestore();
                }
              });

              function onForwardRoute() {
                cancelRestore();
                saveScroll(currentUrl, 0, 0);
                resetAllScrollTop();
                syncTitle();
                setTimeout(function() {
                  if (!isRestoring) resetAllScrollTop();
                  syncTitle();
                }, 0);
                setTimeout(syncTitle, 100);
              }

              function onPopRoute() {
                var nextUrl = getUrlKey();
                currentUrl = nextUrl;
                var saved = readScroll(nextUrl);
                syncTitle();
                setTimeout(syncTitle, 0);
                setTimeout(syncTitle, 100);
                restoreScrollTo(saved);
              }

              var origPush = history.pushState;
              history.pushState = function() {
                saveCurrentScroll(currentUrl);
                origPush.apply(history, arguments);
                currentUrl = getUrlKey();
                onForwardRoute();
              };

              var origReplace = history.replaceState;
              history.replaceState = function() {
                origReplace.apply(history, arguments);
                var nextUrl = getUrlKey();
                var changed = nextUrl !== currentUrl;
                currentUrl = nextUrl;
                if (changed && !isRestoring) {
                  onForwardRoute();
                } else {
                  syncTitle();
                }
              };

              window.addEventListener('popstate', onPopRoute);
              window.addEventListener('DOMContentLoaded', syncTitle);
              syncTitle();
            })();
          '''),
        ],
        body: const App(),
      ),
    );
  });

  FutureOr<Response> rootHandler(Request request) {
    // if (request.url.path.startsWith('api-proxy/')) {
    //   final subPath = request.url.path.substring('api-proxy/'.length);
    //   return handleForceApiProxy(request, subPath);
    // }
    if (request.url.path.startsWith('website-apis/')) {
      final subPath = request.url.path.substring('website-apis/'.length);
      return handleForceApiProxy(request, subPath);
    }
    return jasprHandler(request);
  }

  final port = int.parse(Platform.environment['PORT'] ?? '8089');
  await _activeServer?.close(force: true);
  // final server = await shelf_io.serve(rootHandler, InternetAddress.anyIPv4, port);
  final server = await shelf_io.serve(
    rootHandler,
    InternetAddress.anyIPv4,
    port,
    shared: true,
  );
  _activeServer = server;
  print('Serving at http://${server.address.host}:${server.port}');
}
