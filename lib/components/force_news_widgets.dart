

import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';

class FiSectionHeader extends StatelessComponent {
  final String title;
  final bool uppercase;
  final bool withLine;

  const FiSectionHeader({
    required this.title,
    this.uppercase = false,
    this.withLine = false,
    super.key,
  });

  @override
  Component build(BuildContext context) {
    return div(
      classes: 'fi-section-head ${withLine ? 'with-line' : ''}',
      [
        h2(
          classes: 'fi-section-title ${uppercase ? 'uppercase' : ''}',
          [text(title)],
        ),
      ],
    );
  }
}

class FiShortTakeItem extends StatelessComponent {
  final String title;
  final String excerpt;
  final String href;

  const FiShortTakeItem({
    required this.title,
    required this.excerpt,
    required this.href,
    super.key,
  });

  @override
  Component build(BuildContext context) {
    return article(classes: 'fi-short-item', [
      Link(
        to: href,
        classes: 'fi-short-link',
        child: div(attributes: {'style': 'display: contents;'}, [
          span(classes: 'fi-short-title', [text(title)]),
          p(classes: 'fi-short-excerpt', [text(excerpt)]),
        ]),
      ),
    ]);
  }
}

class FiHorizontalThumbCard extends StatelessComponent {
  final String title;
  final String imageUrl;
  final String date;
  final String href;
  final int commentsCount;

  const FiHorizontalThumbCard({
    required this.title,
    required this.imageUrl,
    required this.date,
    required this.href,
    this.commentsCount = 0,
    super.key,
  });

  @override
  Component build(BuildContext context) {
    return Link(
      to: href,
      classes: 'fi-hcard',
      child: div(attributes: {'style': 'display: contents;'}, [
        img(src: imageUrl, alt: title, classes: 'fi-hcard-img'),
        div(attributes: {'style': 'min-width: 0; flex: 1;'}, [
          h4(classes: 'fi-hcard-title', [text(title)]),
          div(classes: 'fi-meta-row', [
            span([text('📅 $date')]),
            span([text('💬 $commentsCount')]),
          ]),
        ]),
      ]),
    );
  }
}

class FiFeaturedArticleCard extends StatelessComponent {
  final String title;
  final String imageUrl;
  final String date;
  final String author;
  final int commentsCount;
  final String excerpt;
  final String categoryName;
  final String categoryHref;
  final String href;

  const FiFeaturedArticleCard({
    required this.title,
    required this.imageUrl,
    required this.date,
    this.author = 'ForceIndia',
    this.commentsCount = 0,
    required this.excerpt,
    required this.categoryName,
    this.categoryHref = '/category/industry',
    required this.href,
    super.key,
  });

  @override
  Component build(BuildContext context) {
    final normalizedPath = href.startsWith('/') ? href : '/$href';
    // Legacy: final encodedUrl = Uri.encodeComponent('https://panel.forceindia.net$normalizedPath');
    final origin = (kIsWeb && Uri.base.scheme.startsWith('http'))
        ? Uri.base.origin
        : '';
    final fullPostUrl =
    origin.isNotEmpty ? '$origin$normalizedPath' : normalizedPath;
    final encodedUrl = Uri.encodeComponent(fullPostUrl);
    final encodedTitle = Uri.encodeComponent(title);

    return article(classes: 'fi-featured-article', [
      Link(
        to: href,
        classes: 'fi-featured-img-wrap',
        child: img(src: imageUrl, alt: title, classes: 'fi-featured-img'),
      ),
      Link(to: href, classes: 'fi-featured-title', child: text(title)),
      div(classes: 'fi-meta-row', [
        span([text('📅 $date')]),
        span([text('✒ $author')]),
        span([text('💬 $commentsCount')]),
      ]),
      p(classes: 'fi-featured-excerpt', [text(excerpt)]),
      div(classes: 'fi-share-strip', [
        a(
          href: 'https://www.facebook.com/sharer/sharer.php?u=$encodedUrl',
          attributes: {
            'target': '_blank',
            'rel': 'noopener noreferrer',
            'aria-label': 'Facebook',
          },
          classes: 'fi-share-btn',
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
          href: 'https://x.com/intent/post?text=$encodedTitle&url=$encodedUrl',
          attributes: {
            'target': '_blank',
            'rel': 'noopener noreferrer',
            'aria-label': 'X',
          },
          classes: 'fi-share-btn',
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
          classes: 'fi-share-btn',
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
          href: 'https://api.whatsapp.com/send?text=$encodedTitle%20$encodedUrl',
          attributes: {
            'target': '_blank',
            'rel': 'noopener noreferrer',
            'aria-label': 'WhatsApp',
          },
          classes: 'fi-share-btn',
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
          classes: 'fi-share-btn',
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
          classes: 'fi-share-btn',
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
          classes: 'fi-share-btn',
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
      Link(to: categoryHref, classes: 'fi-cat-pill', child: text(categoryName)),
    ]);
  }
}