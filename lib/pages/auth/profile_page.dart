import 'package:force_india_web/components/force_footer.dart';
import 'package:force_india_web/components/force_navbar.dart';
import 'package:force_india_web/components/force_sidebar.dart';
import 'package:force_india_web/components/force_subscribe_box.dart';
import 'package:force_india_web/providers/auth_provider.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_riverpod/jaspr_riverpod.dart';
import 'package:jaspr_router/jaspr_router.dart';

class ProfilePage extends StatefulComponent {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  void initState() {
    super.initState();
    if (kIsWeb) {
      Future.microtask(() {
        if (!mounted) return;
        final auth = context.read(authProvider);
        if (auth.isLoggedIn) {
          context.read(authProvider.notifier).loadProfile();
        }
      });
    }
  }

  String _str(Map<String, dynamic>? data, String key, {String fallback = '—'}) {
    final val = data?[key]?.toString().trim() ?? '';
    return val.isEmpty ? fallback : val;
  }

  bool _bool(Map<String, dynamic>? data, String key) {
    final val = data?[key];
    if (val is bool) return val;
    if (val is num) return val == 1;
    if (val is String) return val.toLowerCase() == 'true' || val == '1';
    return false;
  }

  String _formatDateTime(dynamic raw) {
    final str = raw?.toString().trim() ?? '';
    if (str.isEmpty) return '—';
    final dt = DateTime.tryParse(str)?.toLocal();
    if (dt == null) return str;

    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    final day = dt.day.toString().padLeft(2, '0');
    final month = months[dt.month - 1];
    final year = dt.year;
    final hour12 = dt.hour % 12 == 0 ? 12 : dt.hour % 12;
    final min = dt.minute.toString().padLeft(2, '0');
    final period = dt.hour >= 12 ? 'PM' : 'AM';
    return '$day $month $year, ${hour12.toString().padLeft(2, '0')}:$min $period';
  }

  String _initials(String name, String email) {
    final src = name.trim().isNotEmpty && name.trim() != '—' ? name.trim() : email.trim();
    if (src.isEmpty || src == '—') return 'U';
    final parts = src.split(RegExp(r'\s+')).where((p) => p.isNotEmpty).toList();
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return src.substring(0, src.length >= 2 ? 2 : 1).toUpperCase();
  }

  void _handleRefresh() {
    context.read(authProvider.notifier).loadProfile();
  }

  void _handleLogout() {
    context.read(authProvider.notifier).logout();
    Router.of(context).push('/');
  }

  @override
  Component build(BuildContext context) {
    final auth = context.watch(authProvider);
    final profile = auth.userProfile;

    final userId = _str(profile, 'PR_USER_ID');
    final name = _str(profile, 'PR_NAME', fallback: 'User');
    final username = _str(profile, 'PR_USERNAME');
    final email = _str(profile, 'PR_EMAIL');
    final phone = _str(profile, 'PR_PHONE');
    final isActive = _bool(profile, 'PR_IS_ACTIVE');
    final isVerified = _bool(profile, 'PR_IS_VERIFIED');
    final isSubscribed = _bool(profile, 'PR_SUBSCRIBED');
    final createdAt = _formatDateTime(profile?['PR_CREATED_AT']);
    final lastLogin = _formatDateTime(profile?['PR_LAST_LOGIN']);
    final avatarUrl = auth.profileImageUrl;

    return div(classes: 'fi-page-wrap', [
      const FiNavbar(activePath: '/profile'),

      div(classes: 'fi-container fi-main-layout', [
        main_(classes: 'fi-content-col fi-auth-wrap', [
          if (!auth.isLoggedIn)
            section(classes: 'fi-profile-card fi-profile-guest', [
              span(classes: 'material-symbols-outlined fi-profile-guest-icon', [
                text('lock_person'),
              ]),
              h1(classes: 'fi-profile-guest-title', [
                text('Login Required'),
              ]),
              p(classes: 'fi-profile-guest-sub', [
                text('Please login to your FORCE account to view your profile and subscription details.'),
              ]),
              div(classes: 'fi-profile-guest-actions', [
                a(href: '/user-login', classes: 'fi-profile-btn primary', [
                  text('LOGIN'),
                ]),
                a(href: '/user-registration', classes: 'fi-profile-btn outline', [
                  text('REGISTER'),
                ]),
              ]),
            ])
          else
            section(classes: 'fi-profile-card', [
              // Top Hero Header
              div(classes: 'fi-profile-header', [
                div(classes: 'fi-profile-identity', [
                  div(classes: 'fi-profile-avatar-wrap', [
                    if (avatarUrl.isNotEmpty)
                      img(
                        src: avatarUrl,
                        alt: name,
                        classes: 'fi-profile-avatar-img',
                      )
                    else
                      div(classes: 'fi-profile-avatar-fallback', [
                        text(_initials(name, email)),
                      ]),
                  ]),
                  div(classes: 'fi-profile-headline', [
                    div(classes: 'fi-profile-name-row', [
                      h1(classes: 'fi-profile-name', [text(name)]),
                      if (isVerified)
                        span(classes: 'fi-badge verified', [
                          span(classes: 'material-symbols-outlined', [
                            text('verified'),
                          ]),
                          text('Verified'),
                        ]),
                      span(
                        classes: 'fi-badge ${isActive ? 'active' : 'inactive'}',
                        [text(isActive ? 'Active' : 'Inactive')],
                      ),
                    ]),
                    p(classes: 'fi-profile-username', [text('@$username')]),
                    p(classes: 'fi-profile-id', [text('Member ID: #$userId')]),
                  ]),
                ]),

                div(classes: 'fi-profile-header-actions', [
                  button(
                    type: ButtonType.button,
                    classes: 'fi-profile-btn outline',
                    attributes: {if (auth.isLoading) 'disabled': 'true'},
                    onClick: _handleRefresh,
                    [
                      span(classes: 'material-symbols-outlined', [
                        text('refresh'),
                      ]),
                      text(auth.isLoading ? 'Syncing...' : 'Refresh'),
                    ],
                  ),
                  button(
                    type: ButtonType.button,
                    classes: 'fi-profile-btn primary',
                    onClick: _handleLogout,
                    [
                      span(classes: 'material-symbols-outlined', [
                        text('logout'),
                      ]),
                      text('Logout'),
                    ],
                  ),
                ]),
              ]),

              if (auth.errorMessage != null && auth.errorMessage!.isNotEmpty)
                div(classes: 'fi-auth-alert error fi-profile-alert', [
                  text(auth.errorMessage!),
                ]),

              // Subscription Status Strip
              div(
                classes:
                'fi-profile-sub-strip ${isSubscribed ? 'subscribed' : 'unsubscribed'}',
                [
                  div(classes: 'fi-profile-sub-info', [
                    span(classes: 'material-symbols-outlined fi-sub-icon', [
                      text(isSubscribed ? 'workspace_premium' : 'new_releases'),
                    ]),
                    div([
                      h2(classes: 'fi-profile-sub-title', [
                        text(
                          isSubscribed
                              ? 'Active FORCE Subscription'
                              : 'No Active Subscription',
                        ),
                      ]),
                      p(classes: 'fi-profile-sub-desc', [
                        text(
                          isSubscribed
                              ? 'You have full access to FORCE magazine articles and editions.'
                              : 'Subscribe now to unlock full digital & print editions of FORCE.',
                        ),
                      ]),
                    ]),
                  ]),
                  if (!isSubscribed)
                    a(href: '/subscribe', classes: 'fi-profile-btn primary', [
                      text('SUBSCRIBE NOW'),
                    ]),
                ],
              ),

              // Account Details Grid
              div(classes: 'fi-profile-section', [
                h2(classes: 'fi-profile-section-title', [
                  text('Account Details'),
                ]),
                div(classes: 'fi-profile-grid', [
                  _infoTile('badge', 'Full Name', name),
                  _infoTile('alternate_email', 'Username', username),
                  _infoTile('mail', 'Email Address', email),
                  _infoTile('call', 'Mobile Number', phone),
                  _infoTile('calendar_month', 'Member Since', createdAt),
                  _infoTile('schedule', 'Last Login', lastLogin),
                ]),
              ]),

              // Bottom Quick Links
              div(classes: 'fi-profile-footer-bar', [
                a(href: '/forgot-password', classes: 'fi-profile-link', [
                  span(classes: 'material-symbols-outlined', [text('key')]),
                  text('Change / Reset Password'),
                ]),
                a(href: '/', classes: 'fi-profile-link', [
                  span(classes: 'material-symbols-outlined', [text('home')]),
                  text('Back to Home'),
                ]),
              ]),
            ]),

          const ForceSubscribeBox(),
        ]),

        const ForceSidebar(),
      ]),

      const ForceFooter(),
    ]);
  }

  Component _infoTile(String iconName, String labelText, String valueText) {
    return div(classes: 'fi-profile-tile', [
      span(classes: 'material-symbols-outlined fi-profile-tile-icon', [
        text(iconName),
      ]),
      div(classes: 'fi-profile-tile-body', [
        span(classes: 'fi-profile-tile-label', [text(labelText)]),
        span(classes: 'fi-profile-tile-value', [text(valueText)]),
      ]),
    ]);
  }
}