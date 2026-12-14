import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

class ForceTopBanner extends StatelessComponent {
  final String imagePath;
  final String href;

  const ForceTopBanner({
    this.imagePath = '/images/banner.jpeg',
    this.href = '/banner',
    super.key,
  });

  @override
  Component build(BuildContext context) {
    return a(
      href: href,
      classes: 'fi-promo-banner-link',
      [
        img(
          src: imagePath,
          alt: 'Now in Stores - The Hindi Heartland',
          classes: 'fi-promo-banner-img',
        ),
      ],
    );
  }
}