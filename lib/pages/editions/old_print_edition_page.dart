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

class OldPrintEditionPage extends StatelessComponent {
  final String editionId;
  final String monthLabel;

  const OldPrintEditionPage({
    required this.editionId,
    this.monthLabel = '',
    super.key,
  });

  @override
  Component build(BuildContext context) {
    final cleanId = editionId.trim();
    final postsAsync = context.watch(archivePostsProvider(cleanId));

    return div(classes: 'fi-page-wrap', [
      const FiNavbar(activePath: '/'),

      div(classes: 'fi-container fi-main-layout', [
        main_(classes: 'fi-content-col', [
          div(classes: 'fi-ope-scroll-area', [
            const ForceTopBanner(),

            postsAsync.when(
              loading: () => div(classes: 'fi-ope-header', [
                h1(classes: 'fi-ope-title', [
                  text(monthLabel.isNotEmpty ? monthLabel : 'Loading...'),
                ]),
              ]),
              error: (_, __) => div(classes: 'fi-ope-header', [
                h1(classes: 'fi-ope-title', [
                  text('Unable to load edition articles.'),
                ]),
              ]),
              data: (res) {
                final parsed = res.success
                    ? ArchivePostsData.fromApi(res.data)
                    : const ArchivePostsData();
                final title = parsed.editionTitle.isNotEmpty
                    ? parsed.editionTitle
                    : monthLabel;

                return div([
                  if (title.isNotEmpty)
                    div(classes: 'fi-ope-header', [
                      h1(classes: 'fi-ope-title', [text(title)]),
                    ]),
                  if (parsed.isEmpty)
                    p(classes: 'fi-ope-excerpt', [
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
    return section(classes: 'fi-ope-section', [
      div(classes: 'fi-ope-sec-head', [
        h2(classes: 'fi-ope-sec-title', [text(sec.title)]),
      ]),
      _buildGroupCard(sec.items, fallbackDate, isBook: sec.isBookSection),
    ]);
  }

  Component _buildGroupCard(
      List<EditionPostItem> items,
      String fallbackDate, {
        bool isBook = false,
      }) {
    return div(classes: 'fi-ope-group-card', [
      for (final item in items)
        article(classes: 'fi-ope-row', [
          if (item.thumbnailUrl.isNotEmpty)
            Link(
              to: item.href,
              classes: 'fi-ope-thumb-link',
              child: img(
                src: item.thumbnailUrl,
                alt: item.title,
                classes: 'fi-ope-thumb ${isBook ? 'book-cover' : ''}',
              ),
            ),
          div(classes: 'fi-ope-body', [
            div(classes: 'fi-ope-title-line', [
              Link(
                to: item.href,
                classes: 'fi-ope-link',
                child: text(item.title),
              ),
              if (item.formattedDate.isNotEmpty || fallbackDate.isNotEmpty)
                span(classes: 'fi-ope-date-tag', [
                  text(
                    '– ${item.formattedDate.isNotEmpty ? item.formattedDate : fallbackDate}',
                  ),
                ]),
            ]),
            if (item.description.isNotEmpty)
              p(classes: 'fi-ope-excerpt', [text(item.description)]),
            span(classes: 'fi-ope-author', [text(item.author)]),
          ]),
        ]),
    ]);
  }
}