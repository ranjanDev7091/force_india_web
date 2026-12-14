// //
// //
// // import 'package:force_india_web/components/force_footer.dart';
// // import 'package:force_india_web/components/force_navbar.dart';
// // import 'package:force_india_web/components/force_sidebar.dart';
// // import 'package:force_india_web/core/api/api_endpoints.dart';
// // import 'package:jaspr/dom.dart';
// // import 'package:jaspr/jaspr.dart';
// // import 'package:jaspr_riverpod/jaspr_riverpod.dart';
// // import 'package:jaspr_router/jaspr_router.dart';
// // import '../../providers/content_providers.dart';
// // import '../home/force_top_banner.dart';
// //
// // class NewsDetailPage extends StatefulComponent {
// //   final String? slug;
// //
// //   const NewsDetailPage({
// //     this.slug,
// //     super.key,
// //   });
// //
// //   @override
// //   State<NewsDetailPage> createState() => _NewsDetailPageState();
// // }
// //
// // class _NewsDetailPageState extends State<NewsDetailPage> {
// //   bool _expanded = false;
// //   bool _showSubscribeBox = false;
// //   String? _activeSlug;
// //
// //   String _resolveSlug(BuildContext context) {
// //     final direct = component.slug?.trim() ?? '';
// //     if (direct.isNotEmpty && direct != 'force-news') {
// //       return direct;
// //     }
// //
// //     final uri = Uri.tryParse(context.url);
// //     final segments =
// //         uri?.pathSegments.where((seg) => seg.trim().isNotEmpty).toList() ??
// //             const [];
// //     for (var i = 0; i < segments.length - 1; i++) {
// //       if (segments[i] == 'blog' || segments[i] == 'news') {
// //         return segments[i + 1].trim();
// //       }
// //     }
// //     if (segments.isNotEmpty) {
// //       return segments.last.trim();
// //     }
// //     return direct;
// //   }
// //
// //   Map<String, dynamic> _extractPayload(dynamic rawData) {
// //     if (rawData is! Map) return const <String, dynamic>{};
// //     final map = Map<String, dynamic>.from(rawData);
// //     if (map['main'] is Map || map.containsKey('post_content')) {
// //       return map;
// //     }
// //     if (map['data'] is Map) {
// //       return _extractPayload(map['data']);
// //     }
// //     if (map['DATA'] is Map) {
// //       return _extractPayload(map['DATA']);
// //     }
// //     return map;
// //   }
// //
// //   String _formatDate(String? iso) {
// //     if (iso == null || iso.trim().isEmpty) return '';
// //     final dt = DateTime.tryParse(iso.trim());
// //     if (dt == null) return iso;
// //     const months = [
// //       'January',
// //       'February',
// //       'March',
// //       'April',
// //       'May',
// //       'June',
// //       'July',
// //       'August',
// //       'September',
// //       'October',
// //       'November',
// //       'December',
// //     ];
// //     return '${months[dt.month - 1]} ${dt.day}, ${dt.year}';
// //   }
// //
// //   String _fixHtmlUrls(String html) {
// //     final mediaBase = ApiEndpoints.mediaUrl('/media/');
// //     final staticBase = ApiEndpoints.mediaUrl('/static/');
// //     return html
// //         .replaceAll('src="/media/', 'src="$mediaBase')
// //         .replaceAll("src='/media/", "src='$mediaBase")
// //         .replaceAll('src="/static/', 'src="$staticBase')
// //         .replaceAll("src='/static/", "src='$staticBase");
// //   }
// //
// //   String _buildPreviewText(String description, String fullHtml) {
// //     final source = description.isNotEmpty
// //         ? description
// //         : fullHtml
// //         .replaceAll(RegExp(r'<[^>]*>'), ' ')
// //         .replaceAll(RegExp(r'\s+'), ' ')
// //         .trim();
// //
// //     if (source.isEmpty) return '';
// //     return source.length > 220
// //         ? '${source.substring(0, 220).trim()}...'
// //         : source;
// //   }
// //
// //   @override
// //   Component build(BuildContext context) {
// //     final slug = _resolveSlug(context);
// //     if (_activeSlug != slug) {
// //       _activeSlug = slug;
// //       _expanded = false;
// //       _showSubscribeBox = false;
// //     }
// //
// //     final asyncDetail =
// //     slug.isNotEmpty ? context.watch(blogDetailProvider(slug)) : null;
// //
// //     final Map<String, dynamic> dataMap = asyncDetail?.maybeWhen(
// //       data: (res) => res.success
// //           ? _extractPayload(res.data)
// //           : const <String, dynamic>{},
// //       orElse: () => const <String, dynamic>{},
// //     ) ??
// //         const <String, dynamic>{};
// //
// //     final Map<String, dynamic>? mainPost = dataMap['main'] is Map
// //         ? Map<String, dynamic>.from(dataMap['main'] as Map)
// //         : null;
// //
// //     final isLoading = asyncDetail?.isLoading ?? false;
// //     final isPaid = mainPost?['PR_IS_PAID'] == true;
// //     final isSubscribed = dataMap['is_subscribed'] == true;
// //     final isAuthenticated = dataMap['is_authenticated'] == true;
// //
// //     final hasApiPost = mainPost != null ||
// //         ((dataMap['post_content'] ?? '').toString().trim().isNotEmpty);
// //
// //     final title = mainPost?['PR_TITLE']?.toString().trim() ?? '';
// //     final date = _formatDate(mainPost?['PR_CREATED_AT']?.toString());
// //     final author =
// //     (mainPost?['PR_AUTHOR'] ?? mainPost?['author'] ?? '').toString().trim();
// //
// //     final rawThumb = mainPost?['PR_THUMBNAIL']?.toString().trim() ?? '';
// //     final imageUrl =
// //     (rawThumb.isNotEmpty && !rawThumb.contains('default-image.png'))
// //         ? ApiEndpoints.mediaUrl(rawThumb)
// //         : '';
// //
// //     final description = mainPost?['PR_DESCRIPTION']?.toString().trim() ?? '';
// //     final rawHtml =
// //     (dataMap['post_content'] ?? mainPost?['PR_CONTENT'] ?? '')
// //         .toString()
// //         .trim();
// //     final htmlContent = _fixHtmlUrls(rawHtml);
// //     final previewText = _buildPreviewText(description, htmlContent);
// //
// //     final showFullArticle = _expanded && (!isPaid || isSubscribed);
// //     final isColumnPortrait = htmlContent.contains('note-float-left') ||
// //         htmlContent.contains('float: left') ||
// //         htmlContent.contains('float:left');
// //
// //     return div(classes: 'fi-page-wrap', [
// //       // 1. GLOBAL NAVBAR
// //       const FiNavbar(activePath: '/'),
// //
// //       // 2. MAIN 2-COLUMN EDITORIAL LAYOUT
// //       div(classes: 'fi-container fi-main-layout', [
// //         // LEFT MAIN ARTICLE COLUMN
// //         main_(classes: 'fi-content-col', [
// //           // Top Reusable Banner
// //           const ForceTopBanner(),
// //
// //           if (isLoading)
// //             div(
// //               attributes: {'style': 'padding: 2rem 0; text-align: center;'},
// //               [text('Loading article...')],
// //             )
// //           else if (!hasApiPost)
// //             div(
// //               attributes: {'style': 'padding: 2rem 0; text-align: center;'},
// //               [text('Article not found.')],
// //             )
// //           else
// //           // Article Content
// //             article(classes: 'fi-detail-article', [
// //               if (title.isNotEmpty)
// //                 h1(classes: 'fi-detail-title', [text(title)]),
// //
// //               if ((showFullArticle || !isPaid) &&
// //                   (date.isNotEmpty || author.isNotEmpty))
// //                 div(classes: 'fi-detail-meta', [
// //                   if (date.isNotEmpty) span([text('📅 $date')]),
// //                   if (author.isNotEmpty) span([text('👤 $author')]),
// //                 ]),
// //
// //               if (imageUrl.isNotEmpty &&
// //                   (!showFullArticle || !htmlContent.contains('<img')))
// //                 div(
// //                   classes: isColumnPortrait
// //                       ? 'fi-detail-author-wrap'
// //                       : 'fi-detail-hero-wrap',
// //                   [
// //                     img(
// //                       src: imageUrl,
// //                       alt: title,
// //                       classes: isColumnPortrait
// //                           ? 'fi-detail-author-img'
// //                           : 'fi-detail-hero-img',
// //                     ),
// //                   ],
// //                 ),
// //
// //               if (showFullArticle) ...[
// //                 if (htmlContent.isNotEmpty)
// //                   div(classes: 'fi-detail-body', [raw(htmlContent)])
// //                 else if (description.isNotEmpty)
// //                   div(classes: 'fi-detail-body', [
// //                     p(classes: 'fi-detail-para', [text(description)]),
// //                   ]),
// //               ] else ...[
// //                 if (previewText.isNotEmpty &&
// //                     (imageUrl.isEmpty || description.isNotEmpty))
// //                   div(classes: 'fi-detail-body fi-detail-preview', [
// //                     p(classes: 'fi-detail-para', [
// //                       strong([text(previewText)]),
// //                     ]),
// //                   ]),
// //
// //                 button(
// //                   classes: 'fi-see-more-btn',
// //                   events: {
// //                     'click': (_) {
// //                       setState(() {
// //                         if (!isPaid || isSubscribed) {
// //                           _expanded = true;
// //                           _showSubscribeBox = false;
// //                         } else {
// //                           _showSubscribeBox = true;
// //                         }
// //                       });
// //                     },
// //                   },
// //                   [text('View More....')],
// //                 ),
// //
// //                 if (_showSubscribeBox && isPaid && !isSubscribed)
// //                   div(
// //                     attributes: {
// //                       'style':
// //                       'margin-top: 12px; padding: 14px; border: 1px solid #d0d7de; border-radius: 6px; background: #f8f9fa;',
// //                     },
// //                     [
// //                       p(
// //                         classes: 'fi-detail-para',
// //                         attributes: {
// //                           'style': 'margin-bottom: 10px; font-weight: 600;',
// //                         },
// //                         [
// //                           text(
// //                             'This content is for FORCE subscribers. Subscribe to FORCE to read the full article.',
// //                           ),
// //                         ],
// //                       ),
// //                       Link(
// //                         to: isAuthenticated
// //                             ? '/subscribe'
// //                             : '/user-registration',
// //                         classes: 'fi-see-more-btn',
// //                         child: text(
// //                           isAuthenticated
// //                               ? 'Subscribe to FORCE'
// //                               : 'Login / Subscribe to FORCE',
// //                         ),
// //                       ),
// //                     ],
// //                   ),
// //               ],
// //
// //               // Social Share Icons
// //               div(classes: 'fi-detail-share-row', [
// //                 a(href: '#', classes: 'fi-detail-share-icon', [text('f')]),
// //                 a(href: '#', classes: 'fi-detail-share-icon', [text('𝕏')]),
// //                 a(href: '#', classes: 'fi-detail-share-icon', [text('✆')]),
// //                 a(href: '#', classes: 'fi-detail-share-icon', [text('in')]),
// //                 a(href: '#', classes: 'fi-detail-share-icon', [text('✉')]),
// //               ]),
// //             ]),
// //         ]),
// //
// //         // RIGHT STICKY SIDEBAR
// //         const ForceSidebar(),
// //       ]),
// //
// //       // 3. GLOBAL FOOTER
// //       const ForceFooter(),
// //     ]);
// //   }
// // }
//
// import 'package:force_india_web/components/force_footer.dart';
// import 'package:force_india_web/components/force_navbar.dart';
// import 'package:force_india_web/components/force_sidebar.dart';
// import 'package:force_india_web/components/force_subscribe_box.dart';
// import 'package:force_india_web/core/api/api_endpoints.dart';
// import 'package:jaspr/dom.dart';
// import 'package:jaspr/jaspr.dart';
// import 'package:jaspr_riverpod/jaspr_riverpod.dart';
// import '../../providers/content_providers.dart';
// import '../home/force_top_banner.dart';
//
// class NewsDetailPage extends StatefulComponent {
//   final String? slug;
//
//   const NewsDetailPage({
//     this.slug,
//     super.key,
//   });
//
//   @override
//   State<NewsDetailPage> createState() => _NewsDetailPageState();
// }
//
// class _NewsDetailPageState extends State<NewsDetailPage> {
//   bool _expanded = false;
//   String? _activeSlug;
//
//   String _resolveSlug(BuildContext context) {
//     final direct = component.slug?.trim() ?? '';
//     if (direct.isNotEmpty && direct != 'force-news') {
//       return direct;
//     }
//
//     final uri = Uri.tryParse(context.url);
//     final segments =
//         uri?.pathSegments.where((seg) => seg.trim().isNotEmpty).toList() ??
//             const [];
//     for (var i = 0; i < segments.length - 1; i++) {
//       if (segments[i] == 'blog' || segments[i] == 'news') {
//         return segments[i + 1].trim();
//       }
//     }
//     if (segments.isNotEmpty) {
//       return segments.last.trim();
//     }
//     return direct;
//   }
//
//   Map<String, dynamic> _extractPayload(dynamic rawData) {
//     if (rawData is! Map) return const <String, dynamic>{};
//     final map = Map<String, dynamic>.from(rawData);
//     if (map['main'] is Map || map.containsKey('post_content')) {
//       return map;
//     }
//     if (map['data'] is Map) {
//       return _extractPayload(map['data']);
//     }
//     if (map['DATA'] is Map) {
//       return _extractPayload(map['DATA']);
//     }
//     return map;
//   }
//
//   bool _isTruthy(dynamic value) {
//     if (value is bool) return value;
//     if (value is num) return value != 0;
//     if (value is String) {
//       final v = value.trim().toLowerCase();
//       return v == 'true' || v == '1';
//     }
//     return false;
//   }
//
//   String _formatDate(String? iso) {
//     if (iso == null || iso.trim().isEmpty) return '';
//     final dt = DateTime.tryParse(iso.trim());
//     if (dt == null) return iso;
//     const months = [
//       'January',
//       'February',
//       'March',
//       'April',
//       'May',
//       'June',
//       'July',
//       'August',
//       'September',
//       'October',
//       'November',
//       'December',
//     ];
//     return '${months[dt.month - 1]} ${dt.day}, ${dt.year}';
//   }
//
//   String _fixHtmlUrls(String html) {
//     final mediaBase = ApiEndpoints.mediaUrl('/media/');
//     final staticBase = ApiEndpoints.mediaUrl('/static/');
//     return html
//         .replaceAll('src="/media/', 'src="$mediaBase')
//         .replaceAll("src='/media/", "src='$mediaBase")
//         .replaceAll('src="/static/', 'src="$staticBase')
//         .replaceAll("src='/static/", "src='$staticBase");
//   }
//
//   String _buildPreviewText(String description, String fullHtml) {
//     final source = description.isNotEmpty
//         ? description
//         : fullHtml
//         .replaceAll(RegExp(r'<[^>]*>'), ' ')
//         .replaceAll(RegExp(r'\s+'), ' ')
//         .trim();
//
//     if (source.isEmpty) return '';
//     return source.length > 220
//         ? '${source.substring(0, 220).trim()}...'
//         : source;
//   }
//
//   @override
//   Component build(BuildContext context) {
//     final slug = _resolveSlug(context);
//     if (_activeSlug != slug) {
//       _activeSlug = slug;
//       _expanded = false;
//     }
//
//     final asyncDetail =
//     slug.isNotEmpty ? context.watch(blogDetailProvider(slug)) : null;
//
//     final Map<String, dynamic> dataMap = asyncDetail?.maybeWhen(
//       data: (res) => res.success
//           ? _extractPayload(res.data)
//           : const <String, dynamic>{},
//       orElse: () => const <String, dynamic>{},
//     ) ??
//         const <String, dynamic>{};
//
//     final Map<String, dynamic>? mainPost = dataMap['main'] is Map
//         ? Map<String, dynamic>.from(dataMap['main'] as Map)
//         : null;
//
//     final isLoading = asyncDetail?.isLoading ?? false;
//     final isPaid =
//         _isTruthy(mainPost?['PR_IS_PAID']) || _isTruthy(dataMap['PR_IS_PAID']);
//     final isSubscribed = _isTruthy(dataMap['is_subscribed']);
//     final showSubscribeUi = isPaid && !isSubscribed;
//
//     final hasApiPost = mainPost != null ||
//         ((dataMap['post_content'] ?? '').toString().trim().isNotEmpty);
//
//     final title = mainPost?['PR_TITLE']?.toString().trim() ?? '';
//     final date = _formatDate(mainPost?['PR_CREATED_AT']?.toString());
//     final author =
//     (mainPost?['PR_AUTHOR'] ?? mainPost?['author'] ?? '').toString().trim();
//
//     final rawThumb = mainPost?['PR_THUMBNAIL']?.toString().trim() ?? '';
//     final imageUrl =
//     (rawThumb.isNotEmpty && !rawThumb.contains('default-image.png'))
//         ? ApiEndpoints.mediaUrl(rawThumb)
//         : '';
//
//     final description = mainPost?['PR_DESCRIPTION']?.toString().trim() ?? '';
//     final rawHtml =
//     (dataMap['post_content'] ?? mainPost?['PR_CONTENT'] ?? '')
//         .toString()
//         .trim();
//     final htmlContent = _fixHtmlUrls(rawHtml);
//     final previewText = _buildPreviewText(description, htmlContent);
//
//     final showFullArticle = _expanded;
//     final isColumnPortrait = htmlContent.contains('note-float-left') ||
//         htmlContent.contains('float: left') ||
//         htmlContent.contains('float:left');
//
//     return div(classes: 'fi-page-wrap', [
//       // 1. GLOBAL NAVBAR
//       const FiNavbar(activePath: '/'),
//
//       // 2. MAIN 2-COLUMN EDITORIAL LAYOUT
//       div(classes: 'fi-container fi-main-layout', [
//         // LEFT MAIN ARTICLE COLUMN
//         main_(classes: 'fi-content-col', [
//           // Top Reusable Banner
//           const ForceTopBanner(),
//
//           if (isLoading)
//             div(
//               attributes: {'style': 'padding: 2rem 0; text-align: center;'},
//               [text('Loading article...')],
//             )
//           else if (!hasApiPost)
//             div(
//               attributes: {'style': 'padding: 2rem 0; text-align: center;'},
//               [text('Article not found.')],
//             )
//           else ...[
//               // Article Content
//               article(classes: 'fi-detail-article', [
//                 if (title.isNotEmpty)
//                   h1(classes: 'fi-detail-title', [text(title)]),
//
//                 if ((showFullArticle || !isPaid) &&
//                     (date.isNotEmpty || author.isNotEmpty))
//                   div(classes: 'fi-detail-meta', [
//                     if (date.isNotEmpty) span([text('📅 $date')]),
//                     if (author.isNotEmpty) span([text('👤 $author')]),
//                   ]),
//
//                 if (imageUrl.isNotEmpty &&
//                     (!showFullArticle || !htmlContent.contains('<img')))
//                   div(
//                     classes: isColumnPortrait
//                         ? 'fi-detail-author-wrap'
//                         : 'fi-detail-hero-wrap',
//                     [
//                       img(
//                         src: imageUrl,
//                         alt: title,
//                         classes: isColumnPortrait
//                             ? 'fi-detail-author-img'
//                             : 'fi-detail-hero-img',
//                       ),
//                     ],
//                   ),
//
//                 if (showFullArticle) ...[
//                   if (htmlContent.isNotEmpty)
//                     div(classes: 'fi-detail-body', [raw(htmlContent)])
//                   else if (description.isNotEmpty)
//                     div(classes: 'fi-detail-body', [
//                       p(classes: 'fi-detail-para', [text(description)]),
//                     ]),
//                 ] else ...[
//                   if (previewText.isNotEmpty &&
//                       (imageUrl.isEmpty || description.isNotEmpty))
//                     div(classes: 'fi-detail-body fi-detail-preview', [
//                       p(classes: 'fi-detail-para', [
//                         strong([text(previewText)]),
//                       ]),
//                     ]),
//
//                   button(
//                     classes: 'fi-see-more-btn',
//                     events: {
//                       'click': (_) {
//                         setState(() {
//                           _expanded = true;
//                         });
//                       },
//                     },
//                     [text('View More....')],
//                   ),
//                 ],
//
//                 // Social Share Icons
//                 div(classes: 'fi-detail-share-row', [
//                   a(href: '#', classes: 'fi-detail-share-icon', [text('f')]),
//                   a(href: '#', classes: 'fi-detail-share-icon', [text('𝕏')]),
//                   a(href: '#', classes: 'fi-detail-share-icon', [text('✆')]),
//                   a(href: '#', classes: 'fi-detail-share-icon', [text('in')]),
//                   a(href: '#', classes: 'fi-detail-share-icon', [text('✉')]),
//                 ]),
//               ]),
//
//               // Subscribe To Force UI (jab response mein PR_IS_PAID: true ho aur subscribed na ho)
//               if (showSubscribeUi) const ForceSubscribeBox(),
//             ],
//         ]),
//
//         // RIGHT STICKY SIDEBAR
//         const ForceSidebar(),
//       ]),
//
//       // 3. GLOBAL FOOTER
//       const ForceFooter(),
//     ]);
//   }
// }

import 'package:force_india_web/components/force_footer.dart';
import 'package:force_india_web/components/force_navbar.dart';
import 'package:force_india_web/components/force_sidebar.dart';
import 'package:force_india_web/components/force_subscribe_box.dart';
import 'package:force_india_web/core/api/api_endpoints.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_riverpod/jaspr_riverpod.dart';
import '../../providers/auth_provider.dart';
import '../../providers/content_providers.dart';
import '../home/force_top_banner.dart';

class NewsDetailPage extends StatefulComponent {
  final String? slug;

  const NewsDetailPage({
    this.slug,
    super.key,
  });

  @override
  State<NewsDetailPage> createState() => _NewsDetailPageState();
}

class _NewsDetailPageState extends State<NewsDetailPage> {
  bool _expanded = false;
  String? _activeSlug;

  String _resolveSlug(BuildContext context) {
    final direct = component.slug?.trim() ?? '';
    if (direct.isNotEmpty && direct != 'force-news') {
      return direct;
    }

    final uri = Uri.tryParse(context.url);
    final segments =
        uri?.pathSegments.where((seg) => seg.trim().isNotEmpty).toList() ??
            const [];
    for (var i = 0; i < segments.length - 1; i++) {
      if (segments[i] == 'blog' || segments[i] == 'news') {
        return segments[i + 1].trim();
      }
    }
    if (segments.isNotEmpty) {
      return segments.last.trim();
    }
    return direct;
  }

  Map<String, dynamic> _extractPayload(dynamic rawData) {
    if (rawData is! Map) return const <String, dynamic>{};
    final map = Map<String, dynamic>.from(rawData);
    if (map['main'] is Map || map.containsKey('post_content')) {
      return map;
    }
    if (map['data'] is Map) {
      return _extractPayload(map['data']);
    }
    if (map['DATA'] is Map) {
      return _extractPayload(map['DATA']);
    }
    return map;
  }

  bool _isTruthy(dynamic value) {
    if (value is bool) return value;
    if (value is num) return value != 0;
    if (value is String) {
      final v = value.trim().toLowerCase();
      return v == 'true' || v == '1';
    }
    return false;
  }

  String _formatDate(String? iso) {
    if (iso == null || iso.trim().isEmpty) return '';
    final dt = DateTime.tryParse(iso.trim());
    if (dt == null) return iso;
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    return '${months[dt.month - 1]} ${dt.day}, ${dt.year}';
  }

  String _fixHtmlUrls(String html) {
    final mediaBase = ApiEndpoints.mediaUrl('/media/');
    final staticBase = ApiEndpoints.mediaUrl('/static/');
    return html
        .replaceAll('src="/media/', 'src="$mediaBase')
        .replaceAll("src='/media/", "src='$mediaBase")
        .replaceAll('src="/static/', 'src="$staticBase')
        .replaceAll("src='/static/", "src='$staticBase");
  }

  // Sirf tabhi image return karega jab HTML content ki shuruat bina text ke direct <img> se ho
  String _extractLeadingImage(String html) {
    if (html.isEmpty) return '';
    final imgMatch = RegExp(
      r'<img\b[^>]*>',
      caseSensitive: false,
    ).firstMatch(html);
    if (imgMatch == null) return '';

    final imgTag = imgMatch.group(0) ?? '';
    final lowerTag = imgTag.toLowerCase();
    // Floated author portrait ko touch mat karo
    if (lowerTag.contains('note-float-left') ||
        lowerTag.contains('float: left') ||
        lowerTag.contains('float:left') ||
        lowerTag.contains('align="left"') ||
        lowerTag.contains("align='left'")) {
      return '';
    }

    // Agar <img> se pehle koi bhi text hai toh normal article hai (0% break)
    final beforeImg = html.substring(0, imgMatch.start);
    if (_stripHtmlToText(beforeImg).isNotEmpty) {
      return '';
    }

    final srcMatch = RegExp(
      r'''\bsrc\s*=\s*["']([^"']+)["']''',
      caseSensitive: false,
    ).firstMatch(imgTag);
    return srcMatch?.group(1)?.trim() ?? '';
  }

  String _removeLeadingImage(String html) {
    final imgMatch = RegExp(
      r'<img\b[^>]*>',
      caseSensitive: false,
    ).firstMatch(html);
    if (imgMatch == null) return html;
    return html
        .replaceRange(imgMatch.start, imgMatch.end, '')
        .replaceFirst(
      RegExp(
        r'^\s*<(p|div|figure)\b[^>]*>\s*(&nbsp;|\s|<br\s*/?>)*\s*</\1>\s*',
        caseSensitive: false,
      ),
      '',
    );
  }

  String _stripHtmlToText(String raw) {
    return raw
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
  }

  // Image ke upar aane wala news ka pehla paragraph extract karta hai (bina image ke)
  String _extractFirstParagraph(String fullHtml, String fallbackDescription) {
    if (fullHtml.isNotEmpty) {
      final pMatches = RegExp(
        r'<p\b[^>]*>([\s\S]*?)<\/p>',
        caseSensitive: false,
      ).allMatches(fullHtml);

      for (final match in pMatches) {
        final cleaned = _stripHtmlToText(match.group(1) ?? '');
        if (cleaned.isNotEmpty) {
          return cleaned;
        }
      }

      final beforeImg =
          fullHtml.split(RegExp(r'<img\b', caseSensitive: false)).first;
      final divMatches = RegExp(
        r'<div\b[^>]*>([\s\S]*?)<\/div>',
        caseSensitive: false,
      ).allMatches(beforeImg);

      for (final match in divMatches) {
        final cleaned = _stripHtmlToText(match.group(1) ?? '');
        if (cleaned.isNotEmpty) {
          return cleaned;
        }
      }

      final plainBeforeImg = _stripHtmlToText(beforeImg);
      if (plainBeforeImg.isNotEmpty) {
        return plainBeforeImg;
      }
    }

    return fallbackDescription.trim();
  }

  @override
  Component build(BuildContext context) {
    final slug = _resolveSlug(context);
    if (_activeSlug != slug) {
      _activeSlug = slug;
      _expanded = false;
    }

    final asyncDetail =
    slug.isNotEmpty ? context.watch(blogDetailProvider(slug)) : null;

    final Map<String, dynamic> dataMap = asyncDetail?.maybeWhen(
      data: (res) => res.success
          ? _extractPayload(res.data)
          : const <String, dynamic>{},
      orElse: () => const <String, dynamic>{},
    ) ??
        const <String, dynamic>{};

    final Map<String, dynamic>? mainPost = dataMap['main'] is Map
        ? Map<String, dynamic>.from(dataMap['main'] as Map)
        : null;

    final isLoading = asyncDetail?.isLoading ?? false;
    final isPaid =
        _isTruthy(mainPost?['PR_IS_PAID']) || _isTruthy(dataMap['PR_IS_PAID']);
    // final isSubscribed = _isTruthy(dataMap['is_subscribed']);

    final isAuthSubscribed =
    context.watch(authProvider.select((s) => s.isSubscribed));
    // final isSubscribed = _isTruthy(dataMap['is_subscribed']);
    final isSubscribed =
        isAuthSubscribed || _isTruthy(dataMap['is_subscribed']);

    final showSubscribeUi = isPaid && !isSubscribed;

    final hasApiPost = mainPost != null ||
        ((dataMap['post_content'] ?? '').toString().trim().isNotEmpty);

    final title = mainPost?['PR_TITLE']?.toString().trim() ?? '';
    final date = _formatDate(mainPost?['PR_CREATED_AT']?.toString());
    final author =
    (mainPost?['PR_AUTHOR'] ?? mainPost?['author'] ?? '').toString().trim();

    final rawThumb = mainPost?['PR_THUMBNAIL']?.toString().trim() ?? '';
    final imageUrl =
    (rawThumb.isNotEmpty && !rawThumb.contains('default-image.png'))
        ? ApiEndpoints.mediaUrl(rawThumb)
        : '';

    final description = mainPost?['PR_DESCRIPTION']?.toString().trim() ?? '';
    final rawHtml =
    (dataMap['post_content'] ?? mainPost?['PR_CONTENT'] ?? '')
        .toString()
        .trim();
    final htmlContent = _fixHtmlUrls(rawHtml);
    final firstParagraph = _extractFirstParagraph(htmlContent, description);

    final isColumnPortrait = htmlContent.contains('note-float-left') ||
        htmlContent.contains('float: left') ||
        htmlContent.contains('float:left');

    final leadingImageUrl =
    !isColumnPortrait ? _extractLeadingImage(htmlContent) : '';
    final hasLeadingImage = leadingImageUrl.isNotEmpty;
    final expandedBodyHtml =
    hasLeadingImage ? _removeLeadingImage(htmlContent) : htmlContent;

    final origin = (kIsWeb && Uri.base.scheme.startsWith('http'))
        ? Uri.base.origin
        : '';
    final currentPath = Uri.tryParse(context.url)?.path ??
        (slug.isNotEmpty ? '/blog/$slug' : '/');
    final fullPostUrl =
    origin.isNotEmpty ? '$origin$currentPath' : currentPath;
    final encodedUrl = Uri.encodeComponent(fullPostUrl);
    final encodedTitle = Uri.encodeComponent(title);

    return div(classes: 'fi-page-wrap', [
      // 1. GLOBAL NAVBAR
      const FiNavbar(activePath: '/'),

      // 2. MAIN 2-COLUMN EDITORIAL LAYOUT
      div(classes: 'fi-container fi-main-layout', [
        // LEFT MAIN ARTICLE COLUMN
        main_(classes: 'fi-content-col', [
          // Top Reusable Banner
          const ForceTopBanner(),

          if (isLoading)
            div(
              attributes: {'style': 'padding: 2rem 0; text-align: center;'},
              [text('Loading article...')],
            )
          else if (!hasApiPost)
            div(
              attributes: {'style': 'padding: 2rem 0; text-align: center;'},
              [text('Article not found.')],
            )
          else ...[
              // Article Content
              article(classes: 'fi-detail-article', [
                if (title.isNotEmpty)
                  h1(classes: 'fi-detail-title', [text(title)]),

                if (_expanded && !isPaid && (date.isNotEmpty || author.isNotEmpty))
                  div(classes: 'fi-detail-meta', [
                    if (date.isNotEmpty) span([text('📅 $date')]),
                    if (author.isNotEmpty) span([text('👤 $author')]),
                  ]),

                if (_expanded) ...[
                  // Image-first article: same full image upar rahegi, neeche full text
                  if (hasLeadingImage)
                    div(classes: 'fi-detail-lead-img-wrap', [
                      img(
                        src: leadingImageUrl,
                        alt: title,
                        classes: 'fi-detail-lead-img',
                      ),
                    ])
                  // Baaki sab articles: exact purana logic (0% break)
                  else if (imageUrl.isNotEmpty && !htmlContent.contains('<img'))
                    div(
                      classes: isColumnPortrait
                          ? 'fi-detail-author-wrap'
                          : 'fi-detail-hero-wrap',
                      [
                        img(
                          src: imageUrl,
                          alt: title,
                          classes: isColumnPortrait
                              ? 'fi-detail-author-img'
                              : 'fi-detail-hero-img',
                        ),
                      ],
                    ),

                  if (expandedBodyHtml.isNotEmpty)
                    div(classes: 'fi-detail-body', [raw(expandedBodyHtml)])
                  else if (description.isNotEmpty)
                    div(classes: 'fi-detail-body', [
                      p(classes: 'fi-detail-para', [text(description)]),
                    ]),
                ] else ...[
                  // Sirf image-first article mein full image + View More....
                  if (hasLeadingImage)
                    div(classes: 'fi-detail-lead-img-wrap', [
                      img(
                        src: leadingImageUrl,
                        alt: title,
                        classes: 'fi-detail-lead-img',
                      ),
                    ])
                  // Baaki sab articles mein exact purana pehla paragraph
                  else if (firstParagraph.isNotEmpty)
                    div(classes: 'fi-detail-body fi-detail-preview', [
                      p(classes: 'fi-detail-para', [text(firstParagraph)]),
                    ]),

                  button(
                    type: ButtonType.button,
                    classes: 'fi-see-more-btn',
                    events: {
                      'click': (_) {
                        setState(() {
                          _expanded = true;
                        });
                      },
                    },
                    [text('View More....')],
                  ),
                ],

                div(classes: 'fi-detail-share-row', [
                  a(
                    href:
                    'https://www.facebook.com/sharer/sharer.php?u=$encodedUrl',
                    attributes: {
                      'target': '_blank',
                      'rel': 'noopener noreferrer',
                      'aria-label': 'Facebook',
                    },
                    classes: 'fi-detail-share-icon',
                    [
                      svg(
                        attributes: {
                          'width': '14',
                          'height': '14',
                          'viewBox': '0 0 24 24',
                          'fill': '#FFFFFF',
                        },
                        [
                          path(attributes: {
                            'fill': '#FFFFFF',
                            'd':
                            'M15.12 5.32H17V2.14A26.11 26.11 0 0 0 14.26 2c-2.72 0-4.58 1.66-4.58 4.7v2.62H6.61v3.56h3.07V22h3.68v-9.12h3.06l.46-3.56h-3.52V7.05c0-1.05.29-1.73 1.76-1.73z',
                          }, []),
                        ],
                      ),
                    ],
                  ),
                  a(
                    href:
                    'https://x.com/intent/post?text=$encodedTitle&url=$encodedUrl',
                    attributes: {
                      'target': '_blank',
                      'rel': 'noopener noreferrer',
                      'aria-label': 'X',
                    },
                    classes: 'fi-detail-share-icon',
                    [
                      svg(
                        attributes: {
                          'width': '14',
                          'height': '14',
                          'viewBox': '0 0 24 24',
                          'fill': '#FFFFFF',
                        },
                        [
                          path(attributes: {
                            'fill': '#FFFFFF',
                            'd':
                            'M18.244 2.25h3.308l-7.227 8.26 8.502 11.24H16.17l-5.214-6.817L4.99 21.75H1.68l7.73-8.835L1.254 2.25H8.08l4.713 6.231zm-1.161 17.52h1.833L7.084 4.126H5.117z',
                          }, []),
                        ],
                      ),
                    ],
                  ),
                  a(
                    href: 'https://www.instagram.com/',
                    attributes: {
                      'target': '_blank',
                      'rel': 'noopener noreferrer',
                      'aria-label': 'Instagram',
                    },
                    classes: 'fi-detail-share-icon',
                    [
                      svg(
                        attributes: {
                          'width': '14',
                          'height': '14',
                          'viewBox': '0 0 24 24',
                          'fill': '#FFFFFF',
                        },
                        [
                          path(attributes: {
                            'fill': '#FFFFFF',
                            'd':
                            'M7.8 2h8.4C19.4 2 22 4.6 22 7.8v8.4a5.8 5.8 0 0 1-5.8 5.8H7.8C4.6 22 2 19.4 2 16.2V7.8A5.8 5.8 0 0 1 7.8 2zm-.2 2A3.6 3.6 0 0 0 4 7.6v8.8C4 18.39 5.61 20 7.6 20h8.8a3.6 3.6 0 0 0 3.6-3.6V7.6C20 5.61 18.39 4 16.4 4H7.6zm9.65 1.5a1.25 1.25 0 0 1 1.25 1.25A1.25 1.25 0 0 1 17.25 8 1.25 1.25 0 0 1 16 6.75a1.25 1.25 0 0 1 1.25-1.25zM12 7a5 5 0 0 1 5 5 5 5 0 0 1-5 5 5 5 0 0 1-5-5 5 5 0 0 1 5-5zm0 2a3 3 0 0 0-3 3 3 3 0 0 0 3 3 3 3 0 0 0 3-3 3 3 0 0 0-3-3z',
                          }, []),
                        ],
                      ),
                    ],
                  ),
                  a(
                    href:
                    'https://api.whatsapp.com/send?text=$encodedTitle%20$encodedUrl',
                    attributes: {
                      'target': '_blank',
                      'rel': 'noopener noreferrer',
                      'aria-label': 'WhatsApp',
                    },
                    classes: 'fi-detail-share-icon',
                    [
                      svg(
                        attributes: {
                          'width': '14',
                          'height': '14',
                          'viewBox': '0 0 24 24',
                          'fill': '#FFFFFF',
                        },
                        [
                          path(attributes: {
                            'fill': '#FFFFFF',
                            'd':
                            'M12.04 2C6.58 2 2.13 6.45 2.13 11.91c0 1.75.46 3.45 1.32 4.95L2.05 22l5.25-1.38c1.45.79 3.08 1.21 4.74 1.21 5.46 0 9.91-4.45 9.91-9.91C21.95 6.45 17.5 2 12.04 2zm5.82 14.01c-.24.68-1.41 1.3-1.95 1.38-.5.08-1.14.11-1.84-.11-.43-.14-.98-.32-1.68-.62-2.95-1.27-4.88-4.24-5.03-4.44-.15-.2-1.2-1.6-1.2-3.05 0-1.45.76-2.16 1.03-2.46.27-.3.59-.37.79-.37.2 0 .4 0 .57.01.18.01.43-.07.67.51.24.59.84 2.04.91 2.19.07.15.12.32.02.52-.1.2-.15.32-.3.5-.15.17-.31.39-.45.52-.15.15-.3.31-.13.61.17.3.76 1.25 1.63 2.02 1.12 1 2.06 1.31 2.36 1.46.3.15.47.12.64-.07.17-.2.74-.86.94-1.16.2-.3.4-.25.67-.15.27.1 1.73.82 2.03.96.3.15.5.22.57.35.07.12.07.72-.17 1.4z',
                          }, []),
                        ],
                      ),
                    ],
                  ),
                  a(
                    href:
                    'https://www.linkedin.com/sharing/share-offsite/?url=$encodedUrl',
                    attributes: {
                      'target': '_blank',
                      'rel': 'noopener noreferrer',
                      'aria-label': 'LinkedIn',
                    },
                    classes: 'fi-detail-share-icon',
                    [
                      svg(
                        attributes: {
                          'width': '14',
                          'height': '14',
                          'viewBox': '0 0 24 24',
                          'fill': '#FFFFFF',
                        },
                        [
                          path(attributes: {
                            'fill': '#FFFFFF',
                            'd':
                            'M6.94 5a2 2 0 1 1-4-.002 2 2 0 0 1 4 .002zM7 8.48H3V21h4V8.48zm6.32 0H9.34V21h3.94v-6.57c0-3.66 4.77-4 4.77 0V21H22v-7.93c0-6.17-7.06-5.94-8.72-2.91l.04-1.68z',
                          }, []),
                        ],
                      ),
                    ],
                  ),

                  a(
                    href:
                    'https://www.reddit.com/submit?url=$encodedUrl&title=$encodedTitle',
                    attributes: {
                      'target': '_blank',
                      'rel': 'noopener noreferrer',
                      'aria-label': 'Reddit',
                    },
                    classes: 'fi-detail-share-icon',
                    [
                      svg(
                        attributes: {
                          'width': '14',
                          'height': '14',
                          'viewBox': '0 0 24 24',
                          'fill': '#FFFFFF',
                        },
                        [
                          path(attributes: {
                            'fill': '#FFFFFF',
                            'd':
                            'M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zm5.8 11.33c.04.22.06.44.06.67 0 2.76-2.69 5-6 5s-6-2.24-6-5c0-.23.02-.45.06-.67-.58-.27-.98-.86-.98-1.54 0-.94.76-1.7 1.7-1.7.46 0 .88.18 1.19.48 1.16-.78 2.69-1.27 4.4-1.33l.91-3.99c.07-.3.37-.48.67-.41l2.8.63c.25-.45.73-.76 1.28-.76.81 0 1.47.66 1.47 1.47s-.66 1.47-1.47 1.47c-.78 0-1.42-.61-1.46-1.38l-2.32-.52-.74 3.24c1.66.08 3.16.57 4.3 1.33.31-.3.73-.48 1.19-.48.94 0 1.7.76 1.7 1.7 0 .68-.4 1.27-.98 1.54zM9.25 13c-.69 0-1.25.56-1.25 1.25s.56 1.25 1.25 1.25 1.25-.56 1.25-1.25S9.94 13 9.25 13zm5.5 0c-.69 0-1.25.56-1.25 1.25s.56 1.25 1.25 1.25 1.25-.56 1.25-1.25S15.44 13 14.75 13zm-5.17 3.74c-.2-.2-.2-.51 0-.71.2-.2.51-.2.71 0 .45.45 1.11.69 1.71.69s1.26-.24 1.71-.69c.2-.2.51-.2.71 0 .2.2.2.51 0 .71-.65.65-1.54 1.01-2.42 1.01s-1.77-.36-2.42-1.01z',
                          }, []),
                        ],
                      ),
                    ],
                  ),
                  a(
                    href: 'mailto:?subject=$encodedTitle&body=$encodedUrl',
                    attributes: {'aria-label': 'Email'},
                    classes: 'fi-detail-share-icon',
                    [
                      svg(
                        attributes: {
                          'width': '14',
                          'height': '14',
                          'viewBox': '0 0 24 24',
                          'fill': '#FFFFFF',
                        },
                        [
                          path(attributes: {
                            'fill': '#FFFFFF',
                            'd':
                            'M20 4H4c-1.1 0-2 .9-2 2v12c0 1.1.9 2 2 2h16c1.1 0 2-.9 2-2V6c0-1.1-.9-2-2-2zm0 4-8 5-8-5V6l8 5 8-5v2z',
                          }, []),
                        ],
                      ),
                    ],
                  ),
                ]),
              ]),

              // Subscribe To Force UI (PR_IS_PAID: true aur non-subscriber ke liye)
              if (showSubscribeUi)
                div(classes: 'fi-detail-sub-wrap', [
                  const ForceSubscribeBox(),
                ]),
            ],
        ]),

        // RIGHT STICKY SIDEBAR
        const ForceSidebar(),
      ]),

      // 3. GLOBAL FOOTER
      const ForceFooter(),
    ]);
  }
}
