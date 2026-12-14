//
//
// import 'dart:async';
// import 'package:force_india_web/components/force_footer.dart';
// import 'package:force_india_web/components/force_navbar.dart';
// import 'package:force_india_web/components/force_news_widgets.dart';
// import 'package:force_india_web/components/force_sidebar.dart';
// import 'package:force_india_web/components/force_subscribe_box.dart';
// import 'package:force_india_web/core/api/api_endpoints.dart';
// import 'package:force_india_web/providers/auth_provider.dart';
// import 'package:jaspr/dom.dart';
// import 'package:jaspr/jaspr.dart';
// import 'package:jaspr_riverpod/jaspr_riverpod.dart';
// import 'package:jaspr_router/jaspr_router.dart';
//
// import '../../providers/content_providers.dart';
// import 'force_top_banner.dart';
//
// class HomePage extends StatefulComponent {
//   const HomePage({super.key});
//
//   @override
//   State<HomePage> createState() => _HomePageState();
// }
//
// class _HomePageState extends State<HomePage> {
//   int _activeSlide = 0;
//   int _heroCount = 0;
//   Timer? _autoSlideTimer;
//   bool _showAllColumnists = false;
//
//   // Video player state (ek chale toh doosra band)
//   int? _activeVideoIndex;
//   bool _activeVideoMuted = true;
//   int? _modalVideoIndex;
//
//   @override
//   void initState() {
//     super.initState();
//     if (kIsWeb) {
//       _startAutoSlide();
//     }
//   }
//
//   void _startAutoSlide() {
//     _autoSlideTimer?.cancel();
//     _autoSlideTimer = Timer.periodic(const Duration(seconds: 4), (_) {
//       if (!mounted || _heroCount <= 1) return;
//       setState(() {
//         _activeSlide = (_activeSlide + 1) % _heroCount;
//       });
//     });
//   }
//
//   @override
//   void dispose() {
//     _autoSlideTimer?.cancel();
//     super.dispose();
//   }
//
//   void _prevSlide(int total) {
//     if (total <= 1) return;
//     setState(() {
//       _activeSlide = (_activeSlide - 1 + total) % total;
//     });
//     if (kIsWeb) _startAutoSlide();
//   }
//
//   void _nextSlide(int total) {
//     if (total <= 1) return;
//     setState(() {
//       _activeSlide = (_activeSlide + 1) % total;
//     });
//     if (kIsWeb) _startAutoSlide();
//   }
//
//   List _extractList(
//       Map<String, dynamic> data,
//       String key,
//       ) {
//     final raw = data[key];
//     if (raw is List) {
//       return raw
//           .whereType()
//           .map((e) => Map<String, dynamic>.from(e))
//           .toList();
//     }
//     return const [];
//   }
//
//   String _formatDate(String? iso) {
//     if (iso == null || iso.isEmpty) return '';
//     final dt = DateTime.tryParse(iso);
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
//     return '${months[dt.month - 1]} ${dt.day}, ${dt.year}';
//   }
//
//   String _postHref(Map<String, dynamic> post) {
//     final slug = (post['PR_SLUG'] ?? '').toString().trim();
//     return slug.isNotEmpty ? '/blog/$slug' : '/';
//   }
//
//   String _postThumb(Map<String, dynamic> post) {
//     return ApiEndpoints.mediaUrl(post['PR_THUMBNAIL']?.toString());
//   }
//
//   String _postTitle(Map<String, dynamic> post) {
//     return (post['PR_TITLE'] ?? '').toString().trim();
//   }
//
//   String _postDesc(Map<String, dynamic> post) {
//     return (post['PR_DESCRIPTION'] ?? '').toString().trim();
//   }
//
//   String _columnistName(Map<String, dynamic> col) {
//     final first = (col['PR_FIRST_NAME'] ?? '').toString().trim();
//     final last = (col['PR_LAST_NAME'] ?? '').toString().trim();
//     final full = '$first $last'.trim();
//     if (full.isNotEmpty) return full;
//     return (col['PR_NAME'] ?? col['name'] ?? '').toString().trim();
//   }
//
//   String _columnistAvatar(Map<String, dynamic> col) {
//     final raw = (col['PR_IMAGE'] ?? col['PR_PROFILE_IMAGE'] ?? col['avatar'] ?? '')
//         .toString()
//         .trim();
//     if (raw.isEmpty) return '';
//     final normalized = raw.replaceAll('\\', '/');
//     final withLeadingSlash =
//     normalized.startsWith('http') || normalized.startsWith('/')
//         ? normalized
//         : '/$normalized';
//     return ApiEndpoints.mediaUrl(withLeadingSlash);
//   }
//
//   String _columnistRoute(Map<String, dynamic> col) {
//     final username = (col['PR_USERNAME'] ?? '').toString().trim();
//     if (username.isEmpty) return '/category/columns';
//     return '/guest-column/${Uri.encodeComponent(username)}';
//   }
//
//   String? _extractYouTubeId(String raw) {
//     if (raw.trim().isEmpty) return null;
//     final regex = RegExp(
//       r'(?:youtube\.com\/(?:embed\/|watch\?v=|shorts\/|live\/)|youtu\.be\/)([A-Za-z0-9_-]{11})',
//     );
//     return regex.firstMatch(raw)?.group(1);
//   }
//
//   String _videoTitle(Map<String, dynamic> vid) {
//     return (vid['PR_NAME'] ?? vid['PR_TITLE'] ?? vid['title'] ?? '')
//         .toString()
//         .trim();
//   }
//
//   String _videoThumb(Map<String, dynamic> vid) {
//     final rawThumb = (vid['PR_THUMBNAIL'] ?? vid['thumb'] ?? '').toString().trim();
//     if (rawThumb.isNotEmpty && !rawThumb.contains('default-image.png')) {
//       return ApiEndpoints.mediaUrl(rawThumb.replaceAll('\\', '/'));
//     }
//     final ytId = _extractYouTubeId((vid['PR_FILE'] ?? vid['url'] ?? '').toString());
//     if (ytId != null) {
//       return 'https://img.youtube.com/vi/$ytId/hqdefault.jpg';
//     }
//     return '';
//   }
//
//   String _videoEmbedUrl(Map<String, dynamic> vid, {required bool muted}) {
//     final rawFile = (vid['PR_FILE'] ?? vid['url'] ?? '').toString();
//     final ytId = _extractYouTubeId(rawFile);
//     if (ytId == null) return '';
//     final muteVal = muted ? '1' : '0';
//     return 'https://www.youtube.com/embed/$ytId?autoplay=1&mute=$muteVal&rel=0&modestbranding=1&playsinline=1';
//   }
//
//   @override
//   Component build(BuildContext context) {
//     final isLoggedIn = context.watch(authProvider.select((s) => s.isLoggedIn));
//     final subscribeHref = isLoggedIn ? '/subscribe' : '/user-registration';
//     final homeAsync = context.watch(homePageProvider);
//
//     final Map<String, dynamic> homeData = homeAsync.maybeWhen(
//       data: (res) => res.success && res.data is Map
//           ? Map<String, dynamic>.from(res.data as Map)
//           : const <String, dynamic>{},
//       orElse: () => const <String, dynamic>{},
//     );
//
//     final shortTakes = _extractList(homeData, 'short_takes');
//     final serviceNews = _extractList(homeData, 'service_news');
//     final industryNews = _extractList(homeData, 'industry_news');
//     final videos = _extractList(homeData, 'videos');
//     final columnists = _extractList(homeData, 'column_users')
//         .where((c) => _columnistName(c).isNotEmpty)
//         .toList();
//
//     // Hero slides: industry_news + service_news ke top items
//     final heroSlides = [
//       ...industryNews.take(3),
//       ...serviceNews.take(2),
//     ];
//     _heroCount = heroSlides.length;
//     final safeSlideIndex =
//     heroSlides.isEmpty ? 0 : (_activeSlide % heroSlides.length);
//     final currentHero =
//     heroSlides.isNotEmpty ? heroSlides[safeSlideIndex] : null;
//
//     // Right sub-news & More Headlines slices
//     final industryFeatured = industryNews.isNotEmpty ? industryNews.first : null;
//     final industrySubNews = industryNews.length > 1
//         ? industryNews.skip(1).take(3).toList()
//         : const [];
//
//     final serviceFeatured = serviceNews.isNotEmpty ? serviceNews.first : null;
//     final serviceSubNews = serviceNews.length > 1
//         ? serviceNews.skip(1).take(3).toList()
//         : const [];
//
//     final featureBannerPost =
//     shortTakes.isNotEmpty ? shortTakes.first : null;
//
//     return div(classes: 'fi-page-wrap', [
//       // 1. GLOBAL COMPACT NAVBAR
//       const FiNavbar(activePath: '/'),
//
//       // 2. MAIN 2-COLUMN EDITORIAL CONTAINER
//       div(classes: 'fi-container fi-main-layout', [
//         // LEFT MAIN CONTENT COLUMN
//         main_(classes: 'fi-content-col', [
//           // A. TOP STATIC IMAGE BANNER
//           const ForceTopBanner(),
//
//           // B. HERO 2-COLUMN SPLIT GRID (Auto Carousel)
//           section(classes: 'fi-hero-split', [
//             // Left Sub-Column
//             div(classes: 'fi-hero-left-stack', [
//               if (currentHero != null)
//                 div(classes: 'fi-hero-card', [
//                   img(
//                     src: _postThumb(currentHero),
//                     alt: _postTitle(currentHero),
//                     classes: 'fi-hero-img',
//                   ),
//                   if (heroSlides.length > 1) ...[
//                     button(
//                       classes: 'fi-hero-arrow prev',
//                       events: {'click': (_) => _prevSlide(heroSlides.length)},
//                       [text('‹')],
//                     ),
//                     button(
//                       classes: 'fi-hero-arrow next',
//                       events: {'click': (_) => _nextSlide(heroSlides.length)},
//                       [text('›')],
//                     ),
//                   ],
//                   div(classes: 'fi-hero-overlay', [
//                     span(classes: 'fi-badge-red', [text('LATEST NEWS')]),
//                     Link(
//                       to: _postHref(currentHero),
//                       classes: 'fi-hero-title',
//                       child: text(_postTitle(currentHero)),
//                     ),
//                   ]),
//                 ]),
//
//               if (heroSlides.length > 1)
//                 div(classes: 'fi-hero-dots', [
//                   for (int i = 0; i < heroSlides.length; i++)
//                     button(
//                       type: ButtonType.button,
//                       classes: i == safeSlideIndex
//                           ? 'fi-hero-dot active'
//                           : 'fi-hero-dot',
//                       events: {
//                         'click': (_) {
//                           setState(() {
//                             _activeSlide = i;
//                           });
//                           if (kIsWeb) _startAutoSlide();
//                         },
//                       },
//                       [],
//                     ),
//                 ]),
//
//               div(classes: 'fi-subscribe-block', [
//                 p(classes: 'fi-sub-line1', [
//                   text('Read '),
//                   strong([text('FORCE')]),
//                   text(' to see what makes the difference.'),
//                 ]),
//                 p(classes: 'fi-sub-line2', [
//                   text('FORCE puts news into perspective'),
//                 ]),
//                 Link(
//                   to: subscribeHref,
//                   classes: 'fi-btn-red',
//                   child: text('SUBSCRIBE NOW'),
//                 ),
//               ]),
//
//               if (featureBannerPost != null &&
//                   _postThumb(featureBannerPost).isNotEmpty)
//                 div(classes: 'fi-vertical-photo-wrap', [
//                   Link(
//                     to: _postHref(featureBannerPost),
//                     child: img(
//                       src: _postThumb(featureBannerPost),
//                       alt: _postTitle(featureBannerPost),
//                       classes: 'fi-vertical-photo',
//                     ),
//                   ),
//                 ]),
//             ]),
//
//             // Right Sub-Column (SHORT TAKES + 3 Horizontal Cards)
//             div(classes: 'fi-hero-right-stack', [
//               if (shortTakes.isNotEmpty)
//                 div([
//                   const FiSectionHeader(title: 'SHORT TAKES', uppercase: true),
//                   for (final item in shortTakes)
//                     FiShortTakeItem(
//                       title: _postTitle(item),
//                       excerpt: _postDesc(item),
//                       href: _postHref(item),
//                     ),
//                 ]),
//
//               if (industrySubNews.isNotEmpty)
//                 div(classes: 'fi-hcard-stack', [
//                   for (final news in industrySubNews)
//                     FiHorizontalThumbCard(
//                       title: _postTitle(news),
//                       imageUrl: _postThumb(news),
//                       date: _formatDate(news['PR_CREATED_AT']?.toString()),
//                       commentsCount: 0,
//                       href: _postHref(news),
//                     ),
//                 ]),
//             ]),
//           ]),
//
//           // C. MORE HEADLINES SECTION
//           if (industryFeatured != null || serviceFeatured != null)
//             section([
//               const FiSectionHeader(title: 'MORE HEADLINES', uppercase: true),
//
//               if (industryFeatured != null)
//                 div(classes: 'fi-headlines-row', [
//                   FiFeaturedArticleCard(
//                     title: _postTitle(industryFeatured),
//                     imageUrl: _postThumb(industryFeatured),
//                     date: _formatDate(
//                       industryFeatured['PR_CREATED_AT']?.toString(),
//                     ),
//                     author: 'ForceIndia',
//                     commentsCount: 0,
//                     excerpt: _postDesc(industryFeatured),
//                     categoryName: 'Industry News',
//                     categoryHref: '/category/industry',
//                     href: _postHref(industryFeatured),
//                   ),
//                   div(classes: 'fi-hcard-stack', [
//                     for (final news in industrySubNews)
//                       FiHorizontalThumbCard(
//                         title: _postTitle(news),
//                         imageUrl: _postThumb(news),
//                         date: _formatDate(news['PR_CREATED_AT']?.toString()),
//                         commentsCount: 0,
//                         href: _postHref(news),
//                       ),
//                   ]),
//                 ]),
//
//               if (serviceFeatured != null)
//                 div(classes: 'fi-headlines-row reverse', [
//                   div(classes: 'fi-hcard-stack', [
//                     for (final news in serviceSubNews)
//                       FiHorizontalThumbCard(
//                         title: _postTitle(news),
//                         imageUrl: _postThumb(news),
//                         date: _formatDate(news['PR_CREATED_AT']?.toString()),
//                         commentsCount: 0,
//                         href: _postHref(news),
//                       ),
//                   ]),
//                   FiFeaturedArticleCard(
//                     title: _postTitle(serviceFeatured),
//                     imageUrl: _postThumb(serviceFeatured),
//                     date: _formatDate(
//                       serviceFeatured['PR_CREATED_AT']?.toString(),
//                     ),
//                     author: 'ForceIndia',
//                     commentsCount: 0,
//                     excerpt: _postDesc(serviceFeatured),
//                     categoryName: 'Service News',
//                     categoryHref: '/category/service-news',
//                     href: _postHref(serviceFeatured),
//                   ),
//                 ]),
//             ]),
//         ]),
//
//         // RIGHT STICKY SIDEBAR
//         const ForceSidebar(),
//       ]),
//
//       // 3. FULL-WIDTH DARK FORCE VIDEO STRIP (INLINE HOVER/CLICK + EXPAND MODAL)
//       if (videos.isNotEmpty)
//         section(classes: 'fi-video-section', [
//           div(classes: 'fi-container', [
//             h2(classes: 'fi-video-heading', [
//               span(attributes: {'style': 'color: #B91C1C;'}, [text('FORCE ')]),
//               span(attributes: {'style': 'color: #FFFFFF;'}, [text('VIDEO')]),
//             ]),
//             div(classes: 'fi-video-grid', [
//               for (var i = 0; i < videos.length; i++)
//                     () {
//                   final vid = videos[i];
//                   final title = _videoTitle(vid);
//                   final thumb = _videoThumb(vid);
//                   final isPlayingHere =
//                       _activeVideoIndex == i && _modalVideoIndex == null;
//                   final embedUrl = _videoEmbedUrl(
//                     vid,
//                     muted: _activeVideoMuted,
//                   );
//
//                   return div(
//                     classes: 'fi-video-card',
//                     events: {
//                       'mouseenter': (_) {
//                         if (_modalVideoIndex == null &&
//                             _activeVideoIndex != i &&
//                             embedUrl.isNotEmpty) {
//                           setState(() {
//                             _activeVideoIndex = i;
//                             _activeVideoMuted = true;
//                           });
//                         }
//                       },
//                     },
//                     [
//                       div(
//                         classes: 'fi-video-thumb-wrap',
//                         events: {
//                           'click': (_) {
//                             if (embedUrl.isEmpty) return;
//                             setState(() {
//                               _activeVideoIndex = i;
//                               _activeVideoMuted = false;
//                             });
//                           },
//                         },
//                         [
//                           if (isPlayingHere && embedUrl.isNotEmpty)
//                             iframe(
//                               src: embedUrl,
//                               classes: 'fi-video-iframe',
//                               attributes: {
//                                 'allow':
//                                 'autoplay; encrypted-media; fullscreen; picture-in-picture',
//                                 'allowfullscreen': '',
//                                 'frameborder': '0',
//                               },
//                               [],
//                             )
//                           else ...[
//                             if (thumb.isNotEmpty)
//                               img(
//                                 src: thumb,
//                                 alt: title,
//                                 classes: 'fi-video-thumb',
//                               ),
//                             div(classes: 'fi-yt-play', [text('▶')]),
//                           ],
//                           if (embedUrl.isNotEmpty)
//                             button(
//                               type: ButtonType.button,
//                               classes: 'fi-video-expand-btn',
//                               attributes: {'title': 'Expand video'},
//                               events: {
//                                 'click': (event) {
//                                   event.stopPropagation();
//                                   setState(() {
//                                     _activeVideoIndex = null;
//                                     _modalVideoIndex = i;
//                                   });
//                                 },
//                               },
//                               [text('⛶')],
//                             ),
//                         ],
//                       ),
//                       h3(
//                         classes: 'fi-video-title',
//                         events: {
//                           'click': (_) {
//                             if (embedUrl.isEmpty) return;
//                             setState(() {
//                               _activeVideoIndex = i;
//                               _activeVideoMuted = false;
//                             });
//                           },
//                         },
//                         [text(title)],
//                       ),
//                     ],
//                   );
//                 }(),
//             ]),
//           ]),
//         ]),
//
//       // 4. FULL-WIDTH COLUMNS SECTION (API se column_users — SPA Link)
//       if (columnists.isNotEmpty)
//         section(classes: 'fi-columns-section', [
//           div(classes: 'fi-container', [
//             h2(classes: 'fi-columns-heading', [text('COLUMNS')]),
//             div(classes: 'fi-columns-grid', [
//               for (final col in (_showAllColumnists
//                   ? columnists
//                   : columnists.take(4)))
//                 Link(
//                   to: _columnistRoute(col),
//                   classes: 'fi-column-card',
//                   child: Component.fragment([
//                     img(
//                       src: _columnistAvatar(col),
//                       alt: _columnistName(col),
//                       classes: 'fi-column-avatar',
//                     ),
//                     h4(classes: 'fi-column-name', [
//                       text(_columnistName(col)),
//                     ]),
//                   ]),
//                 ),
//             ]),
//             if (columnists.length > 4)
//               div(
//                 attributes: {'style': 'text-align: center; margin-top: 1.65rem;'},
//                 [
//                   button(
//                     type: ButtonType.button,
//                     classes: 'fi-see-more-cols-btn',
//                     events: {
//                       'click': (_) => setState(() {
//                         _showAllColumnists = !_showAllColumnists;
//                       }),
//                     },
//                     [text(_showAllColumnists ? 'See Less' : 'See More')],
//                   ),
//                 ],
//               ),
//           ]),
//         ]),
//
//       // 5. EXPANDED VIDEO LIGHTBOX MODAL (SAME PAGE)
//       if (_modalVideoIndex != null && _modalVideoIndex! < videos.length)
//             () {
//           final modalVid = videos[_modalVideoIndex!];
//           final modalTitle = _videoTitle(modalVid);
//           final modalEmbedUrl = _videoEmbedUrl(modalVid, muted: false);
//
//           return div(
//             classes: 'fi-video-modal-backdrop',
//             events: {
//               'click': (_) => setState(() => _modalVideoIndex = null),
//             },
//             [
//               div(
//                 classes: 'fi-video-modal-box',
//                 events: {'click': (event) => event.stopPropagation()},
//                 [
//                   div(classes: 'fi-video-modal-head', [
//                     span(classes: 'fi-video-modal-title', [text(modalTitle)]),
//                     button(
//                       type: ButtonType.button,
//                       classes: 'fi-video-modal-close',
//                       events: {
//                         'click': (_) => setState(() => _modalVideoIndex = null),
//                       },
//                       [text('✕')],
//                     ),
//                   ]),
//                   div(classes: 'fi-video-modal-stage', [
//                     iframe(
//                       src: modalEmbedUrl,
//                       classes: 'fi-video-iframe',
//                       attributes: {
//                         'allow':
//                         'autoplay; encrypted-media; fullscreen; picture-in-picture',
//                         'allowfullscreen': '',
//                         'frameborder': '0',
//                       },
//                       [],
//                     ),
//                   ]),
//                 ],
//               ),
//             ],
//           );
//         }(),
//
//       // 6. GLOBAL SUBSCRIBE BOX (Footer se upar)
//       div(classes: 'fi-container fi-home-global-sub-wrap', [
//         const ForceSubscribeBox(),
//       ]),
//
//       // 7. LIGHT EDITORIAL FOOTER
//       const ForceFooter(),
//     ]);
//   }
// }
//

import 'dart:async';
import 'package:force_india_web/components/force_footer.dart';
import 'package:force_india_web/components/force_navbar.dart';
import 'package:force_india_web/components/force_news_widgets.dart';
import 'package:force_india_web/components/force_sidebar.dart';
import 'package:force_india_web/components/force_subscribe_box.dart';
import 'package:force_india_web/core/api/api_endpoints.dart';
import 'package:force_india_web/providers/auth_provider.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_riverpod/jaspr_riverpod.dart';
import 'package:jaspr_router/jaspr_router.dart';

import '../../providers/content_providers.dart';
import 'force_top_banner.dart';

class HomePage extends StatefulComponent {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _activeSlide = 0;
  int _heroCount = 0;
  Timer? _autoSlideTimer;
  bool _showAllColumnists = false;

  // Video player state (ek chale toh doosra band)
  int? _activeVideoIndex;
  bool _activeVideoMuted = true;
  int? _modalVideoIndex;

  @override
  void initState() {
    super.initState();
    if (kIsWeb) {
      _startAutoSlide();
    }
  }

  void _startAutoSlide() {
    _autoSlideTimer?.cancel();
    _autoSlideTimer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (!mounted || _heroCount <= 1) return;
      setState(() {
        _activeSlide = (_activeSlide + 1) % _heroCount;
      });
    });
  }

  @override
  void dispose() {
    _autoSlideTimer?.cancel();
    super.dispose();
  }

  void _prevSlide(int total) {
    if (total <= 1) return;
    setState(() {
      _activeSlide = (_activeSlide - 1 + total) % total;
    });
    if (kIsWeb) _startAutoSlide();
  }

  void _nextSlide(int total) {
    if (total <= 1) return;
    setState(() {
      _activeSlide = (_activeSlide + 1) % total;
    });
    if (kIsWeb) _startAutoSlide();
  }

  List _extractList(
      Map<String, dynamic> data,
      String key,
      ) {
    final raw = data[key];
    if (raw is List) {
      return raw
          .whereType()
          .map((e) => Map<String, dynamic>.from(e))
          .toList();
    }
    return const [];
  }

  String _formatDate(String? iso) {
    if (iso == null || iso.isEmpty) return '';
    final dt = DateTime.tryParse(iso);
    if (dt == null) return '';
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

  String _postHref(Map<String, dynamic> post) {
    final slug = (post['PR_SLUG'] ?? '').toString().trim();
    return slug.isNotEmpty ? '/blog/$slug' : '/';
  }

  String _postThumb(Map<String, dynamic> post) {
    return ApiEndpoints.mediaUrl(post['PR_THUMBNAIL']?.toString());
  }

  String _postTitle(Map<String, dynamic> post) {
    return (post['PR_TITLE'] ?? '').toString().trim();
  }

  String _postDesc(Map<String, dynamic> post) {
    return (post['PR_DESCRIPTION'] ?? '').toString().trim();
  }

  String _columnistName(Map<String, dynamic> col) {
    final first = (col['PR_FIRST_NAME'] ?? '').toString().trim();
    final last = (col['PR_LAST_NAME'] ?? '').toString().trim();
    final full = '$first $last'.trim();
    if (full.isNotEmpty) return full;
    return (col['PR_NAME'] ?? col['name'] ?? '').toString().trim();
  }

  String _columnistAvatar(Map<String, dynamic> col) {
    final raw =
    (col['PR_IMAGE'] ?? col['PR_PROFILE_IMAGE'] ?? col['avatar'] ?? '')
        .toString()
        .trim();
    if (raw.isEmpty) return '';
    final normalized = raw.replaceAll('\\', '/');
    final withLeadingSlash =
    normalized.startsWith('http') || normalized.startsWith('/')
        ? normalized
        : '/$normalized';
    return ApiEndpoints.mediaUrl(withLeadingSlash);
  }

  String _columnistRoute(Map<String, dynamic> col) {
    final username = (col['PR_USERNAME'] ?? '').toString().trim();
    if (username.isEmpty) return '/category/columns';
    return '/guest-column/${Uri.encodeComponent(username)}';
  }

  String? _extractYouTubeId(String raw) {
    if (raw.trim().isEmpty) return null;
    final regex = RegExp(
      r'(?:youtube\.com\/(?:embed\/|watch\?v=|shorts\/|live\/)|youtu\.be\/)([A-Za-z0-9_-]{11})',
    );
    return regex.firstMatch(raw)?.group(1);
  }

  String _videoTitle(Map<String, dynamic> vid) {
    return (vid['PR_NAME'] ?? vid['PR_TITLE'] ?? vid['title'] ?? '')
        .toString()
        .trim();
  }

  String _videoThumb(Map<String, dynamic> vid) {
    final rawThumb =
    (vid['PR_THUMBNAIL'] ?? vid['thumb'] ?? '').toString().trim();
    if (rawThumb.isNotEmpty && !rawThumb.contains('default-image.png')) {
      return ApiEndpoints.mediaUrl(rawThumb.replaceAll('\\', '/'));
    }
    final ytId =
    _extractYouTubeId((vid['PR_FILE'] ?? vid['url'] ?? '').toString());
    if (ytId != null) {
      return 'https://img.youtube.com/vi/$ytId/hqdefault.jpg';
    }
    return '';
  }

  String _videoEmbedUrl(Map<String, dynamic> vid, {required bool muted}) {
    final rawFile = (vid['PR_FILE'] ?? vid['url'] ?? '').toString();
    final ytId = _extractYouTubeId(rawFile);
    if (ytId == null) return '';
    final muteVal = muted ? '1' : '0';
    return 'https://www.youtube.com/embed/$ytId?autoplay=1&mute=$muteVal&rel=0&modestbranding=1&playsinline=1';
  }

  @override
  Component build(BuildContext context) {
    //final isLoggedIn = context.watch(authProvider.select((s) => s.isLoggedIn));
    // final subscribeHref = isLoggedIn ? '/subscribe' : '/user-registration';
     final homeAsync = context.watch(homePageProvider);

    final isLoggedIn = context.watch(authProvider.select((s) => s.isLoggedIn));
    final isSubscribed =
    context.watch(authProvider.select((s) => s.isSubscribed));
    final subscribeHref = isLoggedIn ? '/subscribe' : '/user-registration';

    final Map<String, dynamic> homeData = homeAsync.maybeWhen(
      data: (res) => res.success && res.data is Map
          ? Map<String, dynamic>.from(res.data as Map)
          : const <String, dynamic>{},
      orElse: () => const <String, dynamic>{},
    );

    final shortTakes = _extractList(homeData, 'short_takes');
    final serviceNews = _extractList(homeData, 'service_news');
    final industryNews = _extractList(homeData, 'industry_news');
    final videos = _extractList(homeData, 'videos');
    final columnists = _extractList(homeData, 'column_users')
        .where((c) => _columnistName(c).isNotEmpty)
        .toList();

    // Hero slides: industry_news + service_news ke top items
    final heroSlides = [
      ...industryNews.take(3),
      ...serviceNews.take(2),
    ];
    _heroCount = heroSlides.length;
    final safeSlideIndex =
    heroSlides.isEmpty ? 0 : (_activeSlide % heroSlides.length);
    final currentHero =
    heroSlides.isNotEmpty ? heroSlides[safeSlideIndex] : null;

    // Right sub-news & More Headlines slices
    final industryFeatured =
    industryNews.isNotEmpty ? industryNews.first : null;
    final industrySubNews =
    industryNews.length > 1 ? industryNews.skip(1).take(3).toList() : const [];

    final serviceFeatured = serviceNews.isNotEmpty ? serviceNews.first : null;
    final serviceSubNews =
    serviceNews.length > 1 ? serviceNews.skip(1).take(3).toList() : const [];

    // Legacy:
    // final featureBannerPost =
    // shortTakes.isNotEmpty ? shortTakes.first : null;

    return div(classes: 'fi-page-wrap', [
      // 1. GLOBAL COMPACT NAVBAR
      const FiNavbar(activePath: '/'),

      // 2. MAIN 2-COLUMN EDITORIAL CONTAINER
      div(classes: 'fi-container fi-main-layout', [
        // LEFT MAIN CONTENT COLUMN (FORCE VIDEO se upar 4 Sections)
        main_(classes: 'fi-content-col', [
          // A. TOP STATIC IMAGE BANNER
          const ForceTopBanner(),

          // SECTION 1: HERO SPLIT (LATEST NEWS Slider + SHORT TAKES)
          section(classes: 'fi-hero-split', [
            // Left Sub-Column
            div(classes: 'fi-hero-left-stack', [
              if (currentHero != null)
                div(classes: 'fi-hero-card', [
                  img(
                    src: _postThumb(currentHero),
                    alt: _postTitle(currentHero),
                    classes: 'fi-hero-img',
                  ),
                  if (heroSlides.length > 1) ...[
                    button(
                      classes: 'fi-hero-arrow prev',
                      events: {'click': (_) => _prevSlide(heroSlides.length)},
                      [text('‹')],
                    ),
                    button(
                      classes: 'fi-hero-arrow next',
                      events: {'click': (_) => _nextSlide(heroSlides.length)},
                      [text('›')],
                    ),
                  ],
                  div(classes: 'fi-hero-overlay', [
                    span(classes: 'fi-badge-red', [text('LATEST NEWS')]),
                    Link(
                      to: _postHref(currentHero),
                      classes: 'fi-hero-title',
                      child: text(_postTitle(currentHero)),
                    ),
                  ]),
                ]),

              if (heroSlides.length > 1)
                div(classes: 'fi-hero-dots', [
                  for (int i = 0; i < heroSlides.length; i++)
                    button(
                      type: ButtonType.button,
                      classes: i == safeSlideIndex
                          ? 'fi-hero-dot active'
                          : 'fi-hero-dot',
                      events: {
                        'click': (_) {
                          setState(() {
                            _activeSlide = i;
                          });
                          if (kIsWeb) _startAutoSlide();
                        },
                      },
                      [],
                    ),
                ]),

              // div(classes: 'fi-subscribe-block', [
              //   p(classes: 'fi-sub-line1', [
              //     text('Read '),
              //     strong([text('FORCE')]),
              //     text(' to see what makes the difference.'),
              //   ]),
              //   p(classes: 'fi-sub-line2', [
              //     text('FORCE puts news into perspective'),
              //   ]),
              //   Link(
              //     to: subscribeHref,
              //     classes: 'fi-btn-red',
              //     child: text('SUBSCRIBE NOW'),
              //   ),
              // ]),

              if (!isSubscribed)
                div(classes: 'fi-subscribe-block', [
                  p(classes: 'fi-sub-line1', [
                    text('Read '),
                    strong([text('FORCE')]),
                    text(' to see what makes the difference.'),
                  ]),
                  p(classes: 'fi-sub-line2', [
                    text('FORCE puts news into perspective'),
                  ]),
                  Link(
                    to: subscribeHref,
                    classes: 'fi-btn-red',
                    child: text('SUBSCRIBE NOW'),
                  ),
                ]),

            ]),

            // Right Sub-Column (SHORT TAKES)
            div(classes: 'fi-hero-right-stack', [
              if (shortTakes.isNotEmpty)
                div([
                  const FiSectionHeader(title: 'SHORT TAKES', uppercase: true),
                  for (final item in shortTakes)
                    FiShortTakeItem(
                      title: _postTitle(item),
                      excerpt: _postDesc(item),
                      href: _postHref(item),
                    ),
                ]),
            ]),
          ]),

          // SECTION 2: VERTICAL STATIC AD BANNER + 3 WIDE HORIZONTAL CARDS
          section(classes: 'fi-rafale-split', [
            div(classes: 'fi-vertical-photo-wrap fi-vertical-ad-wrap', [
              // Legacy:
              // if (featureBannerPost != null &&
              //     _postThumb(featureBannerPost).isNotEmpty)
              //   Link(
              //     to: _postHref(featureBannerPost),
              //     child: img(
              //       src: _postThumb(featureBannerPost),
              //       alt: _postTitle(featureBannerPost),
              //       classes: 'fi-vertical-photo',
              //     ),
              //   ),
              raw(r'''
<iframe src="https://servedby.flashtalking.com/imp/1/304736;11492080;201;jsiframe;ForceIndia;IndianNavyDay/?ft_custom=&imageType=gif&ftDestID=46049974&ft_width=640&ft_height=800&click=&ftOBA=1&ftExpTrack=&gdpr=${GDPR}&gdpr_consent=${GDPR_CONSENT_78}&us_privacy=${US_PRIVACY}&cachebuster=[CACHEBUSTER]" allowFullScreen="true" webkitallowfullscreen="true" mozallowfullscreen="true" frameborder="0" scrolling="no" marginheight="0" marginwidth="0" topmargin="0" leftmargin="0" allowtransparency="true" width="640" height="800">
<a href="https://servedby.flashtalking.com/click/1/304736;11492080;0;209;0/?gdpr=${GDPR}&gdpr_consent=${GDPR_CONSENT_78}&us_privacy=${US_PRIVACY}&ft_width=640&ft_height=800&url=46049974" target="_blank" data-banner-name="homepage_left_promo" data-banner-position="homepage_hero">
<img border="0" src="https://servedby.flashtalking.com/imp/1/304736;11492080;205;gif;ForceIndia;IndianNavyDay/?gdpr=${GDPR}&gdpr_consent=${GDPR_CONSENT_78}&us_privacy=${US_PRIVACY}"></a>
</iframe>
'''),
            ]),

            if (industrySubNews.isNotEmpty)
              div(classes: 'fi-hcard-stack', [
                for (final news in industrySubNews)
                  FiHorizontalThumbCard(
                    title: _postTitle(news),
                    imageUrl: _postThumb(news),
                    date: _formatDate(news['PR_CREATED_AT']?.toString()),
                    commentsCount: 0,
                    href: _postHref(news),
                  ),
              ]),
          ]),




          if (industryFeatured != null || serviceFeatured != null)
            section([
              const FiSectionHeader(title: 'MORE HEADLINES', uppercase: true),

              // Section 3: Left Featured + 8 Social Icons + Right 3 Compact Cards
              if (industryFeatured != null)
                div(classes: 'fi-headlines-row', [
                  FiFeaturedArticleCard(
                    title: _postTitle(industryFeatured),
                    imageUrl: _postThumb(industryFeatured),
                    date: _formatDate(
                      industryFeatured['PR_CREATED_AT']?.toString(),
                    ),
                    author: 'ForceIndia',
                    commentsCount: 0,
                    excerpt: _postDesc(industryFeatured),
                    categoryName: 'Industry News',
                    categoryHref: '/category/industry',
                    href: _postHref(industryFeatured),
                  ),
                  div(classes: 'fi-hcard-stack', [
                    for (final news in industrySubNews)
                      FiHorizontalThumbCard(
                        title: _postTitle(news),
                        imageUrl: _postThumb(news),
                        date: _formatDate(news['PR_CREATED_AT']?.toString()),
                        commentsCount: 0,
                        href: _postHref(news),
                      ),
                  ]),
                ]),

              // Section 4: Left 3 Compact Cards + Right Featured + 8 Social Icons
              if (serviceFeatured != null)
                div(classes: 'fi-headlines-row reverse', [
                  div(classes: 'fi-hcard-stack', [
                    for (final news in serviceSubNews)
                      FiHorizontalThumbCard(
                        title: _postTitle(news),
                        imageUrl: _postThumb(news),
                        date: _formatDate(news['PR_CREATED_AT']?.toString()),
                        commentsCount: 0,
                        href: _postHref(news),
                      ),
                  ]),
                  FiFeaturedArticleCard(
                    title: _postTitle(serviceFeatured),
                    imageUrl: _postThumb(serviceFeatured),
                    date: _formatDate(
                      serviceFeatured['PR_CREATED_AT']?.toString(),
                    ),
                    author: 'ForceIndia',
                    commentsCount: 0,
                    excerpt: _postDesc(serviceFeatured),
                    categoryName: 'Service News',
                    categoryHref: '/category/service-news',
                    href: _postHref(serviceFeatured),
                  ),
                ]),
            ]),
        ]),

        // RIGHT STICKY SIDEBAR
        const ForceSidebar(),
      ]),

      // 3. FULL-WIDTH DARK FORCE VIDEO STRIP (INLINE HOVER/CLICK + EXPAND MODAL)
      if (videos.isNotEmpty)
        section(classes: 'fi-video-section', [
          div(classes: 'fi-container', [
            h2(classes: 'fi-video-heading', [
              span(attributes: {'style': 'color: #B91C1C;'}, [text('FORCE ')]),
              span(attributes: {'style': 'color: #FFFFFF;'}, [text('VIDEO')]),
            ]),
            div(classes: 'fi-video-grid', [
              for (var i = 0; i < videos.length; i++)
                    () {
                  final vid = videos[i];
                  final title = _videoTitle(vid);
                  final thumb = _videoThumb(vid);
                  final isPlayingHere =
                      _activeVideoIndex == i && _modalVideoIndex == null;
                  final embedUrl = _videoEmbedUrl(
                    vid,
                    muted: _activeVideoMuted,
                  );

                  return div(
                    classes: 'fi-video-card',
                    events: {
                      'mouseenter': (_) {
                        if (_modalVideoIndex == null &&
                            _activeVideoIndex != i &&
                            embedUrl.isNotEmpty) {
                          setState(() {
                            _activeVideoIndex = i;
                            _activeVideoMuted = true;
                          });
                        }
                      },
                    },
                    [
                      div(
                        classes: 'fi-video-thumb-wrap',
                        events: {
                          'click': (_) {
                            if (embedUrl.isEmpty) return;
                            setState(() {
                              _activeVideoIndex = i;
                              _activeVideoMuted = false;
                            });
                          },
                        },
                        [
                          if (isPlayingHere && embedUrl.isNotEmpty)
                            iframe(
                              src: embedUrl,
                              classes: 'fi-video-iframe',
                              attributes: {
                                'allow':
                                'autoplay; encrypted-media; fullscreen; picture-in-picture',
                                'allowfullscreen': '',
                                'frameborder': '0',
                              },
                              [],
                            )
                          else ...[
                            if (thumb.isNotEmpty)
                              img(
                                src: thumb,
                                alt: title,
                                classes: 'fi-video-thumb',
                              ),
                            div(classes: 'fi-yt-play', [text('▶')]),
                          ],
                          if (embedUrl.isNotEmpty)
                            button(
                              type: ButtonType.button,
                              classes: 'fi-video-expand-btn',
                              attributes: {'title': 'Expand video'},
                              events: {
                                'click': (event) {
                                  event.stopPropagation();
                                  setState(() {
                                    _activeVideoIndex = null;
                                    _modalVideoIndex = i;
                                  });
                                },
                              },
                              [text('⛶')],
                            ),
                        ],
                      ),
                      h3(
                        classes: 'fi-video-title',
                        events: {
                          'click': (_) {
                            if (embedUrl.isEmpty) return;
                            setState(() {
                              _activeVideoIndex = i;
                              _activeVideoMuted = false;
                            });
                          },
                        },
                        [text(title)],
                      ),
                    ],
                  );
                }(),
            ]),
          ]),
        ]),

      // 4. FULL-WIDTH COLUMNS SECTION (API se column_users — SPA Link)
      if (columnists.isNotEmpty)
        section(classes: 'fi-columns-section', [
          div(classes: 'fi-container', [
            h2(classes: 'fi-columns-heading', [text('COLUMNS')]),
            div(classes: 'fi-columns-grid', [
              for (final col in (_showAllColumnists
                  ? columnists
                  : columnists.take(4)))
                Link(
                  to: _columnistRoute(col),
                  classes: 'fi-column-card',
                  child: Component.fragment([
                    img(
                      src: _columnistAvatar(col),
                      alt: _columnistName(col),
                      classes: 'fi-column-avatar',
                    ),
                    h4(classes: 'fi-column-name', [
                      text(_columnistName(col)),
                    ]),
                  ]),
                ),
            ]),
            if (columnists.length > 4)
              div(
                attributes: {'style': 'text-align: center; margin-top: 1.65rem;'},
                [
                  button(
                    type: ButtonType.button,
                    classes: 'fi-see-more-cols-btn',
                    events: {
                      'click': (_) => setState(() {
                        _showAllColumnists = !_showAllColumnists;
                      }),
                    },
                    [text(_showAllColumnists ? 'See Less' : 'See More')],
                  ),
                ],
              ),
          ]),
        ]),

      // 5. EXPANDED VIDEO LIGHTBOX MODAL (SAME PAGE)
      if (_modalVideoIndex != null && _modalVideoIndex! < videos.length)
            () {
          final modalVid = videos[_modalVideoIndex!];
          final modalTitle = _videoTitle(modalVid);
          final modalEmbedUrl = _videoEmbedUrl(modalVid, muted: false);

          return div(
            classes: 'fi-video-modal-backdrop',
            events: {
              'click': (_) => setState(() => _modalVideoIndex = null),
            },
            [
              div(
                classes: 'fi-video-modal-box',
                events: {'click': (event) => event.stopPropagation()},
                [
                  div(classes: 'fi-video-modal-head', [
                    span(classes: 'fi-video-modal-title', [text(modalTitle)]),
                    button(
                      type: ButtonType.button,
                      classes: 'fi-video-modal-close',
                      events: {
                        'click': (_) => setState(() => _modalVideoIndex = null),
                      },
                      [text('✕')],
                    ),
                  ]),
                  div(classes: 'fi-video-modal-stage', [
                    iframe(
                      src: modalEmbedUrl,
                      classes: 'fi-video-iframe',
                      attributes: {
                        'allow':
                        'autoplay; encrypted-media; fullscreen; picture-in-picture',
                        'allowfullscreen': '',
                        'frameborder': '0',
                      },
                      [],
                    ),
                  ]),
                ],
              ),
            ],
          );
        }(),

      // 6. GLOBAL SUBSCRIBE BOX (Footer se upar)
      // div(classes: 'fi-container fi-home-global-sub-wrap', [
      //   const ForceSubscribeBox(),
      // ]),

      // 6. GLOBAL SUBSCRIBE BOX (Footer se upar)

      if (!isSubscribed)
        div(classes: 'fi-container fi-home-global-sub-wrap', [
          const ForceSubscribeBox(),
        ]),

      // 7. LIGHT EDITORIAL FOOTER
      const ForceFooter(),
    ]);
  }
}
