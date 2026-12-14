// import 'package:force_india_web/components/force_footer.dart';
// import 'package:force_india_web/components/force_navbar.dart';
// import 'package:force_india_web/components/force_sidebar.dart';
// import 'package:force_india_web/components/force_subscribe_box.dart';
// import 'package:jaspr/dom.dart';
// import 'package:jaspr/jaspr.dart';
//
// class LoginPage extends StatelessComponent {
//   const LoginPage({super.key});
//
//   @override
//   Component build(BuildContext context) {
//     return div(classes: 'fi-page-wrap', [
//       const FiNavbar(activePath: '/user-login'),
//
//       div(classes: 'fi-container fi-main-layout', [
//         main_(classes: 'fi-content-col fi-auth-wrap', [
//           section(classes: 'fi-auth-card', [
//             div(classes: 'fi-auth-form-panel', [
//               h1(classes: 'fi-auth-title', [text('Login to your account')]),
//               div(classes: 'fi-auth-meta-links', [
//                 p(classes: 'fi-auth-meta-line', [
//                   text('Don’t have an account?'),
//                   a(href: '/user-registration', classes: 'fi-auth-meta-link', [text('Register')]),
//                 ]),
//                 p(classes: 'fi-auth-meta-line', [
//                   text('Forgot your password ?'),
//                   a(href: '/forgot-password', classes: 'fi-auth-meta-link', [text('Forgot Password')]),
//                 ]),
//               ]),
//
//               div(classes: 'fi-auth-field', [
//                 label(classes: 'fi-auth-label', [text('Email:')]),
//                 input(
//                   type: InputType.email,
//                   classes: 'fi-auth-input',
//                   attributes: {'placeholder': 'Enter your email...'},
//                 ),
//               ]),
//
//               div(classes: 'fi-auth-field', [
//                 label(classes: 'fi-auth-label', [text('Password:')]),
//                 input(
//                   type: InputType.password,
//                   classes: 'fi-auth-input',
//                   attributes: {'placeholder': 'Enter your password...'},
//                 ),
//               ]),
//
//               div(classes: 'fi-auth-submit-row', [
//                 button(
//                   type: ButtonType.button,
//                   classes: 'fi-auth-submit-btn',
//                   [text('LOGIN')],
//                 ),
//               ]),
//             ]),
//
//             div(classes: 'fi-auth-promo-panel', [
//               img(
//                 src: '/images/reg-form.png',
//                 alt: 'Too much news is noise. Come to FORCE to read what makes a difference.',
//                 classes: 'fi-auth-promo-img',
//               ),
//             ]),
//
//           ]),
//
//           const ForceSubscribeBox(),
//         ]),
//
//         const ForceSidebar(),
//       ]),
//
//       const ForceFooter(),
//     ]);
//   }
// }

import 'package:force_india_web/components/force_footer.dart';
import 'package:force_india_web/components/force_navbar.dart';
import 'package:force_india_web/components/force_sidebar.dart';
import 'package:force_india_web/components/force_subscribe_box.dart';
import 'package:force_india_web/core/utils/form_validators.dart';
import 'package:force_india_web/providers/auth_provider.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_riverpod/jaspr_riverpod.dart';
import 'package:jaspr_router/jaspr_router.dart';
import '../../core/api/api_endpoints.dart';
import '../../core/api/token_storage_stub.dart';

class LoginPage extends StatefulComponent {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String _email = '';
  String _password = '';
  bool _showPassword = false;

  String? _emailError;
  String? _passwordError;
  String? _errorMsg;
  String? _successMsg;

  bool _validateForm() {
    final eErr = FormValidators.email(_email);
    final pErr = FormValidators.password(_password, isLogin: true);
    setState(() {
      _emailError = eErr;
      _passwordError = pErr;
    });
    return eErr == null && pErr == null;
  }

  Future<void> _handleLogin() async {
    if (!_validateForm()) {
      setState(() {
        _errorMsg = 'Please fix the highlighted errors below.';
        _successMsg = null;
      });
      return;
    }

    setState(() {
      _errorMsg = null;
      _successMsg = null;
    });

    final ok = await context.read(authProvider.notifier).login(
      email: _email.trim(),
      password: _password,
    );

    if (!mounted) return;
    final auth = context.read(authProvider);

    setState(() {
      _errorMsg = ok ? null : auth.errorMessage;
      _successMsg = ok ? auth.successMessage : null;
    });

    // if (ok) {
    //   print(
    //     '[FI_LOGIN] role="${auth.userRole}" isAdmin=${auth.isAdminRole} url=${ApiEndpoints.adminDashboardUrl}',
    //   );
    //   if (auth.isAdminRole) {
    //     redirectToExternalUrl(ApiEndpoints.adminDashboardUrl);
    //     return;
    //   }
    //   Router.of(context).push('/');
    // }

    if (ok) {
      if (auth.isAdminRole) {
        return;
      }
      Router.of(context).push('/');
    }

  }

  @override
  Component build(BuildContext context) {
    final isLoading = context.watch(authProvider.select((s) => s.isLoading));

    return div(classes: 'fi-page-wrap', [
      const FiNavbar(activePath: '/user-login'),

      div(classes: 'fi-container fi-main-layout', [
        main_(classes: 'fi-content-col fi-auth-wrap', [
          section(classes: 'fi-auth-card', [
            div(classes: 'fi-auth-form-panel', [
              h1(classes: 'fi-auth-title', [text('Login to your account')]),
              div(classes: 'fi-auth-meta-links', [
                p(classes: 'fi-auth-meta-line', [
                  text('Don’t have an account?'),
                  a(href: '/user-registration', classes: 'fi-auth-meta-link', [text('Register')]),
                ]),
                p(classes: 'fi-auth-meta-line', [
                  text('Forgot your password ?'),
                  a(href: '/forgot-password', classes: 'fi-auth-meta-link', [text('Forgot Password')]),
                ]),
              ]),

              if (_errorMsg != null)
                div(classes: 'fi-auth-alert error', [text(_errorMsg!)]),
              if (_successMsg != null)
                div(classes: 'fi-auth-alert success', [text(_successMsg!)]),

              div(classes: 'fi-auth-field', [
                label(classes: 'fi-auth-label', [text('Email:')]),
                input(
                  type: InputType.email,
                  classes:
                  'fi-auth-input ${_emailError != null ? 'fi-input-error' : ''}',
                  attributes: {
                    'placeholder': 'Enter your email...',
                    'autocomplete': 'email',
                  },
                  onInput: (val) {
                    _email = val.toString();
                    if (_emailError != null) {
                      setState(() => _emailError = FormValidators.email(_email));
                    }
                  },
                  events: {
                    'blur': (_) =>
                        setState(() => _emailError = FormValidators.email(_email)),
                  },
                ),
                if (_emailError != null)
                  span(classes: 'fi-field-error', [text(_emailError!)]),
              ]),

              div(classes: 'fi-auth-field', [
                label(classes: 'fi-auth-label', [text('Password:')]),
                div(classes: 'fi-pass-wrap', [
                  input(
                    type: _showPassword ? InputType.text : InputType.password,
                    classes:
                    'fi-auth-input ${_passwordError != null ? 'fi-input-error' : ''}',
                    attributes: {
                      'placeholder': 'Enter your password...',
                      'autocomplete': 'current-password',
                    },
                    onInput: (val) {
                      _password = val.toString();
                      if (_passwordError != null) {
                        setState(() => _passwordError =
                            FormValidators.password(_password, isLogin: true));
                      }
                    },
                    events: {
                      'blur': (_) => setState(() => _passwordError =
                          FormValidators.password(_password, isLogin: true)),
                    },
                  ),
                  button(
                    type: ButtonType.button,
                    classes: 'fi-pass-toggle',
                    attributes: {'aria-label': 'Toggle password visibility'},
                    onClick: () => setState(() => _showPassword = !_showPassword),
                    [
                      span(classes: 'material-symbols-outlined', [
                        text(_showPassword ? 'visibility_off' : 'visibility'),
                      ]),
                    ],
                  ),
                ]),
                if (_passwordError != null)
                  span(classes: 'fi-field-error', [text(_passwordError!)]),
              ]),

              div(classes: 'fi-auth-submit-row', [
                button(
                  type: ButtonType.button,
                  classes: 'fi-auth-submit-btn',
                  attributes: {if (isLoading) 'disabled': 'true'},
                  onClick: _handleLogin,
                  [text(isLoading ? 'LOGGING IN...' : 'LOGIN')],
                ),
              ]),
            ]),

            div(classes: 'fi-auth-promo-panel', [
              img(
                src: '/images/reg-form.png',
                alt: 'Too much news is noise. Come to FORCE to read what makes a difference.',
                classes: 'fi-auth-promo-img',
              ),
            ]),
          ]),

          const ForceSubscribeBox(),
        ]),

        const ForceSidebar(),
      ]),

      const ForceFooter(),
    ]);
  }
}