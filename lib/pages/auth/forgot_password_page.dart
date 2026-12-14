//
//
// import 'dart:async';
// import 'package:force_india_web/components/force_footer.dart';
// import 'package:force_india_web/components/force_navbar.dart';
// import 'package:force_india_web/components/force_sidebar.dart';
// import 'package:force_india_web/components/force_subscribe_box.dart';
// import 'package:force_india_web/core/utils/form_validators.dart';
// import 'package:force_india_web/providers/auth_provider.dart';
// import 'package:jaspr/dom.dart';
// import 'package:jaspr/jaspr.dart';
// import 'package:jaspr_riverpod/jaspr_riverpod.dart';
// import 'package:jaspr_router/jaspr_router.dart';
//
// class ForgotPasswordPage extends StatefulComponent {
//   const ForgotPasswordPage({super.key});
//
//   @override
//   State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
// }
//
// class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
//   String _email = '';
//   String _otp = '';
//   String _newPassword = '';
//   String _confirmPassword = '';
//   bool _showPassword = false;
//   bool _otpSent = false;
//
//   Timer? _resendTimer;
//   int _resendSeconds = 0;
//
//   String? _emailErr;
//   String? _otpErr;
//   String? _passwordErr;
//   String? _confirmPasswordErr;
//   String? _errorMsg;
//   String? _successMsg;
//   String? _popupSuccessMessage;
//
//   @override
//   void dispose() {
//     _resendTimer?.cancel();
//     super.dispose();
//   }
//
//   String _formatTimer(int totalSeconds) {
//     final mins = (totalSeconds ~/ 60).toString().padLeft(2, '0');
//     final secs = (totalSeconds % 60).toString().padLeft(2, '0');
//     return '$mins:$secs';
//   }
//
//   void _startResendCooldown() {
//     _resendTimer?.cancel();
//     // setState(() => _resendSeconds = 30);
//     setState(() => _resendSeconds = 300); // 5 minutes
//     _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
//       if (!mounted) {
//         timer.cancel();
//         return;
//       }
//       if (_resendSeconds <= 1) {
//         timer.cancel();
//         setState(() => _resendSeconds = 0);
//       } else {
//         setState(() => _resendSeconds--);
//       }
//     });
//   }
//
//   Future<void> _handleSendResetOtp() async {
//     final eErr = FormValidators.email(_email);
//     if (eErr != null) {
//       setState(() {
//         _emailErr = eErr;
//         _errorMsg = null;
//         _successMsg = null;
//       });
//       return;
//     }
//
//     setState(() {
//       _emailErr = null;
//       _errorMsg = null;
//       _successMsg = null;
//     });
//
//     final ok = await context
//         .read(authProvider.notifier)
//         .forgetPassword(_email.trim());
//
//     if (!mounted) return;
//     final auth = context.read(authProvider);
//
//     setState(() {
//       _otpSent = ok || _otpSent;
//       _errorMsg = ok ? null : auth.errorMessage;
//       _successMsg = ok ? auth.successMessage : null;
//     });
//
//     if (ok) {
//       _startResendCooldown();
//     }
//   }
//
//   Future<void> _handleResetPassword() async {
//     final oErr = FormValidators.otp(_otp);
//     final pErr = FormValidators.password(_newPassword);
//     final cpErr = FormValidators.confirmPassword(_newPassword, _confirmPassword);
//
//     setState(() {
//       _otpErr = oErr;
//       _passwordErr = pErr;
//       _confirmPasswordErr = cpErr;
//     });
//
//     if (oErr != null || pErr != null || cpErr != null) {
//       setState(() {
//         _errorMsg = 'Please fix the highlighted errors below.';
//         _successMsg = null;
//       });
//       return;
//     }
//
//     setState(() {
//       _errorMsg = null;
//       _successMsg = null;
//     });
//
//     final ok = await context.read(authProvider.notifier).resetPassword(
//       email: _email.trim(),
//       otp: _otp.trim(),
//       newPassword: _newPassword,
//     );
//
//     if (!mounted) return;
//     final auth = context.read(authProvider);
//
//     if (ok) {
//       _resendTimer?.cancel();
//       final responseMsg =
//       (auth.successMessage != null && auth.successMessage!.trim().isNotEmpty)
//           ? auth.successMessage!
//           : 'Password reset successfully. Please login with your new password.';
//       setState(() {
//         _resendSeconds = 0;
//         _errorMsg = null;
//         _successMsg = null;
//         _popupSuccessMessage = responseMsg;
//       });
//     } else {
//       setState(() {
//         _errorMsg = auth.errorMessage;
//         _successMsg = null;
//       });
//     }
//   }
//
//   void _closePopupAndGoToLogin() {
//     setState(() => _popupSuccessMessage = null);
//     Router.of(context).push('/user-login');
//   }
//
//   @override
//   Component build(BuildContext context) {
//     final isLoading = context.watch(authProvider.select((s) => s.isLoading));
//
//     return div(classes: 'fi-page-wrap', [
//       const FiNavbar(activePath: '/forgot-password'),
//
//       div(classes: 'fi-container fi-main-layout', [
//         main_(classes: 'fi-content-col fi-auth-wrap', [
//           section(classes: 'fi-auth-card', [
//             div(classes: 'fi-auth-form-panel', [
//               h1(classes: 'fi-auth-title', [text('Reset Your Password')]),
//               // div(classes: 'fi-auth-meta-links', [
//               //   p(classes: 'fi-auth-meta-line', [
//               //     text('Don’t have an account?'),
//               //     a(href: '/user-registration', classes: 'fi-auth-meta-link', [text('Register')]),
//               //   ]),
//               //   p(classes: 'fi-auth-meta-line', [
//               //     text('Already have an account with Force India?'),
//               //     a(href: '/user-login', classes: 'fi-auth-meta-link', [text('Login')]),
//               //   ]),
//               // ]),
//
//               div(classes: 'fi-auth-meta-links', [
//                 p(classes: 'fi-auth-meta-line', [
//                   text('Don’t have an account?'),
//                   Link(
//                     to: '/user-registration',
//                     classes: 'fi-auth-meta-link',
//                     child: text('Register'),
//                   ),
//                 ]),
//                 p(classes: 'fi-auth-meta-line', [
//                   text('Already have an account with Force India?'),
//                   Link(
//                     to: '/user-login',
//                     classes: 'fi-auth-meta-link',
//                     child: text('Login'),
//                   ),
//                 ]),
//               ]),
//
//               if (_errorMsg != null)
//                 div(classes: 'fi-auth-alert error', [text(_errorMsg!)]),
//               if (_successMsg != null)
//                 div(classes: 'fi-auth-alert success', [text(_successMsg!)]),
//
//               div(classes: 'fi-auth-field', [
//                 label(classes: 'fi-auth-label', [text('Email:')]),
//                 input(
//                   type: InputType.email,
//                   value: _email,
//                   classes:
//                   'fi-auth-input ${_emailErr != null ? 'fi-input-error' : ''} ${_otpSent ? 'fi-input-readonly' : ''}',
//                   attributes: {
//                     'placeholder': 'Enter your email...',
//                     if (_otpSent) 'readonly': 'true',
//                   },
//                   onInput: (val) {
//                     _email = val.toString();
//                     if (_emailErr != null) {
//                       setState(() => _emailErr = FormValidators.email(_email));
//                     }
//                   },
//                   events: {
//                     'blur': (_) =>
//                         setState(() => _emailErr = FormValidators.email(_email)),
//                   },
//                 ),
//                 if (_emailErr != null)
//                   span(classes: 'fi-field-error', [text(_emailErr!)]),
//               ]),
//
//               if (_otpSent) ...[
//                 div(classes: 'fi-auth-field', [
//                   label(classes: 'fi-auth-label', [text('OTP:')]),
//                   input(
//                     type: InputType.text,
//                     value: _otp,
//                     classes:
//                     'fi-auth-input ${_otpErr != null ? 'fi-input-error' : ''}',
//                     attributes: {
//                       'placeholder': 'Enter 6-digit OTP...',
//                       'maxlength': '6',
//                       'inputmode': 'numeric',
//                     },
//                     onInput: (val) {
//                       _otp = val.toString();
//                       if (_otpErr != null) {
//                         setState(() => _otpErr = FormValidators.otp(_otp));
//                       }
//                     },
//                     events: {
//                       'blur': (_) =>
//                           setState(() => _otpErr = FormValidators.otp(_otp)),
//                     },
//                   ),
//                   if (_otpErr != null)
//                     span(classes: 'fi-field-error', [text(_otpErr!)]),
//                 ]),
//
//                 div(classes: 'fi-auth-field', [
//                   label(classes: 'fi-auth-label', [text('New Password:')]),
//                   div(classes: 'fi-pass-wrap', [
//                     input(
//                       type: _showPassword ? InputType.text : InputType.password,
//                       value: _newPassword,
//                       classes:
//                       'fi-auth-input ${_passwordErr != null ? 'fi-input-error' : ''}',
//                       attributes: {'placeholder': 'Min 6 characters...'},
//                       onInput: (val) {
//                         _newPassword = val.toString();
//                         if (_passwordErr != null) {
//                           setState(() => _passwordErr =
//                               FormValidators.password(_newPassword));
//                         }
//                         if (_confirmPassword.isNotEmpty) {
//                           setState(() => _confirmPasswordErr =
//                               FormValidators.confirmPassword(
//                                   _newPassword, _confirmPassword));
//                         }
//                       },
//                       events: {
//                         'blur': (_) => setState(() => _passwordErr =
//                             FormValidators.password(_newPassword)),
//                       },
//                     ),
//                     button(
//                       type: ButtonType.button,
//                       classes: 'fi-pass-toggle',
//                       onClick: () =>
//                           setState(() => _showPassword = !_showPassword),
//                       [
//                         span(classes: 'material-symbols-outlined', [
//                           text(_showPassword ? 'visibility_off' : 'visibility'),
//                         ]),
//                       ],
//                     ),
//                   ]),
//                   if (_passwordErr != null)
//                     span(classes: 'fi-field-error', [text(_passwordErr!)]),
//                 ]),
//
//                 div(classes: 'fi-auth-field', [
//                   label(classes: 'fi-auth-label', [text('Confirm New Password:')]),
//                   input(
//                     type: _showPassword ? InputType.text : InputType.password,
//                     value: _confirmPassword,
//                     classes:
//                     'fi-auth-input ${_confirmPasswordErr != null ? 'fi-input-error' : ''}',
//                     attributes: {'placeholder': 'Re-enter new password...'},
//                     onInput: (val) {
//                       _confirmPassword = val.toString();
//                       setState(() => _confirmPasswordErr =
//                           FormValidators.confirmPassword(
//                               _newPassword, _confirmPassword));
//                     },
//                     events: {
//                       'blur': (_) => setState(() => _confirmPasswordErr =
//                           FormValidators.confirmPassword(
//                               _newPassword, _confirmPassword)),
//                     },
//                   ),
//                   if (_confirmPasswordErr != null)
//                     span(classes: 'fi-field-error', [text(_confirmPasswordErr!)]),
//                 ]),
//
//                 div(
//                   attributes: {'style': 'text-align:right;margin-bottom:0.6rem;'},
//                   [
//                     button(
//                       type: ButtonType.button,
//                       attributes: {
//                         'style':
//                         'background:none;border:none;color:#9E1C1C;font-size:0.75rem;font-weight:600;cursor:pointer;text-decoration:underline;',
//                         if (isLoading || _resendSeconds > 0) 'disabled': 'true',
//                       },
//                       onClick: _handleSendResetOtp,
//                       [
//                         text(
//                           _resendSeconds > 0
//                               ? 'Resend OTP in ${_formatTimer(_resendSeconds)}'
//                               : 'Resend OTP',
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ],
//
//               div(classes: 'fi-auth-submit-row', [
//                 button(
//                   type: ButtonType.button,
//                   classes: 'fi-auth-submit-btn',
//                   attributes: {if (isLoading) 'disabled': 'true'},
//                   onClick:
//                   _otpSent ? _handleResetPassword : _handleSendResetOtp,
//                   [
//                     text(
//                       isLoading
//                           ? 'PLEASE WAIT...'
//                           : (_otpSent ? 'UPDATE PASSWORD' : 'Reset'),
//                     ),
//                   ],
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
//           ]),
//
//           const ForceSubscribeBox(),
//         ]),
//
//         const ForceSidebar(),
//       ]),
//
//       const ForceFooter(),
//
//       // Success Popup Modal after Password Reset
//       if (_popupSuccessMessage != null)
//         div(classes: 'fi-modal-backdrop', [
//           div(classes: 'fi-modal-box', [
//             span(classes: 'material-symbols-outlined fi-modal-icon', [
//               text('check_circle'),
//             ]),
//             h2(classes: 'fi-modal-title', [text('Password Reset Successful')]),
//             p(classes: 'fi-modal-msg', [text(_popupSuccessMessage!)]),
//             button(
//               type: ButtonType.button,
//               classes: 'fi-modal-btn',
//               onClick: _closePopupAndGoToLogin,
//               [text('GO TO LOGIN')],
//             ),
//           ]),
//         ]),
//     ]);
//   }
// }

import 'dart:async';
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

class ForgotPasswordPage extends StatefulComponent {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  String _email = '';
  String _otp = '';
  String _newPassword = '';
  String _confirmPassword = '';
  bool _showPassword = false;
  bool _otpSent = false;

  Timer? _resendTimer;
  int _resendSeconds = 0;

  String? _emailErr;
  String? _otpErr;
  String? _passwordErr;
  String? _confirmPasswordErr;
  String? _errorMsg;
  String? _successMsg;
  String? _popupSuccessMessage;

  @override
  void dispose() {
    _resendTimer?.cancel();
    super.dispose();
  }

  String _formatTimer(int totalSeconds) {
    final mins = (totalSeconds ~/ 60).toString().padLeft(2, '0');
    final secs = (totalSeconds % 60).toString().padLeft(2, '0');
    return '$mins:$secs';
  }

  void _startResendCooldown() {
    _resendTimer?.cancel();
    // setState(() => _resendSeconds = 30);
    setState(() => _resendSeconds = 300); // 5 minutes
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_resendSeconds <= 1) {
        timer.cancel();
        setState(() => _resendSeconds = 0);
      } else {
        setState(() => _resendSeconds--);
      }
    });
  }

  Future<void> _handleSendResetOtp() async {
    final eErr = FormValidators.email(_email);
    if (eErr != null) {
      setState(() {
        _emailErr = eErr;
        _errorMsg = null;
        _successMsg = null;
      });
      return;
    }

    setState(() {
      _emailErr = null;
      _errorMsg = null;
      _successMsg = null;
    });

    try {
      final ok = await context
          .read(authProvider.notifier)
          .forgetPassword(_email.trim());

      if (!mounted) return;
      final auth = context.read(authProvider);

      setState(() {
        _otpSent = ok || _otpSent;
        _errorMsg = ok ? null : auth.errorMessage;
        _successMsg = ok ? auth.successMessage : null;
      });

      if (ok && mounted) {
        _startResendCooldown();
      }
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _errorMsg = 'Unable to send reset OTP right now. Please try again.';
        _successMsg = null;
      });
    }
  }

  Future<void> _handleResetPassword() async {
    final oErr = FormValidators.otp(_otp);
    final pErr = FormValidators.password(_newPassword);
    final cpErr = FormValidators.confirmPassword(_newPassword, _confirmPassword);

    if (oErr != null || pErr != null || cpErr != null) {
      setState(() {
        _otpErr = oErr;
        _passwordErr = pErr;
        _confirmPasswordErr = cpErr;
        _errorMsg = 'Please fix the highlighted errors below.';
        _successMsg = null;
      });
      return;
    }

    setState(() {
      _otpErr = null;
      _passwordErr = null;
      _confirmPasswordErr = null;
      _errorMsg = null;
      _successMsg = null;
    });

    try {
      final ok = await context.read(authProvider.notifier).resetPassword(
        email: _email.trim(),
        otp: _otp.trim(),
        newPassword: _newPassword,
      );

      if (!mounted) return;
      final auth = context.read(authProvider);

      if (ok) {
        _resendTimer?.cancel();
        final responseMsg =
        (auth.successMessage != null && auth.successMessage!.trim().isNotEmpty)
            ? auth.successMessage!
            : 'Password reset successfully. Please login with your new password.';
        setState(() {
          _resendSeconds = 0;
          _errorMsg = null;
          _successMsg = null;
          _popupSuccessMessage = responseMsg;
        });
      } else {
        setState(() {
          _errorMsg = auth.errorMessage;
          _successMsg = null;
        });
      }
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _errorMsg = 'Unable to reset password right now. Please try again.';
        _successMsg = null;
      });
    }
  }

  void _closePopupAndGoToLogin() {
    setState(() => _popupSuccessMessage = null);
    Router.of(context).push('/user-login');
  }

  @override
  Component build(BuildContext context) {
    final isLoading = context.watch(authProvider.select((s) => s.isLoading));

    return div(classes: 'fi-page-wrap', [
      const FiNavbar(activePath: '/forgot-password'),

      div(classes: 'fi-container fi-main-layout', [
        main_(classes: 'fi-content-col fi-auth-wrap', [
          section(classes: 'fi-auth-card', [
            div(classes: 'fi-auth-form-panel', [
              h1(classes: 'fi-auth-title', [text('Reset Your Password')]),
              // div(classes: 'fi-auth-meta-links', [
              //   p(classes: 'fi-auth-meta-line', [
              //     text('Don’t have an account?'),
              //     a(href: '/user-registration', classes: 'fi-auth-meta-link', [text('Register')]),
              //   ]),
              //   p(classes: 'fi-auth-meta-line', [
              //     text('Already have an account with Force India?'),
              //     a(href: '/user-login', classes: 'fi-auth-meta-link', [text('Login')]),
              //   ]),
              // ]),

              div(classes: 'fi-auth-meta-links', [
                p(classes: 'fi-auth-meta-line', [
                  text('Don’t have an account?'),
                  Link(
                    to: '/user-registration',
                    classes: 'fi-auth-meta-link',
                    child: text('Register'),
                  ),
                ]),
                p(classes: 'fi-auth-meta-line', [
                  text('Already have an account with Force India?'),
                  Link(
                    to: '/user-login',
                    classes: 'fi-auth-meta-link',
                    child: text('Login'),
                  ),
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
                  value: _email,
                  classes:
                  'fi-auth-input ${_emailErr != null ? 'fi-input-error' : ''} ${_otpSent ? 'fi-input-readonly' : ''}',
                  attributes: {
                    'placeholder': 'Enter your email...',
                    if (_otpSent) 'readonly': 'true',
                  },
                  onInput: (val) {
                    _email = val.toString();
                    if (_emailErr != null) {
                      setState(() => _emailErr = FormValidators.email(_email));
                    }
                  },
                  events: {
                    'blur': (_) =>
                        setState(() => _emailErr = FormValidators.email(_email)),
                  },
                ),
                if (_emailErr != null)
                  span(classes: 'fi-field-error', [text(_emailErr!)]),
              ]),

              if (_otpSent) ...[
                div(classes: 'fi-auth-field', [
                  label(classes: 'fi-auth-label', [text('OTP:')]),
                  input(
                    type: InputType.text,
                    value: _otp,
                    classes:
                    'fi-auth-input ${_otpErr != null ? 'fi-input-error' : ''}',
                    attributes: {
                      'placeholder': 'Enter 6-digit OTP...',
                      'maxlength': '6',
                      'inputmode': 'numeric',
                    },
                    onInput: (val) {
                      _otp = val.toString();
                      if (_otpErr != null) {
                        setState(() => _otpErr = FormValidators.otp(_otp));
                      }
                    },
                    events: {
                      'blur': (_) =>
                          setState(() => _otpErr = FormValidators.otp(_otp)),
                    },
                  ),
                  if (_otpErr != null)
                    span(classes: 'fi-field-error', [text(_otpErr!)]),
                ]),

                div(classes: 'fi-auth-field', [
                  label(classes: 'fi-auth-label', [text('New Password:')]),
                  div(classes: 'fi-pass-wrap', [
                    input(
                      type: _showPassword ? InputType.text : InputType.password,
                      value: _newPassword,
                      classes:
                      'fi-auth-input ${_passwordErr != null ? 'fi-input-error' : ''}',
                      attributes: {'placeholder': 'Min 6 characters...'},
                      onInput: (val) {
                        _newPassword = val.toString();
                        if (_passwordErr != null) {
                          setState(() => _passwordErr =
                              FormValidators.password(_newPassword));
                        }
                        if (_confirmPassword.isNotEmpty) {
                          setState(() => _confirmPasswordErr =
                              FormValidators.confirmPassword(
                                  _newPassword, _confirmPassword));
                        }
                      },
                      events: {
                        'blur': (_) => setState(() => _passwordErr =
                            FormValidators.password(_newPassword)),
                      },
                    ),
                    button(
                      type: ButtonType.button,
                      classes: 'fi-pass-toggle',
                      onClick: () =>
                          setState(() => _showPassword = !_showPassword),
                      [
                        span(classes: 'material-symbols-outlined', [
                          text(_showPassword ? 'visibility_off' : 'visibility'),
                        ]),
                      ],
                    ),
                  ]),
                  if (_passwordErr != null)
                    span(classes: 'fi-field-error', [text(_passwordErr!)]),
                ]),

                div(classes: 'fi-auth-field', [
                  label(classes: 'fi-auth-label', [text('Confirm New Password:')]),
                  input(
                    type: _showPassword ? InputType.text : InputType.password,
                    value: _confirmPassword,
                    classes:
                    'fi-auth-input ${_confirmPasswordErr != null ? 'fi-input-error' : ''}',
                    attributes: {'placeholder': 'Re-enter new password...'},
                    onInput: (val) {
                      _confirmPassword = val.toString();
                      setState(() => _confirmPasswordErr =
                          FormValidators.confirmPassword(
                              _newPassword, _confirmPassword));
                    },
                    events: {
                      'blur': (_) => setState(() => _confirmPasswordErr =
                          FormValidators.confirmPassword(
                              _newPassword, _confirmPassword)),
                    },
                  ),
                  if (_confirmPasswordErr != null)
                    span(classes: 'fi-field-error', [text(_confirmPasswordErr!)]),
                ]),

                div(
                  attributes: {'style': 'text-align:right;margin-bottom:0.6rem;'},
                  [
                    button(
                      type: ButtonType.button,
                      attributes: {
                        'style':
                        'background:none;border:none;color:#9E1C1C;font-size:0.75rem;font-weight:600;cursor:pointer;text-decoration:underline;',
                        if (isLoading || _resendSeconds > 0) 'disabled': 'true',
                      },
                      onClick: _handleSendResetOtp,
                      [
                        text(
                          _resendSeconds > 0
                              ? 'Resend OTP in ${_formatTimer(_resendSeconds)}'
                              : 'Resend OTP',
                        ),
                      ],
                    ),
                  ],
                ),
              ],

              div(classes: 'fi-auth-submit-row', [
                button(
                  type: ButtonType.button,
                  classes: 'fi-auth-submit-btn',
                  attributes: {if (isLoading) 'disabled': 'true'},
                  onClick:
                  _otpSent ? _handleResetPassword : _handleSendResetOtp,
                  [
                    text(
                      isLoading
                          ? 'PLEASE WAIT...'
                          : (_otpSent ? 'UPDATE PASSWORD' : 'Reset'),
                    ),
                  ],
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

      // Success Popup Modal after Password Reset
      if (_popupSuccessMessage != null)
        div(classes: 'fi-modal-backdrop', [
          div(classes: 'fi-modal-box', [
            span(classes: 'material-symbols-outlined fi-modal-icon', [
              text('check_circle'),
            ]),
            h2(classes: 'fi-modal-title', [text('Password Reset Successful')]),
            p(classes: 'fi-modal-msg', [text(_popupSuccessMessage!)]),
            button(
              type: ButtonType.button,
              classes: 'fi-modal-btn',
              onClick: _closePopupAndGoToLogin,
              [text('GO TO LOGIN')],
            ),
          ]),
        ]),
    ]);
  }
}