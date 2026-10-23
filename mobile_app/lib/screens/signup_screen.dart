// import 'package:flutter/material.dart';
// import 'package:geolocator/geolocator.dart';

// import '../services/auth_service.dart';
// import '../theme/app_theme.dart';

// class SignupScreen extends StatefulWidget {
//   const SignupScreen({
//     super.key,
//   });

//   @override
//   State<SignupScreen> createState() =>
//       _SignupScreenState();
// }

// class _SignupScreenState
//     extends State<SignupScreen> {
//   final _formKey = GlobalKey<FormState>();

//   final _fullNameController =
//       TextEditingController();

//   final _emailController =
//       TextEditingController();

//   final _passwordController =
//       TextEditingController();

//   final _confirmPasswordController =
//       TextEditingController();

//   final _flatNumberController =
//       TextEditingController();

//   final _addressController =
//       TextEditingController();

//   String? _buildingType;
//   String? _locationSensitivity;

//   double? _latitude;
//   double? _longitude;

//   bool _isGettingLocation = false;
//   bool _isCreatingAccount = false;

//   bool _obscurePassword = true;
//   bool _obscureConfirmPassword = true;

//   final List<String> _buildingTypes = const [
//     'Residential',
//     'Commercial',
//     'Public Infrastructure',
//   ];

//   final List<String> _sensitivityLevels =
//       const [
//     'Low',
//     'Moderate',
//     'High',
//   ];

//   // ==================================================
//   // GPS
//   // ==================================================

//   Future<void> _getLocation() async {
//     if (_isGettingLocation) return;

//     setState(() {
//       _isGettingLocation = true;
//     });

//     try {
//       bool serviceEnabled =
//           await Geolocator
//               .isLocationServiceEnabled();

//       if (!serviceEnabled) {
//         throw Exception(
//           'Please enable location services.',
//         );
//       }

//       LocationPermission permission =
//           await Geolocator.checkPermission();

//       if (permission ==
//           LocationPermission.denied) {
//         permission =
//             await Geolocator
//                 .requestPermission();
//       }

//       if (permission ==
//               LocationPermission.denied ||
//           permission ==
//               LocationPermission
//                   .deniedForever) {
//         throw Exception(
//           'Location permission is required to save your property location.',
//         );
//       }

//       final position =
//     await Geolocator.getCurrentPosition(
//   desiredAccuracy: LocationAccuracy.high,
// );

//       if (!mounted) return;

//       setState(() {
//         _latitude =
//             position.latitude;
//         _longitude =
//             position.longitude;
//       });

//       _showMessage(
//         'Property location captured.',
//       );
//     } catch (e) {
//       if (!mounted) return;

//       _showMessage(
//         _cleanError(e),
//         isError: true,
//       );
//     } finally {
//       if (mounted) {
//         setState(() {
//           _isGettingLocation =
//               false;
//         });
//       }
//     }
//   }

//   // ==================================================
//   // CREATE ACCOUNT
//   // ==================================================

//   Future<void> _signup() async {
//     if (_isCreatingAccount) return;

//     FocusScope.of(context).unfocus();

//     if (!(_formKey.currentState
//             ?.validate() ??
//         false)) {
//       return;
//     }

//     if (_buildingType == null) {
//       _showMessage(
//         'Select a building type.',
//         isError: true,
//       );
//       return;
//     }

//     if (_locationSensitivity ==
//         null) {
//       _showMessage(
//         'Select location sensitivity.',
//         isError: true,
//       );
//       return;
//     }

//     if (_latitude == null ||
//         _longitude == null) {
//       _showMessage(
//         'Capture your property GPS location first.',
//         isError: true,
//       );
//       return;
//     }

//     if (_passwordController.text !=
//         _confirmPasswordController
//             .text) {
//       _showMessage(
//         'Passwords do not match.',
//         isError: true,
//       );
//       return;
//     }

//     setState(() {
//       _isCreatingAccount = true;
//     });

//     try {
//       final user =
//           await AuthService.signup(
//         fullName:
//             _fullNameController.text,
//         email:
//             _emailController.text,
//         password:
//             _passwordController.text,
//         flatNumber:
//             _flatNumberController.text,
//         address:
//             _addressController.text,
//         buildingType:
//             _buildingType!,
//         locationSensitivity:
//             _locationSensitivity!,
//         latitude: _latitude!,
//         longitude: _longitude!,
//       );

//       if (!mounted) return;

//       final role =
//           user['role']
//               ?.toString()
//               .toLowerCase();

//       if (role == 'admin') {
//         Navigator
//             .pushNamedAndRemoveUntil(
//           context,
//           '/admin-home',
//           (route) => false,
//         );
//       } else {
//         Navigator
//             .pushNamedAndRemoveUntil(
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
//           _isCreatingAccount =
//               false;
//         });
//       }
//     }
//   }

//   // ==================================================
//   // HELPERS
//   // ==================================================

//   String _cleanError(
//     Object error,
//   ) {
//     return error
//         .toString()
//         .replaceFirst(
//           'Exception: ',
//           '',
//         );
//   }

//   void _showMessage(
//     String message, {
//     bool isError = false,
//   }) {
//     ScaffoldMessenger.of(context)
//       ..hideCurrentSnackBar()
//       ..showSnackBar(
//         SnackBar(
//           content: Text(
//             message,
//           ),
//           behavior:
//               SnackBarBehavior.floating,
//           backgroundColor:
//               isError
//                   ? AppTheme.danger
//                   : AppTheme.success,
//         ),
//       );
//   }

//   // ==================================================
//   // DISPOSE
//   // ==================================================

//   @override
//   void dispose() {
//     _fullNameController.dispose();
//     _emailController.dispose();
//     _passwordController.dispose();
//     _confirmPasswordController
//         .dispose();
//     _flatNumberController.dispose();
//     _addressController.dispose();

//     super.dispose();
//   }

//   // ==================================================
//   // UI
//   // ==================================================

//   @override
//   Widget build(
//     BuildContext context,
//   ) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(
//           'Create Account',
//         ),
//       ),
//       body: SafeArea(
//         child:
//             SingleChildScrollView(
//           padding:
//               const EdgeInsets.fromLTRB(
//             20,
//             12,
//             20,
//             32,
//           ),
//           child: Form(
//             key: _formKey,
//             child: Column(
//               crossAxisAlignment:
//                   CrossAxisAlignment
//                       .start,
//               children: [
//                 const _SignupHeader(),

//                 const SizedBox(
//                   height: 24,
//                 ),

//                 // ==============================
//                 // ACCOUNT
//                 // ==============================

//                 const _SectionTitle(
//                   icon: Icons
//                       .person_outline_rounded,
//                   title:
//                       'Account Information',
//                   subtitle:
//                       'Your details for signing in and identifying your reports.',
//                 ),

//                 const SizedBox(
//                   height: 12,
//                 ),

//                 _SectionCard(
//                   child: Column(
//                     children: [
//                       TextFormField(
//                         controller:
//                             _fullNameController,
//                         enabled:
//                             !_isCreatingAccount,
//                         textInputAction:
//                             TextInputAction
//                                 .next,
//                         decoration:
//                             const InputDecoration(
//                           labelText:
//                               'Full Name',
//                           prefixIcon:
//                               Icon(
//                             Icons
//                                 .badge_outlined,
//                           ),
//                         ),
//                         validator:
//                             (value) {
//                           if (value
//                                   ?.trim()
//                                   .isEmpty ??
//                               true) {
//                             return 'Enter your full name.';
//                           }

//                           return null;
//                         },
//                       ),

//                       const SizedBox(
//                         height: 15,
//                       ),

//                       TextFormField(
//                         controller:
//                             _emailController,
//                         enabled:
//                             !_isCreatingAccount,
//                         keyboardType:
//                             TextInputType
//                                 .emailAddress,
//                         textInputAction:
//                             TextInputAction
//                                 .next,
//                         decoration:
//                             const InputDecoration(
//                           labelText:
//                               'Email Address',
//                           prefixIcon:
//                               Icon(
//                             Icons
//                                 .mail_outline_rounded,
//                           ),
//                         ),
//                         validator:
//                             (value) {
//                           final email =
//                               value
//                                       ?.trim() ??
//                                   '';

//                           if (email
//                               .isEmpty) {
//                             return 'Enter your email address.';
//                           }

//                           if (!email
//                               .contains(
//                             '@',
//                           )) {
//                             return 'Enter a valid email address.';
//                           }

//                           return null;
//                         },
//                       ),

//                       const SizedBox(
//                         height: 15,
//                       ),

//                       TextFormField(
//                         controller:
//                             _passwordController,
//                         enabled:
//                             !_isCreatingAccount,
//                         obscureText:
//                             _obscurePassword,
//                         textInputAction:
//                             TextInputAction
//                                 .next,
//                         decoration:
//                             InputDecoration(
//                           labelText:
//                               'Password',
//                           prefixIcon:
//                               const Icon(
//                             Icons
//                                 .lock_outline_rounded,
//                           ),
//                           suffixIcon:
//                               IconButton(
//                             onPressed:
//                                 _isCreatingAccount
//                                     ? null
//                                     : () {
//                                         setState(
//                                           () {
//                                             _obscurePassword =
//                                                 !_obscurePassword;
//                                           },
//                                         );
//                                       },
//                             icon: Icon(
//                               _obscurePassword
//                                   ? Icons
//                                       .visibility_outlined
//                                   : Icons
//                                       .visibility_off_outlined,
//                             ),
//                           ),
//                         ),
//                         validator:
//                             (value) {
//                           if (value ==
//                                   null ||
//                               value.length <
//                                   6) {
//                             return 'Password must contain at least 6 characters.';
//                           }

//                           return null;
//                         },
//                       ),

//                       const SizedBox(
//                         height: 15,
//                       ),

//                       TextFormField(
//                         controller:
//                             _confirmPasswordController,
//                         enabled:
//                             !_isCreatingAccount,
//                         obscureText:
//                             _obscureConfirmPassword,
//                         textInputAction:
//                             TextInputAction
//                                 .next,
//                         decoration:
//                             InputDecoration(
//                           labelText:
//                               'Confirm Password',
//                           prefixIcon:
//                               const Icon(
//                             Icons
//                                 .lock_reset_rounded,
//                           ),
//                           suffixIcon:
//                               IconButton(
//                             onPressed:
//                                 _isCreatingAccount
//                                     ? null
//                                     : () {
//                                         setState(
//                                           () {
//                                             _obscureConfirmPassword =
//                                                 !_obscureConfirmPassword;
//                                           },
//                                         );
//                                       },
//                             icon: Icon(
//                               _obscureConfirmPassword
//                                   ? Icons
//                                       .visibility_outlined
//                                   : Icons
//                                       .visibility_off_outlined,
//                             ),
//                           ),
//                         ),
//                         validator:
//                             (value) {
//                           if (value ==
//                                   null ||
//                               value.isEmpty) {
//                             return 'Confirm your password.';
//                           }

//                           if (value !=
//                               _passwordController
//                                   .text) {
//                             return 'Passwords do not match.';
//                           }

//                           return null;
//                         },
//                       ),
//                     ],
//                   ),
//                 ),

//                 const SizedBox(
//                   height: 28,
//                 ),

//                 // ==============================
//                 // PROPERTY
//                 // ==============================

//                 const _SectionTitle(
//                   icon: Icons
//                       .home_work_outlined,
//                   title:
//                       'Saved Property',
//                   subtitle:
//                       'These details can be reused when you submit future damage reports.',
//                 ),

//                 const SizedBox(
//                   height: 12,
//                 ),

//                 _SectionCard(
//                   child: Column(
//                     children: [
//                       TextFormField(
//                         controller:
//                             _flatNumberController,
//                         enabled:
//                             !_isCreatingAccount,
//                         textInputAction:
//                             TextInputAction
//                                 .next,
//                         decoration:
//                             const InputDecoration(
//                           labelText:
//                               'Flat / House Number',
//                           prefixIcon:
//                               Icon(
//                             Icons
//                                 .home_outlined,
//                           ),
//                         ),
//                         validator:
//                             (value) {
//                           if (value
//                                   ?.trim()
//                                   .isEmpty ??
//                               true) {
//                             return 'Enter flat or house number.';
//                           }

//                           return null;
//                         },
//                       ),

//                       const SizedBox(
//                         height: 15,
//                       ),

//                       TextFormField(
//                         controller:
//                             _addressController,
//                         enabled:
//                             !_isCreatingAccount,
//                         textInputAction:
//                             TextInputAction
//                                 .next,
//                         minLines: 1,
//                         maxLines: 3,
//                         decoration:
//                             const InputDecoration(
//                           labelText:
//                               'Area / Address',
//                           prefixIcon:
//                               Icon(
//                             Icons
//                                 .location_on_outlined,
//                           ),
//                         ),
//                         validator:
//                             (value) {
//                           if (value
//                                   ?.trim()
//                                   .isEmpty ??
//                               true) {
//                             return 'Enter your property address.';
//                           }

//                           return null;
//                         },
//                       ),

//                       const SizedBox(
//                         height: 15,
//                       ),

//                       DropdownButtonFormField<
//                           String>(
//                         initialValue:
//                             _buildingType,
//                         decoration:
//                             const InputDecoration(
//                           labelText:
//                               'Building Type',
//                           prefixIcon:
//                               Icon(
//                             Icons
//                                 .apartment_outlined,
//                           ),
//                         ),
//                         items:
//                             _buildingTypes
//                                 .map(
//                                   (
//                                     type,
//                                   ) =>
//                                       DropdownMenuItem(
//                                     value:
//                                         type,
//                                     child:
//                                         Text(
//                                       type,
//                                     ),
//                                   ),
//                                 )
//                                 .toList(),
//                         onChanged:
//                             _isCreatingAccount
//                                 ? null
//                                 : (value) {
//                                     setState(
//                                       () {
//                                         _buildingType =
//                                             value;
//                                       },
//                                     );
//                                   },
//                         validator:
//                             (value) {
//                           if (value ==
//                               null) {
//                             return 'Select building type.';
//                           }

//                           return null;
//                         },
//                       ),

//                       const SizedBox(
//                         height: 15,
//                       ),

//                       DropdownButtonFormField<
//                           String>(
//                         initialValue:
//                             _locationSensitivity,
//                         decoration:
//                             const InputDecoration(
//                           labelText:
//                               'Location Sensitivity',
//                           prefixIcon:
//                               Icon(
//                             Icons
//                                 .shield_outlined,
//                           ),
//                         ),
//                         items:
//                             _sensitivityLevels
//                                 .map(
//                                   (
//                                     level,
//                                   ) =>
//                                       DropdownMenuItem(
//                                     value:
//                                         level,
//                                     child:
//                                         Text(
//                                       level,
//                                     ),
//                                   ),
//                                 )
//                                 .toList(),
//                         onChanged:
//                             _isCreatingAccount
//                                 ? null
//                                 : (value) {
//                                     setState(
//                                       () {
//                                         _locationSensitivity =
//                                             value;
//                                       },
//                                     );
//                                   },
//                         validator:
//                             (value) {
//                           if (value ==
//                               null) {
//                             return 'Select location sensitivity.';
//                           }

//                           return null;
//                         },
//                       ),
//                     ],
//                   ),
//                 ),

//                 const SizedBox(
//                   height: 28,
//                 ),

//                 // ==============================
//                 // GPS
//                 // ==============================

//                 const _SectionTitle(
//                   icon: Icons
//                       .my_location_rounded,
//                   title:
//                       'Property Location',
//                   subtitle:
//                       'Capture the GPS coordinates of your saved property.',
//                 ),

//                 const SizedBox(
//                   height: 12,
//                 ),

//                 _SectionCard(
//                   child: Column(
//                     children: [
//                       if (_latitude !=
//                               null &&
//                           _longitude !=
//                               null)
//                         Container(
//                           width:
//                               double.infinity,
//                           padding:
//                               const EdgeInsets
//                                   .all(
//                             14,
//                           ),
//                           margin:
//                               const EdgeInsets
//                                   .only(
//                             bottom: 14,
//                           ),
//                           decoration:
//                               BoxDecoration(
//                             color: AppTheme
//                                 .success
//                                 .withValues(
//                               alpha:
//                                   0.07,
//                             ),
//                             borderRadius:
//                                 BorderRadius
//                                     .circular(
//                               13,
//                             ),
//                             border:
//                                 Border.all(
//                               color: AppTheme
//                                   .success
//                                   .withValues(
//                                 alpha:
//                                     0.18,
//                               ),
//                             ),
//                           ),
//                           child: Row(
//                             children: [
//                               const Icon(
//                                 Icons
//                                     .check_circle_outline_rounded,
//                                 color:
//                                     AppTheme
//                                         .success,
//                               ),

//                               const SizedBox(
//                                 width: 10,
//                               ),

//                               Expanded(
//                                 child:
//                                     Column(
//                                   crossAxisAlignment:
//                                       CrossAxisAlignment
//                                           .start,
//                                   children: [
//                                     const Text(
//                                       'Location captured',
//                                       style:
//                                           TextStyle(
//                                         color: AppTheme
//                                             .success,
//                                         fontWeight:
//                                             FontWeight
//                                                 .w800,
//                                       ),
//                                     ),
//                                     const SizedBox(
//                                       height:
//                                           3,
//                                     ),
//                                     Text(
//                                       '${_latitude!.toStringAsFixed(6)}, ${_longitude!.toStringAsFixed(6)}',
//                                       style:
//                                           const TextStyle(
//                                         color: AppTheme
//                                             .textSecondary,
//                                         fontSize:
//                                             11,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),

//                       SizedBox(
//                         width:
//                             double.infinity,
//                         height: 50,
//                         child:
//                             OutlinedButton.icon(
//                           onPressed:
//                               _isGettingLocation ||
//                                       _isCreatingAccount
//                                   ? null
//                                   : _getLocation,
//                           icon:
//                               _isGettingLocation
//                                   ? const SizedBox(
//                                       width:
//                                           18,
//                                       height:
//                                           18,
//                                       child:
//                                           CircularProgressIndicator(
//                                         strokeWidth:
//                                             2,
//                                       ),
//                                     )
//                                   : const Icon(
//                                       Icons
//                                           .my_location_rounded,
//                                     ),
//                           label: Text(
//                             _latitude ==
//                                     null
//                                 ? 'Capture Current Location'
//                                 : 'Update Location',
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),

//                 const SizedBox(
//                   height: 30,
//                 ),

//                 // ==============================
//                 // CREATE ACCOUNT
//                 // ==============================

//                 SizedBox(
//                   width:
//                       double.infinity,
//                   height: 55,
//                   child:
//                       ElevatedButton(
//                     onPressed:
//                         _isCreatingAccount
//                             ? null
//                             : _signup,
//                     child:
//                         _isCreatingAccount
//                             ? const SizedBox(
//                                 width: 22,
//                                 height: 22,
//                                 child:
//                                     CircularProgressIndicator(
//                                   strokeWidth:
//                                       2.3,
//                                   color:
//                                       Colors.white,
//                                 ),
//                               )
//                             : const Row(
//                                 mainAxisAlignment:
//                                     MainAxisAlignment
//                                         .center,
//                                 children: [
//                                   Icon(
//                                     Icons
//                                         .person_add_alt_1_rounded,
//                                     size: 20,
//                                   ),
//                                   SizedBox(
//                                     width: 9,
//                                   ),
//                                   Text(
//                                     'Create Account',
//                                   ),
//                                 ],
//                               ),
//                   ),
//                 ),

//                 const SizedBox(
//                   height: 12,
//                 ),

//                 Center(
//                   child: TextButton(
//                     onPressed:
//                         _isCreatingAccount
//                             ? null
//                             : () {
//                                 Navigator.pop(
//                                   context,
//                                 );
//                               },
//                     child: const Text(
//                       'Already have an account? Sign In',
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// // ====================================================
// // HEADER
// // ====================================================

// class _SignupHeader
//     extends StatelessWidget {
//   const _SignupHeader();

//   @override
//   Widget build(
//     BuildContext context,
//   ) {
//     return Container(
//       width: double.infinity,
//       padding:
//           const EdgeInsets.all(
//         20,
//       ),
//       decoration:
//           BoxDecoration(
//         color: AppTheme.primary,
//         borderRadius:
//             BorderRadius.circular(
//           20,
//         ),
//       ),
//       child: const Row(
//         children: [
//           Icon(
//             Icons
//                 .person_add_alt_1_rounded,
//             color: Colors.white,
//             size: 32,
//           ),
//           SizedBox(
//             width: 14,
//           ),
//           Expanded(
//             child: Column(
//               crossAxisAlignment:
//                   CrossAxisAlignment
//                       .start,
//               children: [
//                 Text(
//                   'Create your account',
//                   style: TextStyle(
//                     color:
//                         Colors.white,
//                     fontSize: 19,
//                     fontWeight:
//                         FontWeight.w800,
//                   ),
//                 ),
//                 SizedBox(
//                   height: 4,
//                 ),
//                 Text(
//                   'Save your primary property and start monitoring structural damage.',
//                   style: TextStyle(
//                     color:
//                         Colors.white70,
//                     fontSize: 12,
//                     height: 1.4,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ====================================================
// // SECTION TITLE
// // ====================================================

// class _SectionTitle
//     extends StatelessWidget {
//   final IconData icon;
//   final String title;
//   final String subtitle;

//   const _SectionTitle({
//     required this.icon,
//     required this.title,
//     required this.subtitle,
//   });

//   @override
//   Widget build(
//     BuildContext context,
//   ) {
//     return Row(
//       crossAxisAlignment:
//           CrossAxisAlignment.start,
//       children: [
//         Container(
//           width: 42,
//           height: 42,
//           decoration:
//               BoxDecoration(
//             color: AppTheme.accent
//                 .withValues(
//               alpha: 0.09,
//             ),
//             borderRadius:
//                 BorderRadius.circular(
//               12,
//             ),
//           ),
//           child: Icon(
//             icon,
//             color:
//                 AppTheme.accent,
//             size: 21,
//           ),
//         ),
//         const SizedBox(
//           width: 12,
//         ),
//         Expanded(
//           child: Column(
//             crossAxisAlignment:
//                 CrossAxisAlignment
//                     .start,
//             children: [
//               Text(
//                 title,
//                 style:
//                     const TextStyle(
//                   color: AppTheme
//                       .textPrimary,
//                   fontSize: 16,
//                   fontWeight:
//                       FontWeight.w800,
//                 ),
//               ),
//               const SizedBox(
//                 height: 3,
//               ),
//               Text(
//                 subtitle,
//                 style:
//                     const TextStyle(
//                   color: AppTheme
//                       .textSecondary,
//                   fontSize: 12,
//                   height: 1.35,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }

// // ====================================================
// // SECTION CARD
// // ====================================================

// class _SectionCard
//     extends StatelessWidget {
//   final Widget child;

//   const _SectionCard({
//     required this.child,
//   });

//   @override
//   Widget build(
//     BuildContext context,
//   ) {
//     return Container(
//       width: double.infinity,
//       padding:
//           const EdgeInsets.all(
//         17,
//       ),
//       decoration:
//           BoxDecoration(
//         color: Colors.white,
//         borderRadius:
//             BorderRadius.circular(
//           18,
//         ),
//         border: Border.all(
//           color:
//               AppTheme.border,
//         ),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black
//                 .withValues(
//               alpha: 0.025,
//             ),
//             blurRadius: 18,
//             offset:
//                 const Offset(
//               0,
//               6,
//             ),
//           ),
//         ],
//       ),
//       child: child,
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

import '../services/auth_service.dart';
import '../theme/app_theme.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({
    super.key,
  });

  @override
  State<SignupScreen> createState() =>
      _SignupScreenState();
}

class _SignupScreenState
    extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();

  final _fullNameController =
      TextEditingController();

  final _emailController =
      TextEditingController();

  final _passwordController =
      TextEditingController();

  final _confirmPasswordController =
      TextEditingController();

  final _flatNumberController =
      TextEditingController();

  final _addressController =
      TextEditingController();

  String? _buildingType;
  String? _locationSensitivity;

  double? _latitude;
  double? _longitude;

  bool _isGettingLocation = false;
  bool _isCreatingAccount = false;

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  final List<String> _buildingTypes = const [
    'Residential',
    'Commercial',
    'Public Infrastructure',
  ];

  final List<String> _sensitivityLevels =
      const [
    'Low',
    'Moderate',
    'High',
  ];

  // ==================================================
  // GPS
  // ==================================================

  Future<void> _getLocation() async {
    if (_isGettingLocation) return;

    setState(() {
      _isGettingLocation = true;
    });

    try {
      bool serviceEnabled =
          await Geolocator
              .isLocationServiceEnabled();

      if (!serviceEnabled) {
        throw Exception(
          'Please enable location services.',
        );
      }

      LocationPermission permission =
          await Geolocator.checkPermission();

      if (permission ==
          LocationPermission.denied) {
        permission =
            await Geolocator
                .requestPermission();
      }

      if (permission ==
              LocationPermission.denied ||
          permission ==
              LocationPermission
                  .deniedForever) {
        throw Exception(
          'Location permission is required to save your property location.',
        );
      }

      final position =
    await Geolocator.getCurrentPosition(
  desiredAccuracy: LocationAccuracy.high,
);

      if (!mounted) return;

      setState(() {
        _latitude =
            position.latitude;
        _longitude =
            position.longitude;
      });

      _showMessage(
        'Property location captured.',
      );
    } catch (e) {
      if (!mounted) return;

      _showMessage(
        _cleanError(e),
        isError: true,
      );
    } finally {
      if (mounted) {
        setState(() {
          _isGettingLocation =
              false;
        });
      }
    }
  }

  // ==================================================
  // CREATE ACCOUNT
  // ==================================================

  Future<void> _signup() async {
    if (_isCreatingAccount) return;

    FocusScope.of(context).unfocus();

    if (!(_formKey.currentState
            ?.validate() ??
        false)) {
      return;
    }

    if (_buildingType == null) {
      _showMessage(
        'Select a building type.',
        isError: true,
      );
      return;
    }

    if (_locationSensitivity ==
        null) {
      _showMessage(
        'Select location sensitivity.',
        isError: true,
      );
      return;
    }

    if (_latitude == null ||
        _longitude == null) {
      _showMessage(
        'Capture your property GPS location first.',
        isError: true,
      );
      return;
    }

    if (_passwordController.text !=
        _confirmPasswordController
            .text) {
      _showMessage(
        'Passwords do not match.',
        isError: true,
      );
      return;
    }

    setState(() {
      _isCreatingAccount = true;
    });

    try {
      final user =
          await AuthService.signup(
        fullName:
            _fullNameController.text,
        email:
            _emailController.text,
        password:
            _passwordController.text,
        flatNumber:
            _flatNumberController.text,
        address:
            _addressController.text,
        buildingType:
            _buildingType!,
        locationSensitivity:
            _locationSensitivity!,
        latitude: _latitude!,
        longitude: _longitude!,
      );

      if (!mounted) return;

      final role =
          user['role']
              ?.toString()
              .toLowerCase();

      if (role == 'admin') {
        Navigator
            .pushNamedAndRemoveUntil(
          context,
          '/admin-home',
          (route) => false,
        );
      } else {
        Navigator
            .pushNamedAndRemoveUntil(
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
          _isCreatingAccount =
              false;
        });
      }
    }
  }

  // ==================================================
  // HELPERS
  // ==================================================

  String _cleanError(
    Object error,
  ) {
    return error
        .toString()
        .replaceFirst(
          'Exception: ',
          '',
        );
  }

  void _showMessage(
    String message, {
    bool isError = false,
  }) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            message,
          ),
          behavior:
              SnackBarBehavior.floating,
          backgroundColor:
              isError
                  ? AppTheme.danger
                  : AppTheme.success,
        ),
      );
  }

  // ==================================================
  // DISPOSE
  // ==================================================

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController
        .dispose();
    _flatNumberController.dispose();
    _addressController.dispose();

    super.dispose();
  }

  // ==================================================
  // UI
  // ==================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FB),
      body: SafeArea(
        child: Column(
          children: [
            _PremiumTopBar(
              onBack: _isCreatingAccount ? null : () => Navigator.pop(context),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(18, 18, 18, 36),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 620),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const _SignupHero(),
                          const SizedBox(height: 22),
                          const _SectionTitle(
                            number: '01',
                            icon: Icons.person_outline_rounded,
                            title: 'Account Information',
                            subtitle: 'Create your secure account credentials.',
                          ),
                          const SizedBox(height: 12),
                          _SectionCard(
                            child: Column(children: [
                              _field(
                                controller: _fullNameController,
                                label: 'Full Name',
                                icon: Icons.badge_outlined,
                                action: TextInputAction.next,
                                validator: (value) => (value?.trim().isEmpty ?? true) ? 'Enter your full name.' : null,
                              ),
                              const SizedBox(height: 14),
                              _field(
                                controller: _emailController,
                                label: 'Email Address',
                                icon: Icons.mail_outline_rounded,
                                keyboardType: TextInputType.emailAddress,
                                action: TextInputAction.next,
                                validator: (value) {
                                  final email = value?.trim() ?? '';
                                  if (email.isEmpty) return 'Enter your email address.';
                                  if (!email.contains('@')) return 'Enter a valid email address.';
                                  return null;
                                },
                              ),
                              const SizedBox(height: 14),
                              _passwordField(
                                controller: _passwordController,
                                label: 'Password',
                                obscure: _obscurePassword,
                                onToggle: () => setState(() => _obscurePassword = !_obscurePassword),
                                validator: (value) => value == null || value.length < 6 ? 'Password must contain at least 6 characters.' : null,
                              ),
                              const SizedBox(height: 14),
                              _passwordField(
                                controller: _confirmPasswordController,
                                label: 'Confirm Password',
                                obscure: _obscureConfirmPassword,
                                onToggle: () => setState(() => _obscureConfirmPassword = !_obscureConfirmPassword),
                                validator: (value) {
                                  if (value == null || value.isEmpty) return 'Confirm your password.';
                                  if (value != _passwordController.text) return 'Passwords do not match.';
                                  return null;
                                },
                              ),
                            ]),
                          ),
                          const SizedBox(height: 24),
                          const _SectionTitle(
                            number: '02',
                            icon: Icons.apartment_rounded,
                            title: 'Saved Property',
                            subtitle: 'Save your primary property for faster future reports.',
                          ),
                          const SizedBox(height: 12),
                          _SectionCard(
                            child: Column(children: [
                              _field(
                                controller: _flatNumberController,
                                label: 'Flat / House Number',
                                icon: Icons.home_outlined,
                                action: TextInputAction.next,
                                validator: (value) => (value?.trim().isEmpty ?? true) ? 'Enter flat or house number.' : null,
                              ),
                              const SizedBox(height: 14),
                              _field(
                                controller: _addressController,
                                label: 'Area / Address',
                                icon: Icons.location_on_outlined,
                                action: TextInputAction.next,
                                minLines: 1,
                                maxLines: 3,
                                validator: (value) => (value?.trim().isEmpty ?? true) ? 'Enter your property address.' : null,
                              ),
                              const SizedBox(height: 14),
                              DropdownButtonFormField<String>(
                                initialValue: _buildingType,
                                decoration: _inputDecoration('Building Type', Icons.apartment_outlined),
                                items: _buildingTypes.map((type) => DropdownMenuItem(value: type, child: Text(type))).toList(),
                                onChanged: _isCreatingAccount ? null : (value) => setState(() => _buildingType = value),
                                validator: (value) => value == null ? 'Select building type.' : null,
                              ),
                              const SizedBox(height: 14),
                              DropdownButtonFormField<String>(
                                initialValue: _locationSensitivity,
                                decoration: _inputDecoration('Location Sensitivity', Icons.shield_outlined),
                                items: _sensitivityLevels.map((level) => DropdownMenuItem(value: level, child: Text(level))).toList(),
                                onChanged: _isCreatingAccount ? null : (value) => setState(() => _locationSensitivity = value),
                                validator: (value) => value == null ? 'Select location sensitivity.' : null,
                              ),
                            ]),
                          ),
                          const SizedBox(height: 24),
                          const _SectionTitle(
                            number: '03',
                            icon: Icons.my_location_rounded,
                            title: 'Property Location',
                            subtitle: 'Capture GPS coordinates for location-aware reporting.',
                          ),
                          const SizedBox(height: 12),
                          _LocationCard(
                            latitude: _latitude,
                            longitude: _longitude,
                            loading: _isGettingLocation,
                            disabled: _isCreatingAccount,
                            onCapture: _getLocation,
                          ),
                          const SizedBox(height: 26),
                          _CreateAccountButton(
                            loading: _isCreatingAccount,
                            onPressed: _signup,
                          ),
                          const SizedBox(height: 12),
                          Center(
                            child: TextButton(
                              onPressed: _isCreatingAccount ? null : () => Navigator.pop(context),
                              child: const Text.rich(
                                TextSpan(
                                  text: 'Already have an account? ',
                                  style: TextStyle(color: _muted),
                                  children: [
                                    TextSpan(text: 'Sign In', style: TextStyle(color: _teal, fontWeight: FontWeight.w800)),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          const _SafetyNote(),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _field({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required TextInputAction action,
    required String? Function(String?) validator,
    TextInputType? keyboardType,
    int minLines = 1,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      enabled: !_isCreatingAccount,
      keyboardType: keyboardType,
      textInputAction: action,
      minLines: minLines,
      maxLines: maxLines,
      decoration: _inputDecoration(label, icon),
      validator: validator,
    );
  }

  Widget _passwordField({
    required TextEditingController controller,
    required String label,
    required bool obscure,
    required VoidCallback onToggle,
    required String? Function(String?) validator,
  }) {
    return TextFormField(
      controller: controller,
      enabled: !_isCreatingAccount,
      obscureText: obscure,
      textInputAction: TextInputAction.next,
      decoration: _inputDecoration(label, Icons.lock_outline_rounded).copyWith(
        suffixIcon: IconButton(
          onPressed: _isCreatingAccount ? null : onToggle,
          icon: Icon(obscure ? Icons.visibility_outlined : Icons.visibility_off_outlined, color: _muted),
        ),
      ),
      validator: validator,
    );
  }

  InputDecoration _inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: _muted, fontWeight: FontWeight.w600),
      prefixIcon: Icon(icon, color: _blue, size: 21),
      filled: true,
      fillColor: const Color(0xFFF8FAFC),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 17),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: _border)),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: _teal, width: 1.6)),
      errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: _danger)),
      focusedErrorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: _danger, width: 1.5)),
    );
  }
}

const Color _deepNavy = Color(0xFF071E3D);
const Color _navy = Color(0xFF0B2545);
const Color _blue = Color(0xFF155E8A);
const Color _teal = Color(0xFF0EA5A4);
const Color _dark = Color(0xFF0F172A);
const Color _muted = Color(0xFF64748B);
const Color _border = Color(0xFFE2E8F0);
const Color _danger = Color(0xFFDC2626);

class _PremiumTopBar extends StatelessWidget {
  final VoidCallback? onBack;
  const _PremiumTopBar({required this.onBack});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(8, 8, 16, 12),
      decoration: const BoxDecoration(
        gradient: LinearGradient(colors: [_deepNavy, _blue, _teal]),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
      ),
      child: Row(
        children: [
          IconButton(onPressed: onBack, icon: const Icon(Icons.arrow_back_rounded, color: Colors.white)),
          const SizedBox(width: 2),
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(color: Colors.white.withValues(alpha: .14), borderRadius: BorderRadius.circular(12)),
            child: const Icon(Icons.apartment_rounded, color: Colors.white, size: 21),
          ),
          const SizedBox(width: 11),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('SMART DAMAGE', style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w900, letterSpacing: .8)),
                SizedBox(height: 2),
                Text('Create your monitoring account', style: TextStyle(color: Colors.white70, fontSize: 11)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(color: Colors.white.withValues(alpha: .12), borderRadius: BorderRadius.circular(20)),
            child: const Text('SIGN UP', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: .6)),
          ),
        ],
      ),
    );
  }
}

class _SignupHero extends StatelessWidget {
  const _SignupHero();
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [_deepNavy, _blue, _teal]),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: _navy.withValues(alpha: .18), blurRadius: 24, offset: const Offset(0, 10))],
      ),
      child: Stack(
        children: [
          Positioned(right: -18, top: -24, child: Icon(Icons.domain_rounded, size: 128, color: Colors.white.withValues(alpha: .06))),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _HeroBadge(),
              SizedBox(height: 18),
              Text('Start monitoring\nyour property smarter.', style: TextStyle(color: Colors.white, fontSize: 25, height: 1.12, fontWeight: FontWeight.w900)),
              SizedBox(height: 9),
              Text('Create an account, save your primary property and report visible structural damage with GPS-assisted tracking.', style: TextStyle(color: Colors.white70, fontSize: 12.5, height: 1.5)),
              SizedBox(height: 18),
              Wrap(spacing: 8, runSpacing: 8, children: [
                _MiniFeature(icon: Icons.auto_awesome_rounded, label: 'AI Assisted'),
                _MiniFeature(icon: Icons.location_on_rounded, label: 'GPS Enabled'),
                _MiniFeature(icon: Icons.notifications_active_outlined, label: 'Status Alerts'),
              ]),
            ],
          ),
        ],
      ),
    );
  }
}

class _HeroBadge extends StatelessWidget {
  const _HeroBadge();
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
    decoration: BoxDecoration(color: Colors.white.withValues(alpha: .13), borderRadius: BorderRadius.circular(20)),
    child: const Row(mainAxisSize: MainAxisSize.min, children: [Icon(Icons.person_add_alt_1_rounded, color: Colors.white, size: 15), SizedBox(width: 6), Text('NEW ACCOUNT', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: .7))]),
  );
}

class _MiniFeature extends StatelessWidget {
  final IconData icon;
  final String label;
  const _MiniFeature({required this.icon, required this.label});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
    decoration: BoxDecoration(color: Colors.white.withValues(alpha: .11), borderRadius: BorderRadius.circular(12)),
    child: Row(mainAxisSize: MainAxisSize.min, children: [Icon(icon, color: Colors.white, size: 14), const SizedBox(width: 6), Text(label, style: const TextStyle(color: Colors.white, fontSize: 10.5, fontWeight: FontWeight.w700))]),
  );
}

class _SectionTitle extends StatelessWidget {
  final String number;
  final IconData icon;
  final String title;
  final String subtitle;
  const _SectionTitle({required this.number, required this.icon, required this.title, required this.subtitle});
  @override
  Widget build(BuildContext context) {
    return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Container(width: 46, height: 46, decoration: BoxDecoration(gradient: const LinearGradient(colors: [_blue, _teal]), borderRadius: BorderRadius.circular(14)), child: Icon(icon, color: Colors.white, size: 21)),
      const SizedBox(width: 12),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [Text(number, style: const TextStyle(color: _teal, fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 1)), const SizedBox(width: 7), Expanded(child: Text(title, style: const TextStyle(color: _dark, fontSize: 16, fontWeight: FontWeight.w900)))]),
        const SizedBox(height: 4),
        Text(subtitle, style: const TextStyle(color: _muted, fontSize: 12, height: 1.35)),
      ])),
    ]);
  }
}

class _SectionCard extends StatelessWidget {
  final Widget child;
  const _SectionCard({required this.child});
  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(17),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: _border), boxShadow: [BoxShadow(color: _navy.withValues(alpha: .045), blurRadius: 20, offset: const Offset(0, 7))]),
    child: child,
  );
}

class _LocationCard extends StatelessWidget {
  final double? latitude;
  final double? longitude;
  final bool loading;
  final bool disabled;
  final VoidCallback onCapture;
  const _LocationCard({required this.latitude, required this.longitude, required this.loading, required this.disabled, required this.onCapture});
  @override
  Widget build(BuildContext context) {
    final captured = latitude != null && longitude != null;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: captured ? _teal.withValues(alpha: .35) : _border), boxShadow: [BoxShadow(color: _navy.withValues(alpha: .045), blurRadius: 20, offset: const Offset(0, 7))]),
      child: Column(children: [
        Row(children: [
          Container(width: 48, height: 48, decoration: BoxDecoration(color: (captured ? _teal : _blue).withValues(alpha: .09), borderRadius: BorderRadius.circular(15)), child: Icon(captured ? Icons.gps_fixed_rounded : Icons.location_searching_rounded, color: captured ? _teal : _blue)),
          const SizedBox(width: 13),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(captured ? 'Location captured' : 'GPS location required', style: const TextStyle(color: _dark, fontSize: 15, fontWeight: FontWeight.w800)),
            const SizedBox(height: 4),
            Text(captured ? '${latitude!.toStringAsFixed(6)}, ${longitude!.toStringAsFixed(6)}' : 'Capture the current location of your saved property.', style: const TextStyle(color: _muted, fontSize: 11.5, height: 1.35)),
          ])),
          if (captured) const Icon(Icons.check_circle_rounded, color: _teal, size: 24),
        ]),
        const SizedBox(height: 16),
        SizedBox(width: double.infinity, height: 50, child: OutlinedButton.icon(
          onPressed: loading || disabled ? null : onCapture,
          style: OutlinedButton.styleFrom(foregroundColor: _navy, side: const BorderSide(color: _border), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
          icon: loading ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2)) : Icon(captured ? Icons.refresh_rounded : Icons.my_location_rounded),
          label: Text(captured ? 'Update Location' : 'Capture Current Location', style: const TextStyle(fontWeight: FontWeight.w800)),
        )),
      ]),
    );
  }
}

class _CreateAccountButton extends StatelessWidget {
  final bool loading;
  final VoidCallback onPressed;
  const _CreateAccountButton({required this.loading, required this.onPressed});
  @override
  Widget build(BuildContext context) => SizedBox(
    width: double.infinity,
    height: 56,
    child: DecoratedBox(
      decoration: BoxDecoration(gradient: loading ? null : const LinearGradient(colors: [_blue, _teal]), color: loading ? _muted : null, borderRadius: BorderRadius.circular(16), boxShadow: loading ? null : [BoxShadow(color: _teal.withValues(alpha: .22), blurRadius: 18, offset: const Offset(0, 8))]),
      child: ElevatedButton(
        onPressed: loading ? null : onPressed,
        style: ElevatedButton.styleFrom(backgroundColor: Colors.transparent, disabledBackgroundColor: Colors.transparent, shadowColor: Colors.transparent, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
        child: loading ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2.3, color: Colors.white)) : const Row(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.person_add_alt_1_rounded, size: 20), SizedBox(width: 9), Text('CREATE ACCOUNT', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: .5))]),
      ),
    ),
  );
}

class _SafetyNote extends StatelessWidget {
  const _SafetyNote();
  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(13),
    decoration: BoxDecoration(color: _navy.withValues(alpha: .035), borderRadius: BorderRadius.circular(14), border: Border.all(color: _border)),
    child: const Row(crossAxisAlignment: CrossAxisAlignment.start, children: [Icon(Icons.verified_user_outlined, color: _teal, size: 18), SizedBox(width: 9), Expanded(child: Text('Your saved property helps speed up future reports. GPS is used to support location-aware damage reporting.', style: TextStyle(color: _muted, fontSize: 11, height: 1.4)))]),
  );
}
