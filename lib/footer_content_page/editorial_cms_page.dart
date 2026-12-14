import 'package:force_india_web/components/force_footer.dart';
import 'package:force_india_web/components/force_navbar.dart';
import 'package:force_india_web/components/force_sidebar.dart';
import 'package:force_india_web/components/force_subscribe_box.dart';
import 'package:force_india_web/core/api/api_endpoints.dart';
import 'package:force_india_web/pages/home/force_top_banner.dart';
import 'package:force_india_web/providers/content_providers.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_riverpod/jaspr_riverpod.dart';

class EditorialCmsPage extends StatelessComponent {
  final ForceCmsPage page;
  final String fallbackTitle;
  final String activePath;
  final bool showSubscribeBox;

  const EditorialCmsPage({
    required this.page,
    required this.fallbackTitle,
    required this.activePath,
    this.showSubscribeBox = false,
    super.key,
  });

  Map<String, dynamic> _extractPayload(dynamic rawData) {
    if (rawData is! Map) return const <String, dynamic>{};
    final map = Map<String, dynamic>.from(rawData);
    if (map['post'] is Map ||
        map['main'] is Map ||
        map.containsKey('PR_CONTENT')) {
      return map;
    }
    if (map['data'] is Map) return _extractPayload(map['data']);
    if (map['DATA'] is Map) return _extractPayload(map['DATA']);
    return map;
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

  @override
  Component build(BuildContext context) {
    final asyncPage = context.watch(cmsPageProvider(page));

    final dataMap = asyncPage.maybeWhen(
      data: (res) =>
      res.success ? _extractPayload(res.data) : const <String, dynamic>{},
      orElse: () => const <String, dynamic>{},
    );

    final postMap = dataMap['post'] is Map
        ? Map<String, dynamic>.from(dataMap['post'] as Map)
        : (dataMap['main'] is Map
        ? Map<String, dynamic>.from(dataMap['main'] as Map)
        : dataMap);

    final isLoading = asyncPage.isLoading;
    final rawTitle = (postMap['PR_TITLE'] ?? '').toString().trim();
    final title = rawTitle.isNotEmpty ? rawTitle : fallbackTitle;

    final rawHtml = (postMap['PR_CONTENT'] ?? dataMap['post_content'] ?? '')
        .toString()
        .trim();
    final htmlContent = _fixHtmlUrls(rawHtml);

    final rawThumb = (postMap['PR_THUMBNAIL'] ?? '').toString().trim();
    final imageUrl =
    (rawThumb.isNotEmpty && !rawThumb.contains('default-image.png'))
        ? ApiEndpoints.mediaUrl(rawThumb)
        : '';

    return div(classes: 'fi-page-wrap', [
      // 1. GLOBAL NAVBAR
      FiNavbar(activePath: activePath),

      // 2. MAIN 2-COLUMN EDITORIAL LAYOUT
      div(classes: 'fi-container fi-main-layout', [
        // LEFT CONTENT COLUMN
        main_(classes: 'fi-content-col', [
          const ForceTopBanner(),

          if (isLoading)
            div(
              attributes: {'style': 'padding: 2rem 0; text-align: center;'},
              [Component.text('Loading...')],
            )
          else if (htmlContent.isEmpty)
            div(
              attributes: {'style': 'padding: 2rem 0; text-align: center;'},
              [Component.text('Content not available.')],
            )
          else
            article(classes: 'fi-detail-article', [
              if (title.isNotEmpty)
                h1(classes: 'fi-detail-title', [Component.text(title)]),

              if (imageUrl.isNotEmpty && !htmlContent.contains('<img'))
                div(classes: 'fi-detail-hero-wrap', [
                  img(
                    src: imageUrl,
                    alt: title,
                    classes: 'fi-detail-hero-img',
                  ),
                ]),

              div(classes: 'fi-detail-body', [raw(htmlContent)]),
            ]),

          if (showSubscribeBox)
            div(
              attributes: {'style': 'margin-top: 1.5rem;'},
              [const ForceSubscribeBox()],
            ),
        ]),

        // RIGHT STICKY SIDEBAR
        const ForceSidebar(),
      ]),

      // 3. GLOBAL FOOTER
      const ForceFooter(),
    ]);
  }
}