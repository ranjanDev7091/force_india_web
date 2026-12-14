import 'package:force_india_web/components/force_footer.dart';
import 'package:force_india_web/components/force_navbar.dart';
import 'package:force_india_web/components/force_sidebar.dart';
import 'package:force_india_web/model/edition_pages_model.dart';
import 'package:force_india_web/pages/home/force_top_banner.dart';
import 'package:force_india_web/providers/content_providers.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_riverpod/jaspr_riverpod.dart';
import 'package:jaspr_router/jaspr_router.dart';

class CurrentPrintEditionPage extends StatelessComponent {
  final String editionLabel;

  const CurrentPrintEditionPage({
    this.editionLabel = '',
    super.key,
  });

  @override
  Component build(BuildContext context) {
    final postsAsync = context.watch(inThisIssueProvider);

    return div(classes: 'fi-page-wrap', [
      const FiNavbar(activePath: '/in-this-issue'),

      div(classes: 'fi-container fi-main-layout', [
        main_(classes: 'fi-content-col', [
          div(classes: 'fi-cpe-scroll-area', [
            const ForceTopBanner(),

            postsAsync.when(
              loading: () => div(classes: 'fi-cpe-header', [
                h1(classes: 'fi-cpe-title', [
                  text(editionLabel.isNotEmpty
                      ? editionLabel
                      : 'Loading Current Edition...'),
                ]),
              ]),
              error: (_, __) => div(classes: 'fi-cpe-header', [
                h1(classes: 'fi-cpe-title', [
                  text('Unable to load edition articles.'),
                ]),
              ]),
              data: (res) {
                final parsed = res.success
                    ? ArchivePostsData.fromApi(res.data)
                    : const ArchivePostsData();
                final title = parsed.editionTitle.isNotEmpty
                    ? parsed.editionTitle
                    : editionLabel;

                return div([
                  if (title.isNotEmpty)
                    div(classes: 'fi-cpe-header', [
                      h1(classes: 'fi-cpe-title', [text(title)]),
                    ]),
                  if (parsed.isEmpty)
                    p(classes: 'fi-cpe-excerpt', [
                      text('No articles available in this edition.'),
                    ])
                  else ...[
                    if (parsed.leadPosts.isNotEmpty)
                      _buildGroupCard(parsed.leadPosts, title),
                    for (final sec in parsed.sections)
                      _buildSection(sec, title),
                  ],
                ]);
              },
            ),
          ]),
        ]),

        const ForceSidebar(),
      ]),

      const ForceFooter(showSubscribeBanner: false),
    ]);
  }

  Component _buildSection(EditionPostSection sec, String fallbackDate) {
    return section(classes: 'fi-cpe-section', [
      div(classes: 'fi-cpe-sec-head', [
        h2(classes: 'fi-cpe-sec-title', [text(sec.title)]),
      ]),
      _buildGroupCard(sec.items, fallbackDate, isBook: sec.isBookSection),
    ]);
  }

  Component _buildGroupCard(
      List<EditionPostItem> items,
      String fallbackDate, {
        bool isBook = false,
      }) {
    return div(classes: 'fi-cpe-group-card', [
      for (final item in items)
        article(classes: 'fi-cpe-row', [
          if (item.thumbnailUrl.isNotEmpty)
            Link(
              to: item.href,
              classes: 'fi-cpe-thumb-link',
              child: img(
                src: item.thumbnailUrl,
                alt: item.title,
                classes: 'fi-cpe-thumb ${isBook ? 'book-cover' : ''}',
              ),
            ),
          div(classes: 'fi-cpe-body', [
            div(classes: 'fi-cpe-title-line', [
              Link(
                to: item.href,
                classes: 'fi-cpe-link',
                child: text(item.title),
              ),
              if (item.formattedDate.isNotEmpty || fallbackDate.isNotEmpty)
                span(classes: 'fi-cpe-date-tag', [
                  text(
                    '– ${item.formattedDate.isNotEmpty ? item.formattedDate : fallbackDate}',
                  ),
                ]),
            ]),
            if (item.description.isNotEmpty)
              p(classes: 'fi-cpe-excerpt', [text(item.description)]),
            span(classes: 'fi-cpe-author', [text(item.author)]),
          ]),
        ]),
    ]);
  }
}