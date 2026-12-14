// import 'package:force_india_web/components/force_footer.dart';
// import 'package:force_india_web/components/force_navbar.dart';
// import 'package:force_india_web/components/force_sidebar.dart';
// import 'package:jaspr/dom.dart';
// import 'package:jaspr/jaspr.dart';
//
// const Map _storiesCatalog = {
//   'operation-safed-sagar': {
//     'title': 'Operation Safed Sagar',
//     'lead':
//     'During the 1999 Kargil conflict, the Indian Air Force launched Operation Safed Sagar — the world’s first large-scale air campaign conducted at altitudes exceeding 15,000 feet in the Himalayas.',
//     'paragraphs': [
//       'Operating in rarefied air and steep mountain valleys, Mirage 2000 and MiG-27 strike squadrons adapted laser-guided munitions and precision bombing tactics to dislodge entrenched positions along the Line of Control.',
//       'The campaign demonstrated the decisive role of high-altitude air power, joint Army-IAF coordination, and rapid doctrinal innovation in modern mountain warfare.',
//     ],
//   },
//   'no-time-to-lose': {
//     'title': 'No Time to Lose',
//     'lead':
//     'Let alone China, India cannot even win a war against Pakistan. And this has nothing to do with the possession of nuclear weapons — the rules of nuclear and conventional weapons are separate in the war planning of India, China and Pakistan.',
//     'paragraphs': [
//       'A realistic military assessment requires looking beyond headline inventory counts to operational readiness, joint theatre command integration, and sustained industrial logistics.',
//       'Without urgent doctrinal reform and indigenous aerospace and electronic warfare capability, deterrence gaps risk widening across both continental frontiers.',
//     ],
//   },
// };
//
// const List _defaultStoryParagraphs = [
//   'Modern military capability is increasingly shaped by software-defined sensors, networked command-and-control architectures, and rapid algorithmic adaptation.',
//   'Legacy procurement cycles struggle to keep pace with adversaries who upgrade electronic warfare suites and unmanned systems on compressed timelines.',
// ];
//
// class StoriesPage extends StatefulComponent {
//   final String slug;
//   final String? customTitle;
//
//   const StoriesPage({
//     this.slug = 'operation-sahul-sagar',
//     this.customTitle,
//     super.key,
//   });
//
//   @override
//   State<StoriesPage> createState() => _StoriesPageState();
// }
//
// class _StoriesPageState extends State<StoriesPage> {
//   bool _expanded = false;
//
//   String _formatFallbackTitle(String rawSlug) {
//     return rawSlug
//         .split('-')
//         .where((w) => w.isNotEmpty)
//         .map((w) => '${w[0].toUpperCase()}${w.substring(1)}')
//         .join(' ');
//   }
//
//   @override
//   Component build(BuildContext context) {
//     final storyData = _storiesCatalog[component.slug];
//     final String title = component.customTitle ??
//         (storyData != null
//             ? storyData['title'] as String
//             : _formatFallbackTitle(component.slug));
//     final String lead = storyData != null
//         ? storyData['lead'] as String
//         : 'An in-depth cover story examination of national security strategy, operational preparedness, and evolving regional dynamics.';
//     final List paragraphs = storyData != null
//         ? storyData['paragraphs'] as List
//         : _defaultStoryParagraphs;
//
//     return div(classes: 'fi-page-wrap', [
//       // 1. STICKY NAVBAR (activePath empty rakha hai taaki Books ya koi aur tab highlight na ho)
//       const FiNavbar(activePath: ''),
//
//       // 2. MAIN 2-COLUMN LAYOUT (Exact Sidebar Height + Left Scrollbar)
//       div(classes: 'fi-container fi-main-layout', [
//         main_(classes: 'fi-content-col', [
//           div(classes: 'fi-st-scroll-area', [
//             // Top Promo Strip ("Now in Stores" Banner)
//             a(href: '/category/books', classes: 'fi-promo-strip', [
//               img(
//                 src: 'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=360&q=80',
//                 alt: 'The Hindi Heartland',
//                 classes: 'fi-promo-book-img',
//               ),
//               div([
//                 h3(classes: 'fi-promo-heading', [text('Now in Stores')]),
//                 p(classes: 'fi-promo-desc', [
//                   text(
//                     'The first authoritative study of the Hindi belt’s history, society, politics, economy, languages, and culture based on meticulous research and interviews with key stakeholders by award-winning journalist and writer Ghazala Wahab.',
//                   ),
//                 ]),
//               ]),
//             ]),
//
//             // Story Article Content
//             article(classes: 'fi-st-article-box', [
//               h1(classes: 'fi-st-title', [text(title)]),
//               p(classes: 'fi-st-lead', [text(lead)]),
//
//               if (_expanded)
//                 div(classes: 'fi-st-full-body', [
//                   for (final para in paragraphs)
//                     p(classes: 'fi-st-body-para', [text(para.toString())]),
//                 ]),
//
//               button(
//                 classes: 'fi-st-see-more-btn',
//                 events: {
//                   'click': (_) => setState(() => _expanded = !_expanded),
//                 },
//                 [text(_expanded ? 'See Less' : 'See More...')],
//               ),
//
//               // Social Share Row
//               div(classes: 'fi-st-share-row', [
//                 a(href: '#share-fb', classes: 'fi-st-share-btn', [text('f')]),
//                 a(href: '#share-x', classes: 'fi-st-share-btn', [text('X')]),
//                 a(href: '#share-in', classes: 'fi-st-share-btn', [text('in')]),
//                 a(href: '#share-mail', classes: 'fi-st-share-btn', [text('@')]),
//               ]),
//             ]),
//
//             // Subscribe To Force Box
//             section(classes: 'fi-st-sub-card', [
//               h2(classes: 'fi-st-sub-heading', [text('Subscribe To Force')]),
//               p(
//                 classes: 'fi-st-sub-tagline',
//                 [text('Fuel Fearless Journalism with Your Yearly Subscription')],
//               ),
//               a(href: '/subscribe', classes: 'fi-st-sub-btn', [text('SUBSCRIBE NOW')]),
//               p(
//                 classes: 'fi-st-sub-bold',
//                 [text('We don’t tell you how to do your job…')],
//               ),
//               p(classes: 'fi-st-sub-note', [
//                 text(
//                   'But we put the environment in which you do your job in perspective, so that when you step out you do so with the complete picture.',
//                 ),
//               ]),
//             ]),
//           ]),
//         ]),
//
//         // RIGHT SIDEBAR
//         const ForceSidebar(),
//       ]),
//
//       // 3. FOOTER (Without Extra Subscribe Banner)
//       const ForceFooter(showSubscribeBanner: false),
//     ]);
//   }
// }

import 'package:force_india_web/components/force_footer.dart';
import 'package:force_india_web/components/force_navbar.dart';
import 'package:force_india_web/components/force_sidebar.dart';
import 'package:force_india_web/model/sidebar_page_model.dart';
import 'package:force_india_web/providers/content_providers.dart';
import 'package:force_india_web/routes/app_routes.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_riverpod/jaspr_riverpod.dart';
import 'package:jaspr_router/jaspr_router.dart';

class StoriesPage extends StatefulComponent {
  final String slug;
  final String? customTitle;

  const StoriesPage({
    this.slug = '',
    this.customTitle,
    super.key,
  });

  @override
  State<StoriesPage> createState() => _StoriesPageState();
}

class _StoriesPageState extends State<StoriesPage> {
  bool _expanded = false;

  static const String _mediaBaseUrl = 'https://panel.forceindia.net';

  String _resolveMedia(dynamic raw) {
    final clean = (raw ?? '').toString().trim().replaceAll('\\', '/');
    if (clean.isEmpty || clean.contains('default-image.png')) return '';
    if (clean.startsWith('http://') || clean.startsWith('https://')) {
      return Uri.encodeFull(clean);
    }
    final normalized = clean.startsWith('/') ? clean : '/$clean';
    return Uri.encodeFull('$_mediaBaseUrl$normalized');
  }

  String _stripHtml(String rawHtml) {
    final withoutTags = rawHtml.replaceAll(RegExp(r'<[^>]*>'), ' ');
    final decoded = withoutTags
        .replaceAll('&nbsp;', ' ')
        .replaceAll('&amp;', '&')
        .replaceAll('&quot;', '"')
        .replaceAll('&#39;', "'")
        .replaceAll('&lt;', '<')
        .replaceAll('&gt;', '>');
    return decoded.replaceAll(RegExp(r'\s+'), ' ').trim();
  }

  List<String> _extractParagraphs(String rawContent) {
    if (rawContent.trim().isEmpty) return const <String>[];

    final blockMatches = RegExp(
      r'<(?:p|div|li|h[1-6]|blockquote)[^>]*>([\s\S]*?)</(?:p|div|li|h[1-6]|blockquote)>',
      caseSensitive: false,
    ).allMatches(rawContent);

    if (blockMatches.isNotEmpty) {
      final paras = <String>[];
      for (final m in blockMatches) {
        final text = _stripHtml(m.group(1) ?? '');
        if (text.isNotEmpty) paras.add(text);
      }
      if (paras.isNotEmpty) return paras;
    }

    final plain = _stripHtml(rawContent);
    if (plain.isEmpty) return const <String>[];
    return plain
        .split(RegExp(r'\n{2,}'))
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .toList();
  }

  Map<String, dynamic> _extractStoryMap(dynamic rawData) {
    if (rawData is! Map) return const <String, dynamic>{};
    final map = Map<String, dynamic>.from(rawData);

    for (final nestedKey in ['blog', 'post', 'story', 'article', 'data', 'DATA']) {
      if (map[nestedKey] is Map) {
        final inner = Map<String, dynamic>.from(map[nestedKey] as Map);
        if (inner['PR_TITLE'] != null ||
            inner['PR_CONTENT'] != null ||
            inner['PR_DESCRIPTION'] != null ||
            inner['blog'] != null ||
            inner['post'] != null ||
            inner['data'] != null ||
            inner['DATA'] != null) {
          return _extractStoryMap(inner);
        }
      }
    }
    return map;
  }

  String _formatFallbackTitle(String rawSlug) {
    return rawSlug
        .split('-')
        .where((w) => w.isNotEmpty)
        .map((w) => '${w[0].toUpperCase()}${w.substring(1)}')
        .join(' ');
  }

  @override
  Component build(BuildContext context) {
    final cleanSlug = component.slug.trim();
    final storyAsync = cleanSlug.isNotEmpty
        ? context.watch(blogDetailProvider(cleanSlug))
        : null;
    final sidebarAsync = context.watch(sidebarPageProvider);

    // Dynamic "Now in Stores" banner item from sidebar-page API
    final featuredBook = sidebarAsync.maybeWhen(
      data: (res) {
        if (!res.success || res.data is! Map) return null;
        final sidebar = SidebarPageData.fromApi(
          Map<String, dynamic>.from(res.data as Map),
        );
        return sidebar.inStoreBooks.isNotEmpty
            ? sidebar.inStoreBooks.first
            : null;
      },
      orElse: () => null,
    );

    final storyMap = storyAsync?.maybeWhen(
      data: (res) => res.success
          ? _extractStoryMap(res.data)
          : const <String, dynamic>{},
      orElse: () => const <String, dynamic>{},
    ) ??
        const <String, dynamic>{};

    final apiTitle =
    (storyMap['PR_TITLE'] ?? storyMap['title'] ?? '').toString().trim();
    final title = component.customTitle?.trim().isNotEmpty == true
        ? component.customTitle!.trim()
        : (apiTitle.isNotEmpty ? apiTitle : _formatFallbackTitle(cleanSlug));

    final rawDesc =
    (storyMap['PR_DESCRIPTION'] ?? storyMap['description'] ?? '')
        .toString()
        .trim();
    final rawContent =
    (storyMap['PR_CONTENT'] ?? storyMap['content'] ?? '').toString();

    final allParagraphs = _extractParagraphs(rawContent);
    final lead = rawDesc.isNotEmpty
        ? _stripHtml(rawDesc)
        : (allParagraphs.isNotEmpty ? allParagraphs.first : '');

    final extraParagraphs = rawDesc.isNotEmpty
        ? allParagraphs
        : (allParagraphs.length > 1
        ? allParagraphs.sublist(1)
        : const <String>[]);

    final isLoading = storyAsync?.isLoading ?? false;

    return div(classes: 'fi-page-wrap', [
      // 1. STICKY NAVBAR
      const FiNavbar(activePath: ''),

      // 2. MAIN 2-COLUMN LAYOUT (Exact Sidebar Height + Left Scrollbar)
      div(classes: 'fi-container fi-main-layout', [
        main_(classes: 'fi-content-col', [
          div(classes: 'fi-st-scroll-area', [
            // Top Promo Strip ("Now in Stores" Banner - 100% Dynamic)
            if (featuredBook != null)
              Link(
                to: featuredBook.href,
                classes: 'fi-promo-strip',
                child: div(
                  attributes: {'style': 'display: contents;'},
                  [
                    img(
                      src: featuredBook.thumbnailUrl,
                      alt: featuredBook.title,
                      classes: 'fi-promo-book-img',
                    ),
                    div([
                      h3(classes: 'fi-promo-heading', [
                        text('Now in Stores'),
                      ]),
                      p(classes: 'fi-promo-desc', [
                        text(featuredBook.title),
                      ]),
                    ]),
                  ],
                ),
              ),

            // Story Article Content (100% Dynamic)
            article(classes: 'fi-st-article-box', [
              if (isLoading)
                h1(classes: 'fi-st-title', [
                  text(title.isNotEmpty ? title : 'Loading...'),
                ])
              else ...[
                h1(classes: 'fi-st-title', [text(title)]),
                if (lead.isNotEmpty)
                  p(classes: 'fi-st-lead', [text(lead)]),

                if (_expanded && extraParagraphs.isNotEmpty)
                  div(classes: 'fi-st-full-body', [
                    for (final para in extraParagraphs)
                      p(classes: 'fi-st-body-para', [text(para)]),
                  ]),

                if (extraParagraphs.isNotEmpty)
                  button(
                    type: ButtonType.button,
                    classes: 'fi-st-see-more-btn',
                    events: {
                      'click': (_) => setState(() => _expanded = !_expanded),
                    },
                    [text(_expanded ? 'See Less' : 'See More...')],
                  ),
              ],

              // Social Share Row
              div(classes: 'fi-st-share-row', [
                a(href: '#share-fb', classes: 'fi-st-share-btn', [text('f')]),
                a(href: '#share-x', classes: 'fi-st-share-btn', [text('X')]),
                a(href: '#share-in', classes: 'fi-st-share-btn', [text('in')]),
                a(href: '#share-mail', classes: 'fi-st-share-btn', [text('@')]),
              ]),
            ]),

            // Subscribe To Force Box (SPA Link)
            section(classes: 'fi-st-sub-card', [
              h2(classes: 'fi-st-sub-heading', [text('Subscribe To Force')]),
              p(
                classes: 'fi-st-sub-tagline',
                [text('Fuel Fearless Journalism with Your Yearly Subscription')],
              ),
              Link(
                to: AppRoutes.subscribe,
                classes: 'fi-st-sub-btn',
                child: text('SUBSCRIBE NOW'),
              ),
              p(
                classes: 'fi-st-sub-bold',
                [text('We don’t tell you how to do your job…')],
              ),
              p(classes: 'fi-st-sub-note', [
                text(
                  'But we put the environment in which you do your job in perspective, so that when you step out you do so with the complete picture.',
                ),
              ]),
            ]),
          ]),
        ]),

        // RIGHT SIDEBAR
        const ForceSidebar(),
      ]),

      // 3. FOOTER (Without Extra Subscribe Banner)
      const ForceFooter(showSubscribeBanner: false),
    ]);
  }
}