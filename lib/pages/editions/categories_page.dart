//
//
// import 'package:force_india_web/components/force_footer.dart';
// import 'package:force_india_web/components/force_navbar.dart';
// import 'package:force_india_web/components/force_sidebar.dart';
// import 'package:force_india_web/providers/content_providers.dart';
// import 'package:jaspr/dom.dart';
// import 'package:jaspr/jaspr.dart';
// import 'package:jaspr_riverpod/jaspr_riverpod.dart';
// import 'package:jaspr_router/jaspr_router.dart';
//
// import '../../model/category_page_model.dart';
// import '../home/force_top_banner.dart';
//
// @client
// class CategoriesPage extends StatelessComponent {
//   final String menuSlug;
//   final String categorySlug;
//   final String categoryTitle;
//
//   const CategoriesPage({
//     this.menuSlug = '',
//     this.categorySlug = 'industry-news',
//     this.categoryTitle = '',
//     super.key,
//   });
//
//   @override
//   Component build(BuildContext context) {
//     final isSubCategory = menuSlug.isNotEmpty && menuSlug != categorySlug;
//     final activeNavPath = isSubCategory
//         ? '/category/$menuSlug/$categorySlug'
//         : '/category/$categorySlug';
//
//     // Legacy:
//     // final categoryAsync = context.watch(
//     //   categoryPageProvider((menuSlug: effectiveMenu, categorySlug: categorySlug)),
//     // );
//     final categoryAsync = context.watch(
//       isSubCategory
//           ? categoryPageProvider(
//         (menuSlug: menuSlug, categorySlug: categorySlug),
//       )
//           : resolvedCategoryProvider(categorySlug),
//     );
//
//     return div(classes: 'fi-page-wrap', [
//       // 1. STICKY NAVBAR
//       FiNavbar(activePath: activeNavPath),
//
//       // 2. MAIN 2-COLUMN LAYOUT (Exact Sidebar Height + Left Scrollbar)
//       div(classes: 'fi-container fi-main-layout', [
//         main_(classes: 'fi-content-col', [
//           div(classes: 'fi-cat-scroll-area', [
//             // Top Reusable Banner (Same as HomePage)
//             const ForceTopBanner(),
//
//             // Dynamic Category Posts
//             categoryAsync.when(
//               loading: () => div(classes: 'fi-cat-header', [
//                 h1(classes: 'fi-cat-title', [
//                   text(categoryTitle.isNotEmpty ? categoryTitle : 'Loading...'),
//                 ]),
//               ]),
//               error: (_, __) => div(classes: 'fi-cat-header', [
//                 h1(classes: 'fi-cat-title', [text('Unable to load articles.')]),
//               ]),
//               data: (res) {
//                 if (!res.success || res.data == null) {
//                   return div(classes: 'fi-cat-header', [
//                     h1(classes: 'fi-cat-title', [
//                       text(
//                         res.message.isNotEmpty
//                             ? res.message
//                             : 'No articles found.',
//                       ),
//                     ]),
//                   ]);
//                 }
//
//                 final pageData = CategoryPageData.fromApi(res.data);
//                 final heading = pageData.categoryName.isNotEmpty
//                     ? pageData.categoryName
//                     : (categoryTitle.isNotEmpty ? categoryTitle : categorySlug);
//
//                 return div([
//                   // Category Heading
//                   div(classes: 'fi-cat-header', [
//                     h1(classes: 'fi-cat-title', [text(heading)]),
//                   ]),
//
//                   // Individual Stacked White Cards List
//                   if (pageData.posts.isEmpty)
//                     p(classes: 'fi-cat-excerpt', [
//                       text('No articles available in this category.'),
//                     ])
//                   else
//                     div(classes: 'fi-cat-list', [
//                       for (final item in pageData.posts)
//                         article(classes: 'fi-cat-card', [
//                           Link(
//                             to: item.href,
//                             classes: 'fi-cat-thumb-wrap',
//                             children: [
//                               img(
//                                 src: item.fullThumbnailUrl,
//                                 alt: item.title,
//                                 classes: 'fi-cat-thumb',
//                               ),
//                             ],
//                           ),
//                           div(classes: 'fi-cat-body', [
//                             div(classes: 'fi-cat-headline-line', [
//                               Link(
//                                 to: item.href,
//                                 classes: 'fi-cat-link',
//                                 children: [text(item.title)],
//                               ),
//                               if (item.formattedDate.isNotEmpty)
//                                 span(
//                                   classes: 'fi-cat-date-tag',
//                                   [text('– ${item.formattedDate}')],
//                                 ),
//                             ]),
//                             if (item.description.isNotEmpty)
//                               p(classes: 'fi-cat-excerpt', [
//                                 text(item.description),
//                               ]),
//                             span(classes: 'fi-cat-author', [
//                               text('By Force India'),
//                             ]),
//                           ]),
//                         ]),
//                     ]),
//                 ]);
//               },
//             ),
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
import 'package:force_india_web/providers/content_providers.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_riverpod/jaspr_riverpod.dart';
import 'package:jaspr_router/jaspr_router.dart';

import '../../model/category_page_model.dart';
import '../home/force_top_banner.dart';

@client
class CategoriesPage extends StatelessComponent {
  final String menuSlug;
  final String categorySlug;
  final String categoryTitle;

  const CategoriesPage({
    this.menuSlug = '',
    this.categorySlug = 'industry-news',
    this.categoryTitle = '',
    super.key,
  });

  bool _isBooksSection(String heading) {
    final m = menuSlug.trim().toLowerCase();
    final c = categorySlug.trim().toLowerCase();
    final h = heading.trim().toLowerCase();
    return m == 'books' ||
        m == 'book' ||
        c == 'books' ||
        c == 'book' ||
        h == 'books' ||
        h == 'book';
  }

  @override
  Component build(BuildContext context) {
    final isSubCategory = menuSlug.isNotEmpty && menuSlug != categorySlug;
    final activeNavPath = isSubCategory
        ? '/category/$menuSlug/$categorySlug'
        : '/category/$categorySlug';

    final categoryAsync = context.watch(
      isSubCategory
          ? categoryPageProvider(
        (menuSlug: menuSlug, categorySlug: categorySlug),
      )
          : resolvedCategoryProvider(categorySlug),
    );

    return div(classes: 'fi-page-wrap', [
      // 1. STICKY NAVBAR
      FiNavbar(activePath: activeNavPath),

      // 2. MAIN 2-COLUMN LAYOUT (Exact Sidebar Height + Left Scrollbar)
      div(classes: 'fi-container fi-main-layout', [
        main_(classes: 'fi-content-col', [
          div(classes: 'fi-cat-scroll-area', [
            // Top Reusable Banner (Same as HomePage)
            const ForceTopBanner(),

            // Dynamic Category Posts
            categoryAsync.when(
              loading: () => div(classes: 'fi-cat-header', [
                h1(classes: 'fi-cat-title', [
                  text(categoryTitle.isNotEmpty ? categoryTitle : 'Loading...'),
                ]),
              ]),
              error: (_, __) => div(classes: 'fi-cat-header', [
                h1(classes: 'fi-cat-title', [text('Unable to load articles.')]),
              ]),
              data: (res) {
                if (!res.success || res.data == null) {
                  return div(classes: 'fi-cat-header', [
                    h1(classes: 'fi-cat-title', [
                      text(
                        res.message.isNotEmpty
                            ? res.message
                            : 'No articles found.',
                      ),
                    ]),
                  ]);
                }

                final pageData = CategoryPageData.fromApi(res.data);
                final heading = pageData.categoryName.isNotEmpty
                    ? pageData.categoryName
                    : (categoryTitle.isNotEmpty ? categoryTitle : categorySlug);
                final isBooks = _isBooksSection(heading);

                return div([
                  // Category Heading
                  div(
                    classes: 'fi-cat-header ${isBooks ? 'fi-books-header' : ''}',
                    [
                      h1(classes: 'fi-cat-title', [text(heading)]),
                    ],
                  ),

                  // Static Intro (Books Page Only)
                  if (isBooks)
                    div(classes: 'fi-books-intro', [
                      p([
                        text(
                          "Whether one reads for pleasure or education, one consequence is certain. Over a period of time, the reader's mind becomes trained to navigate ideas. With time, it becomes capable of not only processing complex concepts, but, with luck, even expressing some of those concepts. Reading induces a sense of mental fearlessness. The exposure to language facilitates structuring and expression of ideas. In short, reading is not a habit or a hobby. It is a tool for living.",
                        ),
                      ]),
                      p([
                        text('While '),
                        strong([text('FORCE')]),
                        text(
                          " has always dedicated a few pages to books in most issues, September onwards, we start a dedicated books section. Running into a few pages, it will carry interviews with military authors, book extracts and reviews. Most importantly, it will carry a recommended reading list of 'Must Read' books from senior officers/ authors and even ",
                        ),
                        strong([text('FORCE')]),
                        text(
                          ' readers. Hence, we invite our readers to send us lists of their favourite books which they would like to share with others. Tell us why you recommend those books. So read, and write.',
                        ),
                      ]),
                    ]),

                  if (pageData.posts.isEmpty)
                    p(classes: 'fi-cat-excerpt', [
                      text('No articles available in this category.'),
                    ])
                  else if (isBooks)
                  // BOOKS-ONLY 5-COLUMN PORTRAIT BOOK COVER GRID
                    div(classes: 'fi-books-grid', [
                      for (final item in pageData.posts)
                        article(classes: 'fi-book-card', [
                          Link(
                            to: item.href,
                            classes: 'fi-book-cover-wrap',
                            children: [
                              img(
                                src: item.fullThumbnailUrl,
                                alt: item.title,
                                classes: 'fi-book-cover',
                              ),
                            ],
                          ),
                          div(classes: 'fi-book-info', [
                            Link(
                              to: item.href,
                              classes: 'fi-book-title',
                              children: [text(item.title)],
                            ),
                            if (item.formattedDate.isNotEmpty)
                              span(
                                classes: 'fi-book-date',
                                [text(' ${item.formattedDate}')],
                              ),
                          ]),
                        ]),
                    ])
                  else
                  // ALL OTHER CATEGORIES (UNCHANGED)
                    div(classes: 'fi-cat-list', [
                      for (final item in pageData.posts)
                        article(classes: 'fi-cat-card', [
                          Link(
                            to: item.href,
                            classes: 'fi-cat-thumb-wrap',
                            children: [
                              img(
                                src: item.fullThumbnailUrl,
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
                            if (item.description.isNotEmpty)
                              p(classes: 'fi-cat-excerpt', [
                                text(item.description),
                              ]),
                            span(classes: 'fi-cat-author', [
                              text(item.author),
                            ]),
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

      // 3. FOOTER (Without Extra Subscribe Banner)
      const ForceFooter(showSubscribeBanner: false),
    ]);
  }
}