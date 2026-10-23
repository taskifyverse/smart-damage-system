// // // import 'package:flutter/material.dart';

// // // class LoginScreen extends StatelessWidget {
// // //   const LoginScreen({super.key});

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Scaffold(
// // //       appBar: AppBar(title: const Text("Login")),
// // //       body: Center(
// // //         child: ElevatedButton(
// // //           onPressed: () {
// // //             Navigator.pushNamed(context, '/home');
// // //           },
// // //           child: const Text("Login (Demo)"),
// // //         ),
// // //       ),
// // //     );
// // //   }
// // // }

// // import 'package:flutter/material.dart';

// // import '../theme/app_theme.dart';

// // class LoginScreen
// //     extends StatelessWidget {
// //   const LoginScreen({
// //     super.key,
// //   });

// //   void _continueToApp(
// //     BuildContext context,
// //   ) {
// //     Navigator.pushReplacementNamed(
// //       context,
// //       '/home',
// //     );
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       body: SafeArea(
// //         child: LayoutBuilder(
// //           builder: (
// //             context,
// //             constraints,
// //           ) {
// //             return SingleChildScrollView(
// //               padding:
// //                   const EdgeInsets.all(
// //                 24,
// //               ),

// //               child: ConstrainedBox(
// //                 constraints:
// //                     BoxConstraints(
// //                   minHeight:
// //                       constraints.maxHeight -
// //                           48,
// //                 ),

// //                 child: Column(
// //                   children: [
// //                     const SizedBox(
// //                       height: 35,
// //                     ),

// //                     // ==================================
// //                     // BRAND MARK
// //                     // ==================================

// //                     Container(
// //                       width: 84,
// //                       height: 84,

// //                       decoration:
// //                           BoxDecoration(
// //                         color: AppTheme
// //                             .primary,

// //                         borderRadius:
// //                             BorderRadius
// //                                 .circular(
// //                           24,
// //                         ),

// //                         boxShadow: [
// //                           BoxShadow(
// //                             color: AppTheme
// //                                 .primary
// //                                 .withValues(
// //                               alpha:
// //                                   0.20,
// //                             ),
// //                             blurRadius: 30,
// //                             offset:
// //                                 const Offset(
// //                               0,
// //                               12,
// //                             ),
// //                           ),
// //                         ],
// //                       ),

// //                       child: const Icon(
// //                         Icons
// //                             .domain_verification_outlined,
// //                         color:
// //                             Colors.white,
// //                         size: 42,
// //                       ),
// //                     ),

// //                     const SizedBox(
// //                       height: 24,
// //                     ),

// //                     // ==================================
// //                     // APP NAME
// //                     // ==================================

// //                     Text(
// //                       "Smart Damage",
// //                       textAlign:
// //                           TextAlign.center,
// //                       style:
// //                           Theme.of(context)
// //                               .textTheme
// //                               .headlineLarge,
// //                     ),

// //                     const SizedBox(
// //                       height: 8,
// //                     ),

// //                     const Text(
// //                       "Infrastructure Monitoring System",
// //                       textAlign:
// //                           TextAlign.center,
// //                       style: TextStyle(
// //                         color: AppTheme
// //                             .textSecondary,
// //                         fontSize: 15,
// //                         fontWeight:
// //                             FontWeight.w500,
// //                       ),
// //                     ),

// //                     const SizedBox(
// //                       height: 42,
// //                     ),

// //                     // ==================================
// //                     // WELCOME CARD
// //                     // ==================================

// //                     Container(
// //                       width:
// //                           double.infinity,

// //                       padding:
// //                           const EdgeInsets
// //                               .all(
// //                         24,
// //                       ),

// //                       decoration:
// //                           BoxDecoration(
// //                         color:
// //                             Colors.white,

// //                         borderRadius:
// //                             BorderRadius
// //                                 .circular(
// //                           22,
// //                         ),

// //                         border:
// //                             Border.all(
// //                           color:
// //                               AppTheme
// //                                   .border,
// //                         ),

// //                         boxShadow: [
// //                           BoxShadow(
// //                             color:
// //                                 Colors.black
// //                                     .withValues(
// //                               alpha:
// //                                   0.035,
// //                             ),
// //                             blurRadius:
// //                                 24,
// //                             offset:
// //                                 const Offset(
// //                               0,
// //                               8,
// //                             ),
// //                           ),
// //                         ],
// //                       ),

// //                       child: Column(
// //                         crossAxisAlignment:
// //                             CrossAxisAlignment
// //                                 .start,

// //                         children: [
// //                           const Text(
// //                             "Welcome",
// //                             style:
// //                                 TextStyle(
// //                               color:
// //                                   AppTheme
// //                                       .textPrimary,
// //                               fontSize:
// //                                   23,
// //                               fontWeight:
// //                                   FontWeight
// //                                       .w800,
// //                             ),
// //                           ),

// //                           const SizedBox(
// //                             height: 8,
// //                           ),

// //                           const Text(
// //                             "Detect, assess and track structural damage using AI-assisted monitoring.",
// //                             style:
// //                                 TextStyle(
// //                               color:
// //                                   AppTheme
// //                                       .textSecondary,
// //                               fontSize:
// //                                   14,
// //                               height:
// //                                   1.5,
// //                             ),
// //                           ),

// //                           const SizedBox(
// //                             height: 26,
// //                           ),

// //                           // ============================
// //                           // FEATURES
// //                           // ============================

// //                           const _FeatureRow(
// //                             icon: Icons
// //                                 .camera_alt_outlined,
// //                             title:
// //                                 "Capture Damage",
// //                             description:
// //                                 "Record visible structural damage.",
// //                           ),

// //                           const SizedBox(
// //                             height: 18,
// //                           ),

// //                           const _FeatureRow(
// //                             icon: Icons
// //                                 .psychology_alt_outlined,
// //                             title:
// //                                 "AI Analysis",
// //                             description:
// //                                 "Analyze images for crack detection.",
// //                           ),

// //                           const SizedBox(
// //                             height: 18,
// //                           ),

// //                           const _FeatureRow(
// //                             icon: Icons
// //                                 .location_on_outlined,
// //                             title:
// //                                 "Location Tracking",
// //                             description:
// //                                 "Store GPS coordinates with every report.",
// //                           ),

// //                           const SizedBox(
// //                             height: 28,
// //                           ),

// //                           // ============================
// //                           // LOGIN / CONTINUE
// //                           // ============================

// //                           SizedBox(
// //                             width:
// //                                 double.infinity,

// //                             height:
// //                                 54,

// //                             child:
// //                                 ElevatedButton(
// //                               onPressed:
// //                                   () {
// //                                 _continueToApp(
// //                                   context,
// //                                 );
// //                               },

// //                               child:
// //                                   const Row(
// //                                 mainAxisAlignment:
// //                                     MainAxisAlignment
// //                                         .center,

// //                                 children: [
// //                                   Text(
// //                                     "Enter System",
// //                                   ),

// //                                   SizedBox(
// //                                     width:
// //                                         10,
// //                                   ),

// //                                   Icon(
// //                                     Icons
// //                                         .arrow_forward_rounded,
// //                                     size:
// //                                         20,
// //                                   ),
// //                                 ],
// //                               ),
// //                             ),
// //                           ),
// //                         ],
// //                       ),
// //                     ),

// //                     const SizedBox(
// //                       height: 50,
// //                     ),

// //                     // ==================================
// //                     // FOOTER
// //                     // ==================================

// //                     const Row(
// //                       mainAxisAlignment:
// //                           MainAxisAlignment
// //                               .center,

// //                       children: [
// //                         Icon(
// //                           Icons
// //                               .verified_user_outlined,
// //                           size: 16,
// //                           color:
// //                               AppTheme
// //                                   .textSecondary,
// //                         ),

// //                         SizedBox(
// //                           width: 6,
// //                         ),

// //                         Text(
// //                           "AI-Assisted Damage Assessment",
// //                           style:
// //                               TextStyle(
// //                             color:
// //                                 AppTheme
// //                                     .textSecondary,
// //                             fontSize:
// //                                 12,
// //                           ),
// //                         ),
// //                       ],
// //                     ),

// //                     const SizedBox(
// //                       height: 10,
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //             );
// //           },
// //         ),
// //       ),
// //     );
// //   }
// // }

// // // ====================================================
// // // FEATURE ROW
// // // ====================================================

// // class _FeatureRow
// //     extends StatelessWidget {
// //   final IconData icon;
// //   final String title;
// //   final String description;

// //   const _FeatureRow({
// //     required this.icon,
// //     required this.title,
// //     required this.description,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return Row(
// //       crossAxisAlignment:
// //           CrossAxisAlignment.start,

// //       children: [
// //         Container(
// //           width: 44,
// //           height: 44,

// //           decoration:
// //               BoxDecoration(
// //             color: AppTheme.accent
// //                 .withValues(
// //               alpha: 0.10,
// //             ),

// //             borderRadius:
// //                 BorderRadius.circular(
// //               12,
// //             ),
// //           ),

// //           child: Icon(
// //             icon,
// //             color:
// //                 AppTheme.accent,
// //             size: 22,
// //           ),
// //         ),

// //         const SizedBox(
// //           width: 14,
// //         ),

// //         Expanded(
// //           child: Column(
// //             crossAxisAlignment:
// //                 CrossAxisAlignment
// //                     .start,

// //             children: [
// //               Text(
// //                 title,
// //                 style:
// //                     const TextStyle(
// //                   color:
// //                       AppTheme
// //                           .textPrimary,
// //                   fontSize: 15,
// //                   fontWeight:
// //                       FontWeight
// //                           .w700,
// //                 ),
// //               ),

// //               const SizedBox(
// //                 height: 3,
// //               ),

// //               Text(
// //                 description,
// //                 style:
// //                     const TextStyle(
// //                   color:
// //                       AppTheme
// //                           .textSecondary,
// //                   fontSize: 13,
// //                   height: 1.35,
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ),
// //       ],
// //     );
// //   }
// // }



// import 'package:flutter/material.dart';

// import '../services/auth_service.dart';
// import '../theme/app_theme.dart';

// class LoginScreen extends StatefulWidget {
//   const LoginScreen({
//     super.key,
//   });

//   @override
//   State<LoginScreen> createState() =>
//       _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {
//   final _formKey = GlobalKey<FormState>();

//   final _emailController =
//       TextEditingController();

//   final _passwordController =
//       TextEditingController();

//   bool _obscurePassword = true;
//   bool _isLoading = false;

//   // ==================================================
//   // LOGIN
//   // ==================================================

//   Future<void> _login() async {
//     if (_isLoading) return;

//     FocusScope.of(context).unfocus();

//     if (!(_formKey.currentState?.validate() ??
//         false)) {
//       return;
//     }

//     setState(() {
//       _isLoading = true;
//     });

//     try {
//       final user = await AuthService.login(
//         email: _emailController.text,
//         password: _passwordController.text,
//       );

//       if (!mounted) return;

//       final role =
//           user['role']?.toString().toLowerCase();

//       if (role == 'admin') {
//         Navigator.pushNamedAndRemoveUntil(
//           context,
//           '/admin-home',
//           (route) => false,
//         );
//       } else {
//         Navigator.pushNamedAndRemoveUntil(
//           context,
//           '/user-home',
//           (route) => false,
//         );
//       }
//     } catch (e) {
//       if (!mounted) return;

//       _showMessage(
//         _cleanError(e),
//         isError: true,
//       );
//     } finally {
//       if (mounted) {
//         setState(() {
//           _isLoading = false;
//         });
//       }
//     }
//   }

//   // ==================================================
//   // MESSAGE
//   // ==================================================

//   void _showMessage(
//     String message, {
//     bool isError = false,
//   }) {
//     ScaffoldMessenger.of(context)
//       ..hideCurrentSnackBar()
//       ..showSnackBar(
//         SnackBar(
//           content: Text(message),
//           behavior: SnackBarBehavior.floating,
//           backgroundColor:
//               isError ? AppTheme.danger : null,
//         ),
//       );
//   }

//   String _cleanError(Object error) {
//     return error
//         .toString()
//         .replaceFirst(
//           'Exception: ',
//           '',
//         );
//   }

//   // ==================================================
//   // DISPOSE
//   // ==================================================

//   @override
//   void dispose() {
//     _emailController.dispose();
//     _passwordController.dispose();

//     super.dispose();
//   }

//   // ==================================================
//   // UI
//   // ==================================================

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(
//         child: LayoutBuilder(
//           builder: (
//             context,
//             constraints,
//           ) {
//             return SingleChildScrollView(
//               padding:
//                   const EdgeInsets.fromLTRB(
//                 24,
//                 28,
//                 24,
//                 28,
//               ),
//               child: ConstrainedBox(
//                 constraints: BoxConstraints(
//                   minHeight:
//                       constraints.maxHeight - 56,
//                 ),
//                 child: IntrinsicHeight(
//                   child: Form(
//                     key: _formKey,
//                     child: Column(
//                       crossAxisAlignment:
//                           CrossAxisAlignment.center,
//                       children: [
//                         const SizedBox(
//                           height: 18,
//                         ),

//                         // ==============================
//                         // BRAND
//                         // ==============================

//                         Container(
//                           width: 78,
//                           height: 78,
//                           decoration: BoxDecoration(
//                             color: AppTheme.primary,
//                             borderRadius:
//                                 BorderRadius.circular(
//                               22,
//                             ),
//                             boxShadow: [
//                               BoxShadow(
//                                 color: AppTheme.primary
//                                     .withValues(
//                                   alpha: 0.20,
//                                 ),
//                                 blurRadius: 28,
//                                 offset:
//                                     const Offset(
//                                   0,
//                                   10,
//                                 ),
//                               ),
//                             ],
//                           ),
//                           child: const Icon(
//                             Icons
//                                 .domain_verification_outlined,
//                             color: Colors.white,
//                             size: 38,
//                           ),
//                         ),

//                         const SizedBox(
//                           height: 20,
//                         ),

//                         Text(
//                           'Smart Damage',
//                           style: Theme.of(context)
//                               .textTheme
//                               .headlineLarge,
//                         ),

//                         const SizedBox(
//                           height: 6,
//                         ),

//                         const Text(
//                           'Infrastructure Monitoring System',
//                           textAlign: TextAlign.center,
//                           style: TextStyle(
//                             color:
//                                 AppTheme.textSecondary,
//                             fontSize: 14,
//                             fontWeight:
//                                 FontWeight.w500,
//                           ),
//                         ),

//                         const SizedBox(
//                           height: 34,
//                         ),

//                         // ==============================
//                         // LOGIN CARD
//                         // ==============================

//                         Container(
//                           width: double.infinity,
//                           padding:
//                               const EdgeInsets.all(
//                             22,
//                           ),
//                           decoration: BoxDecoration(
//                             color: Colors.white,
//                             borderRadius:
//                                 BorderRadius.circular(
//                               22,
//                             ),
//                             border: Border.all(
//                               color: AppTheme.border,
//                             ),
//                             boxShadow: [
//                               BoxShadow(
//                                 color: Colors.black
//                                     .withValues(
//                                   alpha: 0.035,
//                                 ),
//                                 blurRadius: 24,
//                                 offset:
//                                     const Offset(
//                                   0,
//                                   8,
//                                 ),
//                               ),
//                             ],
//                           ),
//                           child: Column(
//                             crossAxisAlignment:
//                                 CrossAxisAlignment
//                                     .start,
//                             children: [
//                               const Text(
//                                 'Sign In',
//                                 style: TextStyle(
//                                   color: AppTheme
//                                       .textPrimary,
//                                   fontSize: 23,
//                                   fontWeight:
//                                       FontWeight.w800,
//                                 ),
//                               ),

//                               const SizedBox(
//                                 height: 7,
//                               ),

//                               const Text(
//                                 'Sign in to report and track structural damage.',
//                                 style: TextStyle(
//                                   color: AppTheme
//                                       .textSecondary,
//                                   fontSize: 13,
//                                   height: 1.45,
//                                 ),
//                               ),

//                               const SizedBox(
//                                 height: 24,
//                               ),

//                               // EMAIL

//                               TextFormField(
//                                 controller:
//                                     _emailController,
//                                 enabled:
//                                     !_isLoading,
//                                 keyboardType:
//                                     TextInputType
//                                         .emailAddress,
//                                 textInputAction:
//                                     TextInputAction
//                                         .next,
//                                 autofillHints: const [
//                                   AutofillHints
//                                       .email,
//                                 ],
//                                 decoration:
//                                     const InputDecoration(
//                                   labelText:
//                                       'Email Address',
//                                   hintText:
//                                       'name@example.com',
//                                   prefixIcon: Icon(
//                                     Icons
//                                         .mail_outline_rounded,
//                                   ),
//                                 ),
//                                 validator: (value) {
//                                   final email =
//                                       value
//                                               ?.trim() ??
//                                           '';

//                                   if (email.isEmpty) {
//                                     return 'Enter your email address.';
//                                   }

//                                   if (!email.contains(
//                                     '@',
//                                   )) {
//                                     return 'Enter a valid email address.';
//                                   }

//                                   return null;
//                                 },
//                               ),

//                               const SizedBox(
//                                 height: 16,
//                               ),

//                               // PASSWORD

//                               TextFormField(
//                                 controller:
//                                     _passwordController,
//                                 enabled:
//                                     !_isLoading,
//                                 obscureText:
//                                     _obscurePassword,
//                                 textInputAction:
//                                     TextInputAction
//                                         .done,
//                                 autofillHints: const [
//                                   AutofillHints
//                                       .password,
//                                 ],
//                                 onFieldSubmitted:
//                                     (_) {
//                                   _login();
//                                 },
//                                 decoration:
//                                     InputDecoration(
//                                   labelText:
//                                       'Password',
//                                   prefixIcon:
//                                       const Icon(
//                                     Icons
//                                         .lock_outline_rounded,
//                                   ),
//                                   suffixIcon:
//                                       IconButton(
//                                     tooltip:
//                                         _obscurePassword
//                                             ? 'Show password'
//                                             : 'Hide password',
//                                     onPressed:
//                                         _isLoading
//                                             ? null
//                                             : () {
//                                                 setState(
//                                                   () {
//                                                     _obscurePassword =
//                                                         !_obscurePassword;
//                                                   },
//                                                 );
//                                               },
//                                     icon: Icon(
//                                       _obscurePassword
//                                           ? Icons
//                                               .visibility_outlined
//                                           : Icons
//                                               .visibility_off_outlined,
//                                     ),
//                                   ),
//                                 ),
//                                 validator: (value) {
//                                   if (value == null ||
//                                       value.isEmpty) {
//                                     return 'Enter your password.';
//                                   }

//                                   return null;
//                                 },
//                               ),

//                               const SizedBox(
//                                 height: 24,
//                               ),

//                               // LOGIN BUTTON

//                               SizedBox(
//                                 width:
//                                     double.infinity,
//                                 height: 54,
//                                 child:
//                                     ElevatedButton(
//                                   onPressed:
//                                       _isLoading
//                                           ? null
//                                           : _login,
//                                   child: _isLoading
//                                       ? const SizedBox(
//                                           width: 22,
//                                           height: 22,
//                                           child:
//                                               CircularProgressIndicator(
//                                             strokeWidth:
//                                                 2.3,
//                                             color: Colors
//                                                 .white,
//                                           ),
//                                         )
//                                       : const Row(
//                                           mainAxisAlignment:
//                                               MainAxisAlignment
//                                                   .center,
//                                           children: [
//                                             Icon(
//                                               Icons
//                                                   .login_rounded,
//                                               size: 20,
//                                             ),
//                                             SizedBox(
//                                               width: 9,
//                                             ),
//                                             Text(
//                                               'Sign In',
//                                             ),
//                                           ],
//                                         ),
//                                 ),
//                               ),

//                               const SizedBox(
//                                 height: 20,
//                               ),

//                               // SIGN UP

//                               Row(
//                                 mainAxisAlignment:
//                                     MainAxisAlignment
//                                         .center,
//                                 children: [
//                                   const Flexible(
//                                     child: Text(
//                                       "Don't have an account?",
//                                       style:
//                                           TextStyle(
//                                         color: AppTheme
//                                             .textSecondary,
//                                         fontSize: 13,
//                                       ),
//                                     ),
//                                   ),
//                                   TextButton(
//                                     onPressed:
//                                         _isLoading
//                                             ? null
//                                             : () {
//                                                 Navigator
//                                                     .pushNamed(
//                                                   context,
//                                                   '/signup',
//                                                 );
//                                               },
//                                     child:
//                                         const Text(
//                                       'Sign Up',
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ],
//                           ),
//                         ),

//                         const Spacer(),

//                         const SizedBox(
//                           height: 30,
//                         ),

//                         const Row(
//                           mainAxisAlignment:
//                               MainAxisAlignment.center,
//                           children: [
//                             Icon(
//                               Icons
//                                   .verified_user_outlined,
//                               size: 16,
//                               color: AppTheme
//                                   .textSecondary,
//                             ),
//                             SizedBox(
//                               width: 6,
//                             ),
//                             Text(
//                               'Secure AI-Assisted Damage Monitoring',
//                               style: TextStyle(
//                                 color: AppTheme
//                                     .textSecondary,
//                                 fontSize: 11,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

import '../services/auth_service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({
    super.key,
  });

  @override
  State<LoginScreen> createState() =>
      _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  static const Color _navy = Color(0xFF071E3D);
  static const Color _navyLight = Color(0xFF124E78);
  static const Color _teal = Color(0xFF0B8C8F);
  static const Color _accent = Color(0xFF0EA5A4);
  static const Color _dark = Color(0xFF0F172A);
  static const Color _muted = Color(0xFF64748B);
  static const Color _background = Color(0xFFF4F7FB);
  static const Color _border = Color(0xFFE2E8F0);
  static const Color _danger = Color(0xFFDC2626);

  final _formKey = GlobalKey<FormState>();

  final _emailController =
      TextEditingController();

  final _passwordController =
      TextEditingController();

  bool _obscurePassword = true;
  bool _isLoading = false;

  // ============================================================
  // LOGIN
  // ============================================================

  Future<void> _login() async {
    if (_isLoading) return;

    FocusScope.of(context).unfocus();

    if (!(_formKey.currentState?.validate() ??
        false)) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final user = await AuthService.login(
        email: _emailController.text,
        password: _passwordController.text,
      );

      if (!mounted) return;

      final role =
          user['role']?.toString().toLowerCase();

      if (role == 'admin') {
        Navigator.pushNamedAndRemoveUntil(
          context,
          '/admin-home',
          (route) => false,
        );
      } else {
        Navigator.pushNamedAndRemoveUntil(
          context,
          '/user-home',
          (route) => false,
        );
      }
    } catch (e) {
      if (!mounted) return;

      _showMessage(
        _cleanError(e),
        isError: true,
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  // ============================================================
  // MESSAGE
  // ============================================================

  void _showMessage(
    String message, {
    bool isError = false,
  }) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(
                isError
                    ? Icons.error_outline_rounded
                    : Icons.check_circle_outline_rounded,
                color: Colors.white,
                size: 19,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  message,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          behavior: SnackBarBehavior.floating,
          backgroundColor:
              isError ? _danger : _teal,
          margin: const EdgeInsets.all(16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      );
  }

  String _cleanError(Object error) {
    return error
        .toString()
        .replaceFirst(
          'Exception: ',
          '',
        );
  }

  // ============================================================
  // DISPOSE
  // ============================================================

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();

    super.dispose();
  }

  // ============================================================
  // UI
  // ============================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (
            context,
            constraints,
          ) {
            return SingleChildScrollView(
              keyboardDismissBehavior:
                  ScrollViewKeyboardDismissBehavior
                      .onDrag,
              padding: const EdgeInsets.fromLTRB(
                18,
                16,
                18,
                24,
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight:
                      constraints.maxHeight - 40,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints:
                        const BoxConstraints(
                      maxWidth: 470,
                    ),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment
                                .stretch,
                        children: [
                          // =====================================
                          // PREMIUM BRAND HERO
                          // =====================================

                          _buildBrandHero(),

                          const SizedBox(height: 18),

                          // =====================================
                          // LOGIN CARD
                          // =====================================

                          _buildLoginCard(),

                          const SizedBox(height: 18),

                          // =====================================
                          // SECURITY FOOTER
                          // =====================================

                          const _SecurityFooter(),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  // ============================================================
  // BRAND HERO
  // ============================================================

  Widget _buildBrandHero() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: _navy.withValues(
              alpha: 0.22,
            ),
            blurRadius: 30,
            offset: const Offset(
              0,
              13,
            ),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                _navy,
                _navyLight,
                _teal,
              ],
              stops: [
                0,
                0.58,
                1,
              ],
            ),
          ),
          child: Stack(
            children: [
              // Large decorative circle.
              Positioned(
                right: -75,
                top: -80,
                child: Container(
                  width: 220,
                  height: 220,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white
                        .withValues(
                      alpha: 0.055,
                    ),
                  ),
                ),
              ),

              // Teal glow.
              Positioned(
                left: -70,
                bottom: -100,
                child: Container(
                  width: 220,
                  height: 220,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(
                      0xFF5EEAD4,
                    ).withValues(
                      alpha: 0.06,
                    ),
                  ),
                ),
              ),

              // Decorative building icon.
              Positioned(
                right: 16,
                bottom: 10,
                child: Icon(
                  Icons.apartment_rounded,
                  size: 115,
                  color: Colors.white
                      .withValues(
                    alpha: 0.045,
                  ),
                ),
              ),

              Padding(
                padding:
                    const EdgeInsets.fromLTRB(
                  22,
                  22,
                  22,
                  24,
                ),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        // Logo
                        Container(
                          width: 52,
                          height: 52,
                          decoration:
                              BoxDecoration(
                            color: Colors.white
                                .withValues(
                              alpha: 0.12,
                            ),
                            borderRadius:
                                BorderRadius
                                    .circular(
                              17,
                            ),
                            border: Border.all(
                              color: Colors.white
                                  .withValues(
                                alpha: 0.14,
                              ),
                            ),
                          ),
                          child: const Icon(
                            Icons
                                .domain_verification_outlined,
                            color:
                                Color(0xFF7EF2E6),
                            size: 27,
                          ),
                        ),

                        const SizedBox(width: 12),

                        const Expanded(
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment
                                    .start,
                            children: [
                              Text(
                                'SMART DAMAGE',
                                style: TextStyle(
                                  color:
                                      Colors.white,
                                  fontSize: 17,
                                  fontWeight:
                                      FontWeight
                                          .w900,
                                  letterSpacing:
                                      0.5,
                                ),
                              ),
                              SizedBox(height: 3),
                              Text(
                                'Structural Monitoring System',
                                style: TextStyle(
                                  color: Color(
                                    0xFFC2D9E0,
                                  ),
                                  fontSize: 9.5,
                                  fontWeight:
                                      FontWeight
                                          .w600,
                                ),
                              ),
                            ],
                          ),
                        ),

                        Container(
                          padding:
                              const EdgeInsets
                                  .symmetric(
                            horizontal: 9,
                            vertical: 6,
                          ),
                          decoration:
                              BoxDecoration(
                            color: const Color(
                              0xFF5EEAD4,
                            ).withValues(
                              alpha: 0.11,
                            ),
                            borderRadius:
                                BorderRadius
                                    .circular(
                              30,
                            ),
                            border: Border.all(
                              color: const Color(
                                0xFF5EEAD4,
                              ).withValues(
                                alpha: 0.15,
                              ),
                            ),
                          ),
                          child: const Row(
                            mainAxisSize:
                                MainAxisSize.min,
                            children: [
                              _HeroStatusDot(),
                              SizedBox(width: 5),
                              Text(
                                'READY',
                                style: TextStyle(
                                  color: Color(
                                    0xFFA7F3E8,
                                  ),
                                  fontSize: 7.5,
                                  fontWeight:
                                      FontWeight
                                          .w900,
                                  letterSpacing:
                                      0.6,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 28),

                    const Text(
                      'Monitor smarter.\nRespond faster.',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 29,
                        height: 1.05,
                        fontWeight:
                            FontWeight.w900,
                        letterSpacing: -0.8,
                      ),
                    ),

                    const SizedBox(height: 10),

                    const SizedBox(
                      width: 340,
                      child: Text(
                        'AI-assisted structural damage reporting, prioritization and monitoring in one system.',
                        style: TextStyle(
                          color:
                              Color(0xFFC9DDE4),
                          fontSize: 11,
                          height: 1.5,
                          fontWeight:
                              FontWeight.w500,
                        ),
                      ),
                    ),

                    const SizedBox(height: 19),

                    const Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        _HeroFeature(
                          icon: Icons
                              .psychology_alt_outlined,
                          label: 'AI Detection',
                        ),
                        _HeroFeature(
                          icon: Icons
                              .location_on_outlined,
                          label: 'GPS Reports',
                        ),
                        _HeroFeature(
                          icon: Icons
                              .track_changes_rounded,
                          label: 'Status Tracking',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ============================================================
  // LOGIN CARD
  // ============================================================

  Widget _buildLoginCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(
        20,
        21,
        20,
        19,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(
          26,
        ),
        border: Border.all(
          color: _border,
        ),
        boxShadow: [
          BoxShadow(
            color: _dark.withValues(
              alpha: 0.055,
            ),
            blurRadius: 25,
            offset: const Offset(
              0,
              9,
            ),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Container(
                width: 43,
                height: 43,
                decoration: BoxDecoration(
                  gradient:
                      const LinearGradient(
                    begin: Alignment.topLeft,
                    end:
                        Alignment.bottomRight,
                    colors: [
                      Color(0xFFDDF9F6),
                      Color(0xFFEAF7FB),
                    ],
                  ),
                  borderRadius:
                      BorderRadius.circular(
                    13,
                  ),
                ),
                child: const Icon(
                  Icons
                      .shield_outlined,
                  color: _accent,
                  size: 22,
                ),
              ),

              const SizedBox(width: 12),

              const Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Welcome back',
                      style: TextStyle(
                        color: _dark,
                        fontSize: 21,
                        fontWeight:
                            FontWeight.w900,
                        letterSpacing: -0.3,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Sign in to access your monitoring workspace.',
                      style: TextStyle(
                        color: _muted,
                        fontSize: 10.5,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 22),

          // ==================================================
          // EMAIL
          // ==================================================

          const _FieldLabel(
            text: 'EMAIL ADDRESS',
          ),

          const SizedBox(height: 7),

          TextFormField(
            controller: _emailController,
            enabled: !_isLoading,
            keyboardType:
                TextInputType.emailAddress,
            textInputAction:
                TextInputAction.next,
            autofillHints: const [
              AutofillHints.email,
            ],
            style: const TextStyle(
              color: _dark,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
            decoration: _inputDecoration(
              hintText: 'name@example.com',
              icon: Icons.mail_outline_rounded,
            ),
            validator: (value) {
              final email =
                  value?.trim() ?? '';

              if (email.isEmpty) {
                return 'Enter your email address.';
              }

              if (!email.contains('@')) {
                return 'Enter a valid email address.';
              }

              return null;
            },
          ),

          const SizedBox(height: 16),

          // ==================================================
          // PASSWORD
          // ==================================================

          const _FieldLabel(
            text: 'PASSWORD',
          ),

          const SizedBox(height: 7),

          TextFormField(
            controller: _passwordController,
            enabled: !_isLoading,
            obscureText: _obscurePassword,
            textInputAction:
                TextInputAction.done,
            autofillHints: const [
              AutofillHints.password,
            ],
            onFieldSubmitted: (_) {
              _login();
            },
            style: const TextStyle(
              color: _dark,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
            decoration: _inputDecoration(
              hintText: 'Enter your password',
              icon: Icons.lock_outline_rounded,
              suffixIcon: IconButton(
                tooltip: _obscurePassword
                    ? 'Show password'
                    : 'Hide password',
                onPressed: _isLoading
                    ? null
                    : () {
                        setState(() {
                          _obscurePassword =
                              !_obscurePassword;
                        });
                      },
                icon: Icon(
                  _obscurePassword
                      ? Icons
                          .visibility_outlined
                      : Icons
                          .visibility_off_outlined,
                  color: _muted,
                  size: 20,
                ),
              ),
            ),
            validator: (value) {
              if (value == null ||
                  value.isEmpty) {
                return 'Enter your password.';
              }

              return null;
            },
          ),

          const SizedBox(height: 21),

          // ==================================================
          // SIGN IN BUTTON
          // ==================================================

          SizedBox(
            width: double.infinity,
            height: 55,
            child: Material(
              color: Colors.transparent,
              borderRadius:
                  BorderRadius.circular(17),
              child: InkWell(
                onTap:
                    _isLoading ? null : _login,
                borderRadius:
                    BorderRadius.circular(17),
                child: Ink(
                  decoration: BoxDecoration(
                    gradient: _isLoading
                        ? const LinearGradient(
                            colors: [
                              Color(0xFF64748B),
                              Color(0xFF94A3B8),
                            ],
                          )
                        : const LinearGradient(
                            begin:
                                Alignment.topLeft,
                            end: Alignment
                                .bottomRight,
                            colors: [
                              _navyLight,
                              _teal,
                            ],
                          ),
                    borderRadius:
                        BorderRadius.circular(
                      17,
                    ),
                    boxShadow: _isLoading
                        ? []
                        : [
                            BoxShadow(
                              color: _teal
                                  .withValues(
                                alpha: 0.22,
                              ),
                              blurRadius: 16,
                              offset:
                                  const Offset(
                                0,
                                7,
                              ),
                            ),
                          ],
                  ),
                  child: Center(
                    child: _isLoading
                        ? const SizedBox(
                            width: 21,
                            height: 21,
                            child:
                                CircularProgressIndicator(
                              strokeWidth: 2.2,
                              color:
                                  Colors.white,
                            ),
                          )
                        : const Row(
                            mainAxisAlignment:
                                MainAxisAlignment
                                    .center,
                            children: [
                              Icon(
                                Icons
                                    .login_rounded,
                                color:
                                    Colors.white,
                                size: 19,
                              ),
                              SizedBox(width: 9),
                              Text(
                                'SIGN IN',
                                style: TextStyle(
                                  color:
                                      Colors.white,
                                  fontSize: 12,
                                  fontWeight:
                                      FontWeight
                                          .w900,
                                  letterSpacing:
                                      0.7,
                                ),
                              ),
                              SizedBox(width: 9),
                              Icon(
                                Icons
                                    .arrow_forward_rounded,
                                color:
                                    Colors.white,
                                size: 18,
                              ),
                            ],
                          ),
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 18),

          // ==================================================
          // SIGN UP
          // ==================================================

          Row(
            mainAxisAlignment:
                MainAxisAlignment.center,
            children: [
              const Flexible(
                child: Text(
                  "Don't have an account?",
                  style: TextStyle(
                    color: _muted,
                    fontSize: 11.5,
                    fontWeight:
                        FontWeight.w500,
                  ),
                ),
              ),

              const SizedBox(width: 3),

              TextButton(
                onPressed: _isLoading
                    ? null
                    : () {
                        Navigator.pushNamed(
                          context,
                          '/signup',
                        );
                      },
                style: TextButton.styleFrom(
                  foregroundColor: _accent,
                  padding:
                      const EdgeInsets.symmetric(
                    horizontal: 7,
                    vertical: 4,
                  ),
                ),
                child: const Text(
                  'Create Account',
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight:
                        FontWeight.w900,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ============================================================
  // INPUT DECORATION
  // ============================================================

  InputDecoration _inputDecoration({
    required String hintText,
    required IconData icon,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      hintText: hintText,
      hintStyle: const TextStyle(
        color: Color(0xFF94A3B8),
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ),

      prefixIcon: Icon(
        icon,
        color: _accent,
        size: 20,
      ),

      suffixIcon: suffixIcon,

      filled: true,
      fillColor: const Color(0xFFF8FAFC),

      contentPadding:
          const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 16,
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(15),
        borderSide: const BorderSide(
          color: _border,
        ),
      ),

      disabledBorder: OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(15),
        borderSide: const BorderSide(
          color: _border,
        ),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(15),
        borderSide: const BorderSide(
          color: _accent,
          width: 1.5,
        ),
      ),

      errorBorder: OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(15),
        borderSide: const BorderSide(
          color: _danger,
        ),
      ),

      focusedErrorBorder:
          OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(15),
        borderSide: const BorderSide(
          color: _danger,
          width: 1.5,
        ),
      ),

      errorStyle: const TextStyle(
        fontSize: 10,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}

// ============================================================
// FIELD LABEL
// ============================================================

class _FieldLabel extends StatelessWidget {
  final String text;

  const _FieldLabel({
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        color: Color(0xFF475569),
        fontSize: 8.5,
        fontWeight: FontWeight.w900,
        letterSpacing: 0.9,
      ),
    );
  }
}

// ============================================================
// HERO FEATURE
// ============================================================

class _HeroFeature extends StatelessWidget {
  final IconData icon;
  final String label;

  const _HeroFeature({
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 7,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withValues(
          alpha: 0.075,
        ),
        borderRadius: BorderRadius.circular(
          30,
        ),
        border: Border.all(
          color: Colors.white.withValues(
            alpha: 0.09,
          ),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: const Color(0xFF8EE7DF),
            size: 12,
          ),
          const SizedBox(width: 5),
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFFD4E7E9),
              fontSize: 8,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// HERO STATUS DOT
// ============================================================

class _HeroStatusDot extends StatelessWidget {
  const _HeroStatusDot();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 6,
      height: 6,
      decoration: BoxDecoration(
        color: const Color(0xFF5EEAD4),
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: const Color(
              0xFF5EEAD4,
            ).withValues(
              alpha: 0.65,
            ),
            blurRadius: 6,
          ),
        ],
      ),
    );
  }
}

// ============================================================
// SECURITY FOOTER
// ============================================================

class _SecurityFooter extends StatelessWidget {
  const _SecurityFooter();

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Row(
          mainAxisAlignment:
              MainAxisAlignment.center,
          children: [
            Icon(
              Icons
                  .verified_user_outlined,
              color: Color(0xFF64748B),
              size: 14,
            ),
            SizedBox(width: 6),
            Flexible(
              child: Text(
                'Secure AI-Assisted Damage Monitoring',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF64748B),
                  fontSize: 9.5,
                  fontWeight:
                      FontWeight.w600,
                ),
              ),
            ),
          ],
        ),

        SizedBox(height: 5),

        Text(
          'Structural monitoring support • Not a replacement for professional inspection',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Color(0xFF94A3B8),
            fontSize: 8,
            height: 1.4,
          ),
        ),
      ],
    );
  }
}