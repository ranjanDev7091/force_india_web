//
//
// import 'package:force_india_web/providers/auth_provider.dart';
// import 'package:jaspr/dom.dart';
// import 'package:jaspr/jaspr.dart';
// import 'package:jaspr_riverpod/jaspr_riverpod.dart';
//
// class ForceSubscribeBox extends StatelessComponent {
//   final String tagline;
//
//   const ForceSubscribeBox({
//     this.tagline = 'Fuel Fearless Journalism with Your Monthly Subscription',
//     super.key,
//   });
//
//   @override
//   Component build(BuildContext context) {
//     final isLoggedIn = context.watch(authProvider.select((s) => s.isLoggedIn));
//     final targetHref = isLoggedIn ? '/subscribe' : '/user-registration';
//
//     return section(classes: 'fi-global-sub-box', [
//       h2(classes: 'fi-global-sub-heading', [text('Subscribe To Force')]),
//       p(classes: 'fi-global-sub-tagline', [text(tagline)]),
//       a(
//         // href: '/subscribe',
//         href: targetHref,
//         classes: 'fi-global-sub-btn',
//         [text('SUBSCRIBE NOW')],
//       ),
//       p(
//         classes: 'fi-global-sub-bold',
//         [text('We don’t tell you how to do your job…')],
//       ),
//       p(classes: 'fi-global-sub-note', [
//         text(
//           'But we put the environment in which you do your job in perspective, so that when you step out you do so with the complete picture.',
//         ),
//       ]),
//     ]);
//   }
// }


import 'package:force_india_web/providers/auth_provider.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_riverpod/jaspr_riverpod.dart';

class ForceSubscribeBox extends StatelessComponent {
  final String tagline;

  const ForceSubscribeBox({
    // Legacy: this.tagline = 'Fuel Fearless Journalism with Your Monthly Subscription',
    this.tagline = 'Fuel Fearless Journalism with Your Yearly Subscription',
    super.key,
  });

  @override
  Component build(BuildContext context) {
    final isLoggedIn = context.watch(authProvider.select((s) => s.isLoggedIn));
    final targetHref = isLoggedIn ? '/subscribe' : '/user-registration';

    return section(classes: 'fi-global-sub-box', [
      h2(classes: 'fi-global-sub-heading', [text('Subscribe To Force')]),
      p(classes: 'fi-global-sub-tagline', [text(tagline)]),
      a(
        // href: '/subscribe',
        href: targetHref,
        classes: 'fi-global-sub-btn',
        [text('SUBSCRIBE NOW')],
      ),
      p(
        classes: 'fi-global-sub-bold',
        [text('We don’t tell you how to do your job…')],
      ),
      p(classes: 'fi-global-sub-note', [
        text(
          'But we put the environment in which you do your job in perspective, so that when you step out you do so with the complete picture.',
        ),
      ]),
    ]);
  }
}