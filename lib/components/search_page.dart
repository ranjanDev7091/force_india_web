import 'package:force_india_web/components/force_footer.dart';
import 'package:force_india_web/components/force_navbar.dart';
import 'package:force_india_web/components/force_sidebar.dart';
import 'package:force_india_web/model/search_posts_model.dart';
import 'package:force_india_web/pages/home/force_top_banner.dart';
import 'package:force_india_web/providers/content_providers.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_riverpod/jaspr_riverpod.dart';
import 'package:jaspr_router/jaspr_router.dart';

class SearchPage extends StatelessComponent {
  final String query;

  const SearchPage({
    this.query = '',
    super.key,
  });

  @override
  Component build(BuildContext context) {
    final cleanQuery = query.trim();
    final searchAsync = cleanQuery.isNotEmpty
        ? context.watch(searchPostsProvider(cleanQuery))
        : null;

    return div(classes: 'fi-page-wrap', [
      // 1. STICKY NAVBAR (activePath empty, search box pre-filled)
      FiNavbar(
        activePath: '',
        initialSearchQuery: cleanQuery,
      ),

      // 2. MAIN 2-COLUMN LAYOUT
      div(classes: 'fi-container fi-main-layout', [
        main_(classes: 'fi-content-col', [
          div(classes: 'fi-cat-scroll-area', [
            const ForceTopBanner(),

            if (searchAsync == null)
              p(classes: 'fi-cat-excerpt', [
                text('Type a keyword in the search bar to find articles.'),
              ])
            else
              searchAsync.when(
                loading: () => p(classes: 'fi-cat-excerpt', [
                  text('Searching for "$cleanQuery"...'),
                ]),
                error: (_, __) => p(classes: 'fi-cat-excerpt', [
                  text('Unable to load search results.'),
                ]),
                data: (res) {
                  if (!res.success || res.data == null) {
                    return p(classes: 'fi-cat-excerpt', [
                      text(
                        res.message.isNotEmpty
                            ? res.message
                            : 'No articles found.',
                      ),
                    ]);
                  }

                  final parsed = SearchPostsData.fromApi(res.data);
                  if (parsed.results.isEmpty) {
                    return p(classes: 'fi-cat-excerpt', [
                      text('No articles found for "$cleanQuery".'),
                    ]);
                  }

                  return div(classes: 'fi-cat-list', [
                    for (final item in parsed.results)
                      article(classes: 'fi-cat-card', [
                        if (item.thumbnailUrl.isNotEmpty)
                          Link(
                            to: item.href,
                            classes: 'fi-cat-thumb-wrap',
                            children: [
                              img(
                                src: item.thumbnailUrl,
                                alt: item.title,
                                classes: 'fi-cat-thumb',
                              ),
                            ],
                          ),
                        div(classes: 'fi-cat-body', [
                          div(classes: 'fi-cat-headline-line', [
                            Link(
                              to: item.href,
                              classes: 'fi-cat-link',
                              children: [text(item.title)],
                            ),
                            if (item.formattedDate.isNotEmpty)
                              span(
                                classes: 'fi-cat-date-tag',
                                [text('– ${item.formattedDate}')],
                              ),
                          ]),
                          if (item.excerpt.isNotEmpty)
                            p(classes: 'fi-cat-excerpt', [
                              text(item.excerpt),
                            ]),
                          span(classes: 'fi-cat-author', [
                            text(item.author),
                          ]),
                        ]),
                      ]),
                  ]);
                },
              ),
          ]),
        ]),

        // RIGHT SIDEBAR
        const ForceSidebar(),
      ]),

      // 3. FOOTER
      const ForceFooter(showSubscribeBanner: false),
    ]);
  }
}