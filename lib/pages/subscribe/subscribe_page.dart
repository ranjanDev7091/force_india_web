// // import 'dart:convert';
// // import 'dart:js_interop';
// //
// // import 'package:force_india_web/components/force_footer.dart';
// // import 'package:force_india_web/components/force_navbar.dart';
// // import 'package:force_india_web/components/force_sidebar.dart';
// // import 'package:force_india_web/providers/api_providers.dart';
// // import 'package:force_india_web/providers/auth_provider.dart';
// // import 'package:jaspr/dom.dart';
// // import 'package:jaspr/jaspr.dart';
// // import 'package:jaspr_riverpod/jaspr_riverpod.dart';
// // import 'package:force_india_web/core/api/token_storage.dart';
// //
// // @JS('fiOpenRazorpay')
// // external void _fiOpenRazorpay(
// //     JSString optionsJson,
// //     JSFunction onSuccess,
// //     JSFunction onDismiss,
// //     );
// //
// // class SubscribePage extends StatefulComponent {
// //   const SubscribePage({super.key});
// //
// //   @override
// //   State<SubscribePage> createState() => _SubscribePageState();
// // }
// //
// // class _SubscribePageState extends State<SubscribePage> {
// //   // Replace with your Razorpay Key ID (rzp_test_... or rzp_live_...) if not returned by backend
// //   static const String _defaultRazorpayKey = 'YOUR_RAZORPAY_KEY_ID';
// //
// //   String _selectedPlan = ''; // '', 'free', 'paid'
// //   String _selectedCurrency = ''; // '', 'INR', 'USD'
// //
// //   // Auto-populated from /subscribe-now -> DATA.plans
// //   String _paidPlanId = '2';
// //   String _priceInr = '1000';
// //   String _priceUsd = '15';
// //   String _razorpayKey = _defaultRazorpayKey;
// //
// //   bool _isProcessing = false;
// //   String? _errorMessage;
// //   String? _successMessage;
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     if (kIsWeb) {
// //       _loadSubscribePlans();
// //     }
// //   }
// //
// //   Future<void> _loadSubscribePlans() async {
// //     final auth = context.read(authProvider);
// //     if (!auth.isLoggedIn) return;
// //     try {
// //       final res = await context
// //           .read(forceApiRepoProvider)
// //           .getSubscribeNow(token: auth.token);
// //
// //       if (res.success && res.data is Map) {
// //         final data = res.data as Map;
// //
// //         // Check if backend sends Razorpay key in subscribe-now response
// //         final dynamic apiKey = data['PR_RAZORPAY_KEY'] ??
// //             data['PR_REZORPAY_KEY'] ??
// //             data['razorpay_key'] ??
// //             data['key'];
// //         if (apiKey != null && apiKey.toString().trim().isNotEmpty) {
// //           _razorpayKey = apiKey.toString().trim();
// //         }
// //
// //         // Parse DATA.plans list
// //         final dynamic plansRaw = data['plans'];
// //         if (plansRaw is List && plansRaw.isNotEmpty) {
// //           for (final item in plansRaw) {
// //             if (item is Map) {
// //               final isActive = item['PR_IS_ACTIVE'] != false;
// //               final name = (item['PR_PLAN_NAME'] ?? '').toString().toLowerCase();
// //               if (isActive && (name == 'paid' || plansRaw.length == 1)) {
// //                 final idVal = item['PR_PLAN_ID']?.toString() ?? '2';
// //                 final inrVal = item['PR_PLAN_PRICE_INR']?.toString() ?? '1000';
// //                 final usdVal = item['PR_PLAN_PRICE_DOLLER']?.toString() ??
// //                     item['PR_PLAN_PRICE_DOLLAR']?.toString() ??
// //                     '15';
// //                 if (mounted) {
// //                   setState(() {
// //                     _paidPlanId = idVal;
// //                     _priceInr = inrVal;
// //                     _priceUsd = usdVal;
// //                   });
// //                 }
// //                 break;
// //               }
// //             }
// //           }
// //         }
// //       }
// //     } catch (_) {}
// //   }
// //
// //   void _onPlanChanged(String value) {
// //     setState(() {
// //       _selectedPlan = value;
// //       if (value != 'paid') {
// //         _selectedCurrency = '';
// //       }
// //       _errorMessage = null;
// //       _successMessage = null;
// //     });
// //   }
// //
// //   void _onCurrencyChanged(String value) {
// //     setState(() {
// //       _selectedCurrency = value;
// //       _errorMessage = null;
// //       _successMessage = null;
// //     });
// //   }
// //
// //   Future<void> _handleContinue() async {
// //     if (_isProcessing) return;
// //
// //     final auth = context.read(authProvider);
// //
// //     if (!auth.isLoggedIn) {
// //       setState(() {
// //         _errorMessage = 'Please log in or register to continue with your subscription.';
// //       });
// //       return;
// //     }
// //
// //     if (_selectedPlan.isEmpty) {
// //       setState(() {
// //         _errorMessage = 'Please select a subscription plan.';
// //       });
// //       return;
// //     }
// //
// //     if (_selectedPlan == 'paid' && _selectedCurrency.isEmpty) {
// //       setState(() {
// //         _errorMessage = 'Please select a currency (Rupees or Dollar).';
// //       });
// //       return;
// //     }
// //
// //     setState(() {
// //       _isProcessing = true;
// //       _errorMessage = null;
// //       _successMessage = null;
// //     });
// //
// //     // 1. FREE PLAN FLOW
// //     if (_selectedPlan == 'free') {
// //       await Future<void>.delayed(const Duration(milliseconds: 500));
// //       if (!mounted) return;
// //       setState(() {
// //         _isProcessing = false;
// //         _successMessage =
// //         'Your Free plan is active. You can continue reading free articles on FORCE.';
// //       });
// //       return;
// //     }
// //
// //     // 2. PAID PLAN FLOW -> Exact Postman keys: PR_PLAN_ID="2", PR_PLAN_TYPE="basic"
// //     try {
// //       final res = await context.read(forceApiRepoProvider).createRazorpayOrder(
// //         planId: _paidPlanId,
// //         currency: _selectedCurrency,
// //         planType: 'basic',
// //         token: auth.token,
// //       );
// //
// //       final Map<String, dynamic> raw = res.raw;
// //       final Map<String, dynamic> data =
// //       res.data is Map ? Map<String, dynamic>.from(res.data as Map) : <String, dynamic>{};
// //
// //       // Exact backend key: PR_REZORPAY_ORDER_ID & PR_AMOUNT
// //       final orderId = (data['PR_REZORPAY_ORDER_ID'] ??
// //           data['PR_RAZORPAY_ORDER_ID'] ??
// //           data['order_id'] ??
// //           raw['PR_REZORPAY_ORDER_ID'] ??
// //           '')
// //           .toString();
// //
// //       final dynamic rzpAmount = data['PR_AMOUNT'] ??
// //           data['amount'] ??
// //           raw['PR_AMOUNT'] ??
// //           (_selectedCurrency == 'USD' ? 1500 : 100000);
// //
// //       final rzpKey = (data['PR_RAZORPAY_KEY'] ??
// //           data['PR_REZORPAY_KEY'] ??
// //           data['key'] ??
// //           raw['key'] ??
// //           _razorpayKey)
// //           .toString();
// //
// //       if (!res.success || orderId.isEmpty) {
// //         if (!mounted) return;
// //         setState(() {
// //           _isProcessing = false;
// //           _errorMessage = res.message.isNotEmpty
// //               ? res.message
// //               : 'Unable to create payment order. Please try again.';
// //         });
// //         return;
// //       }
// //
// //       if (rzpKey.isEmpty || rzpKey == 'YOUR_RAZORPAY_KEY_ID') {
// //         if (!mounted) return;
// //         setState(() {
// //           _isProcessing = false;
// //           _errorMessage = 'Razorpay Key ID is not configured.';
// //         });
// //         return;
// //       }
// //
// //       if (!kIsWeb) {
// //         setState(() => _isProcessing = false);
// //         return;
// //       }
// //
// //       final profile = auth.userProfile ?? const <String, dynamic>{};
// //       final optionsPayload = jsonEncode({
// //         'key': rzpKey,
// //         'amount': rzpAmount,
// //         'currency': _selectedCurrency,
// //         'name': 'ForceIndia',
// //         'description': 'FORCE Magazine Annual Subscription',
// //         'order_id': orderId,
// //         'prefill_name': auth.userName,
// //         'prefill_email': (profile['PR_EMAIL'] ?? profile['email'] ?? '').toString(),
// //         'prefill_contact': (profile['PR_PHONE'] ?? profile['phone'] ?? '').toString(),
// //       });
// //
// //       _fiOpenRazorpay(
// //         optionsPayload.toJS,
// //         ((JSString responseJson) {
// //           _verifyPayment(responseJson.toDart, auth.token ?? '');
// //         }).toJS,
// //         ((JSString reason) {
// //           if (!mounted) return;
// //           setState(() {
// //             _isProcessing = false;
// //             _errorMessage = reason.toDart;
// //           });
// //         }).toJS,
// //       );
// //     } catch (_) {
// //       if (!mounted) return;
// //       setState(() {
// //         _isProcessing = false;
// //         _errorMessage = 'Unable to connect to the server. Please try again later.';
// //       });
// //     }
// //   }
// //
// //   Future<void> _verifyPayment(String responseJson, String token) async {
// //     try {
// //       final rzpData = jsonDecode(responseJson) as Map<String, dynamic>;
// //
// //       final verifyRes = await context.read(forceApiRepoProvider).verifyRazorpayPayment(
// //         paymentId: (rzpData['razorpay_payment_id'] ?? '').toString(),
// //         orderId: (rzpData['razorpay_order_id'] ?? '').toString(),
// //         signature: (rzpData['razorpay_signature'] ?? '').toString(),
// //         planId: _paidPlanId,
// //         currency: _selectedCurrency,
// //         token: token,
// //       );
// //
// //       if (!mounted) return;
// //
// //       if (verifyRes.success) {
// //         await context.read(authProvider.notifier).loadProfile();
// //         if (!mounted) return;
// //         setState(() {
// //           _isProcessing = false;
// //           _successMessage = verifyRes.message.isNotEmpty
// //               ? verifyRes.message
// //               : 'Thank you! Your FORCE subscription has been activated successfully.';
// //         });
// //       } else {
// //         setState(() {
// //           _isProcessing = false;
// //           _errorMessage = verifyRes.message.isNotEmpty
// //               ? verifyRes.message
// //               : 'Payment verification failed. Please contact support if the amount was deducted.';
// //         });
// //       }
// //     } catch (_) {
// //       if (!mounted) return;
// //       setState(() {
// //         _isProcessing = false;
// //         _errorMessage = 'An error occurred while verifying your payment. Please try again.';
// //       });
// //     }
// //   }
// //
// //   @override
// //   Component build(BuildContext context) {
// //     final isLoggedIn = context.watch(authProvider.select((s) => s.isLoggedIn));
// //
// //     return div(classes: 'fi-page-wrap', [
// //       // 1. GLOBAL NAVBAR
// //       const FiNavbar(activePath: '/subscribe'),
// //
// //       // 2. MAIN 2-COLUMN EDITORIAL LAYOUT (Left Subscribe + Right Sidebar)
// //       div(classes: 'fi-container fi-main-layout', [
// //         main_(classes: 'fi-content-col', [
// //           section(classes: 'fi-sub-page-card', [
// //             // Header
// //             div(classes: 'fi-sub-page-header', [
// //               h1(classes: 'fi-sub-page-title', [text('Subscribe Now.')]),
// //               p(classes: 'fi-sub-page-subtitle', [
// //                 text('Fuel Fearless Journalism with Your Subscription'),
// //               ]),
// //             ]),
// //
// //             // Guest Notice
// //             if (!isLoggedIn)
// //               div(classes: 'fi-sub-alert fi-sub-alert-warn', [
// //                 span([text('Please log in or register to subscribe. ')]),
// //                 a(href: '/user-registration', classes: 'fi-sub-alert-link', [
// //                   text('Register / Login →'),
// //                 ]),
// //               ]),
// //
// //             // Error / Success Alerts
// //             if (_errorMessage != null)
// //               div(classes: 'fi-sub-alert fi-sub-alert-error', [
// //                 text(_errorMessage!),
// //               ]),
// //
// //             if (_successMessage != null)
// //               div(classes: 'fi-sub-alert fi-sub-alert-success', [
// //                 text(_successMessage!),
// //               ]),
// //
// //             // Form Container
// //             div(classes: 'fi-sub-form', [
// //               // 1. Select Plan Dropdown
// //               div(classes: 'fi-sub-field', [
// //                 label(
// //                   htmlFor: 'fi-plan-select',
// //                   classes: 'fi-sub-label',
// //                   [text('Select Plan')],
// //                 ),
// //                 div(classes: 'fi-sub-select-wrap', [
// //                   select(
// //                     id: 'fi-plan-select',
// //                     classes: 'fi-sub-select',
// //                     disabled: _isProcessing,
// //                     events: {
// //                       'change': (event) {
// //                         final target = event.target as dynamic;
// //                         _onPlanChanged((target.value ?? '').toString());
// //                       },
// //                     },
// //                     [
// //                       option(
// //                         value: '',
// //                         selected: _selectedPlan.isEmpty,
// //                         [text('-- Choose a Plan --')],
// //                       ),
// //                       option(
// //                         value: 'free',
// //                         selected: _selectedPlan == 'free',
// //                         [text('Free')],
// //                       ),
// //                       option(
// //                         value: 'paid',
// //                         selected: _selectedPlan == 'paid',
// //                         [text('Paid - ₹$_priceInr / \$$_priceUsd')],
// //                       ),
// //                     ],
// //                   ),
// //                 ]),
// //               ]),
// //
// //               // 2. Select Currency Dropdown (Only when Paid is selected)
// //               if (_selectedPlan == 'paid')
// //                 div(classes: 'fi-sub-field fi-sub-fade-in', [
// //                   label(
// //                     htmlFor: 'fi-currency-select',
// //                     classes: 'fi-sub-label',
// //                     [text('Select Currency')],
// //                   ),
// //                   div(classes: 'fi-sub-select-wrap', [
// //                     select(
// //                       id: 'fi-currency-select',
// //                       classes: 'fi-sub-select',
// //                       disabled: _isProcessing,
// //                       events: {
// //                         'change': (event) {
// //                           final target = event.target as dynamic;
// //                           _onCurrencyChanged((target.value ?? '').toString());
// //                         },
// //                       },
// //                       [
// //                         option(
// //                           value: '',
// //                           selected: _selectedCurrency.isEmpty,
// //                           [text('-- Choose Currency --')],
// //                         ),
// //                         option(
// //                           value: 'INR',
// //                           selected: _selectedCurrency == 'INR',
// //                           [text('Rupees (₹)')],
// //                         ),
// //                         option(
// //                           value: 'USD',
// //                           selected: _selectedCurrency == 'USD',
// //                           [text('Dollar (\$)')],
// //                         ),
// //                       ],
// //                     ),
// //                   ]),
// //                 ]),
// //
// //               // Selected Plan Price Summary Pill
// //               if (_selectedPlan == 'paid' && _selectedCurrency.isNotEmpty)
// //                 div(classes: 'fi-sub-summary-pill fi-sub-fade-in', [
// //                   span(classes: 'fi-sub-summary-label', [text('Annual Digital Access')]),
// //                   span(classes: 'fi-sub-summary-price', [
// //                     text(_selectedCurrency == 'USD' ? '\$$_priceUsd / year' : '₹$_priceInr / year'),
// //                   ]),
// //                 ]),
// //
// //               // 3. Continue / Processing Button
// //               div(classes: 'fi-sub-actions', [
// //                 button(
// //                   type: ButtonType.button,
// //                   classes: _isProcessing ? 'fi-sub-continue-btn is-loading' : 'fi-sub-continue-btn',
// //                   disabled: _isProcessing,
// //                   events: {'click': (_) => _handleContinue()},
// //                   [
// //                     if (_isProcessing) span(classes: 'fi-sub-spinner', []),
// //                     text(_isProcessing ? 'Processing...' : 'Continue'),
// //                   ],
// //                 ),
// //               ]),
// //
// //               // 4. Footer Pledge Note
// //               p(classes: 'fi-sub-pledge-note', [
// //                 text('Your small support pledge can spark big change.'),
// //               ]),
// //
// //               // 5. Trust Badge Strip
// //               div(classes: 'fi-sub-trust-row', [
// //                 span(classes: 'fi-sub-trust-item', [text('100% Secure Checkout')]),
// //                 span(classes: 'fi-sub-trust-dot', [text('•')]),
// //                 span(classes: 'fi-sub-trust-item', [text('UPI / Cards / Netbanking')]),
// //                 span(classes: 'fi-sub-trust-dot', [text('•')]),
// //                 span(classes: 'fi-sub-trust-item', [text('Powered by Razorpay')]),
// //               ]),
// //             ]),
// //           ]),
// //         ]),
// //
// //         // RIGHT STICKY SIDEBAR
// //         const ForceSidebar(),
// //       ]),
// //
// //       // 3. GLOBAL FOOTER
// //       const ForceFooter(),
// //     ]);
// //   }
// // }
//
//
// import 'dart:convert';
// // import 'dart:js_interop';
//
// import 'package:force_india_web/components/force_footer.dart';
// import 'package:force_india_web/components/force_navbar.dart';
// import 'package:force_india_web/components/force_sidebar.dart';
// import 'package:force_india_web/core/api/token_storage.dart';
// import 'package:force_india_web/providers/api_providers.dart';
// import 'package:force_india_web/providers/auth_provider.dart';
// import 'package:jaspr/dom.dart';
// import 'package:jaspr/jaspr.dart';
// import 'package:jaspr_riverpod/jaspr_riverpod.dart';
//
// // @JS('fiOpenRazorpay')
// // external void _fiOpenRazorpay(
// //   JSString optionsJson,
// //   JSFunction onSuccess,
// //   JSFunction onDismiss,
// // );
//
// class SubscribePage extends StatefulComponent {
//   const SubscribePage({super.key});
//
//   @override
//   State<SubscribePage> createState() => _SubscribePageState();
// }
//
// class _SubscribePageState extends State<SubscribePage> {
//   // Replace with your Razorpay Key ID (rzp_test_... or rzp_live_...) if not returned by backend
//   static const String _defaultRazorpayKey = 'YOUR_RAZORPAY_KEY_ID';
//
//   String _selectedPlan = ''; // '', 'free', 'paid'
//   String _selectedCurrency = ''; // '', 'INR', 'USD'
//
//   // Auto-populated from /subscribe-now -> DATA.plans
//   String _paidPlanId = '2';
//   String _priceInr = '1000';
//   String _priceUsd = '15';
//   String _razorpayKey = _defaultRazorpayKey;
//
//   bool _isProcessing = false;
//   String? _errorMessage;
//   String? _successMessage;
//
//   @override
//   void initState() {
//     super.initState();
//     if (kIsWeb) {
//       _loadSubscribePlans();
//     }
//   }
//
//   Future<void> _loadSubscribePlans() async {
//     final auth = context.read(authProvider);
//     if (!auth.isLoggedIn) return;
//     try {
//       final res = await context
//           .read(forceApiRepoProvider)
//           .getSubscribeNow(token: auth.token);
//
//       if (res.success && res.data is Map) {
//         final data = res.data as Map;
//
//         // Check if backend sends Razorpay key in subscribe-now response
//         final dynamic apiKey = data['PR_RAZORPAY_KEY'] ??
//             data['PR_REZORPAY_KEY'] ??
//             data['razorpay_key'] ??
//             data['key'];
//         if (apiKey != null && apiKey.toString().trim().isNotEmpty) {
//           _razorpayKey = apiKey.toString().trim();
//         }
//
//         // Parse DATA.plans list
//         final dynamic plansRaw = data['plans'];
//         if (plansRaw is List && plansRaw.isNotEmpty) {
//           for (final item in plansRaw) {
//             if (item is Map) {
//               final isActive = item['PR_IS_ACTIVE'] != false;
//               final name = (item['PR_PLAN_NAME'] ?? '').toString().toLowerCase();
//               if (isActive && (name == 'paid' || plansRaw.length == 1)) {
//                 final idVal = item['PR_PLAN_ID']?.toString() ?? '2';
//                 final inrVal = item['PR_PLAN_PRICE_INR']?.toString() ?? '1000';
//                 final usdVal = item['PR_PLAN_PRICE_DOLLER']?.toString() ??
//                     item['PR_PLAN_PRICE_DOLLAR']?.toString() ??
//                     '15';
//                 if (mounted) {
//                   setState(() {
//                     _paidPlanId = idVal;
//                     _priceInr = inrVal;
//                     _priceUsd = usdVal;
//                   });
//                 }
//                 break;
//               }
//             }
//           }
//         }
//       }
//     } catch (_) {}
//   }
//
//   void _onPlanChanged(String value) {
//     setState(() {
//       _selectedPlan = value;
//       if (value != 'paid') {
//         _selectedCurrency = '';
//       }
//       _errorMessage = null;
//       _successMessage = null;
//     });
//   }
//
//   void _onCurrencyChanged(String value) {
//     setState(() {
//       _selectedCurrency = value;
//       _errorMessage = null;
//       _successMessage = null;
//     });
//   }
//
//   Future<void> _handleContinue() async {
//     if (_isProcessing) return;
//
//     final auth = context.read(authProvider);
//
//     if (!auth.isLoggedIn) {
//       setState(() {
//         _errorMessage = 'Please log in or register to continue with your subscription.';
//       });
//       return;
//     }
//
//     if (_selectedPlan.isEmpty) {
//       setState(() {
//         _errorMessage = 'Please select a subscription plan.';
//       });
//       return;
//     }
//
//     if (_selectedPlan == 'paid' && _selectedCurrency.isEmpty) {
//       setState(() {
//         _errorMessage = 'Please select a currency (Rupees or Dollar).';
//       });
//       return;
//     }
//
//     setState(() {
//       _isProcessing = true;
//       _errorMessage = null;
//       _successMessage = null;
//     });
//
//     // 1. FREE PLAN FLOW
//     if (_selectedPlan == 'free') {
//       await Future<void>.delayed(const Duration(milliseconds: 500));
//       if (!mounted) return;
//       setState(() {
//         _isProcessing = false;
//         _successMessage =
//         'Your Free plan is active. You can continue reading free articles on FORCE.';
//       });
//       return;
//     }
//
//     // 2. PAID PLAN FLOW -> Exact Postman keys: PR_PLAN_ID="2", PR_PLAN_TYPE="basic"
//     try {
//       final res = await context.read(forceApiRepoProvider).createRazorpayOrder(
//         planId: _paidPlanId,
//         currency: _selectedCurrency,
//         planType: 'basic',
//         token: auth.token,
//       );
//
//       final Map<String, dynamic> raw = res.raw;
//       final Map<String, dynamic> data =
//       res.data is Map ? Map<String, dynamic>.from(res.data as Map) : <String, dynamic>{};
//
//       // Exact backend key: PR_REZORPAY_ORDER_ID & PR_AMOUNT
//       final orderId = (data['PR_REZORPAY_ORDER_ID'] ??
//           data['PR_RAZORPAY_ORDER_ID'] ??
//           data['order_id'] ??
//           raw['PR_REZORPAY_ORDER_ID'] ??
//           '')
//           .toString();
//
//       final dynamic rzpAmount = data['PR_AMOUNT'] ??
//           data['amount'] ??
//           raw['PR_AMOUNT'] ??
//           (_selectedCurrency == 'USD' ? 1500 : 100000);
//
//       final rzpKey = (data['PR_RAZORPAY_KEY'] ??
//           data['PR_REZORPAY_KEY'] ??
//           data['key'] ??
//           raw['key'] ??
//           _razorpayKey)
//           .toString();
//
//       if (!res.success || orderId.isEmpty) {
//         if (!mounted) return;
//         setState(() {
//           _isProcessing = false;
//           _errorMessage = res.message.isNotEmpty
//               ? res.message
//               : 'Unable to create payment order. Please try again.';
//         });
//         return;
//       }
//
//       if (rzpKey.isEmpty || rzpKey == 'YOUR_RAZORPAY_KEY_ID') {
//         if (!mounted) return;
//         setState(() {
//           _isProcessing = false;
//           _errorMessage = 'Razorpay Key ID is not configured.';
//         });
//         return;
//       }
//
//       if (!kIsWeb) {
//         setState(() => _isProcessing = false);
//         return;
//       }
//
//       final profile = auth.userProfile ?? const <String, dynamic>{};
//       final optionsPayload = jsonEncode({
//         'key': rzpKey,
//         'amount': rzpAmount,
//         'currency': _selectedCurrency,
//         'name': 'ForceIndia',
//         'description': 'FORCE Magazine Annual Subscription',
//         'order_id': orderId,
//         'prefill_name': auth.userName,
//         'prefill_email': (profile['PR_EMAIL'] ?? profile['email'] ?? '').toString(),
//         'prefill_contact': (profile['PR_PHONE'] ?? profile['phone'] ?? '').toString(),
//       });
//
//       openRazorpayCheckout(
//         optionsJson: optionsPayload,
//         onSuccess: (responseJson) {
//           _verifyPayment(responseJson, auth.token ?? '');
//         },
//         onDismiss: (reason) {
//           if (!mounted) return;
//           setState(() {
//             _isProcessing = false;
//             _errorMessage = reason;
//           });
//         },
//       );
//     } catch (_) {
//       if (!mounted) return;
//       setState(() {
//         _isProcessing = false;
//         _errorMessage = 'Unable to connect to the server. Please try again later.';
//       });
//     }
//   }
//
//   Future<void> _verifyPayment(String responseJson, String token) async {
//     try {
//       final rzpData = jsonDecode(responseJson) as Map<String, dynamic>;
//
//       final verifyRes = await context.read(forceApiRepoProvider).verifyRazorpayPayment(
//         paymentId: (rzpData['razorpay_payment_id'] ?? '').toString(),
//         orderId: (rzpData['razorpay_order_id'] ?? '').toString(),
//         signature: (rzpData['razorpay_signature'] ?? '').toString(),
//         planId: _paidPlanId,
//         currency: _selectedCurrency,
//         token: token,
//       );
//
//       if (!mounted) return;
//
//       if (verifyRes.success) {
//         await context.read(authProvider.notifier).loadProfile();
//         if (!mounted) return;
//         setState(() {
//           _isProcessing = false;
//           _successMessage = verifyRes.message.isNotEmpty
//               ? verifyRes.message
//               : 'Thank you! Your FORCE subscription has been activated successfully.';
//         });
//       } else {
//         setState(() {
//           _isProcessing = false;
//           _errorMessage = verifyRes.message.isNotEmpty
//               ? verifyRes.message
//               : 'Payment verification failed. Please contact support if the amount was deducted.';
//         });
//       }
//     } catch (_) {
//       if (!mounted) return;
//       setState(() {
//         _isProcessing = false;
//         _errorMessage = 'An error occurred while verifying your payment. Please try again.';
//       });
//     }
//   }
//
//   @override
//   Component build(BuildContext context) {
//     final isLoggedIn = context.watch(authProvider.select((s) => s.isLoggedIn));
//
//     return div(classes: 'fi-page-wrap', [
//       // 1. GLOBAL NAVBAR
//       const FiNavbar(activePath: '/subscribe'),
//
//       // 2. MAIN 2-COLUMN EDITORIAL LAYOUT (Left Subscribe + Right Sidebar)
//       div(classes: 'fi-container fi-main-layout', [
//         main_(classes: 'fi-content-col', [
//           section(classes: 'fi-sub-page-card', [
//             // Header
//             div(classes: 'fi-sub-page-header', [
//               h1(classes: 'fi-sub-page-title', [text('Subscribe Now.')]),
//               p(classes: 'fi-sub-page-subtitle', [
//                 text('Fuel Fearless Journalism with Your Subscription'),
//               ]),
//             ]),
//
//             // Guest Notice
//             if (!isLoggedIn)
//               div(classes: 'fi-sub-alert fi-sub-alert-warn', [
//                 span([text('Please log in or register to subscribe. ')]),
//                 a(href: '/user-registration', classes: 'fi-sub-alert-link', [
//                   text('Register / Login →'),
//                 ]),
//               ]),
//
//             // Error / Success Alerts
//             if (_errorMessage != null)
//               div(classes: 'fi-sub-alert fi-sub-alert-error', [
//                 text(_errorMessage!),
//               ]),
//
//             if (_successMessage != null)
//               div(classes: 'fi-sub-alert fi-sub-alert-success', [
//                 text(_successMessage!),
//               ]),
//
//             // Form Container
//             div(classes: 'fi-sub-form', [
//               // 1. Select Plan Dropdown
//               div(classes: 'fi-sub-field', [
//                 label(
//                   htmlFor: 'fi-plan-select',
//                   classes: 'fi-sub-label',
//                   [text('Select Plan')],
//                 ),
//                 div(classes: 'fi-sub-select-wrap', [
//                   select(
//                     id: 'fi-plan-select',
//                     classes: 'fi-sub-select',
//                     disabled: _isProcessing,
//                     events: {
//                       'change': (event) {
//                         final target = event.target as dynamic;
//                         _onPlanChanged((target.value ?? '').toString());
//                       },
//                     },
//                     [
//                       option(
//                         value: '',
//                         selected: _selectedPlan.isEmpty,
//                         [text('-- Choose a Plan --')],
//                       ),
//                       option(
//                         value: 'free',
//                         selected: _selectedPlan == 'free',
//                         [text('Free')],
//                       ),
//                       option(
//                         value: 'paid',
//                         selected: _selectedPlan == 'paid',
//                         [text('Paid - ₹$_priceInr / \$$_priceUsd')],
//                       ),
//                     ],
//                   ),
//                 ]),
//               ]),
//
//               // 2. Select Currency Dropdown (Only when Paid is selected)
//               if (_selectedPlan == 'paid')
//                 div(classes: 'fi-sub-field fi-sub-fade-in', [
//                   label(
//                     htmlFor: 'fi-currency-select',
//                     classes: 'fi-sub-label',
//                     [text('Select Currency')],
//                   ),
//                   div(classes: 'fi-sub-select-wrap', [
//                     select(
//                       id: 'fi-currency-select',
//                       classes: 'fi-sub-select',
//                       disabled: _isProcessing,
//                       events: {
//                         'change': (event) {
//                           final target = event.target as dynamic;
//                           _onCurrencyChanged((target.value ?? '').toString());
//                         },
//                       },
//                       [
//                         option(
//                           value: '',
//                           selected: _selectedCurrency.isEmpty,
//                           [text('-- Choose Currency --')],
//                         ),
//                         option(
//                           value: 'INR',
//                           selected: _selectedCurrency == 'INR',
//                           [text('Rupees (₹)')],
//                         ),
//                         option(
//                           value: 'USD',
//                           selected: _selectedCurrency == 'USD',
//                           [text('Dollar (\$)')],
//                         ),
//                       ],
//                     ),
//                   ]),
//                 ]),
//
//               // Selected Plan Price Summary Pill
//               if (_selectedPlan == 'paid' && _selectedCurrency.isNotEmpty)
//                 div(classes: 'fi-sub-summary-pill fi-sub-fade-in', [
//                   span(classes: 'fi-sub-summary-label', [text('Annual Digital Access')]),
//                   span(classes: 'fi-sub-summary-price', [
//                     text(_selectedCurrency == 'USD' ? '\$$_priceUsd / year' : '₹$_priceInr / year'),
//                   ]),
//                 ]),
//
//               // 3. Continue / Processing Button
//               div(classes: 'fi-sub-actions', [
//                 button(
//                   type: ButtonType.button,
//                   classes: _isProcessing ? 'fi-sub-continue-btn is-loading' : 'fi-sub-continue-btn',
//                   disabled: _isProcessing,
//                   events: {'click': (_) => _handleContinue()},
//                   [
//                     if (_isProcessing) span(classes: 'fi-sub-spinner', []),
//                     text(_isProcessing ? 'Processing...' : 'Continue'),
//                   ],
//                 ),
//               ]),
//
//               // 4. Footer Pledge Note
//               p(classes: 'fi-sub-pledge-note', [
//                 text('Your small support pledge can spark big change.'),
//               ]),
//
//               // 5. Trust Badge Strip
//               div(classes: 'fi-sub-trust-row', [
//                 span(classes: 'fi-sub-trust-item', [text('100% Secure Checkout')]),
//                 span(classes: 'fi-sub-trust-dot', [text('•')]),
//                 span(classes: 'fi-sub-trust-item', [text('UPI / Cards / Netbanking')]),
//                 span(classes: 'fi-sub-trust-dot', [text('•')]),
//                 span(classes: 'fi-sub-trust-item', [text('Powered by Razorpay')]),
//               ]),
//             ]),
//           ]),
//         ]),
//
//         // RIGHT STICKY SIDEBAR
//         const ForceSidebar(),
//       ]),
//
//       // 3. GLOBAL FOOTER
//       const ForceFooter(),
//     ]);
//   }
// }

import 'dart:convert';

import 'package:force_india_web/components/force_footer.dart';
import 'package:force_india_web/components/force_navbar.dart';
import 'package:force_india_web/components/force_sidebar.dart';
import 'package:force_india_web/core/api/token_storage.dart';
import 'package:force_india_web/providers/api_providers.dart';
import 'package:force_india_web/providers/auth_provider.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_riverpod/jaspr_riverpod.dart';

class _SubscriptionPlan {
  final String id;
  final String name;
  final String priceInr;
  final String priceUsd;
  final String durationDays;
  final String? description;

  const _SubscriptionPlan({
    required this.id,
    required this.name,
    required this.priceInr,
    required this.priceUsd,
    required this.durationDays,
    this.description,
  });

  factory _SubscriptionPlan.fromMap(Map<dynamic, dynamic> map) {
    return _SubscriptionPlan(
      id: (map['PR_PLAN_ID'] ?? '').toString(),
      name: (map['PR_PLAN_NAME'] ?? '').toString(),
      priceInr: (map['PR_PLAN_PRICE_INR'] ?? '').toString(),
      priceUsd: (map['PR_PLAN_PRICE_DOLLER'] ?? map['PR_PLAN_PRICE_DOLLAR'] ?? '').toString(),
      durationDays: (map['PR_PLAN_DURATION_DAYS'] ?? '').toString(),
      description: map['PR_PLAN_DESCRIPTION']?.toString(),
    );
  }
}

class SubscribePage extends StatefulComponent {
  const SubscribePage({super.key});

  @override
  State<SubscribePage> createState() => _SubscribePageState();
}

class _SubscribePageState extends State<SubscribePage> {
  List<_SubscriptionPlan> _plans = const [];
  String _razorpayKey = '';
  bool _isLoadingPlans = false;

  String _selectedPlanValue = ''; // '', 'free', or dynamic planId
  String _selectedCurrency = ''; // '', 'INR', 'USD'

  bool _isProcessing = false;
  String? _errorMessage;
  String? _successMessage;

  _SubscriptionPlan? get _activePaidPlan {
    if (_selectedPlanValue.isEmpty || _selectedPlanValue == 'free') return null;
    for (final plan in _plans) {
      if (plan.id == _selectedPlanValue) return plan;
    }
    return null;
  }



  @override
  void initState() {
    super.initState();
    if (kIsWeb) {
      _loadSubscribePlans();
    }
  }

  Future<void> _loadSubscribePlans() async {
    final auth = context.read(authProvider);
    if (!auth.isLoggedIn) return;

    if (mounted) {
      setState(() {
        _isLoadingPlans = true;
      });
    }

    try {
      final res = await context
          .read(forceApiRepoProvider)
          .getSubscribeNow(token: auth.token);

      if (res.success && res.data is Map) {
        final data = res.data as Map;

        final dynamic apiKey = data['razorpay_key_id'] ??
            data['PR_RAZORPAY_KEY'] ??
            data['PR_REZORPAY_KEY'] ??
            data['razorpay_key'] ??
            data['key'];

        final loadedPlans = <_SubscriptionPlan>[];
        final dynamic plansRaw = data['plans'];
        if (plansRaw is List) {
          for (final item in plansRaw) {
            if (item is Map && item['PR_IS_ACTIVE'] != false) {
              final plan = _SubscriptionPlan.fromMap(item);
              if (plan.id.isNotEmpty) {
                loadedPlans.add(plan);
              }
            }
          }
        }

        if (mounted) {
          setState(() {
            _plans = loadedPlans;
            if (apiKey != null && apiKey.toString().trim().isNotEmpty) {
              _razorpayKey = apiKey.toString().trim();
            }
            _isLoadingPlans = false;
          });
        }
        return;
      }

      if (mounted) {
        setState(() {
          _isLoadingPlans = false;
          if (res.message.isNotEmpty) {
            _errorMessage = res.message;
          }
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _isLoadingPlans = false;
          _errorMessage = 'Unable to load subscription plans. Please refresh the page.';
        });
      }
    }
  }

  void _onPlanChanged(String value) {
    setState(() {
      _selectedPlanValue = value;
      if (value.isEmpty || value == 'free') {
        _selectedCurrency = '';
      }
      _errorMessage = null;
      _successMessage = null;
    });
  }

  void _onCurrencyChanged(String value) {
    setState(() {
      _selectedCurrency = value;
      _errorMessage = null;
      _successMessage = null;
    });
  }

  Future<void> _handleContinue() async {
    if (_isProcessing || _isLoadingPlans) return;

    final auth = context.read(authProvider);

    if (!auth.isLoggedIn) {
      setState(() {
        _errorMessage = 'Please log in or register to continue with your subscription.';
      });
      return;
    }

    if (_selectedPlanValue.isEmpty) {
      setState(() {
        _errorMessage = 'Please select a subscription plan.';
      });
      return;
    }

    final selectedPlan = _activePaidPlan;

    if (selectedPlan != null && _selectedCurrency.isEmpty) {
      setState(() {
        _errorMessage = 'Please select a currency (Rupees or Dollar).';
      });
      return;
    }

    setState(() {
      _isProcessing = true;
      _errorMessage = null;
      _successMessage = null;
    });

    // 1. FREE PLAN FLOW
    if (_selectedPlanValue == 'free' || selectedPlan == null) {
      await Future<void>.delayed(const Duration(milliseconds: 400));
      if (!mounted) return;
      setState(() {
        _isProcessing = false;
        _successMessage =
        'Your Free plan is active. You can continue reading free articles on FORCE.';
      });
      return;
    }

    // 2. PAID PLAN FLOW (100% Dynamic from /subscribe-now & /create-razorpay-order)
    try {
      if (_razorpayKey.isEmpty) {
        await _loadSubscribePlans();
      }

      final res = await context.read(forceApiRepoProvider).createRazorpayOrder(
        planId: selectedPlan.id,
        currency: _selectedCurrency,
        planType: 'basic',
        token: auth.token,
      );

      final Map<String, dynamic> raw = res.raw;
      final Map<String, dynamic> data =
      res.data is Map ? Map<String, dynamic>.from(res.data as Map) : <String, dynamic>{};

      final orderId = (data['PR_REZORPAY_ORDER_ID'] ??
          data['PR_RAZORPAY_ORDER_ID'] ??
          data['order_id'] ??
          raw['PR_REZORPAY_ORDER_ID'] ??
          '')
          .toString();

      final dynamic rzpAmount = data['PR_AMOUNT'] ?? data['amount'] ?? raw['PR_AMOUNT'];

      final rzpKey = (data['razorpay_key_id'] ??
          data['PR_RAZORPAY_KEY'] ??
          data['PR_REZORPAY_KEY'] ??
          data['key'] ??
          raw['razorpay_key_id'] ??
          _razorpayKey)
          .toString()
          .trim();

      if (!res.success || orderId.isEmpty || rzpAmount == null) {
        if (!mounted) return;
        setState(() {
          _isProcessing = false;
          _errorMessage = res.message.isNotEmpty
              ? res.message
              : 'Unable to create payment order. Please try again.';
        });
        return;
      }

      if (rzpKey.isEmpty) {
        if (!mounted) return;
        setState(() {
          _isProcessing = false;
          _errorMessage =
          'Payment gateway configuration could not be loaded. Please refresh and try again.';
        });
        return;
      }

      if (!kIsWeb) {
        setState(() => _isProcessing = false);
        return;
      }

      final profile = auth.userProfile ?? const <String, dynamic>{};
      final optionsPayload = jsonEncode({
        'key': rzpKey,
        'amount': rzpAmount,
        'currency': _selectedCurrency,
        'name': 'ForceIndia',
        'description': selectedPlan.description?.isNotEmpty == true
            ? selectedPlan.description
            : 'FORCE Magazine ${selectedPlan.name} Subscription',
        'order_id': orderId,
        'prefill_name': auth.userName,
        'prefill_email': (profile['PR_EMAIL'] ?? profile['email'] ?? '').toString(),
        'prefill_contact': (profile['PR_PHONE'] ?? profile['phone'] ?? '').toString(),
      });

      openRazorpayCheckout(
        optionsJson: optionsPayload,
        onSuccess: (responseJson) {
          _verifyPayment(
            responseJson: responseJson,
            planId: selectedPlan.id,
            token: auth.token ?? '',
          );
        },
        onDismiss: (reason) {
          if (!mounted) return;
          setState(() {
            _isProcessing = false;
            _errorMessage = reason;
          });
        },
      );
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isProcessing = false;
        _errorMessage = 'Unable to connect to the server. Please try again later.';
      });
    }
  }

  Future<void> _verifyPayment({
    required String responseJson,
    required String planId,
    required String token,
  }) async {
    try {
      final rzpData = jsonDecode(responseJson) as Map<String, dynamic>;

      final verifyRes = await context.read(forceApiRepoProvider).verifyRazorpayPayment(
        paymentId: (rzpData['razorpay_payment_id'] ?? '').toString(),
        orderId: (rzpData['razorpay_order_id'] ?? '').toString(),
        signature: (rzpData['razorpay_signature'] ?? '').toString(),
        planId: planId,
        currency: _selectedCurrency,
        token: token,
      );

      if (!mounted) return;

      if (verifyRes.success) {
        await context.read(authProvider.notifier).loadProfile();
        if (!mounted) return;
        setState(() {
          _isProcessing = false;
          _successMessage = verifyRes.message.isNotEmpty
              ? verifyRes.message
              : 'Thank you! Your FORCE subscription has been activated successfully.';
        });
      } else {
        setState(() {
          _isProcessing = false;
          _errorMessage = verifyRes.message.isNotEmpty
              ? verifyRes.message
              : 'Payment verification failed. Please contact support if the amount was deducted.';
        });
      }
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isProcessing = false;
        _errorMessage = 'An error occurred while verifying your payment. Please try again.';
      });
    }
  }

  String _formatDurationLabel(String daysStr) {
    final days = int.tryParse(daysStr);
    if (days == null || days <= 0) return '';
    if (days == 365 || days == 366) return ' / year';
    if (days == 30 || days == 31) return ' / month';
    return ' / $days days';
  }

  @override
  Component build(BuildContext context) {
    final isLoggedIn = context.watch(authProvider.select((s) => s.isLoggedIn));
    final selectedPlan = _activePaidPlan;

    return div(classes: 'fi-page-wrap', [
      // 1. GLOBAL NAVBAR
      const FiNavbar(activePath: '/subscribe'),

      // 2. MAIN 2-COLUMN EDITORIAL LAYOUT (Left Subscribe + Right Sidebar)
      div(classes: 'fi-container fi-main-layout', [
        main_(classes: 'fi-content-col', [
          section(classes: 'fi-sub-page-card', [
            // Header
            div(classes: 'fi-sub-page-header', [
              h1(classes: 'fi-sub-page-title', [text('Subscribe Now.')]),
              p(classes: 'fi-sub-page-subtitle', [
                text('Fuel Fearless Journalism with Your Subscription'),
              ]),
            ]),

            // Guest Notice
            if (!isLoggedIn)
              div(classes: 'fi-sub-alert fi-sub-alert-warn', [
                span([text('Please log in or register to subscribe. ')]),
                a(href: '/user-registration', classes: 'fi-sub-alert-link', [
                  text('Register / Login →'),
                ]),
              ]),

            // Error / Success Alerts
            if (_errorMessage != null)
              div(classes: 'fi-sub-alert fi-sub-alert-error', [
                text(_errorMessage!),
              ]),

            if (_successMessage != null)
              div(classes: 'fi-sub-alert fi-sub-alert-success', [
                text(_successMessage!),
              ]),

            // Form Container
            div(classes: 'fi-sub-form', [
              // 1. Select Plan Dropdown (Dynamic from /subscribe-now)
              div(classes: 'fi-sub-field', [
                label(
                  htmlFor: 'fi-plan-select',
                  classes: 'fi-sub-label',
                  [text('Select Plan')],
                ),
                div(classes: 'fi-sub-select-wrap', [
                  // select(
                  //   id: 'fi-plan-select',
                  //   classes: 'fi-sub-select',
                  //   disabled: _isProcessing || _isLoadingPlans,
                  //   events: {
                  //     'change': (event) {
                  //       final target = event.target as dynamic;
                  //       _onPlanChanged((target.value ?? '').toString());
                  //     },
                  //   },
                  select(
                    id: 'fi-plan-select',
                    classes: 'fi-sub-select',
                    disabled: _isProcessing || _isLoadingPlans,
                    // Legacy (dart2js release build mein fail hota hai):
                    // events: {
                    //   'change': (event) {
                    //     final target = event.target as dynamic;
                    //     _onPlanChanged((target.value ?? '').toString());
                    //   },
                    // },
                    onChange: (values) {
                      _onPlanChanged(values.isNotEmpty ? values.first : '');
                    },
                    [
                      option(
                        value: '',
                        selected: _selectedPlanValue.isEmpty,
                        [
                          text(_isLoadingPlans
                              ? 'Loading plans...'
                              : '-- Choose a Plan --'),
                        ],
                      ),
                      option(
                        value: 'free',
                        selected: _selectedPlanValue == 'free',
                        [text('Free')],
                      ),
                      for (final plan in _plans)
                        option(
                          value: plan.id,
                          selected: _selectedPlanValue == plan.id,
                          [
                            text(
                              '${plan.name} - ₹${plan.priceInr} / \$${plan.priceUsd}',
                            ),
                          ],
                        ),
                    ],
                  ),
                ]),
              ]),

              // 2. Select Currency Dropdown (Only when a dynamic Paid plan is selected)
              if (selectedPlan != null)
                div(classes: 'fi-sub-field fi-sub-fade-in', [
                  label(
                    htmlFor: 'fi-currency-select',
                    classes: 'fi-sub-label',
                    [text('Select Currency')],
                  ),
                  div(classes: 'fi-sub-select-wrap', [
                    // select(
                    //   id: 'fi-currency-select',
                    //   classes: 'fi-sub-select',
                    //   disabled: _isProcessing,
                    //   events: {
                    //     'change': (event) {
                    //       final target = event.target as dynamic;
                    //       _onCurrencyChanged((target.value ?? '').toString());
                    //     },
                    //   },

                    select(
                      id: 'fi-currency-select',
                      classes: 'fi-sub-select',
                      disabled: _isProcessing,
                      // Legacy (dart2js release build mein fail hota hai):
                      // events: {
                      //   'change': (event) {
                      //     final target = event.target as dynamic;
                      //     _onCurrencyChanged((target.value ?? '').toString());
                      //   },
                      // },
                      onChange: (values) {
                        _onCurrencyChanged(values.isNotEmpty ? values.first : '');
                      },
                      [
                        option(
                          value: '',
                          selected: _selectedCurrency.isEmpty,
                          [text('-- Choose Currency --')],
                        ),
                        option(
                          value: 'INR',
                          selected: _selectedCurrency == 'INR',
                          [text('Rupees (₹)')],
                        ),
                        option(
                          value: 'USD',
                          selected: _selectedCurrency == 'USD',
                          [text('Dollar (\$)')],
                        ),
                      ],
                    ),
                  ]),
                ]),

              // Selected Plan Price Summary Pill (100% Dynamic)
              if (selectedPlan != null && _selectedCurrency.isNotEmpty)
                div(classes: 'fi-sub-summary-pill fi-sub-fade-in', [
                  span(classes: 'fi-sub-summary-label', [
                    text(selectedPlan.description?.isNotEmpty == true
                        ? selectedPlan.description!
                        : '${selectedPlan.name} Digital Access'),
                  ]),
                  span(classes: 'fi-sub-summary-price', [
                    text(
                      (_selectedCurrency == 'USD'
                          ? '\$${selectedPlan.priceUsd}'
                          : '₹${selectedPlan.priceInr}') +
                          _formatDurationLabel(selectedPlan.durationDays),
                    ),
                  ]),
                ]),

              // 3. Continue / Processing Button
              div(classes: 'fi-sub-actions', [
                button(
                  type: ButtonType.button,
                  classes: _isProcessing
                      ? 'fi-sub-continue-btn is-loading'
                      : 'fi-sub-continue-btn',
                  disabled: _isProcessing || _isLoadingPlans,
                  events: {'click': (_) => _handleContinue()},
                  [
                    if (_isProcessing) span(classes: 'fi-sub-spinner', []),
                    text(_isProcessing ? 'Processing...' : 'Continue'),
                  ],
                ),
              ]),

              // 4. Footer Pledge Note
              p(classes: 'fi-sub-pledge-note', [
                text('Your small support pledge can spark big change.'),
              ]),

              // 5. Trust Badge Strip
              div(classes: 'fi-sub-trust-row', [
                span(classes: 'fi-sub-trust-item', [text('100% Secure Checkout')]),
                span(classes: 'fi-sub-trust-dot', [text('•')]),
                span(classes: 'fi-sub-trust-item', [text('UPI / Cards / Netbanking')]),
                span(classes: 'fi-sub-trust-dot', [text('•')]),
                span(classes: 'fi-sub-trust-item', [text('Powered by Razorpay')]),
              ]),
            ]),
          ]),
        ]),

        // RIGHT STICKY SIDEBAR
        const ForceSidebar(),
      ]),

      // 3. GLOBAL FOOTER
      const ForceFooter(),
    ]);
  }
}