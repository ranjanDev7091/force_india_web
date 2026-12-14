// import 'package:force_india_web/components/force_footer.dart';
// import 'package:force_india_web/components/force_navbar.dart';
// import 'package:force_india_web/components/force_sidebar.dart';
// import 'package:force_india_web/components/force_subscribe_box.dart';
// import 'package:jaspr/dom.dart';
// import 'package:jaspr/jaspr.dart';
//
// class RegisterPage extends StatelessComponent {
//   const RegisterPage({super.key});
//
//   @override
//   Component build(BuildContext context) {
//     return div(classes: 'fi-page-wrap', [
//       const FiNavbar(activePath: '/user-registration'),
//
//       div(classes: 'fi-container fi-main-layout', [
//         main_(classes: 'fi-content-col fi-auth-wrap', [
//           // Split Auth Card
//           section(classes: 'fi-auth-card', [
//             div(classes: 'fi-auth-form-panel', [
//               h1(classes: 'fi-auth-title', [text('Sign up your account')]),
//               div(classes: 'fi-auth-meta-links', [
//                 p(classes: 'fi-auth-meta-line', [
//                   text('Already have an account with Force India?'),
//                   a(href: '/user-login', classes: 'fi-auth-meta-link', [text('Login')]),
//                 ]),
//                 p(classes: 'fi-auth-meta-line', [
//                   text('Forgot your password ?'),
//                   a(href: '/forgot-password', classes: 'fi-auth-meta-link', [text('Forgot Password')]),
//                 ]),
//               ]),
//
//               div(classes: 'fi-auth-grid-2', [
//                 // First Name & Last Name
//                 div(classes: 'fi-auth-field', [
//                   label(classes: 'fi-auth-label', [text('First Name :')]),
//                   input(
//                     type: InputType.text,
//                     classes: 'fi-auth-input',
//                     attributes: {'placeholder': 'Enter your name...'},
//                   ),
//                 ]),
//                 div(classes: 'fi-auth-field', [
//                   label(classes: 'fi-auth-label', [text('Last Name :')]),
//                   input(
//                     type: InputType.text,
//                     classes: 'fi-auth-input',
//                     attributes: {'placeholder': 'Enter your name...'},
//                   ),
//                 ]),
//
//                 // Email Id & Send OTP
//                 div(classes: 'fi-auth-field', [
//                   label(classes: 'fi-auth-label', [text('Email Id :')]),
//                   input(
//                     type: InputType.email,
//                     classes: 'fi-auth-input',
//                     attributes: {'placeholder': 'info@xyz.com'},
//                   ),
//                 ]),
//                 div(classes: 'fi-auth-otp-wrap', [
//                   button(
//                     type: ButtonType.button,
//                     classes: 'fi-auth-otp-btn',
//                     [text('SEND OTP')],
//                   ),
//                 ]),
//
//                 // Empty spacer on left + Mobile No on right (Matches Video 00:02)
//                 div([]),
//                 div(classes: 'fi-auth-field', [
//                   label(classes: 'fi-auth-label', [text('Mobile No. :')]),
//                   input(
//                     type: InputType.tel,
//                     classes: 'fi-auth-input',
//                     attributes: {'placeholder': '+91 - 9876543210'},
//                   ),
//                 ]),
//
//                 // Password & Confirm Password
//                 div(classes: 'fi-auth-field', [
//                   label(classes: 'fi-auth-label', [text('Password :')]),
//                   input(
//                     type: InputType.password,
//                     classes: 'fi-auth-input',
//                     attributes: {'placeholder': 'xxxxxxxx'},
//                   ),
//                 ]),
//                 div(classes: 'fi-auth-field', [
//                   label(classes: 'fi-auth-label', [text('Confirm Password :')]),
//                   input(
//                     type: InputType.password,
//                     classes: 'fi-auth-input',
//                     attributes: {'placeholder': 'xxxxxxxx'},
//                   ),
//                 ]),
//
//                 // Address (Full Width)
//                 div(classes: 'fi-auth-field full-span', [
//                   label(classes: 'fi-auth-label', [text('Address :')]),
//                   input(
//                     type: InputType.text,
//                     classes: 'fi-auth-input',
//                     attributes: {'placeholder': 'Enter your address...'},
//                   ),
//                 ]),
//
//                 // Profile Picture (Full Width)
//                 div(classes: 'fi-auth-field full-span', [
//                   label(classes: 'fi-auth-label', [text('Profile Picture:')]),
//                   div(classes: 'fi-auth-file-wrap', [
//                     input(
//                       type: InputType.file,
//                       classes: 'fi-auth-file-input',
//                     ),
//                   ]),
//                 ]),
//               ]),
//
//               div(classes: 'fi-auth-submit-row', [
//                 button(
//                   type: ButtonType.button,
//                   classes: 'fi-auth-submit-btn',
//                   [text('REGISTER')],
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
//           // Black Notice Banner (Matches Video 00:04 & 00:21)
//           div(classes: 'fi-auth-notice-strip', [
//             text('Please bear with us for a few days. We are making ourselves better'),
//           ]),
//
//           // Global Subscribe To Force Box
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

import 'dart:async';
import 'dart:typed_data';
import 'package:force_india_web/components/force_footer.dart';
import 'package:force_india_web/components/force_navbar.dart';
import 'package:force_india_web/components/force_sidebar.dart';
import 'package:force_india_web/components/force_subscribe_box.dart';
import 'package:force_india_web/core/utils/form_validators.dart';
import 'package:force_india_web/core/utils/web_file_picker.dart';
import 'package:force_india_web/providers/auth_provider.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_riverpod/jaspr_riverpod.dart';
import 'package:jaspr_router/jaspr_router.dart';

class RegisterPage extends StatefulComponent {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  String _firstName = '';
  String _lastName = '';
  String _email = '';
  String _otp = '';
  String _phone = '';
  String _password = '';
  String _confirmPassword = '';
  String _address = '';

  bool _showPassword = false;
  bool _showConfirmPassword = false;

  Uint8List? _profilePicBytes;
  String? _profilePicName;

  bool _otpSent = false;
  bool _emailVerified = false;

  // Resend OTP cooldown timer
  Timer? _resendTimer;
  int _resendSeconds = 0;

  // Field-level errors
  String? _firstNameErr;
  String? _lastNameErr;
  String? _emailErr;
  String? _otpErr;
  String? _phoneErr;
  String? _passwordErr;
  String? _confirmPasswordErr;
  String? _addressErr;
  // String? _fileErr;

  String? _errorMsg;
  String? _successMsg;
  String? _popupSuccessMessage;

  @override
  void dispose() {
    _resendTimer?.cancel();
    super.dispose();
  }

  void _startResendCooldown() {
    _resendTimer?.cancel();
    // setState(() => _resendSeconds = 30);
    setState(() => _resendSeconds = 60);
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

  Future<void> _handleSendOtp() async {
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

    final ok = await context
        .read(authProvider.notifier)
        .sendEmailOtp(_email.trim());

    if (!mounted) return;
    final auth = context.read(authProvider);

    setState(() {
      _otpSent = ok || _otpSent;
      _errorMsg = ok ? null : auth.errorMessage;
      _successMsg = ok ? auth.successMessage : null;
    });

    if (ok) {
      _startResendCooldown();
    }
  }

  Future<void> _handleVerifyOtp() async {
    final oErr = FormValidators.otp(_otp);
    if (oErr != null) {
      setState(() {
        _otpErr = oErr;
        _errorMsg = null;
        _successMsg = null;
      });
      return;
    }

    setState(() {
      _otpErr = null;
      _errorMsg = null;
      _successMsg = null;
    });

    final ok =
    await context.read(authProvider.notifier).verifyOtp(_otp.trim());

    if (!mounted) return;
    final auth = context.read(authProvider);

    setState(() {
      _emailVerified = ok;
      if (ok) {
        _email = _email.trim();
        _emailErr = null;
        _resendTimer?.cancel();
        _resendSeconds = 0;
      }
      _errorMsg = ok ? null : auth.errorMessage;
      _successMsg = ok ? auth.successMessage : null;
    });
  }

  Future<void> _handlePickFile(dynamic event) async {
    final picked = await readPickedFile(event);
    if (!mounted || picked == null) return;

    setState(() {
      _profilePicBytes = picked.bytes;
      _profilePicName = picked.name;
    });
  }

  bool _validateAllFields() {
    final fnErr = FormValidators.name(_firstName, label: 'First name');
    final lnErr = FormValidators.name(_lastName, label: 'Last name');
    final emErr = FormValidators.email(_email);
    final phErr = FormValidators.phone(_phone);
    final pwErr = FormValidators.password(_password);
    final cpErr = FormValidators.confirmPassword(_password, _confirmPassword);
    final adErr = FormValidators.address(_address);

    setState(() {
      _firstNameErr = fnErr;
      _lastNameErr = lnErr;
      _emailErr = emErr;
      _phoneErr = phErr;
      _passwordErr = pwErr;
      _confirmPasswordErr = cpErr;
      _addressErr = adErr;
    });

    return fnErr == null &&
        lnErr == null &&
        emErr == null &&
        phErr == null &&
        pwErr == null &&
        cpErr == null &&
        adErr == null;
  }

  Future<void> _handleRegister() async {
    final isValid = _validateAllFields();
    if (!isValid) {
      setState(() {
        _errorMsg = 'Please fix the highlighted errors before registering.';
        _successMsg = null;
      });
      return;
    }

    if (!_emailVerified) {
      setState(() {
        _emailErr = 'Please verify your email via OTP first.';
        _errorMsg = 'Please verify your email via OTP before registering.';
        _successMsg = null;
      });
      return;
    }

    setState(() {
      _errorMsg = null;
      _successMsg = null;
    });

    final ok = await context.read(authProvider.notifier).register(
      firstName: _firstName.trim(),
      lastName: _lastName.trim(),
      phone: _phone.trim(),
      email: _email.trim(),
      password: _password,
      confirmPassword: _confirmPassword,
      address: _address.trim(),
      profilePicBytes: _profilePicBytes,
      profilePicName: _profilePicName,
    );

    if (!mounted) return;
    final auth = context.read(authProvider);

    // setState(() {
    //   _errorMsg = ok ? null : auth.errorMessage;
    //   _successMsg = ok ? auth.successMessage : null;
    // });
    //
    // if (ok) {
    //   Router.of(context).push('/user-login');
    // }

    if (ok) {
      _resendTimer?.cancel();
      final responseMsg =
      (auth.successMessage != null && auth.successMessage!.trim().isNotEmpty)
          ? auth.successMessage!
          : 'Your account has been registered successfully. Please login to continue.';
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
  }

  void _closePopupAndGoToLogin() {
    setState(() => _popupSuccessMessage = null);
    Router.of(context).push('/user-login');
  }

  @override
  Component build(BuildContext context) {
    final isLoading = context.watch(authProvider.select((s) => s.isLoading));
    final otpBtnDisabled = isLoading || _emailVerified || _resendSeconds > 0;

    return div(classes: 'fi-page-wrap', [
      const FiNavbar(activePath: '/user-registration'),

      div(classes: 'fi-container fi-main-layout', [
        main_(classes: 'fi-content-col fi-auth-wrap', [
          section(classes: 'fi-auth-card', [
            div(classes: 'fi-auth-form-panel', [
              h1(classes: 'fi-auth-title', [text('Sign up your account')]),
              div(classes: 'fi-auth-meta-links', [
                p(classes: 'fi-auth-meta-line', [
                  text('Already have an account with Force India?'),
                  a(href: '/user-login', classes: 'fi-auth-meta-link', [text('Login')]),
                ]),
                p(classes: 'fi-auth-meta-line', [
                  text('Forgot your password ?'),
                  a(href: '/forgot-password', classes: 'fi-auth-meta-link', [text('Forgot Password')]),
                ]),
              ]),

              // Fixed alert container so grid index never shifts on rebuild
              div(key: const Key('fi-reg-alerts'), [
                if (_errorMsg != null)
                  div(classes: 'fi-auth-alert error', [text(_errorMsg!)]),
                if (_successMsg != null)
                  div(classes: 'fi-auth-alert success', [text(_successMsg!)]),
              ]),

              div(key: const Key('fi-reg-grid'), classes: 'fi-auth-grid-2', [
                // First Name
                div(classes: 'fi-auth-field', [
                  label(classes: 'fi-auth-label', [text('First Name :')]),
                  input(
                    type: InputType.text,
                    value: _firstName,
                    classes:
                    'fi-auth-input ${_firstNameErr != null ? 'fi-input-error' : ''}',
                    attributes: {'placeholder': 'Enter your name...'},
                    onInput: (val) {
                      _firstName = val.toString();
                      if (_firstNameErr != null) {
                        setState(() => _firstNameErr =
                            FormValidators.name(_firstName, label: 'First name'));
                      }
                    },
                    events: {
                      'blur': (_) => setState(() => _firstNameErr =
                          FormValidators.name(_firstName, label: 'First name')),
                    },
                  ),
                  if (_firstNameErr != null)
                    span(classes: 'fi-field-error', [text(_firstNameErr!)]),
                ]),

                // Last Name
                div(classes: 'fi-auth-field', [
                  label(classes: 'fi-auth-label', [text('Last Name :')]),
                  input(
                    type: InputType.text,
                    value: _lastName,
                    classes:
                    'fi-auth-input ${_lastNameErr != null ? 'fi-input-error' : ''}',
                    attributes: {'placeholder': 'Enter your name...'},
                    onInput: (val) {
                      _lastName = val.toString();
                      if (_lastNameErr != null) {
                        setState(() => _lastNameErr =
                            FormValidators.name(_lastName, label: 'Last name'));
                      }
                    },
                    events: {
                      'blur': (_) => setState(() => _lastNameErr =
                          FormValidators.name(_lastName, label: 'Last name')),
                    },
                  ),
                  if (_lastNameErr != null)
                    span(classes: 'fi-field-error', [text(_lastNameErr!)]),
                ]),

                // Email Id
                // Email Id
                div(classes: 'fi-auth-field', [
                  label(classes: 'fi-auth-label', [text('Email Id :')]),
                  input(
                    type: InputType.email,
                    value: _email,
                    classes:
                    'fi-auth-input ${_emailErr != null ? 'fi-input-error' : (_emailVerified ? 'fi-input-valid fi-input-readonly' : '')}',
                    attributes: {
                      'placeholder': 'info@xyz.com',
                      if (_emailVerified) 'readonly': 'true',
                      if (_emailVerified) 'disabled': 'true',
                      if (_emailVerified) 'tabindex': '-1',
                    },
                    onInput: (val) {
                      if (_emailVerified) return;
                      _email = val.toString();
                      if (_emailErr != null) {
                        setState(() => _emailErr = FormValidators.email(_email));
                      }
                    },
                    events: {
                      'blur': (_) {
                        if (_emailVerified) return;
                        setState(() => _emailErr = FormValidators.email(_email));
                      },
                    },
                  ),
                  if (_emailErr != null)
                    span(classes: 'fi-field-error', [text(_emailErr!)])
                  else if (_emailVerified)
                    span(classes: 'fi-field-hint', [
                      text('Email verified & locked ✓'),
                    ]),
                ]),

                // Send / Resend OTP button
                div(classes: 'fi-auth-otp-wrap', [
                  button(
                    type: ButtonType.button,
                    classes: 'fi-auth-otp-btn',
                    attributes: {if (otpBtnDisabled) 'disabled': 'true'},
                    onClick: _handleSendOtp,
                    [
                      text(
                        _emailVerified
                            ? 'VERIFIED ✓'
                            : (_resendSeconds > 0
                            ? 'RESEND (${_resendSeconds}s)'
                            : (_otpSent ? 'RESEND OTP' : 'SEND OTP')),
                      ),
                    ],
                  ),
                ]),

                // OTP input slot (visible after Send OTP until verified)
                if (_otpSent && !_emailVerified)
                  div(key: const Key('fi-reg-otp-slot'), classes: 'fi-auth-field', [
                    label(classes: 'fi-auth-label', [text('Enter OTP :')]),
                    div(
                      attributes: {
                        'style': 'display:flex;gap:0.4rem;align-items:center;',
                      },
                      [
                        input(
                          type: InputType.text,
                          value: _otp,
                          classes:
                          'fi-auth-input ${_otpErr != null ? 'fi-input-error' : ''}',
                          attributes: {
                            'placeholder': '6-digit OTP',
                            'maxlength': '6',
                            'inputmode': 'numeric',
                          },
                          onInput: (val) {
                            _otp = val.toString();
                            if (_otpErr != null) {
                              setState(() => _otpErr = FormValidators.otp(_otp));
                            }
                          },
                        ),
                        button(
                          type: ButtonType.button,
                          classes: 'fi-auth-otp-btn',
                          attributes: {if (isLoading) 'disabled': 'true'},
                          onClick: _handleVerifyOtp,
                          [text('VERIFY')],
                        ),
                      ],
                    ),
                    if (_otpErr != null)
                      span(classes: 'fi-field-error', [text(_otpErr!)]),
                  ])
                else
                  div(key: const Key('fi-reg-otp-empty'), []),

                // Mobile No
                div(classes: 'fi-auth-field', [
                  label(classes: 'fi-auth-label', [text('Mobile No. :')]),
                  input(
                    type: InputType.tel,
                    value: _phone,
                    classes:
                    'fi-auth-input ${_phoneErr != null ? 'fi-input-error' : ''}',
                    attributes: {'placeholder': '+91 - 9876543210'},
                    onInput: (val) {
                      _phone = val.toString();
                      if (_phoneErr != null) {
                        setState(() => _phoneErr = FormValidators.phone(_phone));
                      }
                    },
                    events: {
                      'blur': (_) =>
                          setState(() => _phoneErr = FormValidators.phone(_phone)),
                    },
                  ),
                  if (_phoneErr != null)
                    span(classes: 'fi-field-error', [text(_phoneErr!)]),
                ]),

                // Password
                div(classes: 'fi-auth-field', [
                  label(classes: 'fi-auth-label', [text('Password :')]),
                  div(classes: 'fi-pass-wrap', [
                    input(
                      type: _showPassword ? InputType.text : InputType.password,
                      value: _password,
                      classes:
                      'fi-auth-input ${_passwordErr != null ? 'fi-input-error' : ''}',
                      attributes: {'placeholder': 'Min 6 characters'},
                      onInput: (val) {
                        _password = val.toString();
                        if (_passwordErr != null) {
                          setState(() =>
                          _passwordErr = FormValidators.password(_password));
                        }
                        if (_confirmPassword.isNotEmpty) {
                          setState(() => _confirmPasswordErr =
                              FormValidators.confirmPassword(
                                  _password, _confirmPassword));
                        }
                      },
                      events: {
                        'blur': (_) => setState(() =>
                        _passwordErr = FormValidators.password(_password)),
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

                // Confirm Password
                div(classes: 'fi-auth-field', [
                  label(classes: 'fi-auth-label', [text('Confirm Password :')]),
                  div(classes: 'fi-pass-wrap', [
                    input(
                      type: _showConfirmPassword
                          ? InputType.text
                          : InputType.password,
                      value: _confirmPassword,
                      classes:
                      'fi-auth-input ${_confirmPasswordErr != null ? 'fi-input-error' : ''}',
                      attributes: {'placeholder': 'Re-enter password'},
                      onInput: (val) {
                        _confirmPassword = val.toString();
                        setState(() => _confirmPasswordErr =
                            FormValidators.confirmPassword(
                                _password, _confirmPassword));
                      },
                      events: {
                        'blur': (_) => setState(() => _confirmPasswordErr =
                            FormValidators.confirmPassword(
                                _password, _confirmPassword)),
                      },
                    ),
                    button(
                      type: ButtonType.button,
                      classes: 'fi-pass-toggle',
                      onClick: () => setState(
                              () => _showConfirmPassword = !_showConfirmPassword),
                      [
                        span(classes: 'material-symbols-outlined', [
                          text(_showConfirmPassword
                              ? 'visibility_off'
                              : 'visibility'),
                        ]),
                      ],
                    ),
                  ]),
                  if (_confirmPasswordErr != null)
                    span(classes: 'fi-field-error', [text(_confirmPasswordErr!)]),
                ]),

                // Address (Full Width)
                div(classes: 'fi-auth-field full-span', [
                  label(classes: 'fi-auth-label', [text('Address :')]),
                  input(
                    type: InputType.text,
                    value: _address,
                    classes:
                    'fi-auth-input ${_addressErr != null ? 'fi-input-error' : ''}',
                    attributes: {'placeholder': 'Enter your address...'},
                    onInput: (val) {
                      _address = val.toString();
                      if (_addressErr != null) {
                        setState(
                                () => _addressErr = FormValidators.address(_address));
                      }
                    },
                    events: {
                      'blur': (_) => setState(
                              () => _addressErr = FormValidators.address(_address)),
                    },
                  ),
                  if (_addressErr != null)
                    span(classes: 'fi-field-error', [text(_addressErr!)]),
                ]),

                // Profile Picture (Full Width)
                div(classes: 'fi-auth-field full-span', [
                  label(classes: 'fi-auth-label', [text('Profile Picture:')]),
                  div(classes: 'fi-auth-file-wrap', [
                    input(
                      type: InputType.file,
                      classes: 'fi-auth-file-input',
                      events: {'change': _handlePickFile},
                    ),
                  ]),
                  if (_profilePicName != null)
                    span(classes: 'fi-field-hint', [
                      text('Selected: $_profilePicName'),
                    ]),
                ]),
              ]),

              div(classes: 'fi-auth-submit-row', [
                button(
                  type: ButtonType.button,
                  classes: 'fi-auth-submit-btn',
                  attributes: {if (isLoading) 'disabled': 'true'},
                  onClick: _handleRegister,
                  [text(isLoading ? 'REGISTERING...' : 'REGISTER')],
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

          div(classes: 'fi-auth-notice-strip', [
            text('Please bear with us for a few days. We are making ourselves better'),
          ]),

          const ForceSubscribeBox(),
        ]),

        const ForceSidebar(),
      ]),

      const ForceFooter(),

      // Success Popup Modal after Registration
      if (_popupSuccessMessage != null)
        div(classes: 'fi-modal-backdrop', [
          div(classes: 'fi-modal-box', [
            span(classes: 'material-symbols-outlined fi-modal-icon', [
              text('check_circle'),
            ]),
            h2(classes: 'fi-modal-title', [text('Registration Successful')]),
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