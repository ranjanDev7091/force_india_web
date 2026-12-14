import 'package:force_india_web/components/force_footer.dart';
import 'package:force_india_web/components/force_navbar.dart';
import 'package:force_india_web/components/force_sidebar.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

class BannerPage extends StatelessComponent {
  const BannerPage({super.key});

  static const String _secondBannerPath = '/images/next-banner.jpeg';

  @override
  Component build(BuildContext context) {
    return div(classes: 'fi-page-wrap', [
      const FiNavbar(activePath: '/banner'),

      div(classes: 'fi-container fi-main-layout', [
        main_(classes: 'fi-content-col', [
          div(classes: 'fi-banner-page-wrap', [
            img(
              src: _secondBannerPath,
              alt: 'The Hindi Heartland - A Study',
              classes: 'fi-banner-page-img',
            ),
          ]),
        ]),

        const ForceSidebar(),
      ]),

      const ForceFooter(),
    ]);
  }
}