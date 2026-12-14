

import 'package:force_india_web/model/sidebar_page_model.dart';
import 'package:force_india_web/providers/content_providers.dart';
import 'package:force_india_web/routes/app_routes.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_riverpod/jaspr_riverpod.dart';
import 'package:jaspr_router/jaspr_router.dart';

import '../core/api/api_endpoints.dart';
import '../providers/auth_provider.dart';

class ForceSidebar extends StatelessComponent {
  const ForceSidebar({super.key});

  Component _buildAdCard(SidebarAdItem ad) {
    final imageEl = img(
      src: ad.imageUrl,
      alt: ad.title.isNotEmpty ? ad.title : 'Advertisement',
      classes: 'fi-side-poster-img',
    );

    if (ad.path.startsWith('http://') || ad.path.startsWith('https://')) {
      return a(
        href: ad.path,
        target: Target.blank,
        classes: 'fi-side-poster-wrap',
        [imageEl],
      );
    }
    if (ad.path.isNotEmpty) {
      return Link(
        to: ad.path.startsWith('/') ? ad.path : '/${ad.path}',
        classes: 'fi-side-poster-wrap',
        child: imageEl,
      );
    }
    return div(classes: 'fi-side-poster-wrap', [imageEl]);
  }

  @override
  Component build(BuildContext context) {
    final sidebarAsync = context.watch(sidebarPageProvider);
    final auth = context.watch(authProvider);

    final sidebarData = sidebarAsync.maybeWhen(
      data: (res) => (res.success && res.data is Map)
          ? SidebarPageData.fromApi(
        Map<String, dynamic>.from(res.data as Map),
      )
          : const SidebarPageData(),
      orElse: () => const SidebarPageData(),
    );

    return aside(classes: 'fi-sidebar-col', [
      // 1. Current Print Edition Banner -> /in-this-issue (Video 00:20, 00:52)
      if (sidebarData.currentPrintEditions.isNotEmpty)
        div(classes: 'fi-side-box', [
          h3(classes: 'fi-side-heading', [text('Current Print Edition')]),
          div(
            classes: sidebarData.currentPrintEditions.length > 1
                ? 'fi-issue-covers-grid'
                : 'fi-issue-covers-single',
            [
              for (final ed in sidebarData.currentPrintEditions)
                Link(
                  to: AppRoutes.inThisIssue,
                  classes: 'fi-issue-cover-wrap',
                  child: img(
                    src: ed.bannerUrl,
                    alt: ed.title,
                    classes: 'fi-issue-cover-img',
                  ),
                ),
            ],
          ),
        ]),

      // 2. Dynamic Sidebar Ads (side_a_1_ad, side_a_2_ad - max 2)
      for (final ad in sidebarData.sideAds) _buildAdCard(ad),

      // 3. Crimson Advertise With Us Card
      div(classes: 'fi-advertise-card', [
        p(classes: 'fi-advertise-text', [
          text(
            'There is truth, and there is perspective. FORCE brings you both, so that you get the complete picture. With incisive reports on the indigenous and global defence industry in India, FORCE provides an interface between the user and the supplier.',
          ),
        ]),
        Link(
          to: AppRoutes.advertise,
          classes: 'fi-advertise-btn',
          child: text('ADVERTISE WITH US'),
        ),
      ]),

      // 4. Old Print Editions -> /archives/archives-post-<id> (Video 00:22)
      if (sidebarData.oldPrintEditions.isNotEmpty)
        div(classes: 'fi-side-box', [
          h3(classes: 'fi-side-heading', [text('Old Print Editions')]),
          ul(classes: 'fi-archive-list', [
            for (final item in sidebarData.oldPrintEditions)
              li([
                Link(
                  to: item.href,
                  classes: 'fi-archive-link',
                  child: text(item.title),
                ),
              ]),
          ]),
        ]),

      // 5. Archives (Years) -> /old-editions/<year> (Video 00:34)
      if (sidebarData.archiveYears.isNotEmpty)
        div(classes: 'fi-side-box', [
          h3(classes: 'fi-side-heading', [text('Archives')]),
          ul(classes: 'fi-archive-list', [
            for (final yr in sidebarData.archiveYears)
              li([
                Link(
                  to: '/old-editions/$yr',
                  classes: 'fi-archive-link',
                  child: text(yr),
                ),
              ]),
          ]),
        ]),

      // 6. Old Cover Stories -> External PDF in new tab (Video 00:46-00:50)
      div(classes: 'fi-side-box', [
        h3(classes: 'fi-side-heading', [text('Old Cover Stories')]),
        ul(classes: 'fi-archive-list', [
          li([
            a(
              href:
              // 'https://panel.forceindia.net/media/old-cover-stories/operation-safed-sagar.pdf',
              '${ApiEndpoints.siteBaseUrl}/media/old-cover-stories/operation-safed-sagar.pdf',

              target: Target.blank,
              classes: 'fi-archive-link',
              [text('Operation Safed Sagar')],
            ),
          ]),
        ]),
      ]),

      // 7. Categories -> /category/<slug> (Video 00:54-00:58)
      if (sidebarData.categories.isNotEmpty)
        div(classes: 'fi-side-box', [
          h3(classes: 'fi-side-heading', [text('Categories')]),
          ul(classes: 'fi-archive-list', [
            for (final cat in sidebarData.categories)
              li([
                Link(
                  to: cat.href,
                  classes: 'fi-archive-link',
                  child: text(cat.label),
                ),
              ]),
          ]),
        ]),

      // 8. In Stores -> /blog/<slug> (Video 01:02-01:08)
      if (sidebarData.inStoreBooks.isNotEmpty)
        div(classes: 'fi-side-box', [
          h3(classes: 'fi-side-heading', [text('In Stores')]),
          div(classes: 'fi-mini-books-grid', [
            for (final book in sidebarData.inStoreBooks)
              Link(
                to: book.href,
                classes: 'fi-mini-book-frame',
                child: img(
                  src: book.thumbnailUrl,
                  alt: book.title,
                  classes: 'fi-mini-book-img',
                ),
              ),
          ]),
        ]),

      // 9. Bottom Dark Crimson Subscribe Card
      // div(classes: 'fi-side-subscribe-card', [
      //   p(classes: 'fi-side-sub-line', [
      //     text('Read '),
      //     strong([text('FORCE')]),
      //     text(' to see what makes the difference.'),
      //   ]),
      //   p(classes: 'fi-side-sub-line', [
      //     text('FORCE puts news into perspective.'),
      //   ]),
      //   // Link(
      //   //   to: AppRoutes.subscribe,
      //   //   classes: 'fi-side-sub-btn',
      //   //   child: text('SUBSCRIBE NOW'),
      //   // ),
      //
      //   Link(
      //     to: auth.isLoggedIn ? AppRoutes.subscribe : '/user-registration',
      //     classes: 'fi-side-sub-btn',
      //     child: text('SUBSCRIBE NOW'),
      //   ),
      //
      // ]),

      // 9. Bottom Dark Crimson Subscribe Card (Hide when is_subscribed == true)
      if (!auth.isSubscribed)
        div(classes: 'fi-side-subscribe-card', [
          p(classes: 'fi-side-sub-line', [
            text('Read '),
            strong([text('FORCE')]),
            text(' to see what makes the difference.'),
          ]),
          p(classes: 'fi-side-sub-line', [
            text('FORCE puts news into perspective.'),
          ]),
          // Link(
          //   to: AppRoutes.subscribe,
          //   classes: 'fi-side-sub-btn',
          //   child: text('SUBSCRIBE NOW'),
          // ),

          Link(
            to: auth.isLoggedIn ? AppRoutes.subscribe : '/user-registration',
            classes: 'fi-side-sub-btn',
            child: text('SUBSCRIBE NOW'),
          ),
        ]),
    ]);
  }
}