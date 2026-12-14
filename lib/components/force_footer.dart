//
//
// import 'package:jaspr/dom.dart';
// import 'package:jaspr/jaspr.dart';
// import 'package:jaspr_router/jaspr_router.dart';
//
// import '../routes/app_routes.dart';
//
// class ForceFooter extends StatelessComponent {
//   // Kept optional to avoid breaking existing HomePage call (showSubscribeBanner: true)
//   final bool showSubscribeBanner;
//
//   const ForceFooter({
//     this.showSubscribeBanner = false,
//     super.key,
//   });
//
//   @override
//   Component build(BuildContext context) {
//     return footer([
//       // 1. Subscribe To Force Banner removed from Footer (Now handled globally via ForceSubscribeBox)
//       // if (showSubscribeBanner)
//       //   section(classes: 'fi-subscribe-cta', [
//       //     div(classes: 'fi-container', [
//       //       h2(classes: 'fi-sub-cta-title', [text('Subscribe To Force')]),
//       //       p(classes: 'fi-sub-cta-sub', [text('Fuel Fearless Journalism with Your Yearly Subscription')]),
//       //       a(href: '/subscribe', classes: 'fi-btn-red', [text('SUBSCRIBE NOW')]),
//       //       p(classes: 'fi-sub-cta-quote', [text('We don’t tell you how to do your job...')]),
//       //       p(classes: 'fi-sub-cta-desc', [
//       //         text(
//       //           'But we put the environment in which you do your job in perspective, so that when you step out you do so with the complete picture.',
//       //         ),
//       //       ]),
//       //     ]),
//       //   ]),
//
//       // 2. Main Editorial Light Footer (WHO READS FORCE)
//       div(classes: 'fi-footer', [
//         div(classes: 'fi-container', [
//           div(classes: 'fi-footer-grid', [
//             div([
//               h3(classes: 'fi-footer-heading', [text('WHO READS FORCE')]),
//               p(classes: 'fi-footer-about', [
//                 text(
//                   'FORCE has managed to grab the right eyeballs within the government of India, and the top leadership of the services. Today, FORCE has the largest subscription base from within the three armed (Indian Army, IAF and Navy) and the Paramilitary (CRPF, BSF, ITBP and SSB) forces in India. FORCE is also read keenly in the industry, by the policy-makers, the strategic community and the general readers.',
//                 ),
//               ]),
//             ]),
//
//             div([
//               ul(classes: 'fi-footer-links', [
//                 li([Link(to: '/category/columns', child: Component.text('Columns'))]),
//                 li([Link(to: '/about-us', child: Component.text('About Us'))]),
//                 li([Link(to: '/editorial-calendar', child: Component.text('Editorial Calendar'))]),
//                 li([Link(to: '/advertise', child: Component.text('Advertise With Us'))]),
//                 li([Link(to: '/contact-us', child: Component.text('Contact Us'))]),
//               ]),
//             ]),
//
//             div([
//               ul(classes: 'fi-footer-links', [
//                 li([Link(to: '/category/interview', child: Component.text('Interview'))]),
//                 li([Link(to: AppRoutes.aboutEditors, child: Component.text('About the Editors'))]),
//                 li([Link(to: AppRoutes.praiseForForce, child: Component.text('Praise for Force'))]),
//                 li([Link(to: AppRoutes.oldEditionsBase, child: Component.text('Old Editions'))]),
//                 li([Link(to: AppRoutes.termsAndConditions, child: Component.text('Terms and Conditions'))]),
//                 li([Link(to: AppRoutes.privacyPolicy, child: Component.text('Privacy Policy'))]),
//               ]),
//             ]),
//           ]),
//
//           // Black Circular Social Icons
//           div(classes: 'fi-footer-socials', [
//             a(
//               href: 'https://www.facebook.com/FORCEmagazine',
//               target: Target.blank,
//               classes: 'fi-footer-social-circle',
//               attributes: {'rel': 'noopener noreferrer', 'aria-label': 'Facebook'},
//               [
//                 svg(
//                   attributes: {
//                     'width': '14',
//                     'height': '14',
//                     'viewBox': '0 0 24 24',
//                     'fill': 'currentColor',
//                   },
//                   [
//                     path(attributes: {
//                       'd':
//                       'M15.12 5.32H17V2.14A26.11 26.11 0 0 0 14.26 2c-2.72 0-4.58 1.66-4.58 4.7v2.62H6.61v3.56h3.07V22h3.68v-9.12h3.06l.46-3.56h-3.52V7.05c0-1.05.29-1.73 1.76-1.73z',
//                     }, []),
//                   ],
//                 ),
//               ],
//             ),
//             a(
//               href: 'https://x.com/FORCEmagazine',
//               target: Target.blank,
//               classes: 'fi-footer-social-circle',
//               attributes: {'rel': 'noopener noreferrer', 'aria-label': 'X'},
//               [
//                 svg(
//                   attributes: {
//                     'width': '14',
//                     'height': '14',
//                     'viewBox': '0 0 24 24',
//                     'fill': 'currentColor',
//                   },
//                   [
//                     path(attributes: {
//                       'd':
//                       'M18.244 2.25h3.308l-7.227 8.26 8.502 11.24H16.17l-5.214-6.817L4.99 21.75H1.68l7.73-8.835L1.254 2.25H8.08l4.713 6.231zm-1.161 17.52h1.833L7.084 4.126H5.117z',
//                     }, []),
//                   ],
//                 ),
//               ],
//             ),
//             a(
//               href: 'https://www.instagram.com/force.magazine/',
//               target: Target.blank,
//               classes: 'fi-footer-social-circle',
//               attributes: {'rel': 'noopener noreferrer', 'aria-label': 'Instagram'},
//               [
//                 svg(
//                   attributes: {
//                     'width': '14',
//                     'height': '14',
//                     'viewBox': '0 0 24 24',
//                     'fill': 'currentColor',
//                   },
//                   [
//                     path(attributes: {
//                       'd':
//                       'M7.8 2h8.4C19.4 2 22 4.6 22 7.8v8.4a5.8 5.8 0 0 1-5.8 5.8H7.8C4.6 22 2 19.4 2 16.2V7.8A5.8 5.8 0 0 1 7.8 2zm-.2 2A3.6 3.6 0 0 0 4 7.6v8.8C4 18.39 5.61 20 7.6 20h8.8a3.6 3.6 0 0 0 3.6-3.6V7.6C20 5.61 18.39 4 16.4 4H7.6zm9.65 1.5a1.25 1.25 0 0 1 1.25 1.25A1.25 1.25 0 0 1 17.25 8 1.25 1.25 0 0 1 16 6.75a1.25 1.25 0 0 1 1.25-1.25zM12 7a5 5 0 0 1 5 5 5 5 0 0 1-5 5 5 5 0 0 1-5-5 5 5 0 0 1 5-5zm0 2a3 3 0 0 0-3 3 3 3 0 0 0 3 3 3 3 0 0 0 3-3 3 3 0 0 0-3-3z',
//                     }, []),
//                   ],
//                 ),
//               ],
//             ),
//             a(
//               href: 'https://www.youtube.com/channel/UCW2BKQiTJRp7GqdVFIn4ZaQ',
//               target: Target.blank,
//               classes: 'fi-footer-social-circle',
//               attributes: {'rel': 'noopener noreferrer', 'aria-label': 'YouTube'},
//               [
//                 svg(
//                   attributes: {
//                     'width': '14',
//                     'height': '14',
//                     'viewBox': '0 0 24 24',
//                     'fill': 'currentColor',
//                   },
//                   [
//                     path(attributes: {
//                       'd':
//                       'M23.5 6.19a3.02 3.02 0 0 0-2.12-2.14C19.5 3.5 12 3.5 12 3.5s-7.5 0-9.38.55A3.02 3.02 0 0 0 .5 6.19C0 8.07 0 12 0 12s0 3.93.5 5.81a3.02 3.02 0 0 0 2.12 2.14c1.88.55 9.38.55 9.38.55s7.5 0 9.38-.55a3.02 3.02 0 0 0 2.12-2.14C24 15.93 24 12 24 12s0-3.93-.5-5.81zM9.54 15.57V8.43L15.82 12l-6.28 3.57z',
//                     }, []),
//                   ],
//                 ),
//               ],
//             ),
//           ]),
//
//         // Bottom Copyright + Scroll to Top Bar
//         div(classes: 'fi-footer-bottom', [
//           div(
//             classes: 'fi-container',
//             attributes: {'style': 'display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 0.75rem;'},
//             [
//               span(attributes: {'style': 'flex: 1; text-align: center;'}, [
//                 text('© 2003 - 2026 Force Arrowhead Media Pvt. Ltd. All Rights Reserved.'),
//               ]),
//               a(href: '#', classes: 'fi-scroll-top', [text('Scroll to Top ↑')]),
//             ],
//           ),
//         ]),
//       ]),
//     ])]);
//   }
// }

import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';

import '../routes/app_routes.dart';

class ForceFooter extends StatelessComponent {
  // Kept optional to avoid breaking existing HomePage call (showSubscribeBanner: true)
  final bool showSubscribeBanner;

  const ForceFooter({
    this.showSubscribeBanner = false,
    super.key,
  });

  @override
  Component build(BuildContext context) {
    return footer([
      // 1. Subscribe To Force Banner removed from Footer (Now handled globally via ForceSubscribeBox)
      // if (showSubscribeBanner)
      //   section(classes: 'fi-subscribe-cta', [
      //     div(classes: 'fi-container', [
      //       h2(classes: 'fi-sub-cta-title', [text('Subscribe To Force')]),
      //       p(classes: 'fi-sub-cta-sub', [text('Fuel Fearless Journalism with Your Yearly Subscription')]),
      //       a(href: '/subscribe', classes: 'fi-btn-red', [text('SUBSCRIBE NOW')]),
      //       p(classes: 'fi-sub-cta-quote', [text('We don’t tell you how to do your job...')]),
      //       p(classes: 'fi-sub-cta-desc', [
      //         text(
      //           'But we put the environment in which you do your job in perspective, so that when you step out you do so with the complete picture.',
      //         ),
      //       ]),
      //     ]),
      //   ]),

      // 2. Main Editorial Light Footer (WHO READS FORCE)
      div(classes: 'fi-footer', [
        div(classes: 'fi-footer-inner', [
          div(classes: 'fi-footer-grid', [
            div([
              h3(classes: 'fi-footer-heading', [text('WHO READS FORCE')]),
              p(classes: 'fi-footer-about', [
                text(
                  'FORCE has managed to grab the right eyeballs within the government of India, and the top leadership of the services. Today, FORCE has the largest subscription base from within the three armed (Indian Army, IAF and Navy) and the Paramilitary (CRPF, BSF, ITBP and SSB) forces in India. FORCE is also read keenly in the industry, by the policy-makers, the strategic community and the general readers.',
                ),
              ]),
            ]),

            div([
              ul(classes: 'fi-footer-links', [
                li([Link(to: '/category/columns', child: Component.text('Columns'))]),
                li([Link(to: '/about-us', child: Component.text('About Us'))]),
                li([Link(to: '/editorial-calendar', child: Component.text('Editorial Calendar'))]),
                li([Link(to: '/advertise', child: Component.text('Advertise With Us'))]),
                li([Link(to: '/contact-us', child: Component.text('Contact Us'))]),
              ]),
            ]),

            div([
              ul(classes: 'fi-footer-links', [
                li([Link(to: '/category/interview', child: Component.text('Interview'))]),
                li([Link(to: AppRoutes.aboutEditors, child: Component.text('About the Editors'))]),
                li([Link(to: AppRoutes.praiseForForce, child: Component.text('Praise for Force'))]),
                li([Link(to: AppRoutes.oldEditionsBase, child: Component.text('Old Editions'))]),
                li([Link(to: AppRoutes.termsAndConditions, child: Component.text('Terms and Conditions'))]),
                li([Link(to: AppRoutes.privacyPolicy, child: Component.text('Privacy Policy'))]),
              ]),
            ]),

            // Rounded-Square Black Social Icons Aligned Under Link Columns
            div(classes: 'fi-footer-socials', [
              a(
                href: 'https://www.facebook.com/FORCEmagazine',
                target: Target.blank,
                classes: 'fi-footer-social-circle',
                attributes: {'rel': 'noopener noreferrer', 'aria-label': 'Facebook'},
                [
                  svg(
                    attributes: {
                      'width': '13',
                      'height': '13',
                      'viewBox': '0 0 24 24',
                      'fill': 'currentColor',
                    },
                    [
                      path(attributes: {
                        'd':
                        'M15.12 5.32H17V2.14A26.11 26.11 0 0 0 14.26 2c-2.72 0-4.58 1.66-4.58 4.7v2.62H6.61v3.56h3.07V22h3.68v-9.12h3.06l.46-3.56h-3.52V7.05c0-1.05.29-1.73 1.76-1.73z',
                      }, []),
                    ],
                  ),
                ],
              ),
              a(
                href: 'https://x.com/FORCEmagazine',
                target: Target.blank,
                classes: 'fi-footer-social-circle',
                attributes: {'rel': 'noopener noreferrer', 'aria-label': 'X'},
                [
                  svg(
                    attributes: {
                      'width': '13',
                      'height': '13',
                      'viewBox': '0 0 24 24',
                      'fill': 'currentColor',
                    },
                    [
                      path(attributes: {
                        'd':
                        'M18.244 2.25h3.308l-7.227 8.26 8.502 11.24H16.17l-5.214-6.817L4.99 21.75H1.68l7.73-8.835L1.254 2.25H8.08l4.713 6.231zm-1.161 17.52h1.833L7.084 4.126H5.117z',
                      }, []),
                    ],
                  ),
                ],
              ),
              a(
                href: 'https://www.instagram.com/force.magazine/',
                target: Target.blank,
                classes: 'fi-footer-social-circle',
                attributes: {'rel': 'noopener noreferrer', 'aria-label': 'Instagram'},
                [
                  svg(
                    attributes: {
                      'width': '13',
                      'height': '13',
                      'viewBox': '0 0 24 24',
                      'fill': 'currentColor',
                    },
                    [
                      path(attributes: {
                        'd':
                        'M7.8 2h8.4C19.4 2 22 4.6 22 7.8v8.4a5.8 5.8 0 0 1-5.8 5.8H7.8C4.6 22 2 19.4 2 16.2V7.8A5.8 5.8 0 0 1 7.8 2zm-.2 2A3.6 3.6 0 0 0 4 7.6v8.8C4 18.39 5.61 20 7.6 20h8.8a3.6 3.6 0 0 0 3.6-3.6V7.6C20 5.61 18.39 4 16.4 4H7.6zm9.65 1.5a1.25 1.25 0 0 1 1.25 1.25A1.25 1.25 0 0 1 17.25 8 1.25 1.25 0 0 1 16 6.75a1.25 1.25 0 0 1 1.25-1.25zM12 7a5 5 0 0 1 5 5 5 5 0 0 1-5 5 5 5 0 0 1-5-5 5 5 0 0 1 5-5zm0 2a3 3 0 0 0-3 3 3 3 0 0 0 3 3 3 3 0 0 0 3-3 3 3 0 0 0-3-3z',
                      }, []),
                    ],
                  ),
                ],
              ),
              a(
                href: 'https://www.youtube.com/channel/UCW2BKQiTJRp7GqdVFIn4ZaQ',
                target: Target.blank,
                classes: 'fi-footer-social-circle',
                attributes: {'rel': 'noopener noreferrer', 'aria-label': 'YouTube'},
                [
                  svg(
                    attributes: {
                      'width': '13',
                      'height': '13',
                      'viewBox': '0 0 24 24',
                      'fill': 'currentColor',
                    },
                    [
                      path(attributes: {
                        'd':
                        'M23.5 6.19a3.02 3.02 0 0 0-2.12-2.14C19.5 3.5 12 3.5 12 3.5s-7.5 0-9.38.55A3.02 3.02 0 0 0 .5 6.19C0 8.07 0 12 0 12s0 3.93.5 5.81a3.02 3.02 0 0 0 2.12 2.14c1.88.55 9.38.55 9.38.55s7.5 0 9.38-.55a3.02 3.02 0 0 0 2.12-2.14C24 15.93 24 12 24 12s0-3.93-.5-5.81zM9.54 15.57V8.43L15.82 12l-6.28 3.57z',
                      }, []),
                    ],
                  ),
                ],
              ),
            ]),
          ]),
        ]),

        // Right-Aligned Red "Scroll to Top ↑" Button Row
        div(classes: 'fi-footer-topbtn-row', [
          a(href: '#', classes: 'fi-scroll-top', [text('Scroll to Top ↑')]),
        ]),

        // Bottom Full-Width Red Copyright Bar
        div(classes: 'fi-footer-bottom', [
          span([
            text('© 2003 - 2026 Force Arrowhead Media Pvt. Ltd. All Rights Reserved'),
          ]),
        ]),
      ]),
    ]);
  }
}