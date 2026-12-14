import 'package:force_india_web/components/force_footer.dart';
import 'package:force_india_web/components/force_navbar.dart';
import 'package:force_india_web/components/force_sidebar.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

class ColumnsPage extends StatelessComponent {
  const ColumnsPage({super.key});

  static const List _columnists = [
  {
  'name': 'Ghazala Wahab',
  'avatar': 'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?w=400&q=80&sat=-100',
  'href': '/news/ghazala-wahab-column',
  },
  {
  'name': 'Pravin Sawhney',
  'avatar': 'https://images.unsplash.com/photo-1560250097-0b93528c311a?w=400&q=80&sat=-100',
  'href': '/news/pravin-sawhney-column',
  },
  {
  'name': 'Gp Capt. A.K. Sachdev (Retd)',
  'avatar': 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=400&q=80&sat=-100',
  'href': '/news/ak-sachdev-column',
  },
  {
  'name': 'Lt. Gen. B.S. Pawar (Retd)',
  'avatar': 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400&q=80&sat=-100',
  'href': '/news/bs-pawar-column',
  },
  ];

  @override
  Component build(BuildContext context) {
    return div(classes: 'fi-page-wrap', [
      const FiNavbar(activePath: '/category/columns'),

      div(classes: 'fi-container fi-main-layout', [
        main_(classes: 'fi-content-col', [
          div([
            div(classes: 'fi-cols-page-header', [
              h1(classes: 'fi-cols-page-title', [text('COLUMNS')]),
            ]),

            div(classes: 'fi-cols-page-grid', [
              for (final col in _columnists)
                a(href: col['href']!, classes: 'fi-cols-page-card', [
                  img(
                    src: col['avatar']!,
                    alt: col['name']!,
                    classes: 'fi-cols-page-avatar',
                  ),
                  h3(classes: 'fi-cols-page-name', [text(col['name']!)]),
                ]),
            ]),
          ]),
        ]),

        const ForceSidebar(),
      ]),

      const ForceFooter(),
    ]);
  }
}