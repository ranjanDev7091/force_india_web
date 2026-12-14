// import 'package:force_india_web/components/force_footer.dart';
// import 'package:force_india_web/components/force_navbar.dart';
// import 'package:force_india_web/components/force_sidebar.dart';
// import 'package:force_india_web/core/api/api_endpoints.dart';
// import 'package:force_india_web/pages/home/force_top_banner.dart';
// import 'package:jaspr/dom.dart';
// import 'package:jaspr/jaspr.dart';
// import 'package:jaspr_riverpod/jaspr_riverpod.dart';
// import 'package:jaspr_router/jaspr_router.dart';
//
// import '../../components/force_news_widgets.dart';
// import '../../providers/content_providers.dart';
//
// class GuestColumnPage extends StatelessComponent {
//   final String? username;
//
//   const GuestColumnPage({
//     this.username,
//     super.key,
//   });
//
//   String _resolveUsername(BuildContext context) {
//     final direct = username?.trim() ?? '';
//     if (direct.isNotEmpty) return Uri.decodeComponent(direct);
//
//     final uri = Uri.tryParse(context.url);
//     final segments =
//         uri?.pathSegments.where((seg) => seg.trim().isNotEmpty).toList() ??
//             const [];
//     if (segments.isNotEmpty) {
//       return Uri.decodeComponent(segments.last.trim());
//     }
//     return '';
//   }
//
//   Map<String, dynamic> _extractPayload(dynamic rawData) {
//     if (rawData is! Map) return const <String, dynamic>{};
//     final map = Map<String, dynamic>.from(rawData);
//     if (map['posts'] is List || map['user'] is Map) return map;
//     if (map['data'] is Map) return _extractPayload(map['data']);
//     if (map['DATA'] is Map) return _extractPayload(map['DATA']);
//     return map;
//   }
//
//   String _resolveMedia(String raw) {
//     final clean = raw.trim().replaceAll('\\', '/');
//     if (clean.isEmpty || clean.contains('default-image.png')) return '';
//     if (clean.startsWith('http://') || clean.startsWith('https://')) {
//       return clean;
//     }
//     final withSlash = clean.startsWith('/') ? clean : '/$clean';
//     return ApiEndpoints.mediaUrl(withSlash);
//   }
//
//   String _formatMonthYear(String? iso) {
//     if (iso == null || iso.trim().isEmpty) return '';
//     final dt = DateTime.tryParse(iso.trim());
//     if (dt == null) return '';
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
//     return '${months[dt.month - 1]} ${dt.year}';
//   }
//
//   @override
//   @override
//   Component build(BuildContext context) {
//     final resolvedUser = _resolveUsername(context);
//     final asyncPosts = resolvedUser.isNotEmpty
//         ? context.watch(userPostsProvider(resolvedUser))
//         : null;
//
//     final dataMap = asyncPosts?.maybeWhen(
//       data: (res) => res.success
//           ? _extractPayload(res.data)
//           : const <String, dynamic>{},
//       orElse: () => const <String, dynamic>{},
//     ) ??
//         const <String, dynamic>{};
//
//     final isLoading = asyncPosts?.isLoading ?? false;
//
//     final userMap = dataMap['user'] is Map
//         ? Map<String, dynamic>.from(dataMap['user'] as Map)
//         : const <String, dynamic>{};
//
//     final firstName = (userMap['PR_FIRST_NAME'] ?? '').toString().trim();
//     final lastName = (userMap['PR_LAST_NAME'] ?? '').toString().trim();
//     final authorName = '$firstName $lastName'.trim();
//     final authorPic = _resolveMedia(
//       (userMap['PR_PROFILE_PIC'] ?? userMap['PR_IMAGE'] ?? '').toString(),
//     );
//
//     final rawPosts = dataMap['posts'];
//     final posts = rawPosts is List
//         ? rawPosts
//         .whereType()
//         .map((e) => Map<String, dynamic>.from(e))
//         .toList()
//         : const [];
//
//     return div(classes: 'fi-page-wrap', [
//       // 1. GLOBAL NAVBAR
//       const FiNavbar(activePath: '/category/columns'),
//
//       // 2. MAIN 2-COLUMN EDITORIAL LAYOUT
//       div(classes: 'fi-container fi-main-layout', [
//         // LEFT COLUMNIST ARTICLES LIST
//         main_(classes: 'fi-content-col', [
//           const ForceTopBanner(),
//
//           const FiSectionHeader(title: 'COLUMN', uppercase: true),
//
//           if (isLoading)
//             div(
//               attributes: {'style': 'padding: 2rem 0; text-align: center;'},
//               [text('Loading columns...')],
//             )
//           else if (posts.isEmpty)
//             div(
//               attributes: {'style': 'padding: 2rem 0; text-align: center;'},
//               [text('No columns found.')],
//             )
//           else
//             div(classes: 'fi-gcol-list', [
//               for (final post in posts)
//                     () {
//                   final title = (post['PR_TITLE'] ?? '').toString().trim();
//                   final desc = (post['PR_DESCRIPTION'] ?? '').toString().trim();
//                   final slug = (post['PR_SLUG'] ?? '').toString().trim();
//                   final monthYear =
//                   _formatMonthYear(post['PR_CREATED_AT']?.toString());
//                   final postThumb = _resolveMedia(
//                     (post['PR_THUMBNAIL'] ?? '').toString(),
//                   );
//                   final cardImg =
//                   authorPic.isNotEmpty ? authorPic : postThumb;
//
//                   return Link(
//                     to: slug.isNotEmpty ? '/blog/$slug' : '/',
//                     classes: 'fi-gcol-card',
//                     child: div(classes: 'fi-gcol-row', [
//                       if (cardImg.isNotEmpty)
//                         div(classes: 'fi-gcol-thumb-wrap', [
//                           img(
//                             src: cardImg,
//                             alt: authorName.isNotEmpty ? authorName : title,
//                             classes: 'fi-gcol-thumb',
//                           ),
//                         ]),
//                       div(classes: 'fi-gcol-body', [
//                         h3(classes: 'fi-gcol-title', [
//                           text(title),
//                           if (monthYear.isNotEmpty)
//                             span(classes: 'fi-gcol-date', [
//                               text(' – $monthYear'),
//                             ]),
//                         ]),
//                         if (desc.isNotEmpty)
//                           p(classes: 'fi-gcol-desc', [text(desc)]),
//                         if (authorName.isNotEmpty)
//                           span(classes: 'fi-gcol-author', [
//                             text('By $authorName'),
//                           ]),
//                       ]),
//                     ]),
//                   );
//                 }(),
//             ]),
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
import 'package:force_india_web/components/force_news_widgets.dart';
import 'package:force_india_web/components/force_sidebar.dart';
import 'package:force_india_web/core/api/api_endpoints.dart';
import 'package:force_india_web/core/utils/date_formatter.dart';
import 'package:force_india_web/pages/home/force_top_banner.dart';
import 'package:force_india_web/providers/content_providers.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_riverpod/jaspr_riverpod.dart';
import 'package:jaspr_router/jaspr_router.dart';

class GuestColumnPage extends StatelessComponent {
  final String? username;

  const GuestColumnPage({
    this.username,
    super.key,
  });

  String _resolveUsername(BuildContext context) {
    final direct = username?.trim() ?? '';
    if (direct.isNotEmpty) return Uri.decodeComponent(direct);

    final uri = Uri.tryParse(context.url);
    final segments =
        uri?.pathSegments.where((seg) => seg.trim().isNotEmpty).toList() ??
            const <String>[];
    if (segments.isNotEmpty) {
      return Uri.decodeComponent(segments.last.trim());
    }
    return '';
  }

  Map<String, dynamic> _extractPayload(dynamic rawData) {
    if (rawData is! Map) return const <String, dynamic>{};
    final map = Map<String, dynamic>.from(rawData);
    if (map['posts'] is List || map['user'] is Map) return map;
    if (map['data'] is Map) return _extractPayload(map['data']);
    if (map['DATA'] is Map) return _extractPayload(map['DATA']);
    return map;
  }

  String _resolveMedia(String raw) {
    final clean = raw.trim().replaceAll('\\', '/');
    if (clean.isEmpty || clean.contains('default-image.png')) return '';
    if (clean.startsWith('http://') || clean.startsWith('https://')) {
      return Uri.encodeFull(clean);
    }
    final withSlash = clean.startsWith('/') ? clean : '/$clean';
    return Uri.encodeFull(ApiEndpoints.mediaUrl(withSlash));
  }

  @override
  Component build(BuildContext context) {
    final resolvedUser = _resolveUsername(context);
    final asyncPosts = resolvedUser.isNotEmpty
        ? context.watch(userPostsProvider(resolvedUser))
        : null;

    final dataMap = asyncPosts?.maybeWhen(
      data: (res) => res.success
          ? _extractPayload(res.data)
          : const <String, dynamic>{},
      orElse: () => const <String, dynamic>{},
    ) ??
        const <String, dynamic>{};

    final isLoading = asyncPosts?.isLoading ?? false;

    final userMap = dataMap['user'] is Map
        ? Map<String, dynamic>.from(dataMap['user'] as Map)
        : const <String, dynamic>{};

    final firstName = (userMap['PR_FIRST_NAME'] ?? '').toString().trim();
    final lastName = (userMap['PR_LAST_NAME'] ?? '').toString().trim();
    final authorName = '$firstName $lastName'.trim();
    final authorPic = _resolveMedia(
      (userMap['PR_PROFILE_PIC'] ?? userMap['PR_IMAGE'] ?? '').toString(),
    );

    final rawPosts = dataMap['posts'];
    final posts = rawPosts is List
        ? rawPosts
        .whereType()
        .map((e) => Map<String, dynamic>.from(e))
        .toList()
        : const [];

    return div(classes: 'fi-page-wrap', [
      // 1. GLOBAL NAVBAR
      const FiNavbar(activePath: '/category/columns'),

      // 2. MAIN 2-COLUMN EDITORIAL LAYOUT (Synced Scroll with Sidebar)
      div(classes: 'fi-container fi-main-layout', [
        main_(classes: 'fi-content-col', [
          div(classes: 'fi-cat-scroll-area', [
            const ForceTopBanner(),

            const FiSectionHeader(title: 'COLUMN', uppercase: true),

            if (isLoading)
              div(
                attributes: {'style': 'padding: 2rem 0; text-align: center;'},
                [text('Loading columns...')],
              )
            else if (posts.isEmpty)
              div(
                attributes: {'style': 'padding: 2rem 0; text-align: center;'},
                [text('No columns found.')],
              )
            else
              div(classes: 'fi-gcol-list', [
                for (final post in posts)
                      () {
                    final title = (post['PR_TITLE'] ?? '').toString().trim();
                    final desc =
                    (post['PR_DESCRIPTION'] ?? '').toString().trim();
                    final slug = (post['PR_SLUG'] ?? '').toString().trim();
                    final monthYear = FiDateFormatter.monthYear(
                      post['PR_CREATED_AT']?.toString(),
                    );
                    final postThumb = _resolveMedia(
                      (post['PR_THUMBNAIL'] ?? '').toString(),
                    );
                    final cardImg =
                    authorPic.isNotEmpty ? authorPic : postThumb;

                    return Link(
                      to: slug.isNotEmpty ? '/blog/$slug' : '/',
                      classes: 'fi-gcol-card',
                      child: div(classes: 'fi-gcol-row', [
                        if (cardImg.isNotEmpty)
                          div(classes: 'fi-gcol-thumb-wrap', [
                            img(
                              src: cardImg,
                              alt: authorName.isNotEmpty ? authorName : title,
                              classes: 'fi-gcol-thumb',
                            ),
                          ]),
                        div(classes: 'fi-gcol-body', [
                          h3(classes: 'fi-gcol-title', [
                            text(title),
                            if (monthYear.isNotEmpty)
                              span(classes: 'fi-gcol-date', [
                                text(' – $monthYear'),
                              ]),
                          ]),
                          if (desc.isNotEmpty)
                            p(classes: 'fi-gcol-desc', [text(desc)]),
                          if (authorName.isNotEmpty)
                            span(classes: 'fi-gcol-author', [
                              text('By $authorName'),
                            ]),
                        ]),
                      ]),
                    );
                  }(),
              ]),
          ]),
        ]),

        // RIGHT SIDEBAR
        const ForceSidebar(),
      ]),

      // 3. GLOBAL FOOTER
      const ForceFooter(),
    ]);
  }
}