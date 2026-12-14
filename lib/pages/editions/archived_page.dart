import 'package:force_india_web/components/force_footer.dart';
import 'package:force_india_web/components/force_navbar.dart';
import 'package:force_india_web/components/force_sidebar.dart';
import 'package:force_india_web/model/edition_pages_model.dart';
import 'package:force_india_web/model/sidebar_page_model.dart';
import 'package:force_india_web/providers/content_providers.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_riverpod/jaspr_riverpod.dart';
import 'package:jaspr_router/jaspr_router.dart';

class ArchivePage extends StatelessComponent {
  final String initialYear;

  const ArchivePage({
    this.initialYear = '',
    super.key,
  });

  @override
  Component build(BuildContext context) {
    final sidebarAsync = context.watch(sidebarPageProvider);

    final apiYears = sidebarAsync.maybeWhen(
      data: (res) => (res.success && res.data is Map)
          ? SidebarPageData.fromApi(
        Map<String, dynamic>.from(res.data as Map),
      )
          .archiveYears
          .map(int.tryParse)
          .whereType<int>()
          .toList()
          : const <int>[],
      orElse: () => const <int>[],
    );

    final years = apiYears.isNotEmpty
        ? apiYears
        : [for (int y = DateTime.now().year; y >= 2017; y--) y];

    final parsedYear = int.tryParse(initialYear.trim());
    final selectedYear = (parsedYear != null && parsedYear >= 2000)
        ? parsedYear
        : years.first;

    final editionsAsync = context.watch(oldEditionProvider(selectedYear));

    return div(classes: 'fi-page-wrap', [
      const FiNavbar(activePath: '/old-editions'),

      div(classes: 'fi-container fi-main-layout', [
        main_(classes: 'fi-content-col', [
          div(classes: 'fi-arc-scroll-area', [
            h1(classes: 'fi-arc-title', [text('OLD EDITIONS')]),

            // Dynamic Year Selector Tabs (SPA Link -> /old-editions/<year>)
            div(classes: 'fi-arc-years-row', [
              for (final year in years)
                Link(
                  to: '/old-editions/$year',
                  classes:
                  'fi-arc-year-btn ${selectedYear == year ? 'active' : ''}',
                  child: text('$year'),
                ),
            ]),

            // Magazine Cover Grid from /website-apis/old-edition
            editionsAsync.when(
              loading: () => div(
                attributes: {'style': 'padding: 2rem 0; text-align: center;'},
                [text('Loading $selectedYear editions...')],
              ),
              error: (_, __) => div(
                attributes: {'style': 'padding: 2rem 0; text-align: center;'},
                [text('Unable to load editions for $selectedYear.')],
              ),
              data: (res) {
                final items = res.success
                    ? OldEditionCoverItem.listFromApi(res.data)
                    : const <OldEditionCoverItem>[];

                if (items.isEmpty) {
                  return div(
                    attributes: {
                      'style': 'padding: 2rem 0; text-align: center;'
                    },
                    [text('No editions available for $selectedYear.')],
                  );
                }

                return div(classes: 'fi-arc-grid', [
                  for (final item in items)
                    Link(
                      to: item.href,
                      classes: 'fi-arc-card',
                      children: [
                        div(classes: 'fi-arc-cover-wrap', [
                          if (item.bannerUrl.isNotEmpty)
                            img(
                              src: item.bannerUrl,
                              alt: item.title,
                              classes: 'fi-arc-cover-img',
                            ),
                        ]),
                        h3(
                          classes: 'fi-arc-month-label',
                          [text(item.title)],
                        ),
                      ],
                    ),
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
}