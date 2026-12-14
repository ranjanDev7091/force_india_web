

import 'package:force_india_web/components/force_footer.dart';
import 'package:force_india_web/components/force_navbar.dart';
import 'package:force_india_web/components/force_sidebar.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../core/api/api_endpoints.dart';

const List _advReasons = [
{
'title': 'CREDIBILITY',
'cover': '/images/img1.jpg',
'text':
'FORCE is not a mere magazine; it is a credible resource-base with authoritative editorial. Our readers reference FORCE for research work, promotional examinations and formulation of SQRs. This is the reason all monthly issues of FORCE are bound together in an attractive leather ensemble as an annual volume at the end of each year and is made available for sale. This is the reason an advertisement in FORCE has a shelf-life of years and not merely a month. Every time someone refers to an old edition of FORCE, he sees the advertisement.',
},
{
'title': 'COST-EFFECTIVE',
'cover': '/images/img2.jpg',
'text':
'FORCE is the first Indian magazine to integrate all aspects of national security and civil aerospace into one collective whole. Hence, your advertisement reaches a broad segment of decision-makers across services and domains. Moreover, FORCE gives value for money by offering combination advertising across print and online platforms. Its substantive presence on social media gives immediacy to its content, including your product profile.',
},
{
'title': 'COVERAGE',
'cover': '/images/img3.jpg',
'text':
'Today, as external defence demands greater synergy between air, land and sea (the military forces), the homeland security requires better cooperation between the military, paramilitary and other civil agencies. The government of India is increasingly integrating and collectivising procurements, for better operational and financial efficiency. FORCE is one medium that ‘speaks to’ and ‘speaks of’ both these groups. If you want to reach the audience in India in domains like defence, security or civil aerospace, FORCE is your one stop-shop.',
},
{
'title': 'REACH',
'cover': '/images/img4.jpg',
'text':
'A measure of FORCE’s reach can be gauged by the fact that when one of India’s biggest jewellery brand wanted to target the Indian armed forces on the India’s Independence Day, it used FORCE as the vehicle. It understood that to contain the last person in uniform about its brand value, there could be no better vehicle than FORCE.',
},
];

const List<String> _advDistribution = [
  'Policy-makers: 2,000 copies',
  'Ministry of Defence, including the three defence services: 6,000 copies',
  'Indian Private Industry and Public Sector Undertakings: 1,000 copies',
  'Indian Paramilitary forces: 1,000 copies',
  'Foreign Missions in India: 500 copies',
  'Think Tanks in India and Abroad: 500 copies',
  'Civilians: 8,000 copies',
];

class AdvertisePage extends StatelessComponent {
  const AdvertisePage({super.key});

  @override
  Component build(BuildContext context) {
    return div(classes: 'fi-page-wrap', [
      // 1. STICKY NAVBAR
      const FiNavbar(activePath: '/advertise'),

      // 2. MAIN 2-COLUMN LAYOUT
      div(classes: 'fi-container fi-main-layout', [
        main_(classes: 'fi-content-col fi-adv-wrap', [
          // Header
          div(classes: 'fi-adv-header', [
            h1(classes: 'fi-adv-title', [text('Advertise With Us')]),
            p(
              classes: 'fi-adv-subtitle',
              [text('4 Reasons Why You Should Advertise in FORCE')],
            ),
          ]),

          // 4 Reasons List
          div(classes: 'fi-adv-reasons-list', [
            for (final item in _advReasons)
              article(classes: 'fi-adv-reason-row', [
                div(classes: 'fi-adv-cover-wrap', [
                  img(
                    src: item['cover']!,
                    alt: item['title']!,
                    classes: 'fi-adv-cover-img',
                  ),
                ]),
                div(classes: 'fi-adv-reason-body', [
                  h2(classes: 'fi-adv-reason-heading', [text(item['title']!)]),
                  p(classes: 'fi-adv-reason-text', [text(item['text']!)]),
                ]),
              ]),
          ]),

          // Highlight Tagline + Who Reads FORCE Light Grey Section
          div(classes: 'fi-adv-bottom-box', [
            div(classes: 'fi-adv-tagline-box', [
              p(classes: 'fi-adv-tagline', [
                text(
                  'With C3R, FORCE is your most effective bet to reach the right audience—those who influence and those who decide.',
                ),
              ]),
            ]),

            section(classes: 'fi-adv-readers-section', [
              h2(classes: 'fi-adv-readers-title', [text('Who reads FORCE')]),
              p(classes: 'fi-adv-readers-para', [
                text(
                  'FORCE has managed to grab the right eyeballs within the government of India, and the top leadership of the services. Today, FORCE has the largest subscription base within from the three armed (Indian Army, IAF and Navy) and the Paramilitary (CRPF, BSF, ITBP and SSB) forces in India. FORCE is also read keenly in the industry, by the policy-makers, the strategic community and the general readers. FORCE’s monthly circulation figure stands at 20,000, of which 7,765 are our subscribers. However, these figures underplay the readership of FORCE, because each unit subscription (subscription by a military unit) means a readership of at least four officers if not more.',
                ),
              ]),
              p(classes: 'fi-adv-readers-para', [
                text(
                  'In addition to this, FORCE, distributed by the Central News Agency (India’s leading newspaper and magazine distributor), is available on stands in important stores in several Indian cities. This information is also listed on the FORCE masthead.',
                ),
              ]),
              p(classes: 'fi-adv-bold-line', [
                text(
                  'The tentative readership breakdown of 20,000 (as we cannot be very sure about who is picking it up from the stands) is as follows:',
                ),
              ]),
              h3(classes: 'fi-adv-dist-heading', [text('Distribution includes')]),
              ul(classes: 'fi-adv-dist-list', [
                for (final line in _advDistribution)
                  li(classes: 'fi-adv-dist-item', [text(line)]),
              ]),
              p(classes: 'fi-adv-contact-note', [
                text('For more information, write to Ghazala Wahab at '),
                a(
                  href: 'mailto:ghazala@forceindia.net',
                  classes: 'fi-adv-contact-link',
                  [text('ghazala@forceindia.net')],
                ),
                text(', '),
                a(
                  href: 'mailto:forceindia.mag@gmail.com',
                  classes: 'fi-adv-contact-link',
                  [text('forceindia.mag@gmail.com')],
                ),
                text(', '),
                a(
                  href: 'mailto:ghazalaforce@gmail.com',
                  classes: 'fi-adv-contact-link',
                  [text('ghazalaforce@gmail.com')],
                ),
                text(' or visit '),
                a(
                  //href: 'https://panel.forceindia.net',
                  href: ApiEndpoints.siteBaseUrl,
                  target: Target.blank,
                  classes: 'fi-adv-contact-link',
                  [text('forceindia.net')],
                ),
              ]),
            ]),
          ]),
        ]),

        // RIGHT SIDEBAR
        const ForceSidebar(),
      ]),

      // 3. FOOTER (Exact Video Match - No Extra Subscribe Banner)
      const ForceFooter(showSubscribeBanner: false),
    ]);
  }
}

