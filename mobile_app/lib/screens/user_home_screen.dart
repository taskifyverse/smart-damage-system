// // // // // // // import 'package:flutter/material.dart';

// // // // // // // import '../services/auth_service.dart';
// // // // // // // import '../services/session_service.dart';
// // // // // // // import '../theme/app_theme.dart';

// // // // // // // class UserHomeScreen extends StatefulWidget {
// // // // // // //   const UserHomeScreen({
// // // // // // //     super.key,
// // // // // // //   });

// // // // // // //   @override
// // // // // // //   State<UserHomeScreen> createState() =>
// // // // // // //       _UserHomeScreenState();
// // // // // // // }

// // // // // // // class _UserHomeScreenState
// // // // // // //     extends State<UserHomeScreen> {
// // // // // // //   String _fullName = 'User';
// // // // // // //   String _address = '';
// // // // // // //   String _buildingType = '';

// // // // // // //   bool _isLoadingProfile = true;
// // // // // // //   bool _isLoggingOut = false;

// // // // // // //   @override
// // // // // // //   void initState() {
// // // // // // //     super.initState();

// // // // // // //     _loadProfile();
// // // // // // //   }

// // // // // // //   // ==================================================
// // // // // // //   // LOAD SAVED USER INFORMATION
// // // // // // //   // ==================================================

// // // // // // //   Future<void> _loadProfile() async {
// // // // // // //     final fullName =
// // // // // // //         await SessionService.getFullName();

// // // // // // //     final address =
// // // // // // //         await SessionService.getAddress();

// // // // // // //     final buildingType =
// // // // // // //         await SessionService.getBuildingType();

// // // // // // //     if (!mounted) return;

// // // // // // //     setState(() {
// // // // // // //       _fullName =
// // // // // // //           fullName?.trim().isNotEmpty == true
// // // // // // //               ? fullName!
// // // // // // //               : 'User';

// // // // // // //       _address = address ?? '';

// // // // // // //       _buildingType =
// // // // // // //           buildingType ?? '';

// // // // // // //       _isLoadingProfile = false;
// // // // // // //     });
// // // // // // //   }

// // // // // // //   // ==================================================
// // // // // // //   // LOGOUT
// // // // // // //   // ==================================================

// // // // // // //   Future<void> _logout() async {
// // // // // // //     if (_isLoggingOut) return;

// // // // // // //     final shouldLogout =
// // // // // // //         await showDialog<bool>(
// // // // // // //       context: context,
// // // // // // //       builder: (context) {
// // // // // // //         return AlertDialog(
// // // // // // //           title: const Text(
// // // // // // //             'Sign Out',
// // // // // // //           ),
// // // // // // //           content: const Text(
// // // // // // //             'Are you sure you want to sign out?',
// // // // // // //           ),
// // // // // // //           actions: [
// // // // // // //             TextButton(
// // // // // // //               onPressed: () {
// // // // // // //                 Navigator.pop(
// // // // // // //                   context,
// // // // // // //                   false,
// // // // // // //                 );
// // // // // // //               },
// // // // // // //               child: const Text(
// // // // // // //                 'Cancel',
// // // // // // //               ),
// // // // // // //             ),
// // // // // // //             ElevatedButton(
// // // // // // //               onPressed: () {
// // // // // // //                 Navigator.pop(
// // // // // // //                   context,
// // // // // // //                   true,
// // // // // // //                 );
// // // // // // //               },
// // // // // // //               child: const Text(
// // // // // // //                 'Sign Out',
// // // // // // //               ),
// // // // // // //             ),
// // // // // // //           ],
// // // // // // //         );
// // // // // // //       },
// // // // // // //     );

// // // // // // //     if (shouldLogout != true ||
// // // // // // //         !mounted) {
// // // // // // //       return;
// // // // // // //     }

// // // // // // //     setState(() {
// // // // // // //       _isLoggingOut = true;
// // // // // // //     });

// // // // // // //     await AuthService.logout();

// // // // // // //     if (!mounted) return;

// // // // // // //     Navigator.pushNamedAndRemoveUntil(
// // // // // // //       context,
// // // // // // //       '/',
// // // // // // //       (route) => false,
// // // // // // //     );
// // // // // // //   }

// // // // // // //   // ==================================================
// // // // // // //   // USER NAME
// // // // // // //   // ==================================================

// // // // // // //   String get _firstName {
// // // // // // //     final value = _fullName.trim();

// // // // // // //     if (value.isEmpty) {
// // // // // // //       return 'User';
// // // // // // //     }

// // // // // // //     return value.split(' ').first;
// // // // // // //   }

// // // // // // //   // ==================================================
// // // // // // //   // UI
// // // // // // //   // ==================================================

// // // // // // //   @override
// // // // // // //   Widget build(BuildContext context) {
// // // // // // //     return Scaffold(
// // // // // // //       backgroundColor:
// // // // // // //           AppTheme.background,

// // // // // // //       appBar: AppBar(
// // // // // // //         automaticallyImplyLeading:
// // // // // // //             false,

// // // // // // //         title: const Text(
// // // // // // //           'Smart Damage',
// // // // // // //         ),

// // // // // // //         actions: [
// // // // // // //           IconButton(
// // // // // // //             tooltip: 'Sign Out',
// // // // // // //             onPressed:
// // // // // // //                 _isLoggingOut
// // // // // // //                     ? null
// // // // // // //                     : _logout,
// // // // // // //             icon: _isLoggingOut
// // // // // // //                 ? const SizedBox(
// // // // // // //                     width: 20,
// // // // // // //                     height: 20,
// // // // // // //                     child:
// // // // // // //                         CircularProgressIndicator(
// // // // // // //                       strokeWidth: 2,
// // // // // // //                     ),
// // // // // // //                   )
// // // // // // //                 : const Icon(
// // // // // // //                     Icons.logout_rounded,
// // // // // // //                   ),
// // // // // // //           ),

// // // // // // //           const SizedBox(
// // // // // // //             width: 8,
// // // // // // //           ),
// // // // // // //         ],
// // // // // // //       ),

// // // // // // //       body: SafeArea(
// // // // // // //         child: RefreshIndicator(
// // // // // // //           onRefresh: _loadProfile,

// // // // // // //           child: ListView(
// // // // // // //             physics:
// // // // // // //                 const AlwaysScrollableScrollPhysics(),

// // // // // // //             padding:
// // // // // // //                 const EdgeInsets.fromLTRB(
// // // // // // //               20,
// // // // // // //               20,
// // // // // // //               20,
// // // // // // //               32,
// // // // // // //             ),

// // // // // // //             children: [
// // // // // // //               // ========================================
// // // // // // //               // WELCOME
// // // // // // //               // ========================================

// // // // // // //               Container(
// // // // // // //                 padding:
// // // // // // //                     const EdgeInsets.all(
// // // // // // //                   22,
// // // // // // //                 ),

// // // // // // //                 decoration:
// // // // // // //                     BoxDecoration(
// // // // // // //                   color:
// // // // // // //                       AppTheme.primary,

// // // // // // //                   borderRadius:
// // // // // // //                       BorderRadius.circular(
// // // // // // //                     22,
// // // // // // //                   ),

// // // // // // //                   boxShadow: [
// // // // // // //                     BoxShadow(
// // // // // // //                       color:
// // // // // // //                           AppTheme.primary
// // // // // // //                               .withValues(
// // // // // // //                         alpha: 0.18,
// // // // // // //                       ),

// // // // // // //                       blurRadius: 24,

// // // // // // //                       offset:
// // // // // // //                           const Offset(
// // // // // // //                         0,
// // // // // // //                         10,
// // // // // // //                       ),
// // // // // // //                     ),
// // // // // // //                   ],
// // // // // // //                 ),

// // // // // // //                 child: Row(
// // // // // // //                   children: [
// // // // // // //                     Container(
// // // // // // //                       width: 58,
// // // // // // //                       height: 58,

// // // // // // //                       decoration:
// // // // // // //                           BoxDecoration(
// // // // // // //                         color: Colors.white
// // // // // // //                             .withValues(
// // // // // // //                           alpha: 0.12,
// // // // // // //                         ),

// // // // // // //                         borderRadius:
// // // // // // //                             BorderRadius
// // // // // // //                                 .circular(
// // // // // // //                           17,
// // // // // // //                         ),
// // // // // // //                       ),

// // // // // // //                       child: const Icon(
// // // // // // //                         Icons
// // // // // // //                             .person_outline_rounded,
// // // // // // //                         color:
// // // // // // //                             Colors.white,
// // // // // // //                         size: 30,
// // // // // // //                       ),
// // // // // // //                     ),

// // // // // // //                     const SizedBox(
// // // // // // //                       width: 16,
// // // // // // //                     ),

// // // // // // //                     Expanded(
// // // // // // //                       child:
// // // // // // //                           _isLoadingProfile
// // // // // // //                               ? const Column(
// // // // // // //                                   crossAxisAlignment:
// // // // // // //                                       CrossAxisAlignment
// // // // // // //                                           .start,
// // // // // // //                                   children: [
// // // // // // //                                     SizedBox(
// // // // // // //                                       width: 100,
// // // // // // //                                       child:
// // // // // // //                                           LinearProgressIndicator(),
// // // // // // //                                     ),
// // // // // // //                                   ],
// // // // // // //                                 )
// // // // // // //                               : Column(
// // // // // // //                                   crossAxisAlignment:
// // // // // // //                                       CrossAxisAlignment
// // // // // // //                                           .start,

// // // // // // //                                   children: [
// // // // // // //                                     Text(
// // // // // // //                                       'Hello, $_firstName',
// // // // // // //                                       style:
// // // // // // //                                           const TextStyle(
// // // // // // //                                         color:
// // // // // // //                                             Colors.white,
// // // // // // //                                         fontSize: 22,
// // // // // // //                                         fontWeight:
// // // // // // //                                             FontWeight
// // // // // // //                                                 .w800,
// // // // // // //                                       ),
// // // // // // //                                     ),

// // // // // // //                                     const SizedBox(
// // // // // // //                                       height: 5,
// // // // // // //                                     ),

// // // // // // //                                     const Text(
// // // // // // //                                       'Monitor and report structural damage from one place.',
// // // // // // //                                       style:
// // // // // // //                                           TextStyle(
// // // // // // //                                         color:
// // // // // // //                                             Colors.white70,
// // // // // // //                                         fontSize: 12,
// // // // // // //                                         height: 1.4,
// // // // // // //                                       ),
// // // // // // //                                     ),
// // // // // // //                                   ],
// // // // // // //                                 ),
// // // // // // //                     ),
// // // // // // //                   ],
// // // // // // //                 ),
// // // // // // //               ),

// // // // // // //               const SizedBox(
// // // // // // //                 height: 26,
// // // // // // //               ),

// // // // // // //               // ========================================
// // // // // // //               // PRIMARY ACTION
// // // // // // //               // ========================================

// // // // // // //               const _SectionHeading(
// // // // // // //                 title: 'Damage Monitoring',
// // // // // // //                 subtitle:
// // // // // // //                     'Capture visible structural damage for AI-assisted assessment.',
// // // // // // //               ),

// // // // // // //               const SizedBox(
// // // // // // //                 height: 12,
// // // // // // //               ),

// // // // // // //               _PrimaryActionCard(
// // // // // // //                 icon:
// // // // // // //                     Icons.camera_alt_outlined,
// // // // // // //                 title:
// // // // // // //                     'Report Damage',
// // // // // // //                 description:
// // // // // // //                     'Capture a damage image, provide condition details and receive an AI-assisted result.',

// // // // // // //                 buttonText:
// // // // // // //                     'Create Report',

// // // // // // //                 onTap: () {
// // // // // // //                   Navigator.pushNamed(
// // // // // // //                     context,
// // // // // // //                     '/report',
// // // // // // //                   );
// // // // // // //                 },
// // // // // // //               ),

// // // // // // //               const SizedBox(
// // // // // // //                 height: 28,
// // // // // // //               ),

// // // // // // //               // ========================================
// // // // // // //               // ACCOUNT ACTIONS
// // // // // // //               // ========================================

// // // // // // //               const _SectionHeading(
// // // // // // //                 title: 'My Account',
// // // // // // //                 subtitle:
// // // // // // //                     'Track your submissions and saved property information.',
// // // // // // //               ),

// // // // // // //               const SizedBox(
// // // // // // //                 height: 12,
// // // // // // //               ),

// // // // // // //               Row(
// // // // // // //                 children: [
// // // // // // //                   Expanded(
// // // // // // //                     child:
// // // // // // //                         _DashboardActionCard(
// // // // // // //                       icon: Icons
// // // // // // //                           .description_outlined,
// // // // // // //                       title:
// // // // // // //                           'My Reports',
// // // // // // //                       description:
// // // // // // //                           'View your submitted reports.',

// // // // // // //                       onTap: () {
// // // // // // //                         Navigator.pushNamed(
// // // // // // //                           context,
// // // // // // //                           '/my-reports',
// // // // // // //                         );
// // // // // // //                       },
// // // // // // //                     ),
// // // // // // //                   ),

// // // // // // //                   const SizedBox(
// // // // // // //                     width: 12,
// // // // // // //                   ),

// // // // // // //                   Expanded(
// // // // // // //                     child:
// // // // // // //                         _DashboardActionCard(
// // // // // // //                       icon:
// // // // // // //                           Icons.person_outline,
// // // // // // //                       title:
// // // // // // //                           'My Profile',
// // // // // // //                       description:
// // // // // // //                           'View your saved property.',

// // // // // // //                       onTap: () {
// // // // // // //                         Navigator.pushNamed(
// // // // // // //                           context,
// // // // // // //                           '/profile',
// // // // // // //                         );
// // // // // // //                       },
// // // // // // //                     ),
// // // // // // //                   ),
// // // // // // //                 ],
// // // // // // //               ),

// // // // // // //               const SizedBox(
// // // // // // //                 height: 28,
// // // // // // //               ),

// // // // // // //               // ========================================
// // // // // // //               // SAVED PROPERTY
// // // // // // //               // ========================================

// // // // // // //               const _SectionHeading(
// // // // // // //                 title: 'Saved Property',
// // // // // // //                 subtitle:
// // // // // // //                     'Your primary property registered with this account.',
// // // // // // //               ),

// // // // // // //               const SizedBox(
// // // // // // //                 height: 12,
// // // // // // //               ),

// // // // // // //               Container(
// // // // // // //                 width: double.infinity,

// // // // // // //                 padding:
// // // // // // //                     const EdgeInsets.all(
// // // // // // //                   18,
// // // // // // //                 ),

// // // // // // //                 decoration:
// // // // // // //                     BoxDecoration(
// // // // // // //                   color: Colors.white,

// // // // // // //                   borderRadius:
// // // // // // //                       BorderRadius.circular(
// // // // // // //                     18,
// // // // // // //                   ),

// // // // // // //                   border: Border.all(
// // // // // // //                     color:
// // // // // // //                         AppTheme.border,
// // // // // // //                   ),
// // // // // // //                 ),

// // // // // // //                 child: Row(
// // // // // // //                   crossAxisAlignment:
// // // // // // //                       CrossAxisAlignment.start,

// // // // // // //                   children: [
// // // // // // //                     Container(
// // // // // // //                       width: 46,
// // // // // // //                       height: 46,

// // // // // // //                       decoration:
// // // // // // //                           BoxDecoration(
// // // // // // //                         color: AppTheme
// // // // // // //                             .accent
// // // // // // //                             .withValues(
// // // // // // //                           alpha: 0.09,
// // // // // // //                         ),

// // // // // // //                         borderRadius:
// // // // // // //                             BorderRadius
// // // // // // //                                 .circular(
// // // // // // //                           13,
// // // // // // //                         ),
// // // // // // //                       ),

// // // // // // //                       child: const Icon(
// // // // // // //                         Icons
// // // // // // //                             .home_work_outlined,
// // // // // // //                         color:
// // // // // // //                             AppTheme.accent,
// // // // // // //                       ),
// // // // // // //                     ),

// // // // // // //                     const SizedBox(
// // // // // // //                       width: 14,
// // // // // // //                     ),

// // // // // // //                     Expanded(
// // // // // // //                       child:
// // // // // // //                           _isLoadingProfile
// // // // // // //                               ? const LinearProgressIndicator()
// // // // // // //                               : Column(
// // // // // // //                                   crossAxisAlignment:
// // // // // // //                                       CrossAxisAlignment
// // // // // // //                                           .start,

// // // // // // //                                   children: [
// // // // // // //                                     Text(
// // // // // // //                                       _buildingType
// // // // // // //                                               .isNotEmpty
// // // // // // //                                           ? _buildingType
// // // // // // //                                           : 'Saved Property',

// // // // // // //                                       style:
// // // // // // //                                           const TextStyle(
// // // // // // //                                         color: AppTheme
// // // // // // //                                             .textPrimary,
// // // // // // //                                         fontSize: 15,
// // // // // // //                                         fontWeight:
// // // // // // //                                             FontWeight
// // // // // // //                                                 .w800,
// // // // // // //                                       ),
// // // // // // //                                     ),

// // // // // // //                                     const SizedBox(
// // // // // // //                                       height: 5,
// // // // // // //                                     ),

// // // // // // //                                     Text(
// // // // // // //                                       _address
// // // // // // //                                               .isNotEmpty
// // // // // // //                                           ? _address
// // // // // // //                                           : 'No address available.',

// // // // // // //                                       style:
// // // // // // //                                           const TextStyle(
// // // // // // //                                         color: AppTheme
// // // // // // //                                             .textSecondary,
// // // // // // //                                         fontSize: 12,
// // // // // // //                                         height: 1.4,
// // // // // // //                                       ),
// // // // // // //                                     ),
// // // // // // //                                   ],
// // // // // // //                                 ),
// // // // // // //                     ),
// // // // // // //                   ],
// // // // // // //                 ),
// // // // // // //               ),
// // // // // // //             ],
// // // // // // //           ),
// // // // // // //         ),
// // // // // // //       ),
// // // // // // //     );
// // // // // // //   }
// // // // // // // }

// // // // // // // // ====================================================
// // // // // // // // SECTION HEADING
// // // // // // // // ====================================================

// // // // // // // class _SectionHeading
// // // // // // //     extends StatelessWidget {
// // // // // // //   final String title;
// // // // // // //   final String subtitle;

// // // // // // //   const _SectionHeading({
// // // // // // //     required this.title,
// // // // // // //     required this.subtitle,
// // // // // // //   });

// // // // // // //   @override
// // // // // // //   Widget build(BuildContext context) {
// // // // // // //     return Column(
// // // // // // //       crossAxisAlignment:
// // // // // // //           CrossAxisAlignment.start,

// // // // // // //       children: [
// // // // // // //         Text(
// // // // // // //           title,

// // // // // // //           style:
// // // // // // //               const TextStyle(
// // // // // // //             color:
// // // // // // //                 AppTheme.textPrimary,
// // // // // // //             fontSize: 17,
// // // // // // //             fontWeight:
// // // // // // //                 FontWeight.w800,
// // // // // // //           ),
// // // // // // //         ),

// // // // // // //         const SizedBox(
// // // // // // //           height: 4,
// // // // // // //         ),

// // // // // // //         Text(
// // // // // // //           subtitle,

// // // // // // //           style:
// // // // // // //               const TextStyle(
// // // // // // //             color:
// // // // // // //                 AppTheme.textSecondary,
// // // // // // //             fontSize: 12,
// // // // // // //             height: 1.4,
// // // // // // //           ),
// // // // // // //         ),
// // // // // // //       ],
// // // // // // //     );
// // // // // // //   }
// // // // // // // }

// // // // // // // // ====================================================
// // // // // // // // PRIMARY ACTION CARD
// // // // // // // // ====================================================

// // // // // // // class _PrimaryActionCard
// // // // // // //     extends StatelessWidget {
// // // // // // //   final IconData icon;
// // // // // // //   final String title;
// // // // // // //   final String description;
// // // // // // //   final String buttonText;
// // // // // // //   final VoidCallback onTap;

// // // // // // //   const _PrimaryActionCard({
// // // // // // //     required this.icon,
// // // // // // //     required this.title,
// // // // // // //     required this.description,
// // // // // // //     required this.buttonText,
// // // // // // //     required this.onTap,
// // // // // // //   });

// // // // // // //   @override
// // // // // // //   Widget build(BuildContext context) {
// // // // // // //     return Container(
// // // // // // //       width: double.infinity,

// // // // // // //       padding:
// // // // // // //           const EdgeInsets.all(
// // // // // // //         20,
// // // // // // //       ),

// // // // // // //       decoration:
// // // // // // //           BoxDecoration(
// // // // // // //         color: Colors.white,

// // // // // // //         borderRadius:
// // // // // // //             BorderRadius.circular(
// // // // // // //           20,
// // // // // // //         ),

// // // // // // //         border: Border.all(
// // // // // // //           color: AppTheme.border,
// // // // // // //         ),

// // // // // // //         boxShadow: [
// // // // // // //           BoxShadow(
// // // // // // //             color: Colors.black
// // // // // // //                 .withValues(
// // // // // // //               alpha: 0.025,
// // // // // // //             ),

// // // // // // //             blurRadius: 20,

// // // // // // //             offset:
// // // // // // //                 const Offset(
// // // // // // //               0,
// // // // // // //               7,
// // // // // // //             ),
// // // // // // //           ),
// // // // // // //         ],
// // // // // // //       ),

// // // // // // //       child: Column(
// // // // // // //         crossAxisAlignment:
// // // // // // //             CrossAxisAlignment.start,

// // // // // // //         children: [
// // // // // // //           Container(
// // // // // // //             width: 52,
// // // // // // //             height: 52,

// // // // // // //             decoration:
// // // // // // //                 BoxDecoration(
// // // // // // //               color: AppTheme
// // // // // // //                   .accent
// // // // // // //                   .withValues(
// // // // // // //                 alpha: 0.09,
// // // // // // //               ),

// // // // // // //               borderRadius:
// // // // // // //                   BorderRadius
// // // // // // //                       .circular(
// // // // // // //                 15,
// // // // // // //               ),
// // // // // // //             ),

// // // // // // //             child: Icon(
// // // // // // //               icon,
// // // // // // //               color:
// // // // // // //                   AppTheme.accent,
// // // // // // //               size: 26,
// // // // // // //             ),
// // // // // // //           ),

// // // // // // //           const SizedBox(
// // // // // // //             height: 16,
// // // // // // //           ),

// // // // // // //           Text(
// // // // // // //             title,

// // // // // // //             style:
// // // // // // //                 const TextStyle(
// // // // // // //               color:
// // // // // // //                   AppTheme.textPrimary,
// // // // // // //               fontSize: 18,
// // // // // // //               fontWeight:
// // // // // // //                   FontWeight.w800,
// // // // // // //             ),
// // // // // // //           ),

// // // // // // //           const SizedBox(
// // // // // // //             height: 6,
// // // // // // //           ),

// // // // // // //           Text(
// // // // // // //             description,

// // // // // // //             style:
// // // // // // //                 const TextStyle(
// // // // // // //               color:
// // // // // // //                   AppTheme.textSecondary,
// // // // // // //               fontSize: 13,
// // // // // // //               height: 1.45,
// // // // // // //             ),
// // // // // // //           ),

// // // // // // //           const SizedBox(
// // // // // // //             height: 18,
// // // // // // //           ),

// // // // // // //           SizedBox(
// // // // // // //             width: double.infinity,
// // // // // // //             height: 48,

// // // // // // //             child:
// // // // // // //                 ElevatedButton.icon(
// // // // // // //               onPressed: onTap,

// // // // // // //               icon: const Icon(
// // // // // // //                 Icons
// // // // // // //                     .add_circle_outline_rounded,
// // // // // // //                 size: 20,
// // // // // // //               ),

// // // // // // //               label:
// // // // // // //                   Text(
// // // // // // //                 buttonText,
// // // // // // //               ),
// // // // // // //             ),
// // // // // // //           ),
// // // // // // //         ],
// // // // // // //       ),
// // // // // // //     );
// // // // // // //   }
// // // // // // // }

// // // // // // // // ====================================================
// // // // // // // // DASHBOARD ACTION CARD
// // // // // // // // ====================================================

// // // // // // // class _DashboardActionCard
// // // // // // //     extends StatelessWidget {
// // // // // // //   final IconData icon;
// // // // // // //   final String title;
// // // // // // //   final String description;
// // // // // // //   final VoidCallback onTap;

// // // // // // //   const _DashboardActionCard({
// // // // // // //     required this.icon,
// // // // // // //     required this.title,
// // // // // // //     required this.description,
// // // // // // //     required this.onTap,
// // // // // // //   });

// // // // // // //   @override
// // // // // // //   Widget build(BuildContext context) {
// // // // // // //     return Material(
// // // // // // //       color: Colors.white,

// // // // // // //       borderRadius:
// // // // // // //           BorderRadius.circular(
// // // // // // //         18,
// // // // // // //       ),

// // // // // // //       child: InkWell(
// // // // // // //         borderRadius:
// // // // // // //             BorderRadius.circular(
// // // // // // //           18,
// // // // // // //         ),

// // // // // // //         onTap: onTap,

// // // // // // //         child: Container(
// // // // // // //           constraints:
// // // // // // //               const BoxConstraints(
// // // // // // //             minHeight: 160,
// // // // // // //           ),

// // // // // // //           padding:
// // // // // // //               const EdgeInsets.all(
// // // // // // //             16,
// // // // // // //           ),

// // // // // // //           decoration:
// // // // // // //               BoxDecoration(
// // // // // // //             borderRadius:
// // // // // // //                 BorderRadius.circular(
// // // // // // //               18,
// // // // // // //             ),

// // // // // // //             border: Border.all(
// // // // // // //               color:
// // // // // // //                   AppTheme.border,
// // // // // // //             ),
// // // // // // //           ),

// // // // // // //           child: Column(
// // // // // // //             crossAxisAlignment:
// // // // // // //                 CrossAxisAlignment.start,

// // // // // // //             children: [
// // // // // // //               Container(
// // // // // // //                 width: 42,
// // // // // // //                 height: 42,

// // // // // // //                 decoration:
// // // // // // //                     BoxDecoration(
// // // // // // //                   color: AppTheme
// // // // // // //                       .accent
// // // // // // //                       .withValues(
// // // // // // //                     alpha: 0.09,
// // // // // // //                   ),

// // // // // // //                   borderRadius:
// // // // // // //                       BorderRadius
// // // // // // //                           .circular(
// // // // // // //                     12,
// // // // // // //                   ),
// // // // // // //                 ),

// // // // // // //                 child: Icon(
// // // // // // //                   icon,
// // // // // // //                   color:
// // // // // // //                       AppTheme.accent,
// // // // // // //                   size: 21,
// // // // // // //                 ),
// // // // // // //               ),

// // // // // // //               const SizedBox(
// // // // // // //                 height: 14,
// // // // // // //               ),

// // // // // // //               Text(
// // // // // // //                 title,

// // // // // // //                 style:
// // // // // // //                     const TextStyle(
// // // // // // //                   color: AppTheme
// // // // // // //                       .textPrimary,
// // // // // // //                   fontSize: 14,
// // // // // // //                   fontWeight:
// // // // // // //                       FontWeight.w800,
// // // // // // //                 ),
// // // // // // //               ),

// // // // // // //               const SizedBox(
// // // // // // //                 height: 5,
// // // // // // //               ),

// // // // // // //               Text(
// // // // // // //                 description,

// // // // // // //                 style:
// // // // // // //                     const TextStyle(
// // // // // // //                   color: AppTheme
// // // // // // //                       .textSecondary,
// // // // // // //                   fontSize: 11,
// // // // // // //                   height: 1.35,
// // // // // // //                 ),
// // // // // // //               ),
// // // // // // //             ],
// // // // // // //           ),
// // // // // // //         ),
// // // // // // //       ),
// // // // // // //     );
// // // // // // //   }
// // // // // // // }

// // // // // // import 'package:flutter/material.dart';

// // // // // // import '../services/auth_service.dart';
// // // // // // import '../services/api_service.dart';
// // // // // // import 'notifications_screen.dart';
// // // // // // import '../services/session_service.dart';
// // // // // // import '../theme/app_theme.dart';

// // // // // // class UserHomeScreen extends StatefulWidget {
// // // // // //   const UserHomeScreen({
// // // // // //     super.key,
// // // // // //   });

// // // // // //   @override
// // // // // //   State<UserHomeScreen> createState() =>
// // // // // //       _UserHomeScreenState();
// // // // // // }

// // // // // // class _UserHomeScreenState
// // // // // //     extends State<UserHomeScreen> {
// // // // // //   String _fullName = 'User';
// // // // // //   String _address = '';
// // // // // //   String _buildingType = '';

// // // // // //   bool _isLoadingProfile = true;
// // // // // //   bool _isLoggingOut = false;
// // // // // //   int _unreadNotifications = 0;

// // // // // //   @override
// // // // // //   void initState() {
// // // // // //     super.initState();

// // // // // //     _loadProfile();
// // // // // //     _loadUnreadNotifications();
// // // // // //   }

// // // // // //   // ==================================================
// // // // // //   // LOAD SAVED USER INFORMATION
// // // // // //   // ==================================================

// // // // // //   Future<void> _loadProfile() async {
// // // // // //     final fullName =
// // // // // //         await SessionService.getFullName();

// // // // // //     final address =
// // // // // //         await SessionService.getAddress();

// // // // // //     final buildingType =
// // // // // //         await SessionService.getBuildingType();

// // // // // //     if (!mounted) return;

// // // // // //     setState(() {
// // // // // //       _fullName =
// // // // // //           fullName?.trim().isNotEmpty == true
// // // // // //               ? fullName!
// // // // // //               : 'User';

// // // // // //       _address = address ?? '';

// // // // // //       _buildingType =
// // // // // //           buildingType ?? '';

// // // // // //       _isLoadingProfile = false;
// // // // // //     });
// // // // // //   }

// // // // // //   Future<void> _loadUnreadNotifications() async {
// // // // // //     try {
// // // // // //       final count =
// // // // // //           await ApiService.getUnreadNotificationCount();

// // // // // //       if (!mounted) return;

// // // // // //       setState(() {
// // // // // //         _unreadNotifications = count;
// // // // // //       });
// // // // // //     } catch (_) {
// // // // // //       // Keep the dashboard usable if notification count
// // // // // //       // cannot be loaded temporarily.
// // // // // //     }
// // // // // //   }

// // // // // //   Future<void> _openNotifications() async {
// // // // // //     await Navigator.push(
// // // // // //       context,
// // // // // //       MaterialPageRoute(
// // // // // //         builder: (_) =>
// // // // // //             const NotificationsScreen(),
// // // // // //       ),
// // // // // //     );

// // // // // //     if (!mounted) return;
// // // // // //     await _loadUnreadNotifications();
// // // // // //   }

// // // // // //   // ==================================================
// // // // // //   // LOGOUT
// // // // // //   // ==================================================

// // // // // //   Future<void> _logout() async {
// // // // // //     if (_isLoggingOut) return;

// // // // // //     final shouldLogout =
// // // // // //         await showDialog<bool>(
// // // // // //       context: context,
// // // // // //       builder: (context) {
// // // // // //         return AlertDialog(
// // // // // //           title: const Text(
// // // // // //             'Sign Out',
// // // // // //           ),
// // // // // //           content: const Text(
// // // // // //             'Are you sure you want to sign out?',
// // // // // //           ),
// // // // // //           actions: [
// // // // // //             TextButton(
// // // // // //               onPressed: () {
// // // // // //                 Navigator.pop(
// // // // // //                   context,
// // // // // //                   false,
// // // // // //                 );
// // // // // //               },
// // // // // //               child: const Text(
// // // // // //                 'Cancel',
// // // // // //               ),
// // // // // //             ),
// // // // // //             ElevatedButton(
// // // // // //               onPressed: () {
// // // // // //                 Navigator.pop(
// // // // // //                   context,
// // // // // //                   true,
// // // // // //                 );
// // // // // //               },
// // // // // //               child: const Text(
// // // // // //                 'Sign Out',
// // // // // //               ),
// // // // // //             ),
// // // // // //           ],
// // // // // //         );
// // // // // //       },
// // // // // //     );

// // // // // //     if (shouldLogout != true ||
// // // // // //         !mounted) {
// // // // // //       return;
// // // // // //     }

// // // // // //     setState(() {
// // // // // //       _isLoggingOut = true;
// // // // // //     });

// // // // // //     await AuthService.logout();

// // // // // //     if (!mounted) return;

// // // // // //     Navigator.pushNamedAndRemoveUntil(
// // // // // //       context,
// // // // // //       '/',
// // // // // //       (route) => false,
// // // // // //     );
// // // // // //   }

// // // // // //   // ==================================================
// // // // // //   // USER NAME
// // // // // //   // ==================================================

// // // // // //   String get _firstName {
// // // // // //     final value = _fullName.trim();

// // // // // //     if (value.isEmpty) {
// // // // // //       return 'User';
// // // // // //     }

// // // // // //     return value.split(' ').first;
// // // // // //   }

// // // // // //   // ==================================================
// // // // // //   // UI
// // // // // //   // ==================================================

// // // // // //   @override
// // // // // //   Widget build(BuildContext context) {
// // // // // //     return Scaffold(
// // // // // //       backgroundColor:
// // // // // //           AppTheme.background,

// // // // // //       appBar: AppBar(
// // // // // //         automaticallyImplyLeading:
// // // // // //             false,

// // // // // //         title: const Text(
// // // // // //           'Smart Damage',
// // // // // //         ),

// // // // // //         actions: [
// // // // // //           Stack(
// // // // // //             clipBehavior: Clip.none,
// // // // // //             children: [
// // // // // //               IconButton(
// // // // // //                 tooltip: 'Notifications',
// // // // // //                 onPressed: _openNotifications,
// // // // // //                 icon: const Icon(
// // // // // //                   Icons.notifications_none_rounded,
// // // // // //                 ),
// // // // // //               ),
// // // // // //               if (_unreadNotifications > 0)
// // // // // //                 Positioned(
// // // // // //                   right: 4,
// // // // // //                   top: 4,
// // // // // //                   child: Container(
// // // // // //                     constraints:
// // // // // //                         const BoxConstraints(
// // // // // //                       minWidth: 18,
// // // // // //                       minHeight: 18,
// // // // // //                     ),
// // // // // //                     padding:
// // // // // //                         const EdgeInsets.symmetric(
// // // // // //                       horizontal: 4,
// // // // // //                     ),
// // // // // //                     decoration: BoxDecoration(
// // // // // //                       color: Colors.red,
// // // // // //                       borderRadius:
// // // // // //                           BorderRadius.circular(10),
// // // // // //                       border: Border.all(
// // // // // //                         color: Colors.white,
// // // // // //                         width: 1.5,
// // // // // //                       ),
// // // // // //                     ),
// // // // // //                     alignment: Alignment.center,
// // // // // //                     child: Text(
// // // // // //                       _unreadNotifications > 99
// // // // // //                           ? '99+'
// // // // // //                           : '$_unreadNotifications',
// // // // // //                       style: const TextStyle(
// // // // // //                         color: Colors.white,
// // // // // //                         fontSize: 9,
// // // // // //                         fontWeight: FontWeight.w800,
// // // // // //                       ),
// // // // // //                     ),
// // // // // //                   ),
// // // // // //                 ),
// // // // // //             ],
// // // // // //           ),
// // // // // //           IconButton(
// // // // // //             tooltip: 'Sign Out',
// // // // // //             onPressed:
// // // // // //                 _isLoggingOut
// // // // // //                     ? null
// // // // // //                     : _logout,
// // // // // //             icon: _isLoggingOut
// // // // // //                 ? const SizedBox(
// // // // // //                     width: 20,
// // // // // //                     height: 20,
// // // // // //                     child:
// // // // // //                         CircularProgressIndicator(
// // // // // //                       strokeWidth: 2,
// // // // // //                     ),
// // // // // //                   )
// // // // // //                 : const Icon(
// // // // // //                     Icons.logout_rounded,
// // // // // //                   ),
// // // // // //           ),

// // // // // //           const SizedBox(
// // // // // //             width: 8,
// // // // // //           ),
// // // // // //         ],
// // // // // //       ),

// // // // // //       body: SafeArea(
// // // // // //         child: RefreshIndicator(
// // // // // //           onRefresh: () async {
// // // // // //             await _loadProfile();
// // // // // //             await _loadUnreadNotifications();
// // // // // //           },

// // // // // //           child: ListView(
// // // // // //             physics:
// // // // // //                 const AlwaysScrollableScrollPhysics(),

// // // // // //             padding:
// // // // // //                 const EdgeInsets.fromLTRB(
// // // // // //               20,
// // // // // //               20,
// // // // // //               20,
// // // // // //               32,
// // // // // //             ),

// // // // // //             children: [
// // // // // //               // ========================================
// // // // // //               // WELCOME
// // // // // //               // ========================================

// // // // // //               Container(
// // // // // //                 padding:
// // // // // //                     const EdgeInsets.all(
// // // // // //                   22,
// // // // // //                 ),

// // // // // //                 decoration:
// // // // // //                     BoxDecoration(
// // // // // //                   color:
// // // // // //                       AppTheme.primary,

// // // // // //                   borderRadius:
// // // // // //                       BorderRadius.circular(
// // // // // //                     22,
// // // // // //                   ),

// // // // // //                   boxShadow: [
// // // // // //                     BoxShadow(
// // // // // //                       color:
// // // // // //                           AppTheme.primary
// // // // // //                               .withValues(
// // // // // //                         alpha: 0.18,
// // // // // //                       ),

// // // // // //                       blurRadius: 24,

// // // // // //                       offset:
// // // // // //                           const Offset(
// // // // // //                         0,
// // // // // //                         10,
// // // // // //                       ),
// // // // // //                     ),
// // // // // //                   ],
// // // // // //                 ),

// // // // // //                 child: Row(
// // // // // //                   children: [
// // // // // //                     Container(
// // // // // //                       width: 58,
// // // // // //                       height: 58,

// // // // // //                       decoration:
// // // // // //                           BoxDecoration(
// // // // // //                         color: Colors.white
// // // // // //                             .withValues(
// // // // // //                           alpha: 0.12,
// // // // // //                         ),

// // // // // //                         borderRadius:
// // // // // //                             BorderRadius
// // // // // //                                 .circular(
// // // // // //                           17,
// // // // // //                         ),
// // // // // //                       ),

// // // // // //                       child: const Icon(
// // // // // //                         Icons
// // // // // //                             .person_outline_rounded,
// // // // // //                         color:
// // // // // //                             Colors.white,
// // // // // //                         size: 30,
// // // // // //                       ),
// // // // // //                     ),

// // // // // //                     const SizedBox(
// // // // // //                       width: 16,
// // // // // //                     ),

// // // // // //                     Expanded(
// // // // // //                       child:
// // // // // //                           _isLoadingProfile
// // // // // //                               ? const Column(
// // // // // //                                   crossAxisAlignment:
// // // // // //                                       CrossAxisAlignment
// // // // // //                                           .start,
// // // // // //                                   children: [
// // // // // //                                     SizedBox(
// // // // // //                                       width: 100,
// // // // // //                                       child:
// // // // // //                                           LinearProgressIndicator(),
// // // // // //                                     ),
// // // // // //                                   ],
// // // // // //                                 )
// // // // // //                               : Column(
// // // // // //                                   crossAxisAlignment:
// // // // // //                                       CrossAxisAlignment
// // // // // //                                           .start,

// // // // // //                                   children: [
// // // // // //                                     Text(
// // // // // //                                       'Hello, $_firstName',
// // // // // //                                       style:
// // // // // //                                           const TextStyle(
// // // // // //                                         color:
// // // // // //                                             Colors.white,
// // // // // //                                         fontSize: 22,
// // // // // //                                         fontWeight:
// // // // // //                                             FontWeight
// // // // // //                                                 .w800,
// // // // // //                                       ),
// // // // // //                                     ),

// // // // // //                                     const SizedBox(
// // // // // //                                       height: 5,
// // // // // //                                     ),

// // // // // //                                     const Text(
// // // // // //                                       'Monitor and report structural damage from one place.',
// // // // // //                                       style:
// // // // // //                                           TextStyle(
// // // // // //                                         color:
// // // // // //                                             Colors.white70,
// // // // // //                                         fontSize: 12,
// // // // // //                                         height: 1.4,
// // // // // //                                       ),
// // // // // //                                     ),
// // // // // //                                   ],
// // // // // //                                 ),
// // // // // //                     ),
// // // // // //                   ],
// // // // // //                 ),
// // // // // //               ),

// // // // // //               const SizedBox(
// // // // // //                 height: 26,
// // // // // //               ),

// // // // // //               // ========================================
// // // // // //               // PRIMARY ACTION
// // // // // //               // ========================================

// // // // // //               const _SectionHeading(
// // // // // //                 title: 'Damage Monitoring',
// // // // // //                 subtitle:
// // // // // //                     'Capture visible structural damage for AI-assisted assessment.',
// // // // // //               ),

// // // // // //               const SizedBox(
// // // // // //                 height: 12,
// // // // // //               ),

// // // // // //               _PrimaryActionCard(
// // // // // //                 icon:
// // // // // //                     Icons.camera_alt_outlined,
// // // // // //                 title:
// // // // // //                     'Report Damage',
// // // // // //                 description:
// // // // // //                     'Capture a damage image, provide condition details and receive an AI-assisted result.',

// // // // // //                 buttonText:
// // // // // //                     'Create Report',

// // // // // //                 onTap: () {
// // // // // //                   Navigator.pushNamed(
// // // // // //                     context,
// // // // // //                     '/report',
// // // // // //                   );
// // // // // //                 },
// // // // // //               ),

// // // // // //               const SizedBox(
// // // // // //                 height: 28,
// // // // // //               ),

// // // // // //               // ========================================
// // // // // //               // ACCOUNT ACTIONS
// // // // // //               // ========================================

// // // // // //               const _SectionHeading(
// // // // // //                 title: 'My Account',
// // // // // //                 subtitle:
// // // // // //                     'Track your submissions and saved property information.',
// // // // // //               ),

// // // // // //               const SizedBox(
// // // // // //                 height: 12,
// // // // // //               ),

// // // // // //               Row(
// // // // // //                 children: [
// // // // // //                   Expanded(
// // // // // //                     child:
// // // // // //                         _DashboardActionCard(
// // // // // //                       icon: Icons
// // // // // //                           .description_outlined,
// // // // // //                       title:
// // // // // //                           'My Reports',
// // // // // //                       description:
// // // // // //                           'View your submitted reports.',

// // // // // //                       onTap: () {
// // // // // //                         Navigator.pushNamed(
// // // // // //                           context,
// // // // // //                           '/my-reports',
// // // // // //                         );
// // // // // //                       },
// // // // // //                     ),
// // // // // //                   ),

// // // // // //                   const SizedBox(
// // // // // //                     width: 12,
// // // // // //                   ),

// // // // // //                   Expanded(
// // // // // //                     child:
// // // // // //                         _DashboardActionCard(
// // // // // //                       icon:
// // // // // //                           Icons.person_outline,
// // // // // //                       title:
// // // // // //                           'My Profile',
// // // // // //                       description:
// // // // // //                           'View your saved property.',

// // // // // //                       onTap: () {
// // // // // //                         Navigator.pushNamed(
// // // // // //                           context,
// // // // // //                           '/profile',
// // // // // //                         );
// // // // // //                       },
// // // // // //                     ),
// // // // // //                   ),
// // // // // //                 ],
// // // // // //               ),

// // // // // //               const SizedBox(
// // // // // //                 height: 28,
// // // // // //               ),

// // // // // //               // ========================================
// // // // // //               // SAVED PROPERTY
// // // // // //               // ========================================

// // // // // //               const _SectionHeading(
// // // // // //                 title: 'Saved Property',
// // // // // //                 subtitle:
// // // // // //                     'Your primary property registered with this account.',
// // // // // //               ),

// // // // // //               const SizedBox(
// // // // // //                 height: 12,
// // // // // //               ),

// // // // // //               Container(
// // // // // //                 width: double.infinity,

// // // // // //                 padding:
// // // // // //                     const EdgeInsets.all(
// // // // // //                   18,
// // // // // //                 ),

// // // // // //                 decoration:
// // // // // //                     BoxDecoration(
// // // // // //                   color: Colors.white,

// // // // // //                   borderRadius:
// // // // // //                       BorderRadius.circular(
// // // // // //                     18,
// // // // // //                   ),

// // // // // //                   border: Border.all(
// // // // // //                     color:
// // // // // //                         AppTheme.border,
// // // // // //                   ),
// // // // // //                 ),

// // // // // //                 child: Row(
// // // // // //                   crossAxisAlignment:
// // // // // //                       CrossAxisAlignment.start,

// // // // // //                   children: [
// // // // // //                     Container(
// // // // // //                       width: 46,
// // // // // //                       height: 46,

// // // // // //                       decoration:
// // // // // //                           BoxDecoration(
// // // // // //                         color: AppTheme
// // // // // //                             .accent
// // // // // //                             .withValues(
// // // // // //                           alpha: 0.09,
// // // // // //                         ),

// // // // // //                         borderRadius:
// // // // // //                             BorderRadius
// // // // // //                                 .circular(
// // // // // //                           13,
// // // // // //                         ),
// // // // // //                       ),

// // // // // //                       child: const Icon(
// // // // // //                         Icons
// // // // // //                             .home_work_outlined,
// // // // // //                         color:
// // // // // //                             AppTheme.accent,
// // // // // //                       ),
// // // // // //                     ),

// // // // // //                     const SizedBox(
// // // // // //                       width: 14,
// // // // // //                     ),

// // // // // //                     Expanded(
// // // // // //                       child:
// // // // // //                           _isLoadingProfile
// // // // // //                               ? const LinearProgressIndicator()
// // // // // //                               : Column(
// // // // // //                                   crossAxisAlignment:
// // // // // //                                       CrossAxisAlignment
// // // // // //                                           .start,

// // // // // //                                   children: [
// // // // // //                                     Text(
// // // // // //                                       _buildingType
// // // // // //                                               .isNotEmpty
// // // // // //                                           ? _buildingType
// // // // // //                                           : 'Saved Property',

// // // // // //                                       style:
// // // // // //                                           const TextStyle(
// // // // // //                                         color: AppTheme
// // // // // //                                             .textPrimary,
// // // // // //                                         fontSize: 15,
// // // // // //                                         fontWeight:
// // // // // //                                             FontWeight
// // // // // //                                                 .w800,
// // // // // //                                       ),
// // // // // //                                     ),

// // // // // //                                     const SizedBox(
// // // // // //                                       height: 5,
// // // // // //                                     ),

// // // // // //                                     Text(
// // // // // //                                       _address
// // // // // //                                               .isNotEmpty
// // // // // //                                           ? _address
// // // // // //                                           : 'No address available.',

// // // // // //                                       style:
// // // // // //                                           const TextStyle(
// // // // // //                                         color: AppTheme
// // // // // //                                             .textSecondary,
// // // // // //                                         fontSize: 12,
// // // // // //                                         height: 1.4,
// // // // // //                                       ),
// // // // // //                                     ),
// // // // // //                                   ],
// // // // // //                                 ),
// // // // // //                     ),
// // // // // //                   ],
// // // // // //                 ),
// // // // // //               ),
// // // // // //             ],
// // // // // //           ),
// // // // // //         ),
// // // // // //       ),
// // // // // //     );
// // // // // //   }
// // // // // // }

// // // // // // // ====================================================
// // // // // // // SECTION HEADING
// // // // // // // ====================================================

// // // // // // class _SectionHeading
// // // // // //     extends StatelessWidget {
// // // // // //   final String title;
// // // // // //   final String subtitle;

// // // // // //   const _SectionHeading({
// // // // // //     required this.title,
// // // // // //     required this.subtitle,
// // // // // //   });

// // // // // //   @override
// // // // // //   Widget build(BuildContext context) {
// // // // // //     return Column(
// // // // // //       crossAxisAlignment:
// // // // // //           CrossAxisAlignment.start,

// // // // // //       children: [
// // // // // //         Text(
// // // // // //           title,

// // // // // //           style:
// // // // // //               const TextStyle(
// // // // // //             color:
// // // // // //                 AppTheme.textPrimary,
// // // // // //             fontSize: 17,
// // // // // //             fontWeight:
// // // // // //                 FontWeight.w800,
// // // // // //           ),
// // // // // //         ),

// // // // // //         const SizedBox(
// // // // // //           height: 4,
// // // // // //         ),

// // // // // //         Text(
// // // // // //           subtitle,

// // // // // //           style:
// // // // // //               const TextStyle(
// // // // // //             color:
// // // // // //                 AppTheme.textSecondary,
// // // // // //             fontSize: 12,
// // // // // //             height: 1.4,
// // // // // //           ),
// // // // // //         ),
// // // // // //       ],
// // // // // //     );
// // // // // //   }
// // // // // // }

// // // // // // // ====================================================
// // // // // // // PRIMARY ACTION CARD
// // // // // // // ====================================================

// // // // // // class _PrimaryActionCard
// // // // // //     extends StatelessWidget {
// // // // // //   final IconData icon;
// // // // // //   final String title;
// // // // // //   final String description;
// // // // // //   final String buttonText;
// // // // // //   final VoidCallback onTap;

// // // // // //   const _PrimaryActionCard({
// // // // // //     required this.icon,
// // // // // //     required this.title,
// // // // // //     required this.description,
// // // // // //     required this.buttonText,
// // // // // //     required this.onTap,
// // // // // //   });

// // // // // //   @override
// // // // // //   Widget build(BuildContext context) {
// // // // // //     return Container(
// // // // // //       width: double.infinity,

// // // // // //       padding:
// // // // // //           const EdgeInsets.all(
// // // // // //         20,
// // // // // //       ),

// // // // // //       decoration:
// // // // // //           BoxDecoration(
// // // // // //         color: Colors.white,

// // // // // //         borderRadius:
// // // // // //             BorderRadius.circular(
// // // // // //           20,
// // // // // //         ),

// // // // // //         border: Border.all(
// // // // // //           color: AppTheme.border,
// // // // // //         ),

// // // // // //         boxShadow: [
// // // // // //           BoxShadow(
// // // // // //             color: Colors.black
// // // // // //                 .withValues(
// // // // // //               alpha: 0.025,
// // // // // //             ),

// // // // // //             blurRadius: 20,

// // // // // //             offset:
// // // // // //                 const Offset(
// // // // // //               0,
// // // // // //               7,
// // // // // //             ),
// // // // // //           ),
// // // // // //         ],
// // // // // //       ),

// // // // // //       child: Column(
// // // // // //         crossAxisAlignment:
// // // // // //             CrossAxisAlignment.start,

// // // // // //         children: [
// // // // // //           Container(
// // // // // //             width: 52,
// // // // // //             height: 52,

// // // // // //             decoration:
// // // // // //                 BoxDecoration(
// // // // // //               color: AppTheme
// // // // // //                   .accent
// // // // // //                   .withValues(
// // // // // //                 alpha: 0.09,
// // // // // //               ),

// // // // // //               borderRadius:
// // // // // //                   BorderRadius
// // // // // //                       .circular(
// // // // // //                 15,
// // // // // //               ),
// // // // // //             ),

// // // // // //             child: Icon(
// // // // // //               icon,
// // // // // //               color:
// // // // // //                   AppTheme.accent,
// // // // // //               size: 26,
// // // // // //             ),
// // // // // //           ),

// // // // // //           const SizedBox(
// // // // // //             height: 16,
// // // // // //           ),

// // // // // //           Text(
// // // // // //             title,

// // // // // //             style:
// // // // // //                 const TextStyle(
// // // // // //               color:
// // // // // //                   AppTheme.textPrimary,
// // // // // //               fontSize: 18,
// // // // // //               fontWeight:
// // // // // //                   FontWeight.w800,
// // // // // //             ),
// // // // // //           ),

// // // // // //           const SizedBox(
// // // // // //             height: 6,
// // // // // //           ),

// // // // // //           Text(
// // // // // //             description,

// // // // // //             style:
// // // // // //                 const TextStyle(
// // // // // //               color:
// // // // // //                   AppTheme.textSecondary,
// // // // // //               fontSize: 13,
// // // // // //               height: 1.45,
// // // // // //             ),
// // // // // //           ),

// // // // // //           const SizedBox(
// // // // // //             height: 18,
// // // // // //           ),

// // // // // //           SizedBox(
// // // // // //             width: double.infinity,
// // // // // //             height: 48,

// // // // // //             child:
// // // // // //                 ElevatedButton.icon(
// // // // // //               onPressed: onTap,

// // // // // //               icon: const Icon(
// // // // // //                 Icons
// // // // // //                     .add_circle_outline_rounded,
// // // // // //                 size: 20,
// // // // // //               ),

// // // // // //               label:
// // // // // //                   Text(
// // // // // //                 buttonText,
// // // // // //               ),
// // // // // //             ),
// // // // // //           ),
// // // // // //         ],
// // // // // //       ),
// // // // // //     );
// // // // // //   }
// // // // // // }

// // // // // // // ====================================================
// // // // // // // DASHBOARD ACTION CARD
// // // // // // // ====================================================

// // // // // // class _DashboardActionCard
// // // // // //     extends StatelessWidget {
// // // // // //   final IconData icon;
// // // // // //   final String title;
// // // // // //   final String description;
// // // // // //   final VoidCallback onTap;

// // // // // //   const _DashboardActionCard({
// // // // // //     required this.icon,
// // // // // //     required this.title,
// // // // // //     required this.description,
// // // // // //     required this.onTap,
// // // // // //   });

// // // // // //   @override
// // // // // //   Widget build(BuildContext context) {
// // // // // //     return Material(
// // // // // //       color: Colors.white,

// // // // // //       borderRadius:
// // // // // //           BorderRadius.circular(
// // // // // //         18,
// // // // // //       ),

// // // // // //       child: InkWell(
// // // // // //         borderRadius:
// // // // // //             BorderRadius.circular(
// // // // // //           18,
// // // // // //         ),

// // // // // //         onTap: onTap,

// // // // // //         child: Container(
// // // // // //           constraints:
// // // // // //               const BoxConstraints(
// // // // // //             minHeight: 160,
// // // // // //           ),

// // // // // //           padding:
// // // // // //               const EdgeInsets.all(
// // // // // //             16,
// // // // // //           ),

// // // // // //           decoration:
// // // // // //               BoxDecoration(
// // // // // //             borderRadius:
// // // // // //                 BorderRadius.circular(
// // // // // //               18,
// // // // // //             ),

// // // // // //             border: Border.all(
// // // // // //               color:
// // // // // //                   AppTheme.border,
// // // // // //             ),
// // // // // //           ),

// // // // // //           child: Column(
// // // // // //             crossAxisAlignment:
// // // // // //                 CrossAxisAlignment.start,

// // // // // //             children: [
// // // // // //               Container(
// // // // // //                 width: 42,
// // // // // //                 height: 42,

// // // // // //                 decoration:
// // // // // //                     BoxDecoration(
// // // // // //                   color: AppTheme
// // // // // //                       .accent
// // // // // //                       .withValues(
// // // // // //                     alpha: 0.09,
// // // // // //                   ),

// // // // // //                   borderRadius:
// // // // // //                       BorderRadius
// // // // // //                           .circular(
// // // // // //                     12,
// // // // // //                   ),
// // // // // //                 ),

// // // // // //                 child: Icon(
// // // // // //                   icon,
// // // // // //                   color:
// // // // // //                       AppTheme.accent,
// // // // // //                   size: 21,
// // // // // //                 ),
// // // // // //               ),

// // // // // //               const SizedBox(
// // // // // //                 height: 14,
// // // // // //               ),

// // // // // //               Text(
// // // // // //                 title,

// // // // // //                 style:
// // // // // //                     const TextStyle(
// // // // // //                   color: AppTheme
// // // // // //                       .textPrimary,
// // // // // //                   fontSize: 14,
// // // // // //                   fontWeight:
// // // // // //                       FontWeight.w800,
// // // // // //                 ),
// // // // // //               ),

// // // // // //               const SizedBox(
// // // // // //                 height: 5,
// // // // // //               ),

// // // // // //               Text(
// // // // // //                 description,

// // // // // //                 style:
// // // // // //                     const TextStyle(
// // // // // //                   color: AppTheme
// // // // // //                       .textSecondary,
// // // // // //                   fontSize: 11,
// // // // // //                   height: 1.35,
// // // // // //                 ),
// // // // // //               ),
// // // // // //             ],
// // // // // //           ),
// // // // // //         ),
// // // // // //       ),
// // // // // //     );
// // // // // //   }
// // // // // // }


// // // // // import 'package:flutter/material.dart';

// // // // // import '../services/auth_service.dart';
// // // // // import '../services/api_service.dart';
// // // // // import '../services/session_service.dart';
// // // // // import '../theme/app_theme.dart';

// // // // // import 'chatbot_screen.dart';
// // // // // import 'notifications_screen.dart';

// // // // // class UserHomeScreen extends StatefulWidget {
// // // // //   const UserHomeScreen({
// // // // //     super.key,
// // // // //   });

// // // // //   @override
// // // // //   State<UserHomeScreen> createState() =>
// // // // //       _UserHomeScreenState();
// // // // // }

// // // // // class _UserHomeScreenState
// // // // //     extends State<UserHomeScreen> {
// // // // //   String _fullName = 'User';
// // // // //   String _address = '';
// // // // //   String _buildingType = '';

// // // // //   bool _isLoadingProfile = true;
// // // // //   bool _isLoggingOut = false;

// // // // //   int _unreadNotifications = 0;

// // // // //   @override
// // // // //   void initState() {
// // // // //     super.initState();

// // // // //     _loadProfile();
// // // // //     _loadUnreadNotifications();
// // // // //   }

// // // // //   // ==================================================
// // // // //   // LOAD SAVED USER INFORMATION
// // // // //   // ==================================================

// // // // //   Future<void> _loadProfile() async {
// // // // //     final fullName =
// // // // //         await SessionService.getFullName();

// // // // //     final address =
// // // // //         await SessionService.getAddress();

// // // // //     final buildingType =
// // // // //         await SessionService.getBuildingType();

// // // // //     if (!mounted) return;

// // // // //     setState(() {
// // // // //       _fullName =
// // // // //           fullName?.trim().isNotEmpty == true
// // // // //               ? fullName!
// // // // //               : 'User';

// // // // //       _address = address ?? '';

// // // // //       _buildingType =
// // // // //           buildingType ?? '';

// // // // //       _isLoadingProfile = false;
// // // // //     });
// // // // //   }

// // // // //   // ==================================================
// // // // //   // LOAD UNREAD NOTIFICATIONS
// // // // //   // ==================================================

// // // // //   Future<void>
// // // // //       _loadUnreadNotifications() async {
// // // // //     try {
// // // // //       final count =
// // // // //           await ApiService
// // // // //               .getUnreadNotificationCount();

// // // // //       if (!mounted) return;

// // // // //       setState(() {
// // // // //         _unreadNotifications = count;
// // // // //       });
// // // // //     } catch (_) {
// // // // //       // Keep the dashboard usable if notification
// // // // //       // count cannot be loaded temporarily.
// // // // //     }
// // // // //   }

// // // // //   // ==================================================
// // // // //   // OPEN NOTIFICATIONS
// // // // //   // ==================================================

// // // // //   Future<void> _openNotifications() async {
// // // // //     await Navigator.push(
// // // // //       context,
// // // // //       MaterialPageRoute(
// // // // //         builder: (_) =>
// // // // //             const NotificationsScreen(),
// // // // //       ),
// // // // //     );

// // // // //     if (!mounted) return;

// // // // //     await _loadUnreadNotifications();
// // // // //   }

// // // // //   // ==================================================
// // // // //   // OPEN SMART ASSISTANT
// // // // //   // ==================================================

// // // // //   Future<void> _openChatbot() async {
// // // // //     await Navigator.push(
// // // // //       context,
// // // // //       MaterialPageRoute(
// // // // //         builder: (_) =>
// // // // //             const ChatbotScreen(),
// // // // //       ),
// // // // //     );
// // // // //   }

// // // // //   // ==================================================
// // // // //   // LOGOUT
// // // // //   // ==================================================

// // // // //   Future<void> _logout() async {
// // // // //     if (_isLoggingOut) return;

// // // // //     final shouldLogout =
// // // // //         await showDialog<bool>(
// // // // //       context: context,
// // // // //       builder: (context) {
// // // // //         return AlertDialog(
// // // // //           title: const Text(
// // // // //             'Sign Out',
// // // // //           ),
// // // // //           content: const Text(
// // // // //             'Are you sure you want to sign out?',
// // // // //           ),
// // // // //           actions: [
// // // // //             TextButton(
// // // // //               onPressed: () {
// // // // //                 Navigator.pop(
// // // // //                   context,
// // // // //                   false,
// // // // //                 );
// // // // //               },
// // // // //               child: const Text(
// // // // //                 'Cancel',
// // // // //               ),
// // // // //             ),
// // // // //             ElevatedButton(
// // // // //               onPressed: () {
// // // // //                 Navigator.pop(
// // // // //                   context,
// // // // //                   true,
// // // // //                 );
// // // // //               },
// // // // //               child: const Text(
// // // // //                 'Sign Out',
// // // // //               ),
// // // // //             ),
// // // // //           ],
// // // // //         );
// // // // //       },
// // // // //     );

// // // // //     if (shouldLogout != true ||
// // // // //         !mounted) {
// // // // //       return;
// // // // //     }

// // // // //     setState(() {
// // // // //       _isLoggingOut = true;
// // // // //     });

// // // // //     await AuthService.logout();

// // // // //     if (!mounted) return;

// // // // //     Navigator.pushNamedAndRemoveUntil(
// // // // //       context,
// // // // //       '/',
// // // // //       (route) => false,
// // // // //     );
// // // // //   }

// // // // //   // ==================================================
// // // // //   // USER NAME
// // // // //   // ==================================================

// // // // //   String get _firstName {
// // // // //     final value = _fullName.trim();

// // // // //     if (value.isEmpty) {
// // // // //       return 'User';
// // // // //     }

// // // // //     return value.split(' ').first;
// // // // //   }

// // // // //   // ==================================================
// // // // //   // UI
// // // // //   // ==================================================

// // // // //   @override
// // // // //   Widget build(BuildContext context) {
// // // // //     return Scaffold(
// // // // //       backgroundColor:
// // // // //           AppTheme.background,

// // // // //       // ==================================================
// // // // //       // APP BAR
// // // // //       // ==================================================

// // // // //       appBar: AppBar(
// // // // //         automaticallyImplyLeading:
// // // // //             false,

// // // // //         title: const Text(
// // // // //           'Smart Damage',
// // // // //         ),

// // // // //         actions: [
// // // // //           // ----------------------------------------------
// // // // //           // NOTIFICATIONS
// // // // //           // ----------------------------------------------

// // // // //           Stack(
// // // // //             clipBehavior: Clip.none,
// // // // //             children: [
// // // // //               IconButton(
// // // // //                 tooltip: 'Notifications',
// // // // //                 onPressed:
// // // // //                     _openNotifications,
// // // // //                 icon: const Icon(
// // // // //                   Icons
// // // // //                       .notifications_none_rounded,
// // // // //                 ),
// // // // //               ),

// // // // //               if (_unreadNotifications >
// // // // //                   0)
// // // // //                 Positioned(
// // // // //                   right: 4,
// // // // //                   top: 4,
// // // // //                   child: Container(
// // // // //                     constraints:
// // // // //                         const BoxConstraints(
// // // // //                       minWidth: 18,
// // // // //                       minHeight: 18,
// // // // //                     ),
// // // // //                     padding:
// // // // //                         const EdgeInsets
// // // // //                             .symmetric(
// // // // //                       horizontal: 4,
// // // // //                     ),
// // // // //                     decoration:
// // // // //                         BoxDecoration(
// // // // //                       color: Colors.red,
// // // // //                       borderRadius:
// // // // //                           BorderRadius
// // // // //                               .circular(
// // // // //                         10,
// // // // //                       ),
// // // // //                       border: Border.all(
// // // // //                         color: Colors.white,
// // // // //                         width: 1.5,
// // // // //                       ),
// // // // //                     ),
// // // // //                     alignment:
// // // // //                         Alignment.center,
// // // // //                     child: Text(
// // // // //                       _unreadNotifications >
// // // // //                               99
// // // // //                           ? '99+'
// // // // //                           : '$_unreadNotifications',
// // // // //                       style:
// // // // //                           const TextStyle(
// // // // //                         color:
// // // // //                             Colors.white,
// // // // //                         fontSize: 9,
// // // // //                         fontWeight:
// // // // //                             FontWeight
// // // // //                                 .w800,
// // // // //                       ),
// // // // //                     ),
// // // // //                   ),
// // // // //                 ),
// // // // //             ],
// // // // //           ),

// // // // //           // ----------------------------------------------
// // // // //           // LOGOUT
// // // // //           // ----------------------------------------------

// // // // //           IconButton(
// // // // //             tooltip: 'Sign Out',
// // // // //             onPressed:
// // // // //                 _isLoggingOut
// // // // //                     ? null
// // // // //                     : _logout,
// // // // //             icon: _isLoggingOut
// // // // //                 ? const SizedBox(
// // // // //                     width: 20,
// // // // //                     height: 20,
// // // // //                     child:
// // // // //                         CircularProgressIndicator(
// // // // //                       strokeWidth: 2,
// // // // //                     ),
// // // // //                   )
// // // // //                 : const Icon(
// // // // //                     Icons
// // // // //                         .logout_rounded,
// // // // //                   ),
// // // // //           ),

// // // // //           const SizedBox(
// // // // //             width: 8,
// // // // //           ),
// // // // //         ],
// // // // //       ),

// // // // //       // ==================================================
// // // // //       // BODY
// // // // //       // ==================================================

// // // // //       body: SafeArea(
// // // // //         child: RefreshIndicator(
// // // // //           onRefresh: () async {
// // // // //             await _loadProfile();

// // // // //             await _loadUnreadNotifications();
// // // // //           },

// // // // //           child: ListView(
// // // // //             physics:
// // // // //                 const AlwaysScrollableScrollPhysics(),

// // // // //             padding:
// // // // //                 const EdgeInsets.fromLTRB(
// // // // //               20,
// // // // //               20,
// // // // //               20,
// // // // //               100,
// // // // //             ),

// // // // //             children: [
// // // // //               // ==========================================
// // // // //               // WELCOME
// // // // //               // ==========================================

// // // // //               Container(
// // // // //                 padding:
// // // // //                     const EdgeInsets.all(
// // // // //                   22,
// // // // //                 ),

// // // // //                 decoration:
// // // // //                     BoxDecoration(
// // // // //                   color:
// // // // //                       AppTheme.primary,

// // // // //                   borderRadius:
// // // // //                       BorderRadius.circular(
// // // // //                     22,
// // // // //                   ),

// // // // //                   boxShadow: [
// // // // //                     BoxShadow(
// // // // //                       color:
// // // // //                           AppTheme.primary
// // // // //                               .withValues(
// // // // //                         alpha: 0.18,
// // // // //                       ),
// // // // //                       blurRadius: 24,
// // // // //                       offset:
// // // // //                           const Offset(
// // // // //                         0,
// // // // //                         10,
// // // // //                       ),
// // // // //                     ),
// // // // //                   ],
// // // // //                 ),

// // // // //                 child: Row(
// // // // //                   children: [
// // // // //                     Container(
// // // // //                       width: 58,
// // // // //                       height: 58,

// // // // //                       decoration:
// // // // //                           BoxDecoration(
// // // // //                         color: Colors.white
// // // // //                             .withValues(
// // // // //                           alpha: 0.12,
// // // // //                         ),
// // // // //                         borderRadius:
// // // // //                             BorderRadius
// // // // //                                 .circular(
// // // // //                           17,
// // // // //                         ),
// // // // //                       ),

// // // // //                       child:
// // // // //                           const Icon(
// // // // //                         Icons
// // // // //                             .person_outline_rounded,
// // // // //                         color:
// // // // //                             Colors.white,
// // // // //                         size: 30,
// // // // //                       ),
// // // // //                     ),

// // // // //                     const SizedBox(
// // // // //                       width: 16,
// // // // //                     ),

// // // // //                     Expanded(
// // // // //                       child:
// // // // //                           _isLoadingProfile
// // // // //                               ? const Column(
// // // // //                                   crossAxisAlignment:
// // // // //                                       CrossAxisAlignment
// // // // //                                           .start,
// // // // //                                   children: [
// // // // //                                     SizedBox(
// // // // //                                       width:
// // // // //                                           100,
// // // // //                                       child:
// // // // //                                           LinearProgressIndicator(),
// // // // //                                     ),
// // // // //                                   ],
// // // // //                                 )
// // // // //                               : Column(
// // // // //                                   crossAxisAlignment:
// // // // //                                       CrossAxisAlignment
// // // // //                                           .start,
// // // // //                                   children: [
// // // // //                                     Text(
// // // // //                                       'Hello, $_firstName',
// // // // //                                       style:
// // // // //                                           const TextStyle(
// // // // //                                         color:
// // // // //                                             Colors.white,
// // // // //                                         fontSize:
// // // // //                                             22,
// // // // //                                         fontWeight:
// // // // //                                             FontWeight
// // // // //                                                 .w800,
// // // // //                                       ),
// // // // //                                     ),

// // // // //                                     const SizedBox(
// // // // //                                       height:
// // // // //                                           5,
// // // // //                                     ),

// // // // //                                     const Text(
// // // // //                                       'Monitor and report structural damage from one place.',
// // // // //                                       style:
// // // // //                                           TextStyle(
// // // // //                                         color:
// // // // //                                             Colors.white70,
// // // // //                                         fontSize:
// // // // //                                             12,
// // // // //                                         height:
// // // // //                                             1.4,
// // // // //                                       ),
// // // // //                                     ),
// // // // //                                   ],
// // // // //                                 ),
// // // // //                     ),
// // // // //                   ],
// // // // //                 ),
// // // // //               ),

// // // // //               const SizedBox(
// // // // //                 height: 26,
// // // // //               ),

// // // // //               // ==========================================
// // // // //               // DAMAGE MONITORING
// // // // //               // ==========================================

// // // // //               const _SectionHeading(
// // // // //                 title:
// // // // //                     'Damage Monitoring',
// // // // //                 subtitle:
// // // // //                     'Capture visible structural damage for AI-assisted assessment.',
// // // // //               ),

// // // // //               const SizedBox(
// // // // //                 height: 12,
// // // // //               ),

// // // // //               _PrimaryActionCard(
// // // // //                 icon:
// // // // //                     Icons
// // // // //                         .camera_alt_outlined,
// // // // //                 title:
// // // // //                     'Report Damage',
// // // // //                 description:
// // // // //                     'Capture a damage image, provide condition details and receive an AI-assisted result.',
// // // // //                 buttonText:
// // // // //                     'Create Report',
// // // // //                 onTap: () {
// // // // //                   Navigator.pushNamed(
// // // // //                     context,
// // // // //                     '/report',
// // // // //                   );
// // // // //                 },
// // // // //               ),

// // // // //               const SizedBox(
// // // // //                 height: 28,
// // // // //               ),

// // // // //               // ==========================================
// // // // //               // ACCOUNT ACTIONS
// // // // //               // ==========================================

// // // // //               const _SectionHeading(
// // // // //                 title: 'My Account',
// // // // //                 subtitle:
// // // // //                     'Track your submissions and saved property information.',
// // // // //               ),

// // // // //               const SizedBox(
// // // // //                 height: 12,
// // // // //               ),

// // // // //               Row(
// // // // //                 children: [
// // // // //                   Expanded(
// // // // //                     child:
// // // // //                         _DashboardActionCard(
// // // // //                       icon: Icons
// // // // //                           .description_outlined,
// // // // //                       title:
// // // // //                           'My Reports',
// // // // //                       description:
// // // // //                           'View your submitted reports.',
// // // // //                       onTap: () {
// // // // //                         Navigator
// // // // //                             .pushNamed(
// // // // //                           context,
// // // // //                           '/my-reports',
// // // // //                         );
// // // // //                       },
// // // // //                     ),
// // // // //                   ),

// // // // //                   const SizedBox(
// // // // //                     width: 12,
// // // // //                   ),

// // // // //                   Expanded(
// // // // //                     child:
// // // // //                         _DashboardActionCard(
// // // // //                       icon:
// // // // //                           Icons
// // // // //                               .person_outline,
// // // // //                       title:
// // // // //                           'My Profile',
// // // // //                       description:
// // // // //                           'View your saved property.',
// // // // //                       onTap: () {
// // // // //                         Navigator
// // // // //                             .pushNamed(
// // // // //                           context,
// // // // //                           '/profile',
// // // // //                         );
// // // // //                       },
// // // // //                     ),
// // // // //                   ),
// // // // //                 ],
// // // // //               ),

// // // // //               const SizedBox(
// // // // //                 height: 28,
// // // // //               ),

// // // // //               // ==========================================
// // // // //               // SAVED PROPERTY
// // // // //               // ==========================================

// // // // //               const _SectionHeading(
// // // // //                 title:
// // // // //                     'Saved Property',
// // // // //                 subtitle:
// // // // //                     'Your primary property registered with this account.',
// // // // //               ),

// // // // //               const SizedBox(
// // // // //                 height: 12,
// // // // //               ),

// // // // //               Container(
// // // // //                 width: double.infinity,

// // // // //                 padding:
// // // // //                     const EdgeInsets.all(
// // // // //                   18,
// // // // //                 ),

// // // // //                 decoration:
// // // // //                     BoxDecoration(
// // // // //                   color: Colors.white,

// // // // //                   borderRadius:
// // // // //                       BorderRadius.circular(
// // // // //                     18,
// // // // //                   ),

// // // // //                   border: Border.all(
// // // // //                     color:
// // // // //                         AppTheme.border,
// // // // //                   ),
// // // // //                 ),

// // // // //                 child: Row(
// // // // //                   crossAxisAlignment:
// // // // //                       CrossAxisAlignment
// // // // //                           .start,

// // // // //                   children: [
// // // // //                     Container(
// // // // //                       width: 46,
// // // // //                       height: 46,

// // // // //                       decoration:
// // // // //                           BoxDecoration(
// // // // //                         color: AppTheme
// // // // //                             .accent
// // // // //                             .withValues(
// // // // //                           alpha: 0.09,
// // // // //                         ),

// // // // //                         borderRadius:
// // // // //                             BorderRadius
// // // // //                                 .circular(
// // // // //                           13,
// // // // //                         ),
// // // // //                       ),

// // // // //                       child:
// // // // //                           const Icon(
// // // // //                         Icons
// // // // //                             .home_work_outlined,
// // // // //                         color:
// // // // //                             AppTheme.accent,
// // // // //                       ),
// // // // //                     ),

// // // // //                     const SizedBox(
// // // // //                       width: 14,
// // // // //                     ),

// // // // //                     Expanded(
// // // // //                       child:
// // // // //                           _isLoadingProfile
// // // // //                               ? const LinearProgressIndicator()
// // // // //                               : Column(
// // // // //                                   crossAxisAlignment:
// // // // //                                       CrossAxisAlignment
// // // // //                                           .start,

// // // // //                                   children: [
// // // // //                                     Text(
// // // // //                                       _buildingType
// // // // //                                               .isNotEmpty
// // // // //                                           ? _buildingType
// // // // //                                           : 'Saved Property',

// // // // //                                       style:
// // // // //                                           const TextStyle(
// // // // //                                         color:
// // // // //                                             AppTheme
// // // // //                                                 .textPrimary,
// // // // //                                         fontSize:
// // // // //                                             15,
// // // // //                                         fontWeight:
// // // // //                                             FontWeight
// // // // //                                                 .w800,
// // // // //                                       ),
// // // // //                                     ),

// // // // //                                     const SizedBox(
// // // // //                                       height:
// // // // //                                           5,
// // // // //                                     ),

// // // // //                                     Text(
// // // // //                                       _address
// // // // //                                               .isNotEmpty
// // // // //                                           ? _address
// // // // //                                           : 'No address available.',

// // // // //                                       style:
// // // // //                                           const TextStyle(
// // // // //                                         color:
// // // // //                                             AppTheme
// // // // //                                                 .textSecondary,
// // // // //                                         fontSize:
// // // // //                                             12,
// // // // //                                         height:
// // // // //                                             1.4,
// // // // //                                       ),
// // // // //                                     ),
// // // // //                                   ],
// // // // //                                 ),
// // // // //                     ),
// // // // //                   ],
// // // // //                 ),
// // // // //               ),
// // // // //             ],
// // // // //           ),
// // // // //         ),
// // // // //       ),

// // // // //       // ==================================================
// // // // //       // SMART DAMAGE ASSISTANT BUTTON
// // // // //       // ==================================================

// // // // //       floatingActionButton:
// // // // //           FloatingActionButton.extended(
// // // // //         onPressed: _openChatbot,

// // // // //         tooltip:
// // // // //             'Smart Damage Assistant',

// // // // //         icon: const Icon(
// // // // //           Icons.smart_toy_outlined,
// // // // //         ),

// // // // //         label: const Text(
// // // // //           'Ask Assistant',
// // // // //           style: TextStyle(
// // // // //             fontWeight:
// // // // //                 FontWeight.w700,
// // // // //           ),
// // // // //         ),
// // // // //       ),
// // // // //     );
// // // // //   }
// // // // // }

// // // // // // ====================================================
// // // // // // SECTION HEADING
// // // // // // ====================================================

// // // // // class _SectionHeading
// // // // //     extends StatelessWidget {
// // // // //   final String title;
// // // // //   final String subtitle;

// // // // //   const _SectionHeading({
// // // // //     required this.title,
// // // // //     required this.subtitle,
// // // // //   });

// // // // //   @override
// // // // //   Widget build(BuildContext context) {
// // // // //     return Column(
// // // // //       crossAxisAlignment:
// // // // //           CrossAxisAlignment.start,

// // // // //       children: [
// // // // //         Text(
// // // // //           title,

// // // // //           style:
// // // // //               const TextStyle(
// // // // //             color:
// // // // //                 AppTheme.textPrimary,
// // // // //             fontSize: 17,
// // // // //             fontWeight:
// // // // //                 FontWeight.w800,
// // // // //           ),
// // // // //         ),

// // // // //         const SizedBox(
// // // // //           height: 4,
// // // // //         ),

// // // // //         Text(
// // // // //           subtitle,

// // // // //           style:
// // // // //               const TextStyle(
// // // // //             color:
// // // // //                 AppTheme.textSecondary,
// // // // //             fontSize: 12,
// // // // //             height: 1.4,
// // // // //           ),
// // // // //         ),
// // // // //       ],
// // // // //     );
// // // // //   }
// // // // // }

// // // // // // ====================================================
// // // // // // PRIMARY ACTION CARD
// // // // // // ====================================================

// // // // // class _PrimaryActionCard
// // // // //     extends StatelessWidget {
// // // // //   final IconData icon;
// // // // //   final String title;
// // // // //   final String description;
// // // // //   final String buttonText;
// // // // //   final VoidCallback onTap;

// // // // //   const _PrimaryActionCard({
// // // // //     required this.icon,
// // // // //     required this.title,
// // // // //     required this.description,
// // // // //     required this.buttonText,
// // // // //     required this.onTap,
// // // // //   });

// // // // //   @override
// // // // //   Widget build(BuildContext context) {
// // // // //     return Container(
// // // // //       width: double.infinity,

// // // // //       padding:
// // // // //           const EdgeInsets.all(
// // // // //         20,
// // // // //       ),

// // // // //       decoration:
// // // // //           BoxDecoration(
// // // // //         color: Colors.white,

// // // // //         borderRadius:
// // // // //             BorderRadius.circular(
// // // // //           20,
// // // // //         ),

// // // // //         border: Border.all(
// // // // //           color: AppTheme.border,
// // // // //         ),

// // // // //         boxShadow: [
// // // // //           BoxShadow(
// // // // //             color: Colors.black
// // // // //                 .withValues(
// // // // //               alpha: 0.025,
// // // // //             ),

// // // // //             blurRadius: 20,

// // // // //             offset:
// // // // //                 const Offset(
// // // // //               0,
// // // // //               7,
// // // // //             ),
// // // // //           ),
// // // // //         ],
// // // // //       ),

// // // // //       child: Column(
// // // // //         crossAxisAlignment:
// // // // //             CrossAxisAlignment.start,

// // // // //         children: [
// // // // //           Container(
// // // // //             width: 52,
// // // // //             height: 52,

// // // // //             decoration:
// // // // //                 BoxDecoration(
// // // // //               color: AppTheme
// // // // //                   .accent
// // // // //                   .withValues(
// // // // //                 alpha: 0.09,
// // // // //               ),

// // // // //               borderRadius:
// // // // //                   BorderRadius
// // // // //                       .circular(
// // // // //                 15,
// // // // //               ),
// // // // //             ),

// // // // //             child: Icon(
// // // // //               icon,
// // // // //               color:
// // // // //                   AppTheme.accent,
// // // // //               size: 26,
// // // // //             ),
// // // // //           ),

// // // // //           const SizedBox(
// // // // //             height: 16,
// // // // //           ),

// // // // //           Text(
// // // // //             title,

// // // // //             style:
// // // // //                 const TextStyle(
// // // // //               color:
// // // // //                   AppTheme.textPrimary,
// // // // //               fontSize: 18,
// // // // //               fontWeight:
// // // // //                   FontWeight.w800,
// // // // //             ),
// // // // //           ),

// // // // //           const SizedBox(
// // // // //             height: 6,
// // // // //           ),

// // // // //           Text(
// // // // //             description,

// // // // //             style:
// // // // //                 const TextStyle(
// // // // //               color:
// // // // //                   AppTheme.textSecondary,
// // // // //               fontSize: 13,
// // // // //               height: 1.45,
// // // // //             ),
// // // // //           ),

// // // // //           const SizedBox(
// // // // //             height: 18,
// // // // //           ),

// // // // //           SizedBox(
// // // // //             width: double.infinity,
// // // // //             height: 48,

// // // // //             child:
// // // // //                 ElevatedButton.icon(
// // // // //               onPressed: onTap,

// // // // //               icon: const Icon(
// // // // //                 Icons
// // // // //                     .add_circle_outline_rounded,
// // // // //                 size: 20,
// // // // //               ),

// // // // //               label:
// // // // //                   Text(
// // // // //                 buttonText,
// // // // //               ),
// // // // //             ),
// // // // //           ),
// // // // //         ],
// // // // //       ),
// // // // //     );
// // // // //   }
// // // // // }

// // // // // // ====================================================
// // // // // // DASHBOARD ACTION CARD
// // // // // // ====================================================

// // // // // class _DashboardActionCard
// // // // //     extends StatelessWidget {
// // // // //   final IconData icon;
// // // // //   final String title;
// // // // //   final String description;
// // // // //   final VoidCallback onTap;

// // // // //   const _DashboardActionCard({
// // // // //     required this.icon,
// // // // //     required this.title,
// // // // //     required this.description,
// // // // //     required this.onTap,
// // // // //   });

// // // // //   @override
// // // // //   Widget build(BuildContext context) {
// // // // //     return Material(
// // // // //       color: Colors.white,

// // // // //       borderRadius:
// // // // //           BorderRadius.circular(
// // // // //         18,
// // // // //       ),

// // // // //       child: InkWell(
// // // // //         borderRadius:
// // // // //             BorderRadius.circular(
// // // // //           18,
// // // // //         ),

// // // // //         onTap: onTap,

// // // // //         child: Container(
// // // // //           constraints:
// // // // //               const BoxConstraints(
// // // // //             minHeight: 160,
// // // // //           ),

// // // // //           padding:
// // // // //               const EdgeInsets.all(
// // // // //             16,
// // // // //           ),

// // // // //           decoration:
// // // // //               BoxDecoration(
// // // // //             borderRadius:
// // // // //                 BorderRadius.circular(
// // // // //               18,
// // // // //             ),

// // // // //             border: Border.all(
// // // // //               color:
// // // // //                   AppTheme.border,
// // // // //             ),
// // // // //           ),

// // // // //           child: Column(
// // // // //             crossAxisAlignment:
// // // // //                 CrossAxisAlignment.start,

// // // // //             children: [
// // // // //               Container(
// // // // //                 width: 42,
// // // // //                 height: 42,

// // // // //                 decoration:
// // // // //                     BoxDecoration(
// // // // //                   color: AppTheme
// // // // //                       .accent
// // // // //                       .withValues(
// // // // //                     alpha: 0.09,
// // // // //                   ),

// // // // //                   borderRadius:
// // // // //                       BorderRadius
// // // // //                           .circular(
// // // // //                     12,
// // // // //                   ),
// // // // //                 ),

// // // // //                 child: Icon(
// // // // //                   icon,
// // // // //                   color:
// // // // //                       AppTheme.accent,
// // // // //                   size: 21,
// // // // //                 ),
// // // // //               ),

// // // // //               const SizedBox(
// // // // //                 height: 14,
// // // // //               ),

// // // // //               Text(
// // // // //                 title,

// // // // //                 style:
// // // // //                     const TextStyle(
// // // // //                   color: AppTheme
// // // // //                       .textPrimary,
// // // // //                   fontSize: 14,
// // // // //                   fontWeight:
// // // // //                       FontWeight.w800,
// // // // //                 ),
// // // // //               ),

// // // // //               const SizedBox(
// // // // //                 height: 5,
// // // // //               ),

// // // // //               Text(
// // // // //                 description,

// // // // //                 style:
// // // // //                     const TextStyle(
// // // // //                   color: AppTheme
// // // // //                       .textSecondary,
// // // // //                   fontSize: 11,
// // // // //                   height: 1.35,
// // // // //                 ),
// // // // //               ),
// // // // //             ],
// // // // //           ),
// // // // //         ),
// // // // //       ),
// // // // //     );
// // // // //   }
// // // // // }
// // // // import 'package:flutter/material.dart';

// // // // import '../services/auth_service.dart';
// // // // import '../services/api_service.dart';
// // // // import '../services/session_service.dart';
// // // // import '../theme/app_theme.dart';

// // // // import 'chatbot_screen.dart';
// // // // import 'notifications_screen.dart';

// // // // class UserHomeScreen extends StatefulWidget {
// // // //   const UserHomeScreen({super.key});

// // // //   @override
// // // //   State<UserHomeScreen> createState() => _UserHomeScreenState();
// // // // }

// // // // class _UserHomeScreenState extends State<UserHomeScreen> {
// // // //   String _fullName = 'User';
// // // //   String _address = '';
// // // //   String _buildingType = '';

// // // //   bool _isLoadingProfile = true;
// // // //   bool _isLoggingOut = false;

// // // //   int _unreadNotifications = 0;

// // // //   @override
// // // //   void initState() {
// // // //     super.initState();
// // // //     _loadProfile();
// // // //     _loadUnreadNotifications();
// // // //   }

// // // //   Future<void> _loadProfile() async {
// // // //     final fullName = await SessionService.getFullName();
// // // //     final address = await SessionService.getAddress();
// // // //     final buildingType = await SessionService.getBuildingType();

// // // //     if (!mounted) return;

// // // //     setState(() {
// // // //       _fullName = fullName?.trim().isNotEmpty == true
// // // //           ? fullName!
// // // //           : 'User';
// // // //       _address = address ?? '';
// // // //       _buildingType = buildingType ?? '';
// // // //       _isLoadingProfile = false;
// // // //     });
// // // //   }

// // // //   Future<void> _loadUnreadNotifications() async {
// // // //     try {
// // // //       final count =
// // // //           await ApiService.getUnreadNotificationCount();

// // // //       if (!mounted) return;

// // // //       setState(() {
// // // //         _unreadNotifications = count;
// // // //       });
// // // //     } catch (_) {
// // // //       // Keep dashboard usable if notification count fails.
// // // //     }
// // // //   }

// // // //   Future<void> _refreshDashboard() async {
// // // //     await Future.wait([
// // // //       _loadProfile(),
// // // //       _loadUnreadNotifications(),
// // // //     ]);
// // // //   }

// // // //   Future<void> _openNotifications() async {
// // // //     await Navigator.push(
// // // //       context,
// // // //       MaterialPageRoute(
// // // //         builder: (_) => const NotificationsScreen(),
// // // //       ),
// // // //     );

// // // //     if (!mounted) return;
// // // //     await _loadUnreadNotifications();
// // // //   }

// // // //   Future<void> _openChatbot() async {
// // // //     await Navigator.push(
// // // //       context,
// // // //       MaterialPageRoute(
// // // //         builder: (_) => const ChatbotScreen(),
// // // //       ),
// // // //     );
// // // //   }

// // // //   Future<void> _logout() async {
// // // //     if (_isLoggingOut) return;

// // // //     final shouldLogout = await showDialog<bool>(
// // // //       context: context,
// // // //       builder: (context) {
// // // //         return AlertDialog(
// // // //           shape: RoundedRectangleBorder(
// // // //             borderRadius: BorderRadius.circular(24),
// // // //           ),
// // // //           title: const Row(
// // // //             children: [
// // // //               Icon(
// // // //                 Icons.logout_rounded,
// // // //                 color: Color(0xFFEF4444),
// // // //               ),
// // // //               SizedBox(width: 12),
// // // //               Text('Sign Out'),
// // // //             ],
// // // //           ),
// // // //           content: const Text(
// // // //             'Are you sure you want to sign out of Smart Damage?',
// // // //           ),
// // // //           actions: [
// // // //             TextButton(
// // // //               onPressed: () {
// // // //                 Navigator.pop(context, false);
// // // //               },
// // // //               child: const Text('Cancel'),
// // // //             ),
// // // //             ElevatedButton(
// // // //               onPressed: () {
// // // //                 Navigator.pop(context, true);
// // // //               },
// // // //               style: ElevatedButton.styleFrom(
// // // //                 backgroundColor:
// // // //                     const Color(0xFFEF4444),
// // // //                 foregroundColor: Colors.white,
// // // //               ),
// // // //               child: const Text('Sign Out'),
// // // //             ),
// // // //           ],
// // // //         );
// // // //       },
// // // //     );

// // // //     if (shouldLogout != true || !mounted) {
// // // //       return;
// // // //     }

// // // //     setState(() {
// // // //       _isLoggingOut = true;
// // // //     });

// // // //     await AuthService.logout();

// // // //     if (!mounted) return;

// // // //     Navigator.pushNamedAndRemoveUntil(
// // // //       context,
// // // //       '/',
// // // //       (route) => false,
// // // //     );
// // // //   }

// // // //   String get _firstName {
// // // //     final value = _fullName.trim();

// // // //     if (value.isEmpty) {
// // // //       return 'User';
// // // //     }

// // // //     return value.split(' ').first;
// // // //   }

// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //     return Scaffold(
// // // //       backgroundColor: const Color(0xFFF5F7FB),

// // // //       body: SafeArea(
// // // //         child: RefreshIndicator(
// // // //           onRefresh: _refreshDashboard,
// // // //           child: LayoutBuilder(
// // // //             builder: (context, constraints) {
// // // //               return SingleChildScrollView(
// // // //                 physics:
// // // //                     const AlwaysScrollableScrollPhysics(),
// // // //                 padding: EdgeInsets.fromLTRB(
// // // //                   constraints.maxWidth > 700 ? 32 : 18,
// // // //                   12,
// // // //                   constraints.maxWidth > 700 ? 32 : 18,
// // // //                   110,
// // // //                 ),
// // // //                 child: Center(
// // // //                   child: ConstrainedBox(
// // // //                     constraints:
// // // //                         const BoxConstraints(maxWidth: 850),
// // // //                     child: Column(
// // // //                       crossAxisAlignment:
// // // //                           CrossAxisAlignment.start,
// // // //                       children: [
// // // //                         _buildTopBar(),
// // // //                         const SizedBox(height: 20),

// // // //                         _buildHeroCard(),

// // // //                         const SizedBox(height: 30),

// // // //                         const _SectionTitle(
// // // //                           title: 'Damage Monitoring',
// // // //                           subtitle:
// // // //                               'AI-assisted structural damage reporting',
// // // //                         ),

// // // //                         const SizedBox(height: 14),

// // // //                         _ReportDamageCard(
// // // //                           onTap: () {
// // // //                             Navigator.pushNamed(
// // // //                               context,
// // // //                               '/report',
// // // //                             );
// // // //                           },
// // // //                         ),

// // // //                         const SizedBox(height: 30),

// // // //                         const _SectionTitle(
// // // //                           title: 'Quick Access',
// // // //                           subtitle:
// // // //                               'Everything you need in one place',
// // // //                         ),

// // // //                         const SizedBox(height: 14),

// // // //                         _buildQuickActions(
// // // //                           constraints.maxWidth,
// // // //                         ),

// // // //                         const SizedBox(height: 30),

// // // //                         const _SectionTitle(
// // // //                           title: 'Saved Property',
// // // //                           subtitle:
// // // //                               'Property linked with your account',
// // // //                         ),

// // // //                         const SizedBox(height: 14),

// // // //                         _buildPropertyCard(),

// // // //                         const SizedBox(height: 24),

// // // //                         _buildAssistantBanner(),
// // // //                       ],
// // // //                     ),
// // // //                   ),
// // // //                 ),
// // // //               );
// // // //             },
// // // //           ),
// // // //         ),
// // // //       ),

// // // //       floatingActionButton: _AssistantFab(
// // // //         onTap: _openChatbot,
// // // //       ),
// // // //     );
// // // //   }

// // // //   Widget _buildTopBar() {
// // // //     return Row(
// // // //       children: [
// // // //         Container(
// // // //           width: 46,
// // // //           height: 46,
// // // //           decoration: BoxDecoration(
// // // //             gradient: const LinearGradient(
// // // //               begin: Alignment.topLeft,
// // // //               end: Alignment.bottomRight,
// // // //               colors: [
// // // //                 Color(0xFF123A66),
// // // //                 Color(0xFF246B8E),
// // // //               ],
// // // //             ),
// // // //             borderRadius: BorderRadius.circular(15),
// // // //             boxShadow: [
// // // //               BoxShadow(
// // // //                 color: const Color(0xFF123A66)
// // // //                     .withValues(alpha: 0.18),
// // // //                 blurRadius: 18,
// // // //                 offset: const Offset(0, 7),
// // // //               ),
// // // //             ],
// // // //           ),
// // // //           child: const Icon(
// // // //             Icons.apartment_rounded,
// // // //             color: Colors.white,
// // // //             size: 25,
// // // //           ),
// // // //         ),

// // // //         const SizedBox(width: 12),

// // // //         const Expanded(
// // // //           child: Column(
// // // //             crossAxisAlignment:
// // // //                 CrossAxisAlignment.start,
// // // //             children: [
// // // //               Text(
// // // //                 'SMART DAMAGE',
// // // //                 style: TextStyle(
// // // //                   color: Color(0xFF0F172A),
// // // //                   fontSize: 17,
// // // //                   fontWeight: FontWeight.w900,
// // // //                   letterSpacing: 0.5,
// // // //                 ),
// // // //               ),
// // // //               SizedBox(height: 2),
// // // //               Text(
// // // //                 'Structural Monitoring System',
// // // //                 style: TextStyle(
// // // //                   color: Color(0xFF64748B),
// // // //                   fontSize: 11,
// // // //                   fontWeight: FontWeight.w500,
// // // //                 ),
// // // //               ),
// // // //             ],
// // // //           ),
// // // //         ),

// // // //         _NotificationButton(
// // // //           count: _unreadNotifications,
// // // //           onTap: _openNotifications,
// // // //         ),

// // // //         const SizedBox(width: 8),

// // // //         _TopIconButton(
// // // //           tooltip: 'Sign Out',
// // // //           onTap: _isLoggingOut ? null : _logout,
// // // //           child: _isLoggingOut
// // // //               ? const SizedBox(
// // // //                   width: 18,
// // // //                   height: 18,
// // // //                   child: CircularProgressIndicator(
// // // //                     strokeWidth: 2,
// // // //                   ),
// // // //                 )
// // // //               : const Icon(
// // // //                   Icons.logout_rounded,
// // // //                   size: 20,
// // // //                   color: Color(0xFF475569),
// // // //                 ),
// // // //         ),
// // // //       ],
// // // //     );
// // // //   }

// // // //   Widget _buildHeroCard() {
// // // //     return Container(
// // // //       width: double.infinity,
// // // //       constraints:
// // // //           const BoxConstraints(minHeight: 210),
// // // //       decoration: BoxDecoration(
// // // //         borderRadius: BorderRadius.circular(28),
// // // //         gradient: const LinearGradient(
// // // //           begin: Alignment.topLeft,
// // // //           end: Alignment.bottomRight,
// // // //           colors: [
// // // //             Color(0xFF102F54),
// // // //             Color(0xFF174C72),
// // // //             Color(0xFF167A83),
// // // //           ],
// // // //         ),
// // // //         boxShadow: [
// // // //           BoxShadow(
// // // //             color: const Color(0xFF123A66)
// // // //                 .withValues(alpha: 0.25),
// // // //             blurRadius: 30,
// // // //             offset: const Offset(0, 14),
// // // //           ),
// // // //         ],
// // // //       ),
// // // //       child: ClipRRect(
// // // //         borderRadius: BorderRadius.circular(28),
// // // //         child: Stack(
// // // //           children: [
// // // //             Positioned(
// // // //               right: -35,
// // // //               top: -45,
// // // //               child: Container(
// // // //                 width: 170,
// // // //                 height: 170,
// // // //                 decoration: BoxDecoration(
// // // //                   shape: BoxShape.circle,
// // // //                   color: Colors.white
// // // //                       .withValues(alpha: 0.055),
// // // //                 ),
// // // //               ),
// // // //             ),

// // // //             Positioned(
// // // //               right: 30,
// // // //               bottom: -65,
// // // //               child: Container(
// // // //                 width: 150,
// // // //                 height: 150,
// // // //                 decoration: BoxDecoration(
// // // //                   shape: BoxShape.circle,
// // // //                   color: const Color(0xFF5EEAD4)
// // // //                       .withValues(alpha: 0.08),
// // // //                 ),
// // // //               ),
// // // //             ),

// // // //             Positioned(
// // // //               right: 24,
// // // //               bottom: 18,
// // // //               child: Icon(
// // // //                 Icons.domain_rounded,
// // // //                 size: 105,
// // // //                 color:
// // // //                     Colors.white.withValues(alpha: 0.06),
// // // //               ),
// // // //             ),

// // // //             Padding(
// // // //               padding: const EdgeInsets.all(24),
// // // //               child: _isLoadingProfile
// // // //                   ? const SizedBox(
// // // //                       height: 150,
// // // //                       child: Center(
// // // //                         child: CircularProgressIndicator(
// // // //                           color: Colors.white,
// // // //                         ),
// // // //                       ),
// // // //                     )
// // // //                   : Column(
// // // //                       crossAxisAlignment:
// // // //                           CrossAxisAlignment.start,
// // // //                       children: [
// // // //                         Container(
// // // //                           padding:
// // // //                               const EdgeInsets.symmetric(
// // // //                             horizontal: 11,
// // // //                             vertical: 7,
// // // //                           ),
// // // //                           decoration: BoxDecoration(
// // // //                             color: Colors.white
// // // //                                 .withValues(alpha: 0.12),
// // // //                             borderRadius:
// // // //                                 BorderRadius.circular(50),
// // // //                             border: Border.all(
// // // //                               color: Colors.white
// // // //                                   .withValues(
// // // //                                       alpha: 0.14),
// // // //                             ),
// // // //                           ),
// // // //                           child: const Row(
// // // //                             mainAxisSize:
// // // //                                 MainAxisSize.min,
// // // //                             children: [
// // // //                               _PulseDot(),
// // // //                               SizedBox(width: 7),
// // // //                               Text(
// // // //                                 'SYSTEM READY',
// // // //                                 style: TextStyle(
// // // //                                   color: Colors.white,
// // // //                                   fontSize: 10,
// // // //                                   fontWeight:
// // // //                                       FontWeight.w800,
// // // //                                   letterSpacing: 0.7,
// // // //                                 ),
// // // //                               ),
// // // //                             ],
// // // //                           ),
// // // //                         ),

// // // //                         const SizedBox(height: 20),

// // // //                         Text(
// // // //                           'Hello, $_firstName',
// // // //                           style: const TextStyle(
// // // //                             color: Colors.white,
// // // //                             fontSize: 27,
// // // //                             height: 1.1,
// // // //                             fontWeight: FontWeight.w900,
// // // //                             letterSpacing: -0.5,
// // // //                           ),
// // // //                         ),

// // // //                         const SizedBox(height: 8),

// // // //                         const SizedBox(
// // // //                           width: 390,
// // // //                           child: Text(
// // // //                             'Report visible structural damage and get an AI-assisted assessment in just a few steps.',
// // // //                             style: TextStyle(
// // // //                               color: Color(0xFFD9EAF1),
// // // //                               fontSize: 13,
// // // //                               height: 1.5,
// // // //                               fontWeight:
// // // //                                   FontWeight.w500,
// // // //                             ),
// // // //                           ),
// // // //                         ),

// // // //                         const SizedBox(height: 22),

// // // //                         Wrap(
// // // //                           spacing: 8,
// // // //                           runSpacing: 8,
// // // //                           children: const [
// // // //                             _HeroTag(
// // // //                               icon:
// // // //                                   Icons.psychology_outlined,
// // // //                               text: 'AI Assisted',
// // // //                             ),
// // // //                             _HeroTag(
// // // //                               icon:
// // // //                                   Icons.location_on_outlined,
// // // //                               text: 'GPS Enabled',
// // // //                             ),
// // // //                             _HeroTag(
// // // //                               icon:
// // // //                                   Icons.notifications_active_outlined,
// // // //                               text: 'Live Updates',
// // // //                             ),
// // // //                           ],
// // // //                         ),
// // // //                       ],
// // // //                     ),
// // // //             ),
// // // //           ],
// // // //         ),
// // // //       ),
// // // //     );
// // // //   }

// // // //   Widget _buildQuickActions(double width) {
// // // //     final cards = [
// // // //       _QuickActionData(
// // // //         icon: Icons.assignment_outlined,
// // // //         title: 'My Reports',
// // // //         subtitle:
// // // //             'Track reports, priority and status',
// // // //         accent: const Color(0xFF2563EB),
// // // //         background: const Color(0xFFEFF6FF),
// // // //         onTap: () {
// // // //           Navigator.pushNamed(
// // // //             context,
// // // //             '/my-reports',
// // // //           );
// // // //         },
// // // //       ),
// // // //       _QuickActionData(
// // // //         icon: Icons.person_outline_rounded,
// // // //         title: 'My Profile',
// // // //         subtitle:
// // // //             'Manage your saved property',
// // // //         accent: const Color(0xFF7C3AED),
// // // //         background: const Color(0xFFF5F3FF),
// // // //         onTap: () {
// // // //           Navigator.pushNamed(
// // // //             context,
// // // //             '/profile',
// // // //           );
// // // //         },
// // // //       ),
// // // //     ];

// // // //     if (width < 480) {
// // // //       return Row(
// // // //         crossAxisAlignment:
// // // //             CrossAxisAlignment.start,
// // // //         children: [
// // // //           Expanded(
// // // //             child: _QuickActionCard(
// // // //               data: cards[0],
// // // //             ),
// // // //           ),
// // // //           const SizedBox(width: 12),
// // // //           Expanded(
// // // //             child: _QuickActionCard(
// // // //               data: cards[1],
// // // //             ),
// // // //           ),
// // // //         ],
// // // //       );
// // // //     }

// // // //     return Row(
// // // //       children: [
// // // //         Expanded(
// // // //           child: _QuickActionCard(
// // // //             data: cards[0],
// // // //           ),
// // // //         ),
// // // //         const SizedBox(width: 14),
// // // //         Expanded(
// // // //           child: _QuickActionCard(
// // // //             data: cards[1],
// // // //           ),
// // // //         ),
// // // //       ],
// // // //     );
// // // //   }

// // // //   Widget _buildPropertyCard() {
// // // //     return Container(
// // // //       width: double.infinity,
// // // //       padding: const EdgeInsets.all(20),
// // // //       decoration: BoxDecoration(
// // // //         color: Colors.white,
// // // //         borderRadius: BorderRadius.circular(22),
// // // //         border: Border.all(
// // // //           color: const Color(0xFFE7ECF2),
// // // //         ),
// // // //         boxShadow: [
// // // //           BoxShadow(
// // // //             color: const Color(0xFF0F172A)
// // // //                 .withValues(alpha: 0.04),
// // // //             blurRadius: 22,
// // // //             offset: const Offset(0, 8),
// // // //           ),
// // // //         ],
// // // //       ),
// // // //       child: _isLoadingProfile
// // // //           ? const LinearProgressIndicator()
// // // //           : Row(
// // // //               crossAxisAlignment:
// // // //                   CrossAxisAlignment.start,
// // // //               children: [
// // // //                 Container(
// // // //                   width: 54,
// // // //                   height: 54,
// // // //                   decoration: BoxDecoration(
// // // //                     gradient:
// // // //                         const LinearGradient(
// // // //                       begin: Alignment.topLeft,
// // // //                       end: Alignment.bottomRight,
// // // //                       colors: [
// // // //                         Color(0xFFE7F8F5),
// // // //                         Color(0xFFD7F2EE),
// // // //                       ],
// // // //                     ),
// // // //                     borderRadius:
// // // //                         BorderRadius.circular(17),
// // // //                   ),
// // // //                   child: const Icon(
// // // //                     Icons.home_work_outlined,
// // // //                     color: Color(0xFF0F766E),
// // // //                     size: 26,
// // // //                   ),
// // // //                 ),

// // // //                 const SizedBox(width: 15),

// // // //                 Expanded(
// // // //                   child: Column(
// // // //                     crossAxisAlignment:
// // // //                         CrossAxisAlignment.start,
// // // //                     children: [
// // // //                       Row(
// // // //                         children: [
// // // //                           Expanded(
// // // //                             child: Text(
// // // //                               _buildingType
// // // //                                       .isNotEmpty
// // // //                                   ? _buildingType
// // // //                                   : 'Saved Property',
// // // //                               style:
// // // //                                   const TextStyle(
// // // //                                 color:
// // // //                                     Color(0xFF0F172A),
// // // //                                 fontSize: 16,
// // // //                                 fontWeight:
// // // //                                     FontWeight.w800,
// // // //                               ),
// // // //                             ),
// // // //                           ),

// // // //                           Container(
// // // //                             padding:
// // // //                                 const EdgeInsets
// // // //                                     .symmetric(
// // // //                               horizontal: 9,
// // // //                               vertical: 5,
// // // //                             ),
// // // //                             decoration:
// // // //                                 BoxDecoration(
// // // //                               color:
// // // //                                   const Color(
// // // //                                           0xFFECFDF5),
// // // //                               borderRadius:
// // // //                                   BorderRadius
// // // //                                       .circular(50),
// // // //                             ),
// // // //                             child: const Text(
// // // //                               'SAVED',
// // // //                               style: TextStyle(
// // // //                                 color:
// // // //                                     Color(0xFF047857),
// // // //                                 fontSize: 9,
// // // //                                 fontWeight:
// // // //                                     FontWeight.w800,
// // // //                                 letterSpacing: 0.5,
// // // //                               ),
// // // //                             ),
// // // //                           ),
// // // //                         ],
// // // //                       ),

// // // //                       const SizedBox(height: 7),

// // // //                       Row(
// // // //                         crossAxisAlignment:
// // // //                             CrossAxisAlignment.start,
// // // //                         children: [
// // // //                           const Padding(
// // // //                             padding:
// // // //                                 EdgeInsets.only(
// // // //                                     top: 2),
// // // //                             child: Icon(
// // // //                               Icons
// // // //                                   .location_on_outlined,
// // // //                               size: 16,
// // // //                               color:
// // // //                                   Color(0xFF94A3B8),
// // // //                             ),
// // // //                           ),

// // // //                           const SizedBox(width: 5),

// // // //                           Expanded(
// // // //                             child: Text(
// // // //                               _address.isNotEmpty
// // // //                                   ? _address
// // // //                                   : 'No address available.',
// // // //                               style:
// // // //                                   const TextStyle(
// // // //                                 color:
// // // //                                     Color(0xFF64748B),
// // // //                                 fontSize: 12,
// // // //                                 height: 1.45,
// // // //                               ),
// // // //                             ),
// // // //                           ),
// // // //                         ],
// // // //                       ),

// // // //                       const SizedBox(height: 14),

// // // //                       InkWell(
// // // //                         borderRadius:
// // // //                             BorderRadius.circular(8),
// // // //                         onTap: () {
// // // //                           Navigator.pushNamed(
// // // //                             context,
// // // //                             '/profile',
// // // //                           );
// // // //                         },
// // // //                         child: const Padding(
// // // //                           padding:
// // // //                               EdgeInsets.symmetric(
// // // //                             vertical: 3,
// // // //                           ),
// // // //                           child: Row(
// // // //                             mainAxisSize:
// // // //                                 MainAxisSize.min,
// // // //                             children: [
// // // //                               Text(
// // // //                                 'View property',
// // // //                                 style: TextStyle(
// // // //                                   color:
// // // //                                       Color(0xFF167A83),
// // // //                                   fontSize: 12,
// // // //                                   fontWeight:
// // // //                                       FontWeight.w700,
// // // //                                 ),
// // // //                               ),
// // // //                               SizedBox(width: 4),
// // // //                               Icon(
// // // //                                 Icons
// // // //                                     .arrow_forward_rounded,
// // // //                                 color:
// // // //                                     Color(0xFF167A83),
// // // //                                 size: 15,
// // // //                               ),
// // // //                             ],
// // // //                           ),
// // // //                         ),
// // // //                       ),
// // // //                     ],
// // // //                   ),
// // // //                 ),
// // // //               ],
// // // //             ),
// // // //     );
// // // //   }

// // // //   Widget _buildAssistantBanner() {
// // // //     return Material(
// // // //       color: Colors.transparent,
// // // //       child: InkWell(
// // // //         onTap: _openChatbot,
// // // //         borderRadius: BorderRadius.circular(22),
// // // //         child: Ink(
// // // //           padding: const EdgeInsets.all(18),
// // // //           decoration: BoxDecoration(
// // // //             gradient: const LinearGradient(
// // // //               colors: [
// // // //                 Color(0xFFF0FDFA),
// // // //                 Color(0xFFF5FAFF),
// // // //               ],
// // // //             ),
// // // //             borderRadius: BorderRadius.circular(22),
// // // //             border: Border.all(
// // // //               color: const Color(0xFFCDEAE6),
// // // //             ),
// // // //           ),
// // // //           child: Row(
// // // //             children: [
// // // //               Container(
// // // //                 width: 48,
// // // //                 height: 48,
// // // //                 decoration: BoxDecoration(
// // // //                   color: const Color(0xFF167A83),
// // // //                   borderRadius:
// // // //                       BorderRadius.circular(15),
// // // //                   boxShadow: [
// // // //                     BoxShadow(
// // // //                       color:
// // // //                           const Color(0xFF167A83)
// // // //                               .withValues(alpha: 0.2),
// // // //                       blurRadius: 14,
// // // //                       offset:
// // // //                           const Offset(0, 6),
// // // //                     ),
// // // //                   ],
// // // //                 ),
// // // //                 child: const Icon(
// // // //                   Icons.smart_toy_outlined,
// // // //                   color: Colors.white,
// // // //                   size: 25,
// // // //                 ),
// // // //               ),

// // // //               const SizedBox(width: 14),

// // // //               const Expanded(
// // // //                 child: Column(
// // // //                   crossAxisAlignment:
// // // //                       CrossAxisAlignment.start,
// // // //                   children: [
// // // //                     Text(
// // // //                       'Need help?',
// // // //                       style: TextStyle(
// // // //                         color: Color(0xFF0F172A),
// // // //                         fontSize: 14,
// // // //                         fontWeight:
// // // //                             FontWeight.w800,
// // // //                       ),
// // // //                     ),
// // // //                     SizedBox(height: 3),
// // // //                     Text(
// // // //                       'Ask the Smart Damage Assistant how to use the app or understand your report.',
// // // //                       style: TextStyle(
// // // //                         color: Color(0xFF64748B),
// // // //                         fontSize: 11,
// // // //                         height: 1.4,
// // // //                       ),
// // // //                     ),
// // // //                   ],
// // // //                 ),
// // // //               ),

// // // //               const SizedBox(width: 10),

// // // //               const Icon(
// // // //                 Icons.arrow_forward_ios_rounded,
// // // //                 size: 15,
// // // //                 color: Color(0xFF167A83),
// // // //               ),
// // // //             ],
// // // //           ),
// // // //         ),
// // // //       ),
// // // //     );
// // // //   }
// // // // }

// // // // class _SectionTitle extends StatelessWidget {
// // // //   final String title;
// // // //   final String subtitle;

// // // //   const _SectionTitle({
// // // //     required this.title,
// // // //     required this.subtitle,
// // // //   });

// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //     return Row(
// // // //       crossAxisAlignment:
// // // //           CrossAxisAlignment.start,
// // // //       children: [
// // // //         Container(
// // // //           width: 4,
// // // //           height: 38,
// // // //           decoration: BoxDecoration(
// // // //             gradient: const LinearGradient(
// // // //               begin: Alignment.topCenter,
// // // //               end: Alignment.bottomCenter,
// // // //               colors: [
// // // //                 Color(0xFF167A83),
// // // //                 Color(0xFF38B2AC),
// // // //               ],
// // // //             ),
// // // //             borderRadius: BorderRadius.circular(50),
// // // //           ),
// // // //         ),

// // // //         const SizedBox(width: 11),

// // // //         Expanded(
// // // //           child: Column(
// // // //             crossAxisAlignment:
// // // //                 CrossAxisAlignment.start,
// // // //             children: [
// // // //               Text(
// // // //                 title,
// // // //                 style: const TextStyle(
// // // //                   color: Color(0xFF0F172A),
// // // //                   fontSize: 18,
// // // //                   fontWeight: FontWeight.w900,
// // // //                   letterSpacing: -0.2,
// // // //                 ),
// // // //               ),
// // // //               const SizedBox(height: 3),
// // // //               Text(
// // // //                 subtitle,
// // // //                 style: const TextStyle(
// // // //                   color: Color(0xFF64748B),
// // // //                   fontSize: 11.5,
// // // //                   height: 1.35,
// // // //                 ),
// // // //               ),
// // // //             ],
// // // //           ),
// // // //         ),
// // // //       ],
// // // //     );
// // // //   }
// // // // }

// // // // class _ReportDamageCard extends StatelessWidget {
// // // //   final VoidCallback onTap;

// // // //   const _ReportDamageCard({
// // // //     required this.onTap,
// // // //   });

// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //     return Material(
// // // //       color: Colors.transparent,
// // // //       child: InkWell(
// // // //         onTap: onTap,
// // // //         borderRadius: BorderRadius.circular(24),
// // // //         child: Ink(
// // // //           decoration: BoxDecoration(
// // // //             color: Colors.white,
// // // //             borderRadius: BorderRadius.circular(24),
// // // //             border: Border.all(
// // // //               color: const Color(0xFFE5EBF1),
// // // //             ),
// // // //             boxShadow: [
// // // //               BoxShadow(
// // // //                 color: const Color(0xFF0F172A)
// // // //                     .withValues(alpha: 0.055),
// // // //                 blurRadius: 24,
// // // //                 offset: const Offset(0, 9),
// // // //               ),
// // // //             ],
// // // //           ),
// // // //           child: Padding(
// // // //             padding: const EdgeInsets.all(20),
// // // //             child: Column(
// // // //               children: [
// // // //                 Row(
// // // //                   children: [
// // // //                     Container(
// // // //                       width: 62,
// // // //                       height: 62,
// // // //                       decoration: BoxDecoration(
// // // //                         gradient:
// // // //                             const LinearGradient(
// // // //                           begin:
// // // //                               Alignment.topLeft,
// // // //                           end:
// // // //                               Alignment.bottomRight,
// // // //                           colors: [
// // // //                             Color(0xFF167A83),
// // // //                             Color(0xFF20A39E),
// // // //                           ],
// // // //                         ),
// // // //                         borderRadius:
// // // //                             BorderRadius.circular(
// // // //                                 19),
// // // //                         boxShadow: [
// // // //                           BoxShadow(
// // // //                             color: const Color(
// // // //                                     0xFF167A83)
// // // //                                 .withValues(
// // // //                                     alpha: 0.22),
// // // //                             blurRadius: 16,
// // // //                             offset:
// // // //                                 const Offset(0, 7),
// // // //                           ),
// // // //                         ],
// // // //                       ),
// // // //                       child: const Icon(
// // // //                         Icons
// // // //                             .document_scanner_outlined,
// // // //                         color: Colors.white,
// // // //                         size: 30,
// // // //                       ),
// // // //                     ),

// // // //                     const SizedBox(width: 16),

// // // //                     const Expanded(
// // // //                       child: Column(
// // // //                         crossAxisAlignment:
// // // //                             CrossAxisAlignment.start,
// // // //                         children: [
// // // //                           Row(
// // // //                             children: [
// // // //                               Text(
// // // //                                 'Report Damage',
// // // //                                 style: TextStyle(
// // // //                                   color:
// // // //                                       Color(0xFF0F172A),
// // // //                                   fontSize: 19,
// // // //                                   fontWeight:
// // // //                                       FontWeight.w900,
// // // //                                 ),
// // // //                               ),
// // // //                             ],
// // // //                           ),
// // // //                           SizedBox(height: 6),
// // // //                           Text(
// // // //                             'Capture visible damage and receive an AI-assisted crack assessment.',
// // // //                             style: TextStyle(
// // // //                               color:
// // // //                                   Color(0xFF64748B),
// // // //                               fontSize: 12,
// // // //                               height: 1.45,
// // // //                             ),
// // // //                           ),
// // // //                         ],
// // // //                       ),
// // // //                     ),
// // // //                   ],
// // // //                 ),

// // // //                 const SizedBox(height: 20),

// // // //                 Container(
// // // //                   padding: const EdgeInsets.all(12),
// // // //                   decoration: BoxDecoration(
// // // //                     color: const Color(0xFFF8FAFC),
// // // //                     borderRadius:
// // // //                         BorderRadius.circular(15),
// // // //                   ),
// // // //                   child: const Row(
// // // //                     children: [
// // // //                       Expanded(
// // // //                         child: _ProcessItem(
// // // //                           icon: Icons
// // // //                               .camera_alt_outlined,
// // // //                           text: 'Capture',
// // // //                         ),
// // // //                       ),
// // // //                       _ProcessLine(),
// // // //                       Expanded(
// // // //                         child: _ProcessItem(
// // // //                           icon: Icons
// // // //                               .psychology_outlined,
// // // //                           text: 'Analyze',
// // // //                         ),
// // // //                       ),
// // // //                       _ProcessLine(),
// // // //                       Expanded(
// // // //                         child: _ProcessItem(
// // // //                           icon: Icons
// // // //                               .assessment_outlined,
// // // //                           text: 'Result',
// // // //                         ),
// // // //                       ),
// // // //                     ],
// // // //                   ),
// // // //                 ),

// // // //                 const SizedBox(height: 16),

// // // //                 Container(
// // // //                   height: 52,
// // // //                   width: double.infinity,
// // // //                   decoration: BoxDecoration(
// // // //                     gradient: const LinearGradient(
// // // //                       colors: [
// // // //                         Color(0xFF123A66),
// // // //                         Color(0xFF167A83),
// // // //                       ],
// // // //                     ),
// // // //                     borderRadius:
// // // //                         BorderRadius.circular(15),
// // // //                     boxShadow: [
// // // //                       BoxShadow(
// // // //                         color:
// // // //                             const Color(0xFF167A83)
// // // //                                 .withValues(
// // // //                                     alpha: 0.18),
// // // //                         blurRadius: 14,
// // // //                         offset:
// // // //                             const Offset(0, 6),
// // // //                       ),
// // // //                     ],
// // // //                   ),
// // // //                   child: const Row(
// // // //                     mainAxisAlignment:
// // // //                         MainAxisAlignment.center,
// // // //                     children: [
// // // //                       Icon(
// // // //                         Icons
// // // //                             .add_circle_outline_rounded,
// // // //                         color: Colors.white,
// // // //                         size: 21,
// // // //                       ),
// // // //                       SizedBox(width: 9),
// // // //                       Text(
// // // //                         'Create New Report',
// // // //                         style: TextStyle(
// // // //                           color: Colors.white,
// // // //                           fontSize: 14,
// // // //                           fontWeight:
// // // //                               FontWeight.w800,
// // // //                         ),
// // // //                       ),
// // // //                       SizedBox(width: 8),
// // // //                       Icon(
// // // //                         Icons.arrow_forward_rounded,
// // // //                         color: Colors.white,
// // // //                         size: 19,
// // // //                       ),
// // // //                     ],
// // // //                   ),
// // // //                 ),
// // // //               ],
// // // //             ),
// // // //           ),
// // // //         ),
// // // //       ),
// // // //     );
// // // //   }
// // // // }

// // // // class _ProcessItem extends StatelessWidget {
// // // //   final IconData icon;
// // // //   final String text;

// // // //   const _ProcessItem({
// // // //     required this.icon,
// // // //     required this.text,
// // // //   });

// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //     return Column(
// // // //       children: [
// // // //         Icon(
// // // //           icon,
// // // //           size: 19,
// // // //           color: const Color(0xFF167A83),
// // // //         ),
// // // //         const SizedBox(height: 5),
// // // //         Text(
// // // //           text,
// // // //           style: const TextStyle(
// // // //             color: Color(0xFF475569),
// // // //             fontSize: 9.5,
// // // //             fontWeight: FontWeight.w700,
// // // //           ),
// // // //         ),
// // // //       ],
// // // //     );
// // // //   }
// // // // }

// // // // class _ProcessLine extends StatelessWidget {
// // // //   const _ProcessLine();

// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //     return Container(
// // // //       width: 22,
// // // //       height: 1,
// // // //       color: const Color(0xFFD7E0E8),
// // // //     );
// // // //   }
// // // // }

// // // // class _QuickActionData {
// // // //   final IconData icon;
// // // //   final String title;
// // // //   final String subtitle;
// // // //   final Color accent;
// // // //   final Color background;
// // // //   final VoidCallback onTap;

// // // //   _QuickActionData({
// // // //     required this.icon,
// // // //     required this.title,
// // // //     required this.subtitle,
// // // //     required this.accent,
// // // //     required this.background,
// // // //     required this.onTap,
// // // //   });
// // // // }

// // // // class _QuickActionCard extends StatelessWidget {
// // // //   final _QuickActionData data;

// // // //   const _QuickActionCard({
// // // //     required this.data,
// // // //   });

// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //     return Material(
// // // //       color: Colors.white,
// // // //       borderRadius: BorderRadius.circular(20),
// // // //       child: InkWell(
// // // //         onTap: data.onTap,
// // // //         borderRadius: BorderRadius.circular(20),
// // // //         child: Container(
// // // //           constraints:
// // // //               const BoxConstraints(minHeight: 160),
// // // //           padding: const EdgeInsets.all(16),
// // // //           decoration: BoxDecoration(
// // // //             borderRadius: BorderRadius.circular(20),
// // // //             border: Border.all(
// // // //               color: const Color(0xFFE7ECF2),
// // // //             ),
// // // //             boxShadow: [
// // // //               BoxShadow(
// // // //                 color: const Color(0xFF0F172A)
// // // //                     .withValues(alpha: 0.035),
// // // //                 blurRadius: 18,
// // // //                 offset: const Offset(0, 7),
// // // //               ),
// // // //             ],
// // // //           ),
// // // //           child: Column(
// // // //             crossAxisAlignment:
// // // //                 CrossAxisAlignment.start,
// // // //             children: [
// // // //               Row(
// // // //                 mainAxisAlignment:
// // // //                     MainAxisAlignment.spaceBetween,
// // // //                 children: [
// // // //                   Container(
// // // //                     width: 44,
// // // //                     height: 44,
// // // //                     decoration: BoxDecoration(
// // // //                       color: data.background,
// // // //                       borderRadius:
// // // //                           BorderRadius.circular(13),
// // // //                     ),
// // // //                     child: Icon(
// // // //                       data.icon,
// // // //                       color: data.accent,
// // // //                       size: 22,
// // // //                     ),
// // // //                   ),

// // // //                   const Icon(
// // // //                     Icons
// // // //                         .arrow_outward_rounded,
// // // //                     color: Color(0xFFCBD5E1),
// // // //                     size: 18,
// // // //                   ),
// // // //                 ],
// // // //               ),

// // // //               const SizedBox(height: 18),

// // // //               Text(
// // // //                 data.title,
// // // //                 style: const TextStyle(
// // // //                   color: Color(0xFF0F172A),
// // // //                   fontSize: 14,
// // // //                   fontWeight: FontWeight.w800,
// // // //                 ),
// // // //               ),

// // // //               const SizedBox(height: 5),

// // // //               Text(
// // // //                 data.subtitle,
// // // //                 style: const TextStyle(
// // // //                   color: Color(0xFF64748B),
// // // //                   fontSize: 10.5,
// // // //                   height: 1.4,
// // // //                 ),
// // // //               ),
// // // //             ],
// // // //           ),
// // // //         ),
// // // //       ),
// // // //     );
// // // //   }
// // // // }

// // // // class _NotificationButton extends StatelessWidget {
// // // //   final int count;
// // // //   final VoidCallback onTap;

// // // //   const _NotificationButton({
// // // //     required this.count,
// // // //     required this.onTap,
// // // //   });

// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //     return Stack(
// // // //       clipBehavior: Clip.none,
// // // //       children: [
// // // //         _TopIconButton(
// // // //           tooltip: 'Notifications',
// // // //           onTap: onTap,
// // // //           child: const Icon(
// // // //             Icons.notifications_none_rounded,
// // // //             size: 21,
// // // //             color: Color(0xFF475569),
// // // //           ),
// // // //         ),

// // // //         if (count > 0)
// // // //           Positioned(
// // // //             right: -3,
// // // //             top: -4,
// // // //             child: Container(
// // // //               constraints: const BoxConstraints(
// // // //                 minWidth: 19,
// // // //                 minHeight: 19,
// // // //               ),
// // // //               padding: const EdgeInsets.symmetric(
// // // //                 horizontal: 5,
// // // //               ),
// // // //               decoration: BoxDecoration(
// // // //                 color: const Color(0xFFEF4444),
// // // //                 borderRadius:
// // // //                     BorderRadius.circular(20),
// // // //                 border: Border.all(
// // // //                   color: const Color(0xFFF5F7FB),
// // // //                   width: 2,
// // // //                 ),
// // // //               ),
// // // //               alignment: Alignment.center,
// // // //               child: Text(
// // // //                 count > 99 ? '99+' : '$count',
// // // //                 style: const TextStyle(
// // // //                   color: Colors.white,
// // // //                   fontSize: 8.5,
// // // //                   fontWeight: FontWeight.w900,
// // // //                 ),
// // // //               ),
// // // //             ),
// // // //           ),
// // // //       ],
// // // //     );
// // // //   }
// // // // }

// // // // class _TopIconButton extends StatelessWidget {
// // // //   final String tooltip;
// // // //   final VoidCallback? onTap;
// // // //   final Widget child;

// // // //   const _TopIconButton({
// // // //     required this.tooltip,
// // // //     required this.onTap,
// // // //     required this.child,
// // // //   });

// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //     return Tooltip(
// // // //       message: tooltip,
// // // //       child: Material(
// // // //         color: Colors.white,
// // // //         borderRadius: BorderRadius.circular(13),
// // // //         child: InkWell(
// // // //           onTap: onTap,
// // // //           borderRadius: BorderRadius.circular(13),
// // // //           child: Container(
// // // //             width: 42,
// // // //             height: 42,
// // // //             alignment: Alignment.center,
// // // //             decoration: BoxDecoration(
// // // //               borderRadius:
// // // //                   BorderRadius.circular(13),
// // // //               border: Border.all(
// // // //                 color: const Color(0xFFE7ECF2),
// // // //               ),
// // // //             ),
// // // //             child: child,
// // // //           ),
// // // //         ),
// // // //       ),
// // // //     );
// // // //   }
// // // // }

// // // // class _HeroTag extends StatelessWidget {
// // // //   final IconData icon;
// // // //   final String text;

// // // //   const _HeroTag({
// // // //     required this.icon,
// // // //     required this.text,
// // // //   });

// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //     return Container(
// // // //       padding: const EdgeInsets.symmetric(
// // // //         horizontal: 10,
// // // //         vertical: 7,
// // // //       ),
// // // //       decoration: BoxDecoration(
// // // //         color:
// // // //             Colors.white.withValues(alpha: 0.10),
// // // //         borderRadius: BorderRadius.circular(50),
// // // //         border: Border.all(
// // // //           color:
// // // //               Colors.white.withValues(alpha: 0.10),
// // // //         ),
// // // //       ),
// // // //       child: Row(
// // // //         mainAxisSize: MainAxisSize.min,
// // // //         children: [
// // // //           Icon(
// // // //             icon,
// // // //             color: const Color(0xFFBDECE6),
// // // //             size: 14,
// // // //           ),
// // // //           const SizedBox(width: 5),
// // // //           Text(
// // // //             text,
// // // //             style: const TextStyle(
// // // //               color: Colors.white,
// // // //               fontSize: 9.5,
// // // //               fontWeight: FontWeight.w700,
// // // //             ),
// // // //           ),
// // // //         ],
// // // //       ),
// // // //     );
// // // //   }
// // // // }

// // // // class _PulseDot extends StatelessWidget {
// // // //   const _PulseDot();

// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //     return Container(
// // // //       width: 7,
// // // //       height: 7,
// // // //       decoration: BoxDecoration(
// // // //         color: const Color(0xFF5EEAD4),
// // // //         shape: BoxShape.circle,
// // // //         boxShadow: [
// // // //           BoxShadow(
// // // //             color: const Color(0xFF5EEAD4)
// // // //                 .withValues(alpha: 0.6),
// // // //             blurRadius: 7,
// // // //           ),
// // // //         ],
// // // //       ),
// // // //     );
// // // //   }
// // // // }

// // // // class _AssistantFab extends StatelessWidget {
// // // //   final VoidCallback onTap;

// // // //   const _AssistantFab({
// // // //     required this.onTap,
// // // //   });

// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //     return Container(
// // // //       decoration: BoxDecoration(
// // // //         borderRadius: BorderRadius.circular(18),
// // // //         boxShadow: [
// // // //           BoxShadow(
// // // //             color: const Color(0xFF123A66)
// // // //                 .withValues(alpha: 0.25),
// // // //             blurRadius: 18,
// // // //             offset: const Offset(0, 8),
// // // //           ),
// // // //         ],
// // // //       ),
// // // //       child: FloatingActionButton.extended(
// // // //         onPressed: onTap,
// // // //         elevation: 0,
// // // //         backgroundColor:
// // // //             const Color(0xFF123A66),
// // // //         foregroundColor: Colors.white,
// // // //         shape: RoundedRectangleBorder(
// // // //           borderRadius: BorderRadius.circular(18),
// // // //         ),
// // // //         icon: const Icon(
// // // //           Icons.auto_awesome_rounded,
// // // //           size: 20,
// // // //         ),
// // // //         label: const Text(
// // // //           'AI Assistant',
// // // //           style: TextStyle(
// // // //             fontSize: 12,
// // // //             fontWeight: FontWeight.w800,
// // // //           ),
// // // //         ),
// // // //       ),
// // // //     );
// // // //   }
// // // // }


// // // import 'package:flutter/material.dart';

// // // import '../services/auth_service.dart';
// // // import '../services/api_service.dart';
// // // import '../services/session_service.dart';

// // // import 'chatbot_screen.dart';
// // // import 'notifications_screen.dart';

// // // class UserHomeScreen extends StatefulWidget {
// // //   const UserHomeScreen({super.key});

// // //   @override
// // //   State<UserHomeScreen> createState() => _UserHomeScreenState();
// // // }

// // // class _UserHomeScreenState extends State<UserHomeScreen> {
// // //   static const Color _navy = Color(0xFF0B2545);
// // //   static const Color _blue = Color(0xFF155E8A);
// // //   static const Color _teal = Color(0xFF0EA5A4);
// // //   static const Color _dark = Color(0xFF0F172A);
// // //   static const Color _muted = Color(0xFF64748B);
// // //   static const Color _background = Color(0xFFF4F7FB);

// // //   String _fullName = 'User';
// // //   String _address = '';
// // //   String _buildingType = '';

// // //   bool _isLoadingProfile = true;
// // //   bool _isLoggingOut = false;
// // //   int _unreadNotifications = 0;

// // //   @override
// // //   void initState() {
// // //     super.initState();
// // //     _loadProfile();
// // //     _loadUnreadNotifications();
// // //   }

// // //   Future<void> _loadProfile() async {
// // //     final fullName = await SessionService.getFullName();
// // //     final address = await SessionService.getAddress();
// // //     final buildingType = await SessionService.getBuildingType();

// // //     if (!mounted) return;

// // //     setState(() {
// // //       _fullName = fullName?.trim().isNotEmpty == true
// // //           ? fullName!
// // //           : 'User';

// // //       _address = address ?? '';
// // //       _buildingType = buildingType ?? '';
// // //       _isLoadingProfile = false;
// // //     });
// // //   }

// // //   Future<void> _loadUnreadNotifications() async {
// // //     try {
// // //       final count =
// // //           await ApiService.getUnreadNotificationCount();

// // //       if (!mounted) return;

// // //       setState(() {
// // //         _unreadNotifications = count;
// // //       });
// // //     } catch (_) {
// // //       // Keep dashboard usable if count cannot be loaded.
// // //     }
// // //   }

// // //   Future<void> _refreshDashboard() async {
// // //     await Future.wait([
// // //       _loadProfile(),
// // //       _loadUnreadNotifications(),
// // //     ]);
// // //   }

// // //   Future<void> _openNotifications() async {
// // //     await Navigator.push(
// // //       context,
// // //       MaterialPageRoute(
// // //         builder: (_) => const NotificationsScreen(),
// // //       ),
// // //     );

// // //     if (!mounted) return;

// // //     await _loadUnreadNotifications();
// // //   }

// // //   Future<void> _openChatbot() async {
// // //     await Navigator.push(
// // //       context,
// // //       MaterialPageRoute(
// // //         builder: (_) => const ChatbotScreen(),
// // //       ),
// // //     );
// // //   }

// // //   Future<void> _logout() async {
// // //     if (_isLoggingOut) return;

// // //     final shouldLogout = await showDialog<bool>(
// // //       context: context,
// // //       builder: (dialogContext) {
// // //         return AlertDialog(
// // //           backgroundColor: Colors.white,
// // //           shape: RoundedRectangleBorder(
// // //             borderRadius: BorderRadius.circular(26),
// // //           ),
// // //           titlePadding:
// // //               const EdgeInsets.fromLTRB(24, 24, 24, 0),
// // //           contentPadding:
// // //               const EdgeInsets.fromLTRB(24, 14, 24, 0),
// // //           actionsPadding:
// // //               const EdgeInsets.fromLTRB(16, 12, 16, 16),
// // //           title: const Row(
// // //             children: [
// // //               _DialogIcon(),
// // //               SizedBox(width: 13),
// // //               Text(
// // //                 'Sign Out',
// // //                 style: TextStyle(
// // //                   color: _dark,
// // //                   fontSize: 20,
// // //                   fontWeight: FontWeight.w900,
// // //                 ),
// // //               ),
// // //             ],
// // //           ),
// // //           content: const Text(
// // //             'Are you sure you want to sign out of your Smart Damage account?',
// // //             style: TextStyle(
// // //               color: _muted,
// // //               fontSize: 13,
// // //               height: 1.5,
// // //             ),
// // //           ),
// // //           actions: [
// // //             TextButton(
// // //               onPressed: () {
// // //                 Navigator.pop(dialogContext, false);
// // //               },
// // //               child: const Text('Cancel'),
// // //             ),
// // //             ElevatedButton(
// // //               onPressed: () {
// // //                 Navigator.pop(dialogContext, true);
// // //               },
// // //               style: ElevatedButton.styleFrom(
// // //                 backgroundColor: const Color(0xFFEF4444),
// // //                 foregroundColor: Colors.white,
// // //                 elevation: 0,
// // //                 shape: RoundedRectangleBorder(
// // //                   borderRadius: BorderRadius.circular(12),
// // //                 ),
// // //               ),
// // //               child: const Text(
// // //                 'Sign Out',
// // //                 style: TextStyle(
// // //                   fontWeight: FontWeight.w800,
// // //                 ),
// // //               ),
// // //             ),
// // //           ],
// // //         );
// // //       },
// // //     );

// // //     if (shouldLogout != true || !mounted) {
// // //       return;
// // //     }

// // //     setState(() {
// // //       _isLoggingOut = true;
// // //     });

// // //     await AuthService.logout();

// // //     if (!mounted) return;

// // //     Navigator.pushNamedAndRemoveUntil(
// // //       context,
// // //       '/',
// // //       (route) => false,
// // //     );
// // //   }

// // //   String get _firstName {
// // //     final value = _fullName.trim();

// // //     if (value.isEmpty) {
// // //       return 'User';
// // //     }

// // //     return value.split(' ').first;
// // //   }

// // //   String get _initial {
// // //     final value = _firstName.trim();

// // //     if (value.isEmpty) {
// // //       return 'U';
// // //     }

// // //     return value[0].toUpperCase();
// // //   }

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Scaffold(
// // //       backgroundColor: _background,
// // //       body: SafeArea(
// // //         child: RefreshIndicator(
// // //           onRefresh: _refreshDashboard,
// // //           color: _teal,
// // //           child: LayoutBuilder(
// // //             builder: (context, constraints) {
// // //               final horizontalPadding =
// // //                   constraints.maxWidth > 700
// // //                       ? 32.0
// // //                       : 18.0;

// // //               return SingleChildScrollView(
// // //                 physics:
// // //                     const AlwaysScrollableScrollPhysics(),
// // //                 padding: EdgeInsets.fromLTRB(
// // //                   horizontalPadding,
// // //                   14,
// // //                   horizontalPadding,
// // //                   34,
// // //                 ),
// // //                 child: Center(
// // //                   child: ConstrainedBox(
// // //                     constraints:
// // //                         const BoxConstraints(maxWidth: 850),
// // //                     child: Column(
// // //                       crossAxisAlignment:
// // //                           CrossAxisAlignment.start,
// // //                       children: [
// // //                         _buildHeader(),
// // //                         const SizedBox(height: 22),

// // //                         _buildCommandHero(),
// // //                         const SizedBox(height: 18),

// // //                         _buildNavigationStrip(),
// // //                         const SizedBox(height: 28),

// // //                         _buildSectionHeader(
// // //                           eyebrow: 'PROPERTY',
// // //                           title: 'Your saved location',
// // //                           actionText: 'Manage',
// // //                           onAction: () {
// // //                             Navigator.pushNamed(
// // //                               context,
// // //                               '/profile',
// // //                             );
// // //                           },
// // //                         ),

// // //                         const SizedBox(height: 12),

// // //                         _buildPropertyCard(),
// // //                         const SizedBox(height: 26),

// // //                         _buildAssistantCard(),
// // //                         const SizedBox(height: 18),

// // //                         _buildSafetyFooter(),
// // //                       ],
// // //                     ),
// // //                   ),
// // //                 ),
// // //               );
// // //             },
// // //           ),
// // //         ),
// // //       ),
// // //     );
// // //   }

// // //   // =========================================================
// // //   // HEADER
// // //   // =========================================================

// // //   Widget _buildHeader() {
// // //     return Row(
// // //       children: [
// // //         Container(
// // //           width: 48,
// // //           height: 48,
// // //           decoration: BoxDecoration(
// // //             gradient: const LinearGradient(
// // //               begin: Alignment.topLeft,
// // //               end: Alignment.bottomRight,
// // //               colors: [
// // //                 _navy,
// // //                 _blue,
// // //               ],
// // //             ),
// // //             borderRadius: BorderRadius.circular(16),
// // //             boxShadow: [
// // //               BoxShadow(
// // //                 color: _navy.withValues(alpha: 0.18),
// // //                 blurRadius: 18,
// // //                 offset: const Offset(0, 7),
// // //               ),
// // //             ],
// // //           ),
// // //           child: const Icon(
// // //             Icons.domain_rounded,
// // //             color: Colors.white,
// // //             size: 25,
// // //           ),
// // //         ),

// // //         const SizedBox(width: 12),

// // //         const Expanded(
// // //           child: Column(
// // //             crossAxisAlignment:
// // //                 CrossAxisAlignment.start,
// // //             children: [
// // //               Text(
// // //                 'SMART DAMAGE',
// // //                 maxLines: 1,
// // //                 overflow: TextOverflow.ellipsis,
// // //                 style: TextStyle(
// // //                   color: _dark,
// // //                   fontSize: 18,
// // //                   fontWeight: FontWeight.w900,
// // //                   letterSpacing: 0.25,
// // //                 ),
// // //               ),
// // //               SizedBox(height: 2),
// // //               Text(
// // //                 'Structural intelligence',
// // //                 style: TextStyle(
// // //                   color: _muted,
// // //                   fontSize: 11,
// // //                   fontWeight: FontWeight.w600,
// // //                 ),
// // //               ),
// // //             ],
// // //           ),
// // //         ),

// // //         _NotificationButton(
// // //           count: _unreadNotifications,
// // //           onTap: _openNotifications,
// // //         ),

// // //         const SizedBox(width: 8),

// // //         _HeaderButton(
// // //           tooltip: 'Sign Out',
// // //           onTap: _isLoggingOut ? null : _logout,
// // //           child: _isLoggingOut
// // //               ? const SizedBox(
// // //                   width: 18,
// // //                   height: 18,
// // //                   child: CircularProgressIndicator(
// // //                     strokeWidth: 2,
// // //                     color: _navy,
// // //                   ),
// // //                 )
// // //               : const Icon(
// // //                   Icons.logout_rounded,
// // //                   color: Color(0xFF475569),
// // //                   size: 20,
// // //                 ),
// // //         ),
// // //       ],
// // //     );
// // //   }

// // //   // =========================================================
// // //   // HERO
// // //   // =========================================================

// // //   Widget _buildCommandHero() {
// // //     return Container(
// // //       width: double.infinity,
// // //       decoration: BoxDecoration(
// // //         borderRadius: BorderRadius.circular(30),
// // //         boxShadow: [
// // //           BoxShadow(
// // //             color: _navy.withValues(alpha: 0.24),
// // //             blurRadius: 32,
// // //             offset: const Offset(0, 15),
// // //           ),
// // //         ],
// // //       ),
// // //       child: ClipRRect(
// // //         borderRadius: BorderRadius.circular(30),
// // //         child: Container(
// // //           decoration: const BoxDecoration(
// // //             gradient: LinearGradient(
// // //               begin: Alignment.topLeft,
// // //               end: Alignment.bottomRight,
// // //               colors: [
// // //                 Color(0xFF071E3D),
// // //                 Color(0xFF124E78),
// // //                 Color(0xFF0B8C8F),
// // //               ],
// // //               stops: [
// // //                 0.0,
// // //                 0.55,
// // //                 1.0,
// // //               ],
// // //             ),
// // //           ),
// // //           child: Stack(
// // //             children: [
// // //               Positioned(
// // //                 right: -70,
// // //                 top: -80,
// // //                 child: Container(
// // //                   width: 230,
// // //                   height: 230,
// // //                   decoration: BoxDecoration(
// // //                     shape: BoxShape.circle,
// // //                     color: Colors.white
// // //                         .withValues(alpha: 0.06),
// // //                   ),
// // //                 ),
// // //               ),

// // //               Positioned(
// // //                 right: -30,
// // //                 bottom: -70,
// // //                 child: Container(
// // //                   width: 180,
// // //                   height: 180,
// // //                   decoration: BoxDecoration(
// // //                     shape: BoxShape.circle,
// // //                     color: const Color(0xFF5EEAD4)
// // //                         .withValues(alpha: 0.08),
// // //                   ),
// // //                 ),
// // //               ),

// // //               Positioned(
// // //                 right: 12,
// // //                 bottom: 48,
// // //                 child: Icon(
// // //                   Icons.apartment_rounded,
// // //                   size: 128,
// // //                   color: Colors.white
// // //                       .withValues(alpha: 0.045),
// // //                 ),
// // //               ),

// // //               Padding(
// // //                 padding: const EdgeInsets.all(22),
// // //                 child: _isLoadingProfile
// // //                     ? const SizedBox(
// // //                         height: 255,
// // //                         child: Center(
// // //                           child:
// // //                               CircularProgressIndicator(
// // //                             color: Colors.white,
// // //                           ),
// // //                         ),
// // //                       )
// // //                     : Column(
// // //                         crossAxisAlignment:
// // //                             CrossAxisAlignment.start,
// // //                         children: [
// // //                           Row(
// // //                             children: [
// // //                               Container(
// // //                                 width: 44,
// // //                                 height: 44,
// // //                                 alignment:
// // //                                     Alignment.center,
// // //                                 decoration:
// // //                                     BoxDecoration(
// // //                                   color: Colors.white
// // //                                       .withValues(
// // //                                           alpha: 0.12),
// // //                                   shape:
// // //                                       BoxShape.circle,
// // //                                   border: Border.all(
// // //                                     color: Colors.white
// // //                                         .withValues(
// // //                                             alpha: 0.14),
// // //                                   ),
// // //                                 ),
// // //                                 child: Text(
// // //                                   _initial,
// // //                                   style:
// // //                                       const TextStyle(
// // //                                     color: Colors.white,
// // //                                     fontSize: 17,
// // //                                     fontWeight:
// // //                                         FontWeight.w900,
// // //                                   ),
// // //                                 ),
// // //                               ),

// // //                               const SizedBox(width: 11),

// // //                               Expanded(
// // //                                 child: Column(
// // //                                   crossAxisAlignment:
// // //                                       CrossAxisAlignment
// // //                                           .start,
// // //                                   children: [
// // //                                     const Text(
// // //                                       'WELCOME BACK',
// // //                                       style: TextStyle(
// // //                                         color: Color(
// // //                                             0xFF9DDDD9),
// // //                                         fontSize: 9,
// // //                                         fontWeight:
// // //                                             FontWeight
// // //                                                 .w900,
// // //                                         letterSpacing:
// // //                                             1.2,
// // //                                       ),
// // //                                     ),
// // //                                     const SizedBox(
// // //                                         height: 2),
// // //                                     Text(
// // //                                       _firstName,
// // //                                       style:
// // //                                           const TextStyle(
// // //                                         color:
// // //                                             Colors.white,
// // //                                         fontSize: 15,
// // //                                         fontWeight:
// // //                                             FontWeight
// // //                                                 .w800,
// // //                                       ),
// // //                                     ),
// // //                                   ],
// // //                                 ),
// // //                               ),

// // //                               Container(
// // //                                 padding:
// // //                                     const EdgeInsets
// // //                                         .symmetric(
// // //                                   horizontal: 10,
// // //                                   vertical: 7,
// // //                                 ),
// // //                                 decoration:
// // //                                     BoxDecoration(
// // //                                   color: const Color(
// // //                                           0xFF5EEAD4)
// // //                                       .withValues(
// // //                                           alpha: 0.12),
// // //                                   borderRadius:
// // //                                       BorderRadius
// // //                                           .circular(50),
// // //                                   border: Border.all(
// // //                                     color: const Color(
// // //                                             0xFF5EEAD4)
// // //                                         .withValues(
// // //                                             alpha: 0.2),
// // //                                   ),
// // //                                 ),
// // //                                 child: const Row(
// // //                                   mainAxisSize:
// // //                                       MainAxisSize.min,
// // //                                   children: [
// // //                                     _StatusDot(),
// // //                                     SizedBox(width: 6),
// // //                                     Text(
// // //                                       'READY',
// // //                                       style: TextStyle(
// // //                                         color: Color(
// // //                                             0xFFB9FFF5),
// // //                                         fontSize: 9,
// // //                                         fontWeight:
// // //                                             FontWeight
// // //                                                 .w900,
// // //                                         letterSpacing:
// // //                                             0.7,
// // //                                       ),
// // //                                     ),
// // //                                   ],
// // //                                 ),
// // //                               ),
// // //                             ],
// // //                           ),

// // //                           const SizedBox(height: 24),

// // //                           const Text(
// // //                             'See damage.\nReport it smarter.',
// // //                             style: TextStyle(
// // //                               color: Colors.white,
// // //                               fontSize: 29,
// // //                               height: 1.06,
// // //                               fontWeight:
// // //                                   FontWeight.w900,
// // //                               letterSpacing: -0.8,
// // //                             ),
// // //                           ),

// // //                           const SizedBox(height: 11),

// // //                           const SizedBox(
// // //                             width: 360,
// // //                             child: Text(
// // //                               'Capture visible structural damage and let the system assist with crack detection, priority and tracking.',
// // //                               style: TextStyle(
// // //                                 color:
// // //                                     Color(0xFFD4E5EC),
// // //                                 fontSize: 12.5,
// // //                                 height: 1.5,
// // //                                 fontWeight:
// // //                                     FontWeight.w500,
// // //                               ),
// // //                             ),
// // //                           ),

// // //                           const SizedBox(height: 22),

// // //                           Material(
// // //                             color: Colors.transparent,
// // //                             child: InkWell(
// // //                               onTap: () {
// // //                                 Navigator.pushNamed(
// // //                                   context,
// // //                                   '/report',
// // //                                 );
// // //                               },
// // //                               borderRadius:
// // //                                   BorderRadius.circular(
// // //                                       18),
// // //                               child: Ink(
// // //                                 height: 58,
// // //                                 padding:
// // //                                     const EdgeInsets
// // //                                         .symmetric(
// // //                                   horizontal: 16,
// // //                                 ),
// // //                                 decoration:
// // //                                     BoxDecoration(
// // //                                   color: Colors.white,
// // //                                   borderRadius:
// // //                                       BorderRadius
// // //                                           .circular(18),
// // //                                   boxShadow: [
// // //                                     BoxShadow(
// // //                                       color: Colors.black
// // //                                           .withValues(
// // //                                               alpha:
// // //                                                   0.12),
// // //                                       blurRadius: 20,
// // //                                       offset:
// // //                                           const Offset(
// // //                                               0, 8),
// // //                                     ),
// // //                                   ],
// // //                                 ),
// // //                                 child: const Row(
// // //                                   children: [
// // //                                     _ScanButtonIcon(),
// // //                                     SizedBox(width: 12),

// // //                                     Expanded(
// // //                                       child: Column(
// // //                                         mainAxisAlignment:
// // //                                             MainAxisAlignment
// // //                                                 .center,
// // //                                         crossAxisAlignment:
// // //                                             CrossAxisAlignment
// // //                                                 .start,
// // //                                         children: [
// // //                                           Text(
// // //                                             'REPORT DAMAGE',
// // //                                             style:
// // //                                                 TextStyle(
// // //                                               color:
// // //                                                   _dark,
// // //                                               fontSize:
// // //                                                   13,
// // //                                               fontWeight:
// // //                                                   FontWeight
// // //                                                       .w900,
// // //                                               letterSpacing:
// // //                                                   0.35,
// // //                                             ),
// // //                                           ),
// // //                                           SizedBox(
// // //                                               height: 2),
// // //                                           Text(
// // //                                             'Start AI-assisted assessment',
// // //                                             style:
// // //                                                 TextStyle(
// // //                                               color:
// // //                                                   _muted,
// // //                                               fontSize:
// // //                                                   9.5,
// // //                                               fontWeight:
// // //                                                   FontWeight
// // //                                                       .w600,
// // //                                             ),
// // //                                           ),
// // //                                         ],
// // //                                       ),
// // //                                     ),

// // //                                     Icon(
// // //                                       Icons
// // //                                           .arrow_forward_rounded,
// // //                                       color: _teal,
// // //                                       size: 22,
// // //                                     ),
// // //                                   ],
// // //                                 ),
// // //                               ),
// // //                             ),
// // //                           ),

// // //                           const SizedBox(height: 15),

// // //                           const Row(
// // //                             children: [
// // //                               _MiniFeature(
// // //                                 icon: Icons
// // //                                     .psychology_alt_outlined,
// // //                                 text: 'AI Detection',
// // //                               ),
// // //                               SizedBox(width: 16),
// // //                               _MiniFeature(
// // //                                 icon: Icons
// // //                                     .my_location_rounded,
// // //                                 text: 'GPS',
// // //                               ),
// // //                               SizedBox(width: 16),
// // //                               _MiniFeature(
// // //                                 icon: Icons
// // //                                     .shield_outlined,
// // //                                 text: 'Tracked',
// // //                               ),
// // //                             ],
// // //                           ),
// // //                         ],
// // //                       ),
// // //               ),
// // //             ],
// // //           ),
// // //         ),
// // //       ),
// // //     );
// // //   }

// // //   // =========================================================
// // //   // MAIN NAVIGATION
// // //   // =========================================================

// // //   Widget _buildNavigationStrip() {
// // //     return Container(
// // //       padding: const EdgeInsets.all(7),
// // //       decoration: BoxDecoration(
// // //         color: Colors.white,
// // //         borderRadius: BorderRadius.circular(23),
// // //         border: Border.all(
// // //           color: const Color(0xFFE4EAF1),
// // //         ),
// // //         boxShadow: [
// // //           BoxShadow(
// // //             color:
// // //                 _dark.withValues(alpha: 0.055),
// // //             blurRadius: 24,
// // //             offset: const Offset(0, 8),
// // //           ),
// // //         ],
// // //       ),
// // //       child: Row(
// // //         children: [
// // //           Expanded(
// // //             child: _NavigationItem(
// // //               icon: Icons
// // //                   .assignment_outlined,
// // //               title: 'Reports',
// // //               subtitle: 'Track',
// // //               color: const Color(0xFF2563EB),
// // //               background:
// // //                   const Color(0xFFEFF6FF),
// // //               onTap: () {
// // //                 Navigator.pushNamed(
// // //                   context,
// // //                   '/my-reports',
// // //                 );
// // //               },
// // //             ),
// // //           ),

// // //           Container(
// // //             width: 1,
// // //             height: 52,
// // //             color: const Color(0xFFE8EDF3),
// // //           ),

// // //           Expanded(
// // //             child: _NavigationItem(
// // //               icon:
// // //                   Icons.home_work_outlined,
// // //               title: 'Property',
// // //               subtitle: 'Manage',
// // //               color: const Color(0xFF7C3AED),
// // //               background:
// // //                   const Color(0xFFF5F3FF),
// // //               onTap: () {
// // //                 Navigator.pushNamed(
// // //                   context,
// // //                   '/profile',
// // //                 );
// // //               },
// // //             ),
// // //           ),

// // //           Container(
// // //             width: 1,
// // //             height: 52,
// // //             color: const Color(0xFFE8EDF3),
// // //           ),

// // //           Expanded(
// // //             child: _NavigationItem(
// // //               icon:
// // //                   Icons.auto_awesome_rounded,
// // //               title: 'Assistant',
// // //               subtitle: 'Ask AI',
// // //               color: _teal,
// // //               background:
// // //                   const Color(0xFFECFDFB),
// // //               onTap: _openChatbot,
// // //             ),
// // //           ),
// // //         ],
// // //       ),
// // //     );
// // //   }

// // //   // =========================================================
// // //   // SECTION HEADER
// // //   // =========================================================

// // //   Widget _buildSectionHeader({
// // //     required String eyebrow,
// // //     required String title,
// // //     required String actionText,
// // //     required VoidCallback onAction,
// // //   }) {
// // //     return Row(
// // //       crossAxisAlignment:
// // //           CrossAxisAlignment.end,
// // //       children: [
// // //         Expanded(
// // //           child: Column(
// // //             crossAxisAlignment:
// // //                 CrossAxisAlignment.start,
// // //             children: [
// // //               Text(
// // //                 eyebrow,
// // //                 style: const TextStyle(
// // //                   color: _teal,
// // //                   fontSize: 9.5,
// // //                   fontWeight: FontWeight.w900,
// // //                   letterSpacing: 1.3,
// // //                 ),
// // //               ),
// // //               const SizedBox(height: 4),
// // //               Text(
// // //                 title,
// // //                 style: const TextStyle(
// // //                   color: _dark,
// // //                   fontSize: 20,
// // //                   fontWeight: FontWeight.w900,
// // //                   letterSpacing: -0.35,
// // //                 ),
// // //               ),
// // //             ],
// // //           ),
// // //         ),

// // //         TextButton(
// // //           onPressed: onAction,
// // //           style: TextButton.styleFrom(
// // //             foregroundColor: _teal,
// // //             padding: const EdgeInsets.symmetric(
// // //               horizontal: 8,
// // //               vertical: 6,
// // //             ),
// // //           ),
// // //           child: Row(
// // //             children: [
// // //               Text(
// // //                 actionText,
// // //                 style: const TextStyle(
// // //                   fontSize: 11,
// // //                   fontWeight: FontWeight.w800,
// // //                 ),
// // //               ),
// // //               const SizedBox(width: 3),
// // //               const Icon(
// // //                 Icons.arrow_forward_rounded,
// // //                 size: 15,
// // //               ),
// // //             ],
// // //           ),
// // //         ),
// // //       ],
// // //     );
// // //   }

// // //   // =========================================================
// // //   // PROPERTY
// // //   // =========================================================

// // //   Widget _buildPropertyCard() {
// // //     return Container(
// // //       width: double.infinity,
// // //       decoration: BoxDecoration(
// // //         color: Colors.white,
// // //         borderRadius: BorderRadius.circular(25),
// // //         border: Border.all(
// // //           color: const Color(0xFFE4EAF1),
// // //         ),
// // //         boxShadow: [
// // //           BoxShadow(
// // //             color:
// // //                 _dark.withValues(alpha: 0.05),
// // //             blurRadius: 24,
// // //             offset: const Offset(0, 9),
// // //           ),
// // //         ],
// // //       ),
// // //       child: _isLoadingProfile
// // //           ? const Padding(
// // //               padding: EdgeInsets.all(24),
// // //               child: LinearProgressIndicator(),
// // //             )
// // //           : Column(
// // //               children: [
// // //                 Padding(
// // //                   padding: const EdgeInsets.all(18),
// // //                   child: Row(
// // //                     crossAxisAlignment:
// // //                         CrossAxisAlignment.start,
// // //                     children: [
// // //                       Container(
// // //                         width: 64,
// // //                         height: 64,
// // //                         decoration: BoxDecoration(
// // //                           gradient:
// // //                               const LinearGradient(
// // //                             begin:
// // //                                 Alignment.topLeft,
// // //                             end:
// // //                                 Alignment.bottomRight,
// // //                             colors: [
// // //                               Color(0xFFDDF9F6),
// // //                               Color(0xFFEDF9FF),
// // //                             ],
// // //                           ),
// // //                           borderRadius:
// // //                               BorderRadius.circular(
// // //                                   19),
// // //                         ),
// // //                         child: const Icon(
// // //                           Icons
// // //                               .apartment_rounded,
// // //                           color: _teal,
// // //                           size: 30,
// // //                         ),
// // //                       ),

// // //                       const SizedBox(width: 15),

// // //                       Expanded(
// // //                         child: Column(
// // //                           crossAxisAlignment:
// // //                               CrossAxisAlignment
// // //                                   .start,
// // //                           children: [
// // //                             Row(
// // //                               children: [
// // //                                 Expanded(
// // //                                   child: Text(
// // //                                     _buildingType
// // //                                             .isNotEmpty
// // //                                         ? _buildingType
// // //                                         : 'Saved Property',
// // //                                     style:
// // //                                         const TextStyle(
// // //                                       color: _dark,
// // //                                       fontSize: 17,
// // //                                       fontWeight:
// // //                                           FontWeight
// // //                                               .w900,
// // //                                     ),
// // //                                   ),
// // //                                 ),

// // //                                 Container(
// // //                                   padding:
// // //                                       const EdgeInsets
// // //                                           .symmetric(
// // //                                     horizontal: 9,
// // //                                     vertical: 5,
// // //                                   ),
// // //                                   decoration:
// // //                                       BoxDecoration(
// // //                                     color: const Color(
// // //                                         0xFFECFDF5),
// // //                                     borderRadius:
// // //                                         BorderRadius
// // //                                             .circular(
// // //                                                 30),
// // //                                   ),
// // //                                   child: const Row(
// // //                                     mainAxisSize:
// // //                                         MainAxisSize
// // //                                             .min,
// // //                                     children: [
// // //                                       Icon(
// // //                                         Icons
// // //                                             .check_circle_rounded,
// // //                                         size: 11,
// // //                                         color: Color(
// // //                                             0xFF059669),
// // //                                       ),
// // //                                       SizedBox(
// // //                                           width: 4),
// // //                                       Text(
// // //                                         'SAVED',
// // //                                         style:
// // //                                             TextStyle(
// // //                                           color: Color(
// // //                                               0xFF047857),
// // //                                           fontSize: 8,
// // //                                           fontWeight:
// // //                                               FontWeight
// // //                                                   .w900,
// // //                                           letterSpacing:
// // //                                               0.5,
// // //                                         ),
// // //                                       ),
// // //                                     ],
// // //                                   ),
// // //                                 ),
// // //                               ],
// // //                             ),

// // //                             const SizedBox(height: 8),

// // //                             Row(
// // //                               crossAxisAlignment:
// // //                                   CrossAxisAlignment
// // //                                       .start,
// // //                               children: [
// // //                                 const Icon(
// // //                                   Icons
// // //                                       .location_on_outlined,
// // //                                   size: 16,
// // //                                   color: Color(
// // //                                       0xFF94A3B8),
// // //                                 ),
// // //                                 const SizedBox(
// // //                                     width: 5),
// // //                                 Expanded(
// // //                                   child: Text(
// // //                                     _address.isNotEmpty
// // //                                         ? _address
// // //                                         : 'No address available.',
// // //                                     style:
// // //                                         const TextStyle(
// // //                                       color: _muted,
// // //                                       fontSize: 12,
// // //                                       height: 1.4,
// // //                                     ),
// // //                                   ),
// // //                                 ),
// // //                               ],
// // //                             ),
// // //                           ],
// // //                         ),
// // //                       ),
// // //                     ],
// // //                   ),
// // //                 ),

// // //                 Container(
// // //                   height: 1,
// // //                   margin: const EdgeInsets.symmetric(
// // //                     horizontal: 18,
// // //                   ),
// // //                   color: const Color(0xFFEEF2F6),
// // //                 ),

// // //                 InkWell(
// // //                   onTap: () {
// // //                     Navigator.pushNamed(
// // //                       context,
// // //                       '/profile',
// // //                     );
// // //                   },
// // //                   borderRadius:
// // //                       const BorderRadius.vertical(
// // //                     bottom: Radius.circular(25),
// // //                   ),
// // //                   child: const Padding(
// // //                     padding: EdgeInsets.fromLTRB(
// // //                       18,
// // //                       13,
// // //                       18,
// // //                       14,
// // //                     ),
// // //                     child: Row(
// // //                       children: [
// // //                         Icon(
// // //                           Icons
// // //                               .settings_outlined,
// // //                           color: _muted,
// // //                           size: 17,
// // //                         ),
// // //                         SizedBox(width: 7),
// // //                         Expanded(
// // //                           child: Text(
// // //                             'Property details',
// // //                             style: TextStyle(
// // //                               color: _muted,
// // //                               fontSize: 11,
// // //                               fontWeight:
// // //                                   FontWeight.w700,
// // //                             ),
// // //                           ),
// // //                         ),
// // //                         Text(
// // //                           'View & manage',
// // //                           style: TextStyle(
// // //                             color: _teal,
// // //                             fontSize: 11,
// // //                             fontWeight:
// // //                                 FontWeight.w800,
// // //                           ),
// // //                         ),
// // //                         SizedBox(width: 5),
// // //                         Icon(
// // //                           Icons
// // //                               .arrow_forward_ios_rounded,
// // //                           color: _teal,
// // //                           size: 12,
// // //                         ),
// // //                       ],
// // //                     ),
// // //                   ),
// // //                 ),
// // //               ],
// // //             ),
// // //     );
// // //   }

// // //   // =========================================================
// // //   // ASSISTANT
// // //   // =========================================================

// // //   Widget _buildAssistantCard() {
// // //     return Material(
// // //       color: Colors.transparent,
// // //       child: InkWell(
// // //         onTap: _openChatbot,
// // //         borderRadius: BorderRadius.circular(25),
// // //         child: Ink(
// // //           padding: const EdgeInsets.all(18),
// // //           decoration: BoxDecoration(
// // //             gradient: const LinearGradient(
// // //               begin: Alignment.topLeft,
// // //               end: Alignment.bottomRight,
// // //               colors: [
// // //                 Color(0xFF0B2545),
// // //                 Color(0xFF123F65),
// // //               ],
// // //             ),
// // //             borderRadius: BorderRadius.circular(25),
// // //             boxShadow: [
// // //               BoxShadow(
// // //                 color:
// // //                     _navy.withValues(alpha: 0.16),
// // //                 blurRadius: 22,
// // //                 offset: const Offset(0, 9),
// // //               ),
// // //             ],
// // //           ),
// // //           child: Row(
// // //             children: [
// // //               Container(
// // //                 width: 54,
// // //                 height: 54,
// // //                 decoration: BoxDecoration(
// // //                   color: const Color(0xFF5EEAD4)
// // //                       .withValues(alpha: 0.13),
// // //                   borderRadius:
// // //                       BorderRadius.circular(17),
// // //                   border: Border.all(
// // //                     color: const Color(0xFF5EEAD4)
// // //                         .withValues(alpha: 0.16),
// // //                   ),
// // //                 ),
// // //                 child: const Icon(
// // //                   Icons.smart_toy_outlined,
// // //                   color: Color(0xFF7EF2E6),
// // //                   size: 27,
// // //                 ),
// // //               ),

// // //               const SizedBox(width: 14),

// // //               const Expanded(
// // //                 child: Column(
// // //                   crossAxisAlignment:
// // //                       CrossAxisAlignment.start,
// // //                   children: [
// // //                     Row(
// // //                       children: [
// // //                         Text(
// // //                           'Smart Assistant',
// // //                           style: TextStyle(
// // //                             color: Colors.white,
// // //                             fontSize: 15,
// // //                             fontWeight:
// // //                                 FontWeight.w900,
// // //                           ),
// // //                         ),
// // //                         SizedBox(width: 7),
// // //                         _AssistantOnlineDot(),
// // //                       ],
// // //                     ),
// // //                     SizedBox(height: 4),
// // //                     Text(
// // //                       'Questions about the app, reports or structural damage? Ask here.',
// // //                       style: TextStyle(
// // //                         color: Color(0xFFBFD1DE),
// // //                         fontSize: 10.5,
// // //                         height: 1.4,
// // //                       ),
// // //                     ),
// // //                   ],
// // //                 ),
// // //               ),

// // //               const SizedBox(width: 10),

// // //               Container(
// // //                 width: 38,
// // //                 height: 38,
// // //                 decoration: BoxDecoration(
// // //                   color: Colors.white
// // //                       .withValues(alpha: 0.09),
// // //                   shape: BoxShape.circle,
// // //                 ),
// // //                 child: const Icon(
// // //                   Icons.arrow_forward_rounded,
// // //                   color: Colors.white,
// // //                   size: 19,
// // //                 ),
// // //               ),
// // //             ],
// // //           ),
// // //         ),
// // //       ),
// // //     );
// // //   }

// // //   Widget _buildSafetyFooter() {
// // //     return const Row(
// // //       mainAxisAlignment: MainAxisAlignment.center,
// // //       children: [
// // //         Icon(
// // //           Icons.verified_user_outlined,
// // //           size: 13,
// // //           color: Color(0xFF94A3B8),
// // //         ),
// // //         SizedBox(width: 5),
// // //         Flexible(
// // //           child: Text(
// // //             'AI-assisted reporting • Professional inspection may still be required',
// // //             textAlign: TextAlign.center,
// // //             style: TextStyle(
// // //               color: Color(0xFF94A3B8),
// // //               fontSize: 9,
// // //               fontWeight: FontWeight.w600,
// // //             ),
// // //           ),
// // //         ),
// // //       ],
// // //     );
// // //   }
// // // }

// // // // ===========================================================
// // // // NAVIGATION ITEM
// // // // ===========================================================

// // // class _NavigationItem extends StatelessWidget {
// // //   final IconData icon;
// // //   final String title;
// // //   final String subtitle;
// // //   final Color color;
// // //   final Color background;
// // //   final VoidCallback onTap;

// // //   const _NavigationItem({
// // //     required this.icon,
// // //     required this.title,
// // //     required this.subtitle,
// // //     required this.color,
// // //     required this.background,
// // //     required this.onTap,
// // //   });

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Material(
// // //       color: Colors.transparent,
// // //       child: InkWell(
// // //         onTap: onTap,
// // //         borderRadius: BorderRadius.circular(17),
// // //         child: Padding(
// // //           padding: const EdgeInsets.symmetric(
// // //             vertical: 12,
// // //             horizontal: 4,
// // //           ),
// // //           child: Column(
// // //             children: [
// // //               Container(
// // //                 width: 40,
// // //                 height: 40,
// // //                 decoration: BoxDecoration(
// // //                   color: background,
// // //                   borderRadius:
// // //                       BorderRadius.circular(13),
// // //                 ),
// // //                 child: Icon(
// // //                   icon,
// // //                   color: color,
// // //                   size: 20,
// // //                 ),
// // //               ),

// // //               const SizedBox(height: 8),

// // //               Text(
// // //                 title,
// // //                 maxLines: 1,
// // //                 overflow: TextOverflow.ellipsis,
// // //                 style: const TextStyle(
// // //                   color: _UserHomeScreenState._dark,
// // //                   fontSize: 11,
// // //                   fontWeight: FontWeight.w900,
// // //                 ),
// // //               ),

// // //               const SizedBox(height: 2),

// // //               Text(
// // //                 subtitle,
// // //                 maxLines: 1,
// // //                 overflow: TextOverflow.ellipsis,
// // //                 style: const TextStyle(
// // //                   color: _UserHomeScreenState._muted,
// // //                   fontSize: 8.5,
// // //                   fontWeight: FontWeight.w600,
// // //                 ),
// // //               ),
// // //             ],
// // //           ),
// // //         ),
// // //       ),
// // //     );
// // //   }
// // // }

// // // // ===========================================================
// // // // HEADER BUTTON
// // // // ===========================================================

// // // class _HeaderButton extends StatelessWidget {
// // //   final String tooltip;
// // //   final VoidCallback? onTap;
// // //   final Widget child;

// // //   const _HeaderButton({
// // //     required this.tooltip,
// // //     required this.onTap,
// // //     required this.child,
// // //   });

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Tooltip(
// // //       message: tooltip,
// // //       child: Material(
// // //         color: Colors.white,
// // //         borderRadius: BorderRadius.circular(14),
// // //         child: InkWell(
// // //           onTap: onTap,
// // //           borderRadius: BorderRadius.circular(14),
// // //           child: Container(
// // //             width: 43,
// // //             height: 43,
// // //             alignment: Alignment.center,
// // //             decoration: BoxDecoration(
// // //               borderRadius:
// // //                   BorderRadius.circular(14),
// // //               border: Border.all(
// // //                 color: const Color(0xFFE3E9F0),
// // //               ),
// // //               boxShadow: [
// // //                 BoxShadow(
// // //                   color: const Color(0xFF0F172A)
// // //                       .withValues(alpha: 0.035),
// // //                   blurRadius: 10,
// // //                   offset: const Offset(0, 4),
// // //                 ),
// // //               ],
// // //             ),
// // //             child: child,
// // //           ),
// // //         ),
// // //       ),
// // //     );
// // //   }
// // // }

// // // // ===========================================================
// // // // NOTIFICATIONS
// // // // ===========================================================

// // // class _NotificationButton extends StatelessWidget {
// // //   final int count;
// // //   final VoidCallback onTap;

// // //   const _NotificationButton({
// // //     required this.count,
// // //     required this.onTap,
// // //   });

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Stack(
// // //       clipBehavior: Clip.none,
// // //       children: [
// // //         _HeaderButton(
// // //           tooltip: 'Notifications',
// // //           onTap: onTap,
// // //           child: const Icon(
// // //             Icons.notifications_none_rounded,
// // //             color: Color(0xFF475569),
// // //             size: 21,
// // //           ),
// // //         ),

// // //         if (count > 0)
// // //           Positioned(
// // //             right: -4,
// // //             top: -5,
// // //             child: Container(
// // //               constraints: const BoxConstraints(
// // //                 minWidth: 19,
// // //                 minHeight: 19,
// // //               ),
// // //               padding: const EdgeInsets.symmetric(
// // //                 horizontal: 5,
// // //               ),
// // //               alignment: Alignment.center,
// // //               decoration: BoxDecoration(
// // //                 color: const Color(0xFFEF4444),
// // //                 borderRadius:
// // //                     BorderRadius.circular(20),
// // //                 border: Border.all(
// // //                   color:
// // //                       _UserHomeScreenState._background,
// // //                   width: 2,
// // //                 ),
// // //               ),
// // //               child: Text(
// // //                 count > 99 ? '99+' : '$count',
// // //                 style: const TextStyle(
// // //                   color: Colors.white,
// // //                   fontSize: 8,
// // //                   fontWeight: FontWeight.w900,
// // //                 ),
// // //               ),
// // //             ),
// // //           ),
// // //       ],
// // //     );
// // //   }
// // // }

// // // // ===========================================================
// // // // SMALL HERO COMPONENTS
// // // // ===========================================================

// // // class _StatusDot extends StatelessWidget {
// // //   const _StatusDot();

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Container(
// // //       width: 7,
// // //       height: 7,
// // //       decoration: BoxDecoration(
// // //         color: const Color(0xFF5EEAD4),
// // //         shape: BoxShape.circle,
// // //         boxShadow: [
// // //           BoxShadow(
// // //             color: const Color(0xFF5EEAD4)
// // //                 .withValues(alpha: 0.8),
// // //             blurRadius: 7,
// // //           ),
// // //         ],
// // //       ),
// // //     );
// // //   }
// // // }

// // // class _ScanButtonIcon extends StatelessWidget {
// // //   const _ScanButtonIcon();

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Container(
// // //       width: 38,
// // //       height: 38,
// // //       decoration: BoxDecoration(
// // //         gradient: const LinearGradient(
// // //           begin: Alignment.topLeft,
// // //           end: Alignment.bottomRight,
// // //           colors: [
// // //             Color(0xFF0B6E75),
// // //             Color(0xFF13A8A5),
// // //           ],
// // //         ),
// // //         borderRadius: BorderRadius.circular(12),
// // //       ),
// // //       child: const Icon(
// // //         Icons.document_scanner_outlined,
// // //         color: Colors.white,
// // //         size: 20,
// // //       ),
// // //     );
// // //   }
// // // }

// // // class _MiniFeature extends StatelessWidget {
// // //   final IconData icon;
// // //   final String text;

// // //   const _MiniFeature({
// // //     required this.icon,
// // //     required this.text,
// // //   });

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Row(
// // //       mainAxisSize: MainAxisSize.min,
// // //       children: [
// // //         Icon(
// // //           icon,
// // //           color: const Color(0xFF8EE7DF),
// // //           size: 13,
// // //         ),
// // //         const SizedBox(width: 5),
// // //         Text(
// // //           text,
// // //           style: const TextStyle(
// // //             color: Color(0xFFC9DDE4),
// // //             fontSize: 9,
// // //             fontWeight: FontWeight.w700,
// // //           ),
// // //         ),
// // //       ],
// // //     );
// // //   }
// // // }

// // // class _AssistantOnlineDot extends StatelessWidget {
// // //   const _AssistantOnlineDot();

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Container(
// // //       width: 7,
// // //       height: 7,
// // //       decoration: const BoxDecoration(
// // //         color: Color(0xFF5EEAD4),
// // //         shape: BoxShape.circle,
// // //       ),
// // //     );
// // //   }
// // // }

// // // class _DialogIcon extends StatelessWidget {
// // //   const _DialogIcon();

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Container(
// // //       width: 42,
// // //       height: 42,
// // //       decoration: BoxDecoration(
// // //         color: const Color(0xFFFEE2E2),
// // //         borderRadius: BorderRadius.circular(13),
// // //       ),
// // //       child: const Icon(
// // //         Icons.logout_rounded,
// // //         color: Color(0xFFEF4444),
// // //         size: 21,
// // //       ),
// // //     );
// // //   }
// // // }





// // import 'package:flutter/material.dart';

// // import '../services/auth_service.dart';
// // import '../services/api_service.dart';
// // import '../services/session_service.dart';

// // import 'chatbot_screen.dart';
// // import 'notifications_screen.dart';

// // class UserHomeScreen extends StatefulWidget {
// //   const UserHomeScreen({super.key});

// //   @override
// //   State<UserHomeScreen> createState() => _UserHomeScreenState();
// // }

// // class _UserHomeScreenState extends State<UserHomeScreen> {
// //   static const Color _navy = Color(0xFF0B2545);
// //   static const Color _blue = Color(0xFF155E8A);
// //   static const Color _teal = Color(0xFF0EA5A4);
// //   static const Color _dark = Color(0xFF0F172A);
// //   static const Color _muted = Color(0xFF64748B);
// //   static const Color _background = Color(0xFFF4F7FB);

// //   String _fullName = 'User';
// //   String _address = '';
// //   String _buildingType = '';

// //   bool _isLoadingProfile = true;
// //   bool _isLoggingOut = false;
// //   int _unreadNotifications = 0;

// //   @override
// //   void initState() {
// //     super.initState();
// //     _loadProfile();
// //     _loadUnreadNotifications();
// //   }

// //   Future<void> _loadProfile() async {
// //     final fullName = await SessionService.getFullName();
// //     final address = await SessionService.getAddress();
// //     final buildingType = await SessionService.getBuildingType();

// //     if (!mounted) return;

// //     setState(() {
// //       _fullName = fullName?.trim().isNotEmpty == true
// //           ? fullName!
// //           : 'User';

// //       _address = address ?? '';
// //       _buildingType = buildingType ?? '';
// //       _isLoadingProfile = false;
// //     });
// //   }

// //   Future<void> _loadUnreadNotifications() async {
// //     try {
// //       final count =
// //           await ApiService.getUnreadNotificationCount();

// //       if (!mounted) return;

// //       setState(() {
// //         _unreadNotifications = count;
// //       });
// //     } catch (_) {
// //       // Keep dashboard usable if count cannot be loaded.
// //     }
// //   }

// //   Future<void> _refreshDashboard() async {
// //     await Future.wait([
// //       _loadProfile(),
// //       _loadUnreadNotifications(),
// //     ]);
// //   }

// //   Future<void> _openNotifications() async {
// //     await Navigator.push(
// //       context,
// //       MaterialPageRoute(
// //         builder: (_) => const NotificationsScreen(),
// //       ),
// //     );

// //     if (!mounted) return;

// //     await _loadUnreadNotifications();
// //   }

// //   Future<void> _openChatbot() async {
// //     await Navigator.push(
// //       context,
// //       MaterialPageRoute(
// //         builder: (_) => const ChatbotScreen(),
// //       ),
// //     );
// //   }

// //   Future<void> _logout() async {
// //     if (_isLoggingOut) return;

// //     final shouldLogout = await showDialog<bool>(
// //       context: context,
// //       builder: (dialogContext) {
// //         return AlertDialog(
// //           backgroundColor: Colors.white,
// //           shape: RoundedRectangleBorder(
// //             borderRadius: BorderRadius.circular(26),
// //           ),
// //           titlePadding:
// //               const EdgeInsets.fromLTRB(24, 24, 24, 0),
// //           contentPadding:
// //               const EdgeInsets.fromLTRB(24, 14, 24, 0),
// //           actionsPadding:
// //               const EdgeInsets.fromLTRB(16, 12, 16, 16),
// //           title: const Row(
// //             children: [
// //               _DialogIcon(),
// //               SizedBox(width: 13),
// //               Text(
// //                 'Sign Out',
// //                 style: TextStyle(
// //                   color: _dark,
// //                   fontSize: 20,
// //                   fontWeight: FontWeight.w900,
// //                 ),
// //               ),
// //             ],
// //           ),
// //           content: const Text(
// //             'Are you sure you want to sign out of your Smart Damage account?',
// //             style: TextStyle(
// //               color: _muted,
// //               fontSize: 13,
// //               height: 1.5,
// //             ),
// //           ),
// //           actions: [
// //             TextButton(
// //               onPressed: () {
// //                 Navigator.pop(dialogContext, false);
// //               },
// //               child: const Text('Cancel'),
// //             ),
// //             ElevatedButton(
// //               onPressed: () {
// //                 Navigator.pop(dialogContext, true);
// //               },
// //               style: ElevatedButton.styleFrom(
// //                 backgroundColor: const Color(0xFFEF4444),
// //                 foregroundColor: Colors.white,
// //                 elevation: 0,
// //                 shape: RoundedRectangleBorder(
// //                   borderRadius: BorderRadius.circular(12),
// //                 ),
// //               ),
// //               child: const Text(
// //                 'Sign Out',
// //                 style: TextStyle(
// //                   fontWeight: FontWeight.w800,
// //                 ),
// //               ),
// //             ),
// //           ],
// //         );
// //       },
// //     );

// //     if (shouldLogout != true || !mounted) {
// //       return;
// //     }

// //     setState(() {
// //       _isLoggingOut = true;
// //     });

// //     await AuthService.logout();

// //     if (!mounted) return;

// //     Navigator.pushNamedAndRemoveUntil(
// //       context,
// //       '/',
// //       (route) => false,
// //     );
// //   }

// //   String get _firstName {
// //     final value = _fullName.trim();

// //     if (value.isEmpty) {
// //       return 'User';
// //     }

// //     return value.split(' ').first;
// //   }

// //   String get _initial {
// //     final value = _firstName.trim();

// //     if (value.isEmpty) {
// //       return 'U';
// //     }

// //     return value[0].toUpperCase();
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: _background,
// //       body: SafeArea(
// //         child: RefreshIndicator(
// //           onRefresh: _refreshDashboard,
// //           color: _teal,
// //           child: LayoutBuilder(
// //             builder: (context, constraints) {
// //               final horizontalPadding =
// //                   constraints.maxWidth > 700
// //                       ? 32.0
// //                       : 18.0;

// //               return SingleChildScrollView(
// //                 physics:
// //                     const AlwaysScrollableScrollPhysics(),
// //                 padding: EdgeInsets.fromLTRB(
// //                   horizontalPadding,
// //                   14,
// //                   horizontalPadding,
// //                   34,
// //                 ),
// //                 child: Center(
// //                   child: ConstrainedBox(
// //                     constraints:
// //                         const BoxConstraints(maxWidth: 850),
// //                     child: Column(
// //                       crossAxisAlignment:
// //                           CrossAxisAlignment.start,
// //                       children: [
// //                         _buildHeader(),
// //                         const SizedBox(height: 22),

// //                         _buildCommandHero(),
// //                         const SizedBox(height: 18),

// //                         _buildNavigationStrip(),
// //                         const SizedBox(height: 28),

// //                         _buildSectionHeader(
// //                           eyebrow: 'PROPERTY',
// //                           title: 'Your saved location',
// //                           actionText: 'Manage',
// //                           onAction: () {
// //                             Navigator.pushNamed(
// //                               context,
// //                               '/profile',
// //                             );
// //                           },
// //                         ),

// //                         const SizedBox(height: 12),

// //                         _buildPropertyCard(),
// //                         const SizedBox(height: 26),

// //                         _buildAssistantCard(),
// //                         const SizedBox(height: 18),

// //                         _buildSafetyFooter(),
// //                       ],
// //                     ),
// //                   ),
// //                 ),
// //               );
// //             },
// //           ),
// //         ),
// //       ),
// //     );
// //   }

// //   // =========================================================
// //   // HEADER
// //   // =========================================================

// //   Widget _buildHeader() {
// //     return Row(
// //       children: [
// //         Container(
// //           width: 48,
// //           height: 48,
// //           decoration: BoxDecoration(
// //             gradient: const LinearGradient(
// //               begin: Alignment.topLeft,
// //               end: Alignment.bottomRight,
// //               colors: [
// //                 _navy,
// //                 _blue,
// //               ],
// //             ),
// //             borderRadius: BorderRadius.circular(16),
// //             boxShadow: [
// //               BoxShadow(
// //                 color: _navy.withValues(alpha: 0.18),
// //                 blurRadius: 18,
// //                 offset: const Offset(0, 7),
// //               ),
// //             ],
// //           ),
// //           child: const Icon(
// //             Icons.domain_rounded,
// //             color: Colors.white,
// //             size: 25,
// //           ),
// //         ),

// //         const SizedBox(width: 12),

// //         const Expanded(
// //           child: Column(
// //             crossAxisAlignment:
// //                 CrossAxisAlignment.start,
// //             children: [
// //               Text(
// //                 'SMART DAMAGE',
// //                 maxLines: 1,
// //                 overflow: TextOverflow.ellipsis,
// //                 style: TextStyle(
// //                   color: _dark,
// //                   fontSize: 18,
// //                   fontWeight: FontWeight.w900,
// //                   letterSpacing: 0.25,
// //                 ),
// //               ),
// //               SizedBox(height: 2),
// //               Text(
// //                 'Structural intelligence',
// //                 style: TextStyle(
// //                   color: _muted,
// //                   fontSize: 11,
// //                   fontWeight: FontWeight.w600,
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ),

// //         _NotificationButton(
// //           count: _unreadNotifications,
// //           onTap: _openNotifications,
// //         ),

// //         const SizedBox(width: 8),

// //         _HeaderButton(
// //           tooltip: 'Sign Out',
// //           onTap: _isLoggingOut ? null : _logout,
// //           child: _isLoggingOut
// //               ? const SizedBox(
// //                   width: 18,
// //                   height: 18,
// //                   child: CircularProgressIndicator(
// //                     strokeWidth: 2,
// //                     color: _navy,
// //                   ),
// //                 )
// //               : const Icon(
// //                   Icons.logout_rounded,
// //                   color: Color(0xFF475569),
// //                   size: 20,
// //                 ),
// //         ),
// //       ],
// //     );
// //   }

// //   // =========================================================
// //   // HERO
// //   // =========================================================

// //   Widget _buildCommandHero() {
// //     return Container(
// //       width: double.infinity,
// //       decoration: BoxDecoration(
// //         borderRadius: BorderRadius.circular(30),
// //         boxShadow: [
// //           BoxShadow(
// //             color: _navy.withValues(alpha: 0.24),
// //             blurRadius: 32,
// //             offset: const Offset(0, 15),
// //           ),
// //         ],
// //       ),
// //       child: ClipRRect(
// //         borderRadius: BorderRadius.circular(30),
// //         child: Container(
// //           decoration: const BoxDecoration(
// //             gradient: LinearGradient(
// //               begin: Alignment.topLeft,
// //               end: Alignment.bottomRight,
// //               colors: [
// //                 Color(0xFF071E3D),
// //                 Color(0xFF124E78),
// //                 Color(0xFF0B8C8F),
// //               ],
// //               stops: [
// //                 0.0,
// //                 0.55,
// //                 1.0,
// //               ],
// //             ),
// //           ),
// //           child: Stack(
// //             children: [
// //               Positioned(
// //                 right: -70,
// //                 top: -80,
// //                 child: Container(
// //                   width: 230,
// //                   height: 230,
// //                   decoration: BoxDecoration(
// //                     shape: BoxShape.circle,
// //                     color: Colors.white
// //                         .withValues(alpha: 0.06),
// //                   ),
// //                 ),
// //               ),

// //               Positioned(
// //                 right: -30,
// //                 bottom: -70,
// //                 child: Container(
// //                   width: 180,
// //                   height: 180,
// //                   decoration: BoxDecoration(
// //                     shape: BoxShape.circle,
// //                     color: const Color(0xFF5EEAD4)
// //                         .withValues(alpha: 0.08),
// //                   ),
// //                 ),
// //               ),

// //               Positioned(
// //                 right: 12,
// //                 bottom: 48,
// //                 child: Icon(
// //                   Icons.apartment_rounded,
// //                   size: 128,
// //                   color: Colors.white
// //                       .withValues(alpha: 0.045),
// //                 ),
// //               ),

// //               Padding(
// //                 padding: const EdgeInsets.all(22),
// //                 child: _isLoadingProfile
// //                     ? const SizedBox(
// //                         height: 255,
// //                         child: Center(
// //                           child:
// //                               CircularProgressIndicator(
// //                             color: Colors.white,
// //                           ),
// //                         ),
// //                       )
// //                     : Column(
// //                         crossAxisAlignment:
// //                             CrossAxisAlignment.start,
// //                         children: [
// //                           Row(
// //                             children: [
// //                               Container(
// //                                 width: 44,
// //                                 height: 44,
// //                                 alignment:
// //                                     Alignment.center,
// //                                 decoration:
// //                                     BoxDecoration(
// //                                   color: Colors.white
// //                                       .withValues(
// //                                           alpha: 0.12),
// //                                   shape:
// //                                       BoxShape.circle,
// //                                   border: Border.all(
// //                                     color: Colors.white
// //                                         .withValues(
// //                                             alpha: 0.14),
// //                                   ),
// //                                 ),
// //                                 child: Text(
// //                                   _initial,
// //                                   style:
// //                                       const TextStyle(
// //                                     color: Colors.white,
// //                                     fontSize: 17,
// //                                     fontWeight:
// //                                         FontWeight.w900,
// //                                   ),
// //                                 ),
// //                               ),

// //                               const SizedBox(width: 11),

// //                               Expanded(
// //                                 child: Column(
// //                                   crossAxisAlignment:
// //                                       CrossAxisAlignment
// //                                           .start,
// //                                   children: [
// //                                     const Text(
// //                                       'WELCOME BACK',
// //                                       style: TextStyle(
// //                                         color: Color(
// //                                             0xFF9DDDD9),
// //                                         fontSize: 9,
// //                                         fontWeight:
// //                                             FontWeight
// //                                                 .w900,
// //                                         letterSpacing:
// //                                             1.2,
// //                                       ),
// //                                     ),
// //                                     const SizedBox(
// //                                         height: 2),
// //                                     Text(
// //                                       _firstName,
// //                                       style:
// //                                           const TextStyle(
// //                                         color:
// //                                             Colors.white,
// //                                         fontSize: 15,
// //                                         fontWeight:
// //                                             FontWeight
// //                                                 .w800,
// //                                       ),
// //                                     ),
// //                                   ],
// //                                 ),
// //                               ),

// //                               Container(
// //                                 padding:
// //                                     const EdgeInsets
// //                                         .symmetric(
// //                                   horizontal: 10,
// //                                   vertical: 7,
// //                                 ),
// //                                 decoration:
// //                                     BoxDecoration(
// //                                   color: const Color(
// //                                           0xFF5EEAD4)
// //                                       .withValues(
// //                                           alpha: 0.12),
// //                                   borderRadius:
// //                                       BorderRadius
// //                                           .circular(50),
// //                                   border: Border.all(
// //                                     color: const Color(
// //                                             0xFF5EEAD4)
// //                                         .withValues(
// //                                             alpha: 0.2),
// //                                   ),
// //                                 ),
// //                                 child: const Row(
// //                                   mainAxisSize:
// //                                       MainAxisSize.min,
// //                                   children: [
// //                                     _StatusDot(),
// //                                     SizedBox(width: 6),
// //                                     Text(
// //                                       'READY',
// //                                       style: TextStyle(
// //                                         color: Color(
// //                                             0xFFB9FFF5),
// //                                         fontSize: 9,
// //                                         fontWeight:
// //                                             FontWeight
// //                                                 .w900,
// //                                         letterSpacing:
// //                                             0.7,
// //                                       ),
// //                                     ),
// //                                   ],
// //                                 ),
// //                               ),
// //                             ],
// //                           ),

// //                           const SizedBox(height: 24),

// //                           const Text(
// //                             'See damage.\nReport it smarter.',
// //                             style: TextStyle(
// //                               color: Colors.white,
// //                               fontSize: 29,
// //                               height: 1.06,
// //                               fontWeight:
// //                                   FontWeight.w900,
// //                               letterSpacing: -0.8,
// //                             ),
// //                           ),

// //                           const SizedBox(height: 11),

// //                           const SizedBox(
// //                             width: 360,
// //                             child: Text(
// //                               'Capture visible structural damage and let the system assist with crack detection, priority and tracking.',
// //                               style: TextStyle(
// //                                 color:
// //                                     Color(0xFFD4E5EC),
// //                                 fontSize: 12.5,
// //                                 height: 1.5,
// //                                 fontWeight:
// //                                     FontWeight.w500,
// //                               ),
// //                             ),
// //                           ),

// //                           const SizedBox(height: 22),

// //                           Material(
// //                             color: Colors.transparent,
// //                             child: InkWell(
// //                               onTap: () {
// //                                 Navigator.pushNamed(
// //                                   context,
// //                                   '/report',
// //                                 );
// //                               },
// //                               borderRadius:
// //                                   BorderRadius.circular(
// //                                       18),
// //                               child: Ink(
// //                                 height: 58,
// //                                 padding:
// //                                     const EdgeInsets
// //                                         .symmetric(
// //                                   horizontal: 16,
// //                                 ),
// //                                 decoration:
// //                                     BoxDecoration(
// //                                   color: Colors.white,
// //                                   borderRadius:
// //                                       BorderRadius
// //                                           .circular(18),
// //                                   boxShadow: [
// //                                     BoxShadow(
// //                                       color: Colors.black
// //                                           .withValues(
// //                                               alpha:
// //                                                   0.12),
// //                                       blurRadius: 20,
// //                                       offset:
// //                                           const Offset(
// //                                               0, 8),
// //                                     ),
// //                                   ],
// //                                 ),
// //                                 child: const Row(
// //                                   children: [
// //                                     _ScanButtonIcon(),
// //                                     SizedBox(width: 12),

// //                                     Expanded(
// //                                       child: Column(
// //                                         mainAxisAlignment:
// //                                             MainAxisAlignment
// //                                                 .center,
// //                                         crossAxisAlignment:
// //                                             CrossAxisAlignment
// //                                                 .start,
// //                                         children: [
// //                                           Text(
// //                                             'REPORT DAMAGE',
// //                                             style:
// //                                                 TextStyle(
// //                                               color:
// //                                                   _dark,
// //                                               fontSize:
// //                                                   13,
// //                                               fontWeight:
// //                                                   FontWeight
// //                                                       .w900,
// //                                               letterSpacing:
// //                                                   0.35,
// //                                             ),
// //                                           ),
// //                                           SizedBox(
// //                                               height: 2),
// //                                           Text(
// //                                             'Start AI-assisted assessment',
// //                                             style:
// //                                                 TextStyle(
// //                                               color:
// //                                                   _muted,
// //                                               fontSize:
// //                                                   9.5,
// //                                               fontWeight:
// //                                                   FontWeight
// //                                                       .w600,
// //                                             ),
// //                                           ),
// //                                         ],
// //                                       ),
// //                                     ),

// //                                     Icon(
// //                                       Icons
// //                                           .arrow_forward_rounded,
// //                                       color: _teal,
// //                                       size: 22,
// //                                     ),
// //                                   ],
// //                                 ),
// //                               ),
// //                             ),
// //                           ),

// //                           const SizedBox(height: 15),

// //                           const Row(
// //                             children: [
// //                               _MiniFeature(
// //                                 icon: Icons
// //                                     .psychology_alt_outlined,
// //                                 text: 'AI Detection',
// //                               ),
// //                               SizedBox(width: 16),
// //                               _MiniFeature(
// //                                 icon: Icons
// //                                     .my_location_rounded,
// //                                 text: 'GPS',
// //                               ),
// //                               SizedBox(width: 16),
// //                               _MiniFeature(
// //                                 icon: Icons
// //                                     .shield_outlined,
// //                                 text: 'Tracked',
// //                               ),
// //                             ],
// //                           ),
// //                         ],
// //                       ),
// //               ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }

// //   // =========================================================
// //   // MAIN NAVIGATION
// //   // =========================================================

// //   Widget _buildNavigationStrip() {
// //     return Container(
// //       padding: const EdgeInsets.all(7),
// //       decoration: BoxDecoration(
// //         color: Colors.white,
// //         borderRadius: BorderRadius.circular(23),
// //         border: Border.all(
// //           color: const Color(0xFFE4EAF1),
// //         ),
// //         boxShadow: [
// //           BoxShadow(
// //             color:
// //                 _dark.withValues(alpha: 0.055),
// //             blurRadius: 24,
// //             offset: const Offset(0, 8),
// //           ),
// //         ],
// //       ),
// //       child: Row(
// //         children: [
// //           Expanded(
// //             child: _NavigationItem(
// //               icon: Icons
// //                   .assignment_outlined,
// //               title: 'Reports',
// //               subtitle: 'Track',
// //               color: const Color(0xFF2563EB),
// //               background:
// //                   const Color(0xFFEFF6FF),
// //               onTap: () {
// //                 Navigator.pushNamed(
// //                   context,
// //                   '/my-reports',
// //                 );
// //               },
// //             ),
// //           ),

// //           Container(
// //             width: 1,
// //             height: 52,
// //             color: const Color(0xFFE8EDF3),
// //           ),

// //           Expanded(
// //             child: _NavigationItem(
// //               icon:
// //                   Icons.home_work_outlined,
// //               title: 'Property',
// //               subtitle: 'Manage',
// //               color: const Color(0xFF7C3AED),
// //               background:
// //                   const Color(0xFFF5F3FF),
// //               onTap: () {
// //                 Navigator.pushNamed(
// //                   context,
// //                   '/profile',
// //                 );
// //               },
// //             ),
// //           ),

// //           Container(
// //             width: 1,
// //             height: 52,
// //             color: const Color(0xFFE8EDF3),
// //           ),

// //           Expanded(
// //             child: _NavigationItem(
// //               icon:
// //                   Icons.auto_awesome_rounded,
// //               title: 'Assistant',
// //               subtitle: 'Ask AI',
// //               color: _teal,
// //               background:
// //                   const Color(0xFFECFDFB),
// //               onTap: _openChatbot,
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   // =========================================================
// //   // SECTION HEADER
// //   // =========================================================

// //   Widget _buildSectionHeader({
// //     required String eyebrow,
// //     required String title,
// //     required String actionText,
// //     required VoidCallback onAction,
// //   }) {
// //     return Row(
// //       crossAxisAlignment:
// //           CrossAxisAlignment.end,
// //       children: [
// //         Expanded(
// //           child: Column(
// //             crossAxisAlignment:
// //                 CrossAxisAlignment.start,
// //             children: [
// //               Text(
// //                 eyebrow,
// //                 style: const TextStyle(
// //                   color: _teal,
// //                   fontSize: 9.5,
// //                   fontWeight: FontWeight.w900,
// //                   letterSpacing: 1.3,
// //                 ),
// //               ),
// //               const SizedBox(height: 4),
// //               Text(
// //                 title,
// //                 style: const TextStyle(
// //                   color: _dark,
// //                   fontSize: 20,
// //                   fontWeight: FontWeight.w900,
// //                   letterSpacing: -0.35,
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ),

// //         TextButton(
// //           onPressed: onAction,
// //           style: TextButton.styleFrom(
// //             foregroundColor: _teal,
// //             padding: const EdgeInsets.symmetric(
// //               horizontal: 8,
// //               vertical: 6,
// //             ),
// //           ),
// //           child: Row(
// //             children: [
// //               Text(
// //                 actionText,
// //                 style: const TextStyle(
// //                   fontSize: 11,
// //                   fontWeight: FontWeight.w800,
// //                 ),
// //               ),
// //               const SizedBox(width: 3),
// //               const Icon(
// //                 Icons.arrow_forward_rounded,
// //                 size: 15,
// //               ),
// //             ],
// //           ),
// //         ),
// //       ],
// //     );
// //   }

// //   // =========================================================
// //   // PROPERTY
// //   // =========================================================

// //   Widget _buildPropertyCard() {
// //     return Container(
// //       width: double.infinity,
// //       decoration: BoxDecoration(
// //         color: Colors.white,
// //         borderRadius: BorderRadius.circular(25),
// //         border: Border.all(
// //           color: const Color(0xFFE4EAF1),
// //         ),
// //         boxShadow: [
// //           BoxShadow(
// //             color:
// //                 _dark.withValues(alpha: 0.05),
// //             blurRadius: 24,
// //             offset: const Offset(0, 9),
// //           ),
// //         ],
// //       ),
// //       child: _isLoadingProfile
// //           ? const Padding(
// //               padding: EdgeInsets.all(24),
// //               child: LinearProgressIndicator(),
// //             )
// //           : Column(
// //               children: [
// //                 Padding(
// //                   padding: const EdgeInsets.all(18),
// //                   child: Row(
// //                     crossAxisAlignment:
// //                         CrossAxisAlignment.start,
// //                     children: [
// //                       Container(
// //                         width: 64,
// //                         height: 64,
// //                         decoration: BoxDecoration(
// //                           gradient:
// //                               const LinearGradient(
// //                             begin:
// //                                 Alignment.topLeft,
// //                             end:
// //                                 Alignment.bottomRight,
// //                             colors: [
// //                               Color(0xFFDDF9F6),
// //                               Color(0xFFEDF9FF),
// //                             ],
// //                           ),
// //                           borderRadius:
// //                               BorderRadius.circular(
// //                                   19),
// //                         ),
// //                         child: const Icon(
// //                           Icons
// //                               .apartment_rounded,
// //                           color: _teal,
// //                           size: 30,
// //                         ),
// //                       ),

// //                       const SizedBox(width: 15),

// //                       Expanded(
// //                         child: Column(
// //                           crossAxisAlignment:
// //                               CrossAxisAlignment
// //                                   .start,
// //                           children: [
// //                             Row(
// //                               children: [
// //                                 Expanded(
// //                                   child: Text(
// //                                     _buildingType
// //                                             .isNotEmpty
// //                                         ? _buildingType
// //                                         : 'Saved Property',
// //                                     style:
// //                                         const TextStyle(
// //                                       color: _dark,
// //                                       fontSize: 17,
// //                                       fontWeight:
// //                                           FontWeight
// //                                               .w900,
// //                                     ),
// //                                   ),
// //                                 ),

// //                                 Container(
// //                                   padding:
// //                                       const EdgeInsets
// //                                           .symmetric(
// //                                     horizontal: 9,
// //                                     vertical: 5,
// //                                   ),
// //                                   decoration:
// //                                       BoxDecoration(
// //                                     color: const Color(
// //                                         0xFFECFDF5),
// //                                     borderRadius:
// //                                         BorderRadius
// //                                             .circular(
// //                                                 30),
// //                                   ),
// //                                   child: const Row(
// //                                     mainAxisSize:
// //                                         MainAxisSize
// //                                             .min,
// //                                     children: [
// //                                       Icon(
// //                                         Icons
// //                                             .check_circle_rounded,
// //                                         size: 11,
// //                                         color: Color(
// //                                             0xFF059669),
// //                                       ),
// //                                       SizedBox(
// //                                           width: 4),
// //                                       Text(
// //                                         'SAVED',
// //                                         style:
// //                                             TextStyle(
// //                                           color: Color(
// //                                               0xFF047857),
// //                                           fontSize: 8,
// //                                           fontWeight:
// //                                               FontWeight
// //                                                   .w900,
// //                                           letterSpacing:
// //                                               0.5,
// //                                         ),
// //                                       ),
// //                                     ],
// //                                   ),
// //                                 ),
// //                               ],
// //                             ),

// //                             const SizedBox(height: 8),

// //                             Row(
// //                               crossAxisAlignment:
// //                                   CrossAxisAlignment
// //                                       .start,
// //                               children: [
// //                                 const Icon(
// //                                   Icons
// //                                       .location_on_outlined,
// //                                   size: 16,
// //                                   color: Color(
// //                                       0xFF94A3B8),
// //                                 ),
// //                                 const SizedBox(
// //                                     width: 5),
// //                                 Expanded(
// //                                   child: Text(
// //                                     _address.isNotEmpty
// //                                         ? _address
// //                                         : 'No address available.',
// //                                     style:
// //                                         const TextStyle(
// //                                       color: _muted,
// //                                       fontSize: 12,
// //                                       height: 1.4,
// //                                     ),
// //                                   ),
// //                                 ),
// //                               ],
// //                             ),
// //                           ],
// //                         ),
// //                       ),
// //                     ],
// //                   ),
// //                 ),

// //                 Container(
// //                   height: 1,
// //                   margin: const EdgeInsets.symmetric(
// //                     horizontal: 18,
// //                   ),
// //                   color: const Color(0xFFEEF2F6),
// //                 ),

// //                 InkWell(
// //                   onTap: () {
// //                     Navigator.pushNamed(
// //                       context,
// //                       '/profile',
// //                     );
// //                   },
// //                   borderRadius:
// //                       const BorderRadius.vertical(
// //                     bottom: Radius.circular(25),
// //                   ),
// //                   child: const Padding(
// //                     padding: EdgeInsets.fromLTRB(
// //                       18,
// //                       13,
// //                       18,
// //                       14,
// //                     ),
// //                     child: Row(
// //                       children: [
// //                         Icon(
// //                           Icons
// //                               .settings_outlined,
// //                           color: _muted,
// //                           size: 17,
// //                         ),
// //                         SizedBox(width: 7),
// //                         Expanded(
// //                           child: Text(
// //                             'Property details',
// //                             style: TextStyle(
// //                               color: _muted,
// //                               fontSize: 11,
// //                               fontWeight:
// //                                   FontWeight.w700,
// //                             ),
// //                           ),
// //                         ),
// //                         Text(
// //                           'View & manage',
// //                           style: TextStyle(
// //                             color: _teal,
// //                             fontSize: 11,
// //                             fontWeight:
// //                                 FontWeight.w800,
// //                           ),
// //                         ),
// //                         SizedBox(width: 5),
// //                         Icon(
// //                           Icons
// //                               .arrow_forward_ios_rounded,
// //                           color: _teal,
// //                           size: 12,
// //                         ),
// //                       ],
// //                     ),
// //                   ),
// //                 ),
// //               ],
// //             ),
// //     );
// //   }

// //   // =========================================================
// //   // ASSISTANT
// //   // =========================================================

// //   Widget _buildAssistantCard() {
// //     return Align(
// //       alignment: Alignment.centerRight,
// //       child: Material(
// //         color: Colors.transparent,
// //         child: InkWell(
// //           onTap: _openChatbot,
// //           borderRadius: BorderRadius.circular(22),
// //           child: Ink(
// //             height: 72,
// //             padding: const EdgeInsets.symmetric(
// //               horizontal: 22,
// //             ),
// //             decoration: BoxDecoration(
// //               color: _navy,
// //               borderRadius: BorderRadius.circular(22),
// //               boxShadow: [
// //                 BoxShadow(
// //                   color: _navy.withValues(alpha: 0.20),
// //                   blurRadius: 22,
// //                   offset: const Offset(0, 9),
// //                 ),
// //               ],
// //             ),
// //             child: const Row(
// //               mainAxisSize: MainAxisSize.min,
// //               children: [
// //                 Icon(
// //                   Icons.auto_awesome_rounded,
// //                   color: Colors.white,
// //                   size: 24,
// //                 ),
// //                 SizedBox(width: 10),
// //                 Text(
// //                   'AI Assistant',
// //                   style: TextStyle(
// //                     color: Colors.white,
// //                     fontSize: 15,
// //                     fontWeight: FontWeight.w900,
// //                     letterSpacing: 0.1,
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ),
// //         ),
// //       ),
// //     );
// //   }

// //   Widget _buildSafetyFooter() {
// //     return const Row(
// //       mainAxisAlignment: MainAxisAlignment.center,
// //       children: [
// //         Icon(
// //           Icons.verified_user_outlined,
// //           size: 13,
// //           color: Color(0xFF94A3B8),
// //         ),
// //         SizedBox(width: 5),
// //         Flexible(
// //           child: Text(
// //             'AI-assisted reporting • Professional inspection may still be required',
// //             textAlign: TextAlign.center,
// //             style: TextStyle(
// //               color: Color(0xFF94A3B8),
// //               fontSize: 9,
// //               fontWeight: FontWeight.w600,
// //             ),
// //           ),
// //         ),
// //       ],
// //     );
// //   }
// // }

// // // ===========================================================
// // // NAVIGATION ITEM
// // // ===========================================================

// // class _NavigationItem extends StatelessWidget {
// //   final IconData icon;
// //   final String title;
// //   final String subtitle;
// //   final Color color;
// //   final Color background;
// //   final VoidCallback onTap;

// //   const _NavigationItem({
// //     required this.icon,
// //     required this.title,
// //     required this.subtitle,
// //     required this.color,
// //     required this.background,
// //     required this.onTap,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return Material(
// //       color: Colors.transparent,
// //       child: InkWell(
// //         onTap: onTap,
// //         borderRadius: BorderRadius.circular(17),
// //         child: Padding(
// //           padding: const EdgeInsets.symmetric(
// //             vertical: 12,
// //             horizontal: 4,
// //           ),
// //           child: Column(
// //             children: [
// //               Container(
// //                 width: 40,
// //                 height: 40,
// //                 decoration: BoxDecoration(
// //                   color: background,
// //                   borderRadius:
// //                       BorderRadius.circular(13),
// //                 ),
// //                 child: Icon(
// //                   icon,
// //                   color: color,
// //                   size: 20,
// //                 ),
// //               ),

// //               const SizedBox(height: 8),

// //               Text(
// //                 title,
// //                 maxLines: 1,
// //                 overflow: TextOverflow.ellipsis,
// //                 style: const TextStyle(
// //                   color: _UserHomeScreenState._dark,
// //                   fontSize: 11,
// //                   fontWeight: FontWeight.w900,
// //                 ),
// //               ),

// //               const SizedBox(height: 2),

// //               Text(
// //                 subtitle,
// //                 maxLines: 1,
// //                 overflow: TextOverflow.ellipsis,
// //                 style: const TextStyle(
// //                   color: _UserHomeScreenState._muted,
// //                   fontSize: 8.5,
// //                   fontWeight: FontWeight.w600,
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }

// // // ===========================================================
// // // HEADER BUTTON
// // // ===========================================================

// // class _HeaderButton extends StatelessWidget {
// //   final String tooltip;
// //   final VoidCallback? onTap;
// //   final Widget child;

// //   const _HeaderButton({
// //     required this.tooltip,
// //     required this.onTap,
// //     required this.child,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return Tooltip(
// //       message: tooltip,
// //       child: Material(
// //         color: Colors.white,
// //         borderRadius: BorderRadius.circular(14),
// //         child: InkWell(
// //           onTap: onTap,
// //           borderRadius: BorderRadius.circular(14),
// //           child: Container(
// //             width: 43,
// //             height: 43,
// //             alignment: Alignment.center,
// //             decoration: BoxDecoration(
// //               borderRadius:
// //                   BorderRadius.circular(14),
// //               border: Border.all(
// //                 color: const Color(0xFFE3E9F0),
// //               ),
// //               boxShadow: [
// //                 BoxShadow(
// //                   color: const Color(0xFF0F172A)
// //                       .withValues(alpha: 0.035),
// //                   blurRadius: 10,
// //                   offset: const Offset(0, 4),
// //                 ),
// //               ],
// //             ),
// //             child: child,
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }

// // // ===========================================================
// // // NOTIFICATIONS
// // // ===========================================================

// // class _NotificationButton extends StatelessWidget {
// //   final int count;
// //   final VoidCallback onTap;

// //   const _NotificationButton({
// //     required this.count,
// //     required this.onTap,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return Stack(
// //       clipBehavior: Clip.none,
// //       children: [
// //         _HeaderButton(
// //           tooltip: 'Notifications',
// //           onTap: onTap,
// //           child: const Icon(
// //             Icons.notifications_none_rounded,
// //             color: Color(0xFF475569),
// //             size: 21,
// //           ),
// //         ),

// //         if (count > 0)
// //           Positioned(
// //             right: -4,
// //             top: -5,
// //             child: Container(
// //               constraints: const BoxConstraints(
// //                 minWidth: 19,
// //                 minHeight: 19,
// //               ),
// //               padding: const EdgeInsets.symmetric(
// //                 horizontal: 5,
// //               ),
// //               alignment: Alignment.center,
// //               decoration: BoxDecoration(
// //                 color: const Color(0xFFEF4444),
// //                 borderRadius:
// //                     BorderRadius.circular(20),
// //                 border: Border.all(
// //                   color:
// //                       _UserHomeScreenState._background,
// //                   width: 2,
// //                 ),
// //               ),
// //               child: Text(
// //                 count > 99 ? '99+' : '$count',
// //                 style: const TextStyle(
// //                   color: Colors.white,
// //                   fontSize: 8,
// //                   fontWeight: FontWeight.w900,
// //                 ),
// //               ),
// //             ),
// //           ),
// //       ],
// //     );
// //   }
// // }

// // // ===========================================================
// // // SMALL HERO COMPONENTS
// // // ===========================================================

// // class _StatusDot extends StatelessWidget {
// //   const _StatusDot();

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       width: 7,
// //       height: 7,
// //       decoration: BoxDecoration(
// //         color: const Color(0xFF5EEAD4),
// //         shape: BoxShape.circle,
// //         boxShadow: [
// //           BoxShadow(
// //             color: const Color(0xFF5EEAD4)
// //                 .withValues(alpha: 0.8),
// //             blurRadius: 7,
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // class _ScanButtonIcon extends StatelessWidget {
// //   const _ScanButtonIcon();

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       width: 38,
// //       height: 38,
// //       decoration: BoxDecoration(
// //         gradient: const LinearGradient(
// //           begin: Alignment.topLeft,
// //           end: Alignment.bottomRight,
// //           colors: [
// //             Color(0xFF0B6E75),
// //             Color(0xFF13A8A5),
// //           ],
// //         ),
// //         borderRadius: BorderRadius.circular(12),
// //       ),
// //       child: const Icon(
// //         Icons.document_scanner_outlined,
// //         color: Colors.white,
// //         size: 20,
// //       ),
// //     );
// //   }
// // }

// // class _MiniFeature extends StatelessWidget {
// //   final IconData icon;
// //   final String text;

// //   const _MiniFeature({
// //     required this.icon,
// //     required this.text,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return Row(
// //       mainAxisSize: MainAxisSize.min,
// //       children: [
// //         Icon(
// //           icon,
// //           color: const Color(0xFF8EE7DF),
// //           size: 13,
// //         ),
// //         const SizedBox(width: 5),
// //         Text(
// //           text,
// //           style: const TextStyle(
// //             color: Color(0xFFC9DDE4),
// //             fontSize: 9,
// //             fontWeight: FontWeight.w700,
// //           ),
// //         ),
// //       ],
// //     );
// //   }
// // }

// // class _AssistantOnlineDot extends StatelessWidget {
// //   const _AssistantOnlineDot();

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       width: 7,
// //       height: 7,
// //       decoration: const BoxDecoration(
// //         color: Color(0xFF5EEAD4),
// //         shape: BoxShape.circle,
// //       ),
// //     );
// //   }
// // }

// // class _DialogIcon extends StatelessWidget {
// //   const _DialogIcon();

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       width: 42,
// //       height: 42,
// //       decoration: BoxDecoration(
// //         color: const Color(0xFFFEE2E2),
// //         borderRadius: BorderRadius.circular(13),
// //       ),
// //       child: const Icon(
// //         Icons.logout_rounded,
// //         color: Color(0xFFEF4444),
// //         size: 21,
// //       ),
// //     );
// //   }
// // }





// import 'package:flutter/material.dart';

// import '../services/auth_service.dart';
// import '../services/api_service.dart';
// import '../services/session_service.dart';

// import 'chatbot_screen.dart';
// import 'notifications_screen.dart';

// class UserHomeScreen extends StatefulWidget {
//   const UserHomeScreen({super.key});

//   @override
//   State<UserHomeScreen> createState() => _UserHomeScreenState();
// }

// class _UserHomeScreenState extends State<UserHomeScreen> {
//   static const Color _navy = Color(0xFF0B2545);
//   static const Color _blue = Color(0xFF155E8A);
//   static const Color _teal = Color(0xFF0EA5A4);
//   static const Color _dark = Color(0xFF0F172A);
//   static const Color _muted = Color(0xFF64748B);
//   static const Color _background = Color(0xFFF4F7FB);

//   String _fullName = 'User';
//   String _address = '';
//   String _buildingType = '';

//   bool _isLoadingProfile = true;
//   bool _isLoggingOut = false;
//   int _unreadNotifications = 0;

//   @override
//   void initState() {
//     super.initState();
//     _loadProfile();
//     _loadUnreadNotifications();
//   }

//   Future<void> _loadProfile() async {
//     final fullName = await SessionService.getFullName();
//     final address = await SessionService.getAddress();
//     final buildingType = await SessionService.getBuildingType();

//     if (!mounted) return;

//     setState(() {
//       _fullName = fullName?.trim().isNotEmpty == true
//           ? fullName!
//           : 'User';

//       _address = address ?? '';
//       _buildingType = buildingType ?? '';
//       _isLoadingProfile = false;
//     });
//   }

//   Future<void> _loadUnreadNotifications() async {
//     try {
//       final count =
//           await ApiService.getUnreadNotificationCount();

//       if (!mounted) return;

//       setState(() {
//         _unreadNotifications = count;
//       });
//     } catch (_) {
//       // Keep dashboard usable if count cannot be loaded.
//     }
//   }

//   Future<void> _refreshDashboard() async {
//     await Future.wait([
//       _loadProfile(),
//       _loadUnreadNotifications(),
//     ]);
//   }

//   Future<void> _openNotifications() async {
//     await Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => const NotificationsScreen(),
//       ),
//     );

//     if (!mounted) return;

//     await _loadUnreadNotifications();
//   }

//   Future<void> _openChatbot() async {
//     await Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => const ChatbotScreen(),
//       ),
//     );
//   }

//   Future<void> _logout() async {
//     if (_isLoggingOut) return;

//     final shouldLogout = await showDialog<bool>(
//       context: context,
//       builder: (dialogContext) {
//         return AlertDialog(
//           backgroundColor: Colors.white,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(26),
//           ),
//           titlePadding:
//               const EdgeInsets.fromLTRB(24, 24, 24, 0),
//           contentPadding:
//               const EdgeInsets.fromLTRB(24, 14, 24, 0),
//           actionsPadding:
//               const EdgeInsets.fromLTRB(16, 12, 16, 16),
//           title: const Row(
//             children: [
//               _DialogIcon(),
//               SizedBox(width: 13),
//               Text(
//                 'Sign Out',
//                 style: TextStyle(
//                   color: _dark,
//                   fontSize: 20,
//                   fontWeight: FontWeight.w900,
//                 ),
//               ),
//             ],
//           ),
//           content: const Text(
//             'Are you sure you want to sign out of your Smart Damage account?',
//             style: TextStyle(
//               color: _muted,
//               fontSize: 13,
//               height: 1.5,
//             ),
//           ),
//           actions: [
//             TextButton(
//               onPressed: () {
//                 Navigator.pop(dialogContext, false);
//               },
//               child: const Text('Cancel'),
//             ),
//             ElevatedButton(
//               onPressed: () {
//                 Navigator.pop(dialogContext, true);
//               },
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: const Color(0xFFEF4444),
//                 foregroundColor: Colors.white,
//                 elevation: 0,
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//               ),
//               child: const Text(
//                 'Sign Out',
//                 style: TextStyle(
//                   fontWeight: FontWeight.w800,
//                 ),
//               ),
//             ),
//           ],
//         );
//       },
//     );

//     if (shouldLogout != true || !mounted) {
//       return;
//     }

//     setState(() {
//       _isLoggingOut = true;
//     });

//     await AuthService.logout();

//     if (!mounted) return;

//     Navigator.pushNamedAndRemoveUntil(
//       context,
//       '/',
//       (route) => false,
//     );
//   }

//   String get _firstName {
//     final value = _fullName.trim();

//     if (value.isEmpty) {
//       return 'User';
//     }

//     return value.split(' ').first;
//   }

//   String get _initial {
//     final value = _firstName.trim();

//     if (value.isEmpty) {
//       return 'U';
//     }

//     return value[0].toUpperCase();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: _background,
//       body: SafeArea(
//         child: RefreshIndicator(
//           onRefresh: _refreshDashboard,
//           color: _teal,
//           child: LayoutBuilder(
//             builder: (context, constraints) {
//               final horizontalPadding =
//                   constraints.maxWidth > 700
//                       ? 32.0
//                       : 18.0;

//               return SingleChildScrollView(
//                 physics:
//                     const AlwaysScrollableScrollPhysics(),
//                 padding: EdgeInsets.fromLTRB(
//                   horizontalPadding,
//                   14,
//                   horizontalPadding,
//                   34,
//                 ),
//                 child: Center(
//                   child: ConstrainedBox(
//                     constraints:
//                         const BoxConstraints(maxWidth: 850),
//                     child: Column(
//                       crossAxisAlignment:
//                           CrossAxisAlignment.start,
//                       children: [
//                         _buildHeader(),
//                         const SizedBox(height: 22),

//                         _buildCommandHero(),
//                         const SizedBox(height: 18),

//                         _buildNavigationStrip(),
//                         const SizedBox(height: 28),

//                         _buildSectionHeader(
//                           eyebrow: 'PROPERTY',
//                           title: 'Your saved location',
//                           actionText: 'Manage',
//                           onAction: () {
//                             Navigator.pushNamed(
//                               context,
//                               '/profile',
//                             );
//                           },
//                         ),

//                         const SizedBox(height: 12),

//                         _buildPropertyCard(),
//                         const SizedBox(height: 26),

//                         _buildSafetyFooter(),
//                         const SizedBox(height: 86),
//                       ],
//                     ),
//                   ),
//                 ),
//               );
//             },
//           ),
//         ),
//       ),
//       floatingActionButton: _buildAssistantCard(),
//       floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
//     );
//   }

//   // =========================================================
//   // HEADER
//   // =========================================================

//   Widget _buildHeader() {
//     return Row(
//       children: [
//         Container(
//           width: 48,
//           height: 48,
//           decoration: BoxDecoration(
//             gradient: const LinearGradient(
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//               colors: [
//                 _navy,
//                 _blue,
//               ],
//             ),
//             borderRadius: BorderRadius.circular(16),
//             boxShadow: [
//               BoxShadow(
//                 color: _navy.withValues(alpha: 0.18),
//                 blurRadius: 18,
//                 offset: const Offset(0, 7),
//               ),
//             ],
//           ),
//           child: const Icon(
//             Icons.domain_rounded,
//             color: Colors.white,
//             size: 25,
//           ),
//         ),

//         const SizedBox(width: 12),

//         const Expanded(
//           child: Column(
//             crossAxisAlignment:
//                 CrossAxisAlignment.start,
//             children: [
//               Text(
//                 'SMART DAMAGE',
//                 maxLines: 1,
//                 overflow: TextOverflow.ellipsis,
//                 style: TextStyle(
//                   color: _dark,
//                   fontSize: 18,
//                   fontWeight: FontWeight.w900,
//                   letterSpacing: 0.25,
//                 ),
//               ),
//               SizedBox(height: 2),
//               Text(
//                 'Structural intelligence',
//                 style: TextStyle(
//                   color: _muted,
//                   fontSize: 11,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//             ],
//           ),
//         ),

//         _NotificationButton(
//           count: _unreadNotifications,
//           onTap: _openNotifications,
//         ),

//         const SizedBox(width: 8),

//         _HeaderButton(
//           tooltip: 'Sign Out',
//           onTap: _isLoggingOut ? null : _logout,
//           child: _isLoggingOut
//               ? const SizedBox(
//                   width: 18,
//                   height: 18,
//                   child: CircularProgressIndicator(
//                     strokeWidth: 2,
//                     color: _navy,
//                   ),
//                 )
//               : const Icon(
//                   Icons.logout_rounded,
//                   color: Color(0xFF475569),
//                   size: 20,
//                 ),
//         ),
//       ],
//     );
//   }

//   // =========================================================
//   // HERO
//   // =========================================================

//   Widget _buildCommandHero() {
//     return Container(
//       width: double.infinity,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(30),
//         boxShadow: [
//           BoxShadow(
//             color: _navy.withValues(alpha: 0.24),
//             blurRadius: 32,
//             offset: const Offset(0, 15),
//           ),
//         ],
//       ),
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(30),
//         child: Container(
//           decoration: const BoxDecoration(
//             gradient: LinearGradient(
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//               colors: [
//                 Color(0xFF071E3D),
//                 Color(0xFF124E78),
//                 Color(0xFF0B8C8F),
//               ],
//               stops: [
//                 0.0,
//                 0.55,
//                 1.0,
//               ],
//             ),
//           ),
//           child: Stack(
//             children: [
//               Positioned(
//                 right: -70,
//                 top: -80,
//                 child: Container(
//                   width: 230,
//                   height: 230,
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     color: Colors.white
//                         .withValues(alpha: 0.06),
//                   ),
//                 ),
//               ),

//               Positioned(
//                 right: -30,
//                 bottom: -70,
//                 child: Container(
//                   width: 180,
//                   height: 180,
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     color: const Color(0xFF5EEAD4)
//                         .withValues(alpha: 0.08),
//                   ),
//                 ),
//               ),

//               Positioned(
//                 right: 12,
//                 bottom: 48,
//                 child: Icon(
//                   Icons.apartment_rounded,
//                   size: 128,
//                   color: Colors.white
//                       .withValues(alpha: 0.045),
//                 ),
//               ),

//               Padding(
//                 padding: const EdgeInsets.all(22),
//                 child: _isLoadingProfile
//                     ? const SizedBox(
//                         height: 255,
//                         child: Center(
//                           child:
//                               CircularProgressIndicator(
//                             color: Colors.white,
//                           ),
//                         ),
//                       )
//                     : Column(
//                         crossAxisAlignment:
//                             CrossAxisAlignment.start,
//                         children: [
//                           Row(
//                             children: [
//                               Container(
//                                 width: 44,
//                                 height: 44,
//                                 alignment:
//                                     Alignment.center,
//                                 decoration:
//                                     BoxDecoration(
//                                   color: Colors.white
//                                       .withValues(
//                                           alpha: 0.12),
//                                   shape:
//                                       BoxShape.circle,
//                                   border: Border.all(
//                                     color: Colors.white
//                                         .withValues(
//                                             alpha: 0.14),
//                                   ),
//                                 ),
//                                 child: Text(
//                                   _initial,
//                                   style:
//                                       const TextStyle(
//                                     color: Colors.white,
//                                     fontSize: 17,
//                                     fontWeight:
//                                         FontWeight.w900,
//                                   ),
//                                 ),
//                               ),

//                               const SizedBox(width: 11),

//                               Expanded(
//                                 child: Column(
//                                   crossAxisAlignment:
//                                       CrossAxisAlignment
//                                           .start,
//                                   children: [
//                                     const Text(
//                                       'WELCOME BACK',
//                                       style: TextStyle(
//                                         color: Color(
//                                             0xFF9DDDD9),
//                                         fontSize: 9,
//                                         fontWeight:
//                                             FontWeight
//                                                 .w900,
//                                         letterSpacing:
//                                             1.2,
//                                       ),
//                                     ),
//                                     const SizedBox(
//                                         height: 2),
//                                     Text(
//                                       _firstName,
//                                       style:
//                                           const TextStyle(
//                                         color:
//                                             Colors.white,
//                                         fontSize: 15,
//                                         fontWeight:
//                                             FontWeight
//                                                 .w800,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),

//                               Container(
//                                 padding:
//                                     const EdgeInsets
//                                         .symmetric(
//                                   horizontal: 10,
//                                   vertical: 7,
//                                 ),
//                                 decoration:
//                                     BoxDecoration(
//                                   color: const Color(
//                                           0xFF5EEAD4)
//                                       .withValues(
//                                           alpha: 0.12),
//                                   borderRadius:
//                                       BorderRadius
//                                           .circular(50),
//                                   border: Border.all(
//                                     color: const Color(
//                                             0xFF5EEAD4)
//                                         .withValues(
//                                             alpha: 0.2),
//                                   ),
//                                 ),
//                                 child: const Row(
//                                   mainAxisSize:
//                                       MainAxisSize.min,
//                                   children: [
//                                     _StatusDot(),
//                                     SizedBox(width: 6),
//                                     Text(
//                                       'READY',
//                                       style: TextStyle(
//                                         color: Color(
//                                             0xFFB9FFF5),
//                                         fontSize: 9,
//                                         fontWeight:
//                                             FontWeight
//                                                 .w900,
//                                         letterSpacing:
//                                             0.7,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),

//                           const SizedBox(height: 24),

//                           const Text(
//                             'See damage.\nReport it smarter.',
//                             style: TextStyle(
//                               color: Colors.white,
//                               fontSize: 29,
//                               height: 1.06,
//                               fontWeight:
//                                   FontWeight.w900,
//                               letterSpacing: -0.8,
//                             ),
//                           ),

//                           const SizedBox(height: 11),

//                           const SizedBox(
//                             width: 360,
//                             child: Text(
//                               'Capture visible structural damage and let the system assist with crack detection, priority and tracking.',
//                               style: TextStyle(
//                                 color:
//                                     Color(0xFFD4E5EC),
//                                 fontSize: 12.5,
//                                 height: 1.5,
//                                 fontWeight:
//                                     FontWeight.w500,
//                               ),
//                             ),
//                           ),

//                           const SizedBox(height: 22),

//                           Material(
//                             color: Colors.transparent,
//                             child: InkWell(
//                               onTap: () {
//                                 Navigator.pushNamed(
//                                   context,
//                                   '/report',
//                                 );
//                               },
//                               borderRadius:
//                                   BorderRadius.circular(
//                                       18),
//                               child: Ink(
//                                 height: 58,
//                                 padding:
//                                     const EdgeInsets
//                                         .symmetric(
//                                   horizontal: 16,
//                                 ),
//                                 decoration:
//                                     BoxDecoration(
//                                   color: Colors.white,
//                                   borderRadius:
//                                       BorderRadius
//                                           .circular(18),
//                                   boxShadow: [
//                                     BoxShadow(
//                                       color: Colors.black
//                                           .withValues(
//                                               alpha:
//                                                   0.12),
//                                       blurRadius: 20,
//                                       offset:
//                                           const Offset(
//                                               0, 8),
//                                     ),
//                                   ],
//                                 ),
//                                 child: const Row(
//                                   children: [
//                                     _ScanButtonIcon(),
//                                     SizedBox(width: 12),

//                                     Expanded(
//                                       child: Column(
//                                         mainAxisAlignment:
//                                             MainAxisAlignment
//                                                 .center,
//                                         crossAxisAlignment:
//                                             CrossAxisAlignment
//                                                 .start,
//                                         children: [
//                                           Text(
//                                             'REPORT DAMAGE',
//                                             style:
//                                                 TextStyle(
//                                               color:
//                                                   _dark,
//                                               fontSize:
//                                                   13,
//                                               fontWeight:
//                                                   FontWeight
//                                                       .w900,
//                                               letterSpacing:
//                                                   0.35,
//                                             ),
//                                           ),
//                                           SizedBox(
//                                               height: 2),
//                                           Text(
//                                             'Start AI-assisted assessment',
//                                             style:
//                                                 TextStyle(
//                                               color:
//                                                   _muted,
//                                               fontSize:
//                                                   9.5,
//                                               fontWeight:
//                                                   FontWeight
//                                                       .w600,
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                     ),

//                                     Icon(
//                                       Icons
//                                           .arrow_forward_rounded,
//                                       color: _teal,
//                                       size: 22,
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           ),

//                           const SizedBox(height: 15),

//                           const Row(
//                             children: [
//                               _MiniFeature(
//                                 icon: Icons
//                                     .psychology_alt_outlined,
//                                 text: 'AI Detection',
//                               ),
//                               SizedBox(width: 16),
//                               _MiniFeature(
//                                 icon: Icons
//                                     .my_location_rounded,
//                                 text: 'GPS',
//                               ),
//                               SizedBox(width: 16),
//                               _MiniFeature(
//                                 icon: Icons
//                                     .shield_outlined,
//                                 text: 'Tracked',
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   // =========================================================
//   // MAIN NAVIGATION
//   // =========================================================

//   Widget _buildNavigationStrip() {
//     return Container(
//       padding: const EdgeInsets.all(7),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(23),
//         border: Border.all(
//           color: const Color(0xFFE4EAF1),
//         ),
//         boxShadow: [
//           BoxShadow(
//             color:
//                 _dark.withValues(alpha: 0.055),
//             blurRadius: 24,
//             offset: const Offset(0, 8),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           Expanded(
//             child: _NavigationItem(
//               icon: Icons
//                   .assignment_outlined,
//               title: 'Reports',
//               subtitle: 'Track',
//               color: const Color(0xFF2563EB),
//               background:
//                   const Color(0xFFEFF6FF),
//               onTap: () {
//                 Navigator.pushNamed(
//                   context,
//                   '/my-reports',
//                 );
//               },
//             ),
//           ),

//           Container(
//             width: 1,
//             height: 52,
//             color: const Color(0xFFE8EDF3),
//           ),

//           Expanded(
//             child: _NavigationItem(
//               icon:
//                   Icons.home_work_outlined,
//               title: 'Property',
//               subtitle: 'Manage',
//               color: const Color(0xFF7C3AED),
//               background:
//                   const Color(0xFFF5F3FF),
//               onTap: () {
//                 Navigator.pushNamed(
//                   context,
//                   '/profile',
//                 );
//               },
//             ),
//           ),

//           Container(
//             width: 1,
//             height: 52,
//             color: const Color(0xFFE8EDF3),
//           ),

//           Expanded(
//             child: _NavigationItem(
//               icon:
//                   Icons.auto_awesome_rounded,
//               title: 'Assistant',
//               subtitle: 'Ask AI',
//               color: _teal,
//               background:
//                   const Color(0xFFECFDFB),
//               onTap: _openChatbot,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // =========================================================
//   // SECTION HEADER
//   // =========================================================

//   Widget _buildSectionHeader({
//     required String eyebrow,
//     required String title,
//     required String actionText,
//     required VoidCallback onAction,
//   }) {
//     return Row(
//       crossAxisAlignment:
//           CrossAxisAlignment.end,
//       children: [
//         Expanded(
//           child: Column(
//             crossAxisAlignment:
//                 CrossAxisAlignment.start,
//             children: [
//               Text(
//                 eyebrow,
//                 style: const TextStyle(
//                   color: _teal,
//                   fontSize: 9.5,
//                   fontWeight: FontWeight.w900,
//                   letterSpacing: 1.3,
//                 ),
//               ),
//               const SizedBox(height: 4),
//               Text(
//                 title,
//                 style: const TextStyle(
//                   color: _dark,
//                   fontSize: 20,
//                   fontWeight: FontWeight.w900,
//                   letterSpacing: -0.35,
//                 ),
//               ),
//             ],
//           ),
//         ),

//         TextButton(
//           onPressed: onAction,
//           style: TextButton.styleFrom(
//             foregroundColor: _teal,
//             padding: const EdgeInsets.symmetric(
//               horizontal: 8,
//               vertical: 6,
//             ),
//           ),
//           child: Row(
//             children: [
//               Text(
//                 actionText,
//                 style: const TextStyle(
//                   fontSize: 11,
//                   fontWeight: FontWeight.w800,
//                 ),
//               ),
//               const SizedBox(width: 3),
//               const Icon(
//                 Icons.arrow_forward_rounded,
//                 size: 15,
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }

//   // =========================================================
//   // PROPERTY
//   // =========================================================

//   Widget _buildPropertyCard() {
//     return Container(
//       width: double.infinity,
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(25),
//         border: Border.all(
//           color: const Color(0xFFE4EAF1),
//         ),
//         boxShadow: [
//           BoxShadow(
//             color:
//                 _dark.withValues(alpha: 0.05),
//             blurRadius: 24,
//             offset: const Offset(0, 9),
//           ),
//         ],
//       ),
//       child: _isLoadingProfile
//           ? const Padding(
//               padding: EdgeInsets.all(24),
//               child: LinearProgressIndicator(),
//             )
//           : Column(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.all(18),
//                   child: Row(
//                     crossAxisAlignment:
//                         CrossAxisAlignment.start,
//                     children: [
//                       Container(
//                         width: 64,
//                         height: 64,
//                         decoration: BoxDecoration(
//                           gradient:
//                               const LinearGradient(
//                             begin:
//                                 Alignment.topLeft,
//                             end:
//                                 Alignment.bottomRight,
//                             colors: [
//                               Color(0xFFDDF9F6),
//                               Color(0xFFEDF9FF),
//                             ],
//                           ),
//                           borderRadius:
//                               BorderRadius.circular(
//                                   19),
//                         ),
//                         child: const Icon(
//                           Icons
//                               .apartment_rounded,
//                           color: _teal,
//                           size: 30,
//                         ),
//                       ),

//                       const SizedBox(width: 15),

//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment:
//                               CrossAxisAlignment
//                                   .start,
//                           children: [
//                             Row(
//                               children: [
//                                 Expanded(
//                                   child: Text(
//                                     _buildingType
//                                             .isNotEmpty
//                                         ? _buildingType
//                                         : 'Saved Property',
//                                     style:
//                                         const TextStyle(
//                                       color: _dark,
//                                       fontSize: 17,
//                                       fontWeight:
//                                           FontWeight
//                                               .w900,
//                                     ),
//                                   ),
//                                 ),

//                                 Container(
//                                   padding:
//                                       const EdgeInsets
//                                           .symmetric(
//                                     horizontal: 9,
//                                     vertical: 5,
//                                   ),
//                                   decoration:
//                                       BoxDecoration(
//                                     color: const Color(
//                                         0xFFECFDF5),
//                                     borderRadius:
//                                         BorderRadius
//                                             .circular(
//                                                 30),
//                                   ),
//                                   child: const Row(
//                                     mainAxisSize:
//                                         MainAxisSize
//                                             .min,
//                                     children: [
//                                       Icon(
//                                         Icons
//                                             .check_circle_rounded,
//                                         size: 11,
//                                         color: Color(
//                                             0xFF059669),
//                                       ),
//                                       SizedBox(
//                                           width: 4),
//                                       Text(
//                                         'SAVED',
//                                         style:
//                                             TextStyle(
//                                           color: Color(
//                                               0xFF047857),
//                                           fontSize: 8,
//                                           fontWeight:
//                                               FontWeight
//                                                   .w900,
//                                           letterSpacing:
//                                               0.5,
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ],
//                             ),

//                             const SizedBox(height: 8),

//                             Row(
//                               crossAxisAlignment:
//                                   CrossAxisAlignment
//                                       .start,
//                               children: [
//                                 const Icon(
//                                   Icons
//                                       .location_on_outlined,
//                                   size: 16,
//                                   color: Color(
//                                       0xFF94A3B8),
//                                 ),
//                                 const SizedBox(
//                                     width: 5),
//                                 Expanded(
//                                   child: Text(
//                                     _address.isNotEmpty
//                                         ? _address
//                                         : 'No address available.',
//                                     style:
//                                         const TextStyle(
//                                       color: _muted,
//                                       fontSize: 12,
//                                       height: 1.4,
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),

//                 Container(
//                   height: 1,
//                   margin: const EdgeInsets.symmetric(
//                     horizontal: 18,
//                   ),
//                   color: const Color(0xFFEEF2F6),
//                 ),

//                 InkWell(
//                   onTap: () {
//                     Navigator.pushNamed(
//                       context,
//                       '/profile',
//                     );
//                   },
//                   borderRadius:
//                       const BorderRadius.vertical(
//                     bottom: Radius.circular(25),
//                   ),
//                   child: const Padding(
//                     padding: EdgeInsets.fromLTRB(
//                       18,
//                       13,
//                       18,
//                       14,
//                     ),
//                     child: Row(
//                       children: [
//                         Icon(
//                           Icons
//                               .settings_outlined,
//                           color: _muted,
//                           size: 17,
//                         ),
//                         SizedBox(width: 7),
//                         Expanded(
//                           child: Text(
//                             'Property details',
//                             style: TextStyle(
//                               color: _muted,
//                               fontSize: 11,
//                               fontWeight:
//                                   FontWeight.w700,
//                             ),
//                           ),
//                         ),
//                         Text(
//                           'View & manage',
//                           style: TextStyle(
//                             color: _teal,
//                             fontSize: 11,
//                             fontWeight:
//                                 FontWeight.w800,
//                           ),
//                         ),
//                         SizedBox(width: 5),
//                         Icon(
//                           Icons
//                               .arrow_forward_ios_rounded,
//                           color: _teal,
//                           size: 12,
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//     );
//   }

//   // =========================================================
//   // ASSISTANT
//   // =========================================================

//   Widget _buildAssistantCard() {
//     return Material(
//       color: Colors.transparent,
//       child: InkWell(
//         onTap: _openChatbot,
//         borderRadius: BorderRadius.circular(20),
//         child: Ink(
//           height: 58,
//           padding: const EdgeInsets.symmetric(horizontal: 20),
//           decoration: BoxDecoration(
//             color: _navy,
//             borderRadius: BorderRadius.circular(20),
//             boxShadow: [
//               BoxShadow(
//                 color: _navy.withValues(alpha: 0.22),
//                 blurRadius: 20,
//                 offset: const Offset(0, 8),
//               ),
//             ],
//           ),
//           child: const Row(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Icon(Icons.auto_awesome_rounded, color: Colors.white, size: 21),
//               SizedBox(width: 9),
//               Text(
//                 'AI Assistant',
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontSize: 14,
//                   fontWeight: FontWeight.w900,
//                   letterSpacing: 0.1,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildSafetyFooter() {
//     return const Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         Icon(
//           Icons.verified_user_outlined,
//           size: 13,
//           color: Color(0xFF94A3B8),
//         ),
//         SizedBox(width: 5),
//         Flexible(
//           child: Text(
//             'AI-assisted reporting • Professional inspection may still be required',
//             textAlign: TextAlign.center,
//             style: TextStyle(
//               color: Color(0xFF94A3B8),
//               fontSize: 9,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }

// // ===========================================================
// // NAVIGATION ITEM
// // ===========================================================

// class _NavigationItem extends StatelessWidget {
//   final IconData icon;
//   final String title;
//   final String subtitle;
//   final Color color;
//   final Color background;
//   final VoidCallback onTap;

//   const _NavigationItem({
//     required this.icon,
//     required this.title,
//     required this.subtitle,
//     required this.color,
//     required this.background,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Material(
//       color: Colors.transparent,
//       child: InkWell(
//         onTap: onTap,
//         borderRadius: BorderRadius.circular(17),
//         child: Padding(
//           padding: const EdgeInsets.symmetric(
//             vertical: 12,
//             horizontal: 4,
//           ),
//           child: Column(
//             children: [
//               Container(
//                 width: 40,
//                 height: 40,
//                 decoration: BoxDecoration(
//                   color: background,
//                   borderRadius:
//                       BorderRadius.circular(13),
//                 ),
//                 child: Icon(
//                   icon,
//                   color: color,
//                   size: 20,
//                 ),
//               ),

//               const SizedBox(height: 8),

//               Text(
//                 title,
//                 maxLines: 1,
//                 overflow: TextOverflow.ellipsis,
//                 style: const TextStyle(
//                   color: _UserHomeScreenState._dark,
//                   fontSize: 11,
//                   fontWeight: FontWeight.w900,
//                 ),
//               ),

//               const SizedBox(height: 2),

//               Text(
//                 subtitle,
//                 maxLines: 1,
//                 overflow: TextOverflow.ellipsis,
//                 style: const TextStyle(
//                   color: _UserHomeScreenState._muted,
//                   fontSize: 8.5,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// // ===========================================================
// // HEADER BUTTON
// // ===========================================================

// class _HeaderButton extends StatelessWidget {
//   final String tooltip;
//   final VoidCallback? onTap;
//   final Widget child;

//   const _HeaderButton({
//     required this.tooltip,
//     required this.onTap,
//     required this.child,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Tooltip(
//       message: tooltip,
//       child: Material(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(14),
//         child: InkWell(
//           onTap: onTap,
//           borderRadius: BorderRadius.circular(14),
//           child: Container(
//             width: 43,
//             height: 43,
//             alignment: Alignment.center,
//             decoration: BoxDecoration(
//               borderRadius:
//                   BorderRadius.circular(14),
//               border: Border.all(
//                 color: const Color(0xFFE3E9F0),
//               ),
//               boxShadow: [
//                 BoxShadow(
//                   color: const Color(0xFF0F172A)
//                       .withValues(alpha: 0.035),
//                   blurRadius: 10,
//                   offset: const Offset(0, 4),
//                 ),
//               ],
//             ),
//             child: child,
//           ),
//         ),
//       ),
//     );
//   }
// }

// // ===========================================================
// // NOTIFICATIONS
// // ===========================================================

// class _NotificationButton extends StatelessWidget {
//   final int count;
//   final VoidCallback onTap;

//   const _NotificationButton({
//     required this.count,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       clipBehavior: Clip.none,
//       children: [
//         _HeaderButton(
//           tooltip: 'Notifications',
//           onTap: onTap,
//           child: const Icon(
//             Icons.notifications_none_rounded,
//             color: Color(0xFF475569),
//             size: 21,
//           ),
//         ),

//         if (count > 0)
//           Positioned(
//             right: -4,
//             top: -5,
//             child: Container(
//               constraints: const BoxConstraints(
//                 minWidth: 19,
//                 minHeight: 19,
//               ),
//               padding: const EdgeInsets.symmetric(
//                 horizontal: 5,
//               ),
//               alignment: Alignment.center,
//               decoration: BoxDecoration(
//                 color: const Color(0xFFEF4444),
//                 borderRadius:
//                     BorderRadius.circular(20),
//                 border: Border.all(
//                   color:
//                       _UserHomeScreenState._background,
//                   width: 2,
//                 ),
//               ),
//               child: Text(
//                 count > 99 ? '99+' : '$count',
//                 style: const TextStyle(
//                   color: Colors.white,
//                   fontSize: 8,
//                   fontWeight: FontWeight.w900,
//                 ),
//               ),
//             ),
//           ),
//       ],
//     );
//   }
// }

// // ===========================================================
// // SMALL HERO COMPONENTS
// // ===========================================================

// class _StatusDot extends StatelessWidget {
//   const _StatusDot();

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 7,
//       height: 7,
//       decoration: BoxDecoration(
//         color: const Color(0xFF5EEAD4),
//         shape: BoxShape.circle,
//         boxShadow: [
//           BoxShadow(
//             color: const Color(0xFF5EEAD4)
//                 .withValues(alpha: 0.8),
//             blurRadius: 7,
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _ScanButtonIcon extends StatelessWidget {
//   const _ScanButtonIcon();

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 38,
//       height: 38,
//       decoration: BoxDecoration(
//         gradient: const LinearGradient(
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//           colors: [
//             Color(0xFF0B6E75),
//             Color(0xFF13A8A5),
//           ],
//         ),
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: const Icon(
//         Icons.document_scanner_outlined,
//         color: Colors.white,
//         size: 20,
//       ),
//     );
//   }
// }

// class _MiniFeature extends StatelessWidget {
//   final IconData icon;
//   final String text;

//   const _MiniFeature({
//     required this.icon,
//     required this.text,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         Icon(
//           icon,
//           color: const Color(0xFF8EE7DF),
//           size: 13,
//         ),
//         const SizedBox(width: 5),
//         Text(
//           text,
//           style: const TextStyle(
//             color: Color(0xFFC9DDE4),
//             fontSize: 9,
//             fontWeight: FontWeight.w700,
//           ),
//         ),
//       ],
//     );
//   }
// }

// class _AssistantOnlineDot extends StatelessWidget {
//   const _AssistantOnlineDot();

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 7,
//       height: 7,
//       decoration: const BoxDecoration(
//         color: Color(0xFF5EEAD4),
//         shape: BoxShape.circle,
//       ),
//     );
//   }
// }

// class _DialogIcon extends StatelessWidget {
//   const _DialogIcon();

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 42,
//       height: 42,
//       decoration: BoxDecoration(
//         color: const Color(0xFFFEE2E2),
//         borderRadius: BorderRadius.circular(13),
//       ),
//       child: const Icon(
//         Icons.logout_rounded,
//         color: Color(0xFFEF4444),
//         size: 21,
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import '../services/api_service.dart';
import '../services/session_service.dart';

import 'chatbot_screen.dart';
import 'notifications_screen.dart';

class UserHomeScreen extends StatefulWidget {
  const UserHomeScreen({super.key});

  @override
  State<UserHomeScreen> createState() => _UserHomeScreenState();
}

class _UserHomeScreenState extends State<UserHomeScreen> {
  static const Color _navy = Color(0xFF0B2545);
  static const Color _blue = Color(0xFF155E8A);
  static const Color _teal = Color(0xFF0EA5A4);
  static const Color _dark = Color(0xFF0F172A);
  static const Color _muted = Color(0xFF64748B);
  static const Color _background = Color(0xFFF4F7FB);

  String _fullName = 'User';
  String _address = '';
  String _buildingType = '';

  bool _isLoadingProfile = true;
  bool _isLoggingOut = false;
  int _unreadNotifications = 0;

  @override
  void initState() {
    super.initState();
    _loadProfile();
    _loadUnreadNotifications();
  }

  Future<void> _loadProfile() async {
    final fullName = await SessionService.getFullName();
    final address = await SessionService.getAddress();
    final buildingType = await SessionService.getBuildingType();

    if (!mounted) return;

    setState(() {
      _fullName = fullName?.trim().isNotEmpty == true
          ? fullName!
          : 'User';

      _address = address ?? '';
      _buildingType = buildingType ?? '';
      _isLoadingProfile = false;
    });
  }

  Future<void> _loadUnreadNotifications() async {
    try {
      final count =
          await ApiService.getUnreadNotificationCount();

      if (!mounted) return;

      setState(() {
        _unreadNotifications = count;
      });
    } catch (_) {
      // Keep dashboard usable if count cannot be loaded.
    }
  }

  Future<void> _refreshDashboard() async {
    await Future.wait([
      _loadProfile(),
      _loadUnreadNotifications(),
    ]);
  }

  Future<void> _openNotifications() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const NotificationsScreen(),
      ),
    );

    if (!mounted) return;

    await _loadUnreadNotifications();
  }

  Future<void> _openChatbot() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const ChatbotScreen(),
      ),
    );
  }

  Future<void> _logout() async {
    if (_isLoggingOut) return;

    final shouldLogout = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(26),
          ),
          titlePadding:
              const EdgeInsets.fromLTRB(24, 24, 24, 0),
          contentPadding:
              const EdgeInsets.fromLTRB(24, 14, 24, 0),
          actionsPadding:
              const EdgeInsets.fromLTRB(16, 12, 16, 16),
          title: const Row(
            children: [
              _DialogIcon(),
              SizedBox(width: 13),
              Text(
                'Sign Out',
                style: TextStyle(
                  color: _dark,
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
          content: const Text(
            'Are you sure you want to sign out of your Smart Damage account?',
            style: TextStyle(
              color: _muted,
              fontSize: 13,
              height: 1.5,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFEF4444),
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Sign Out',
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        );
      },
    );

    if (shouldLogout != true || !mounted) {
      return;
    }

    setState(() {
      _isLoggingOut = true;
    });

    await AuthService.logout();

    if (!mounted) return;

    Navigator.pushNamedAndRemoveUntil(
      context,
      '/',
      (route) => false,
    );
  }

  String get _firstName {
    final value = _fullName.trim();

    if (value.isEmpty) {
      return 'User';
    }

    return value.split(' ').first;
  }

  String get _initial {
    final value = _firstName.trim();

    if (value.isEmpty) {
      return 'U';
    }

    return value[0].toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _refreshDashboard,
          color: _teal,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final horizontalPadding =
                  constraints.maxWidth > 700
                      ? 32.0
                      : 18.0;

              return SingleChildScrollView(
                physics:
                    const AlwaysScrollableScrollPhysics(),
                padding: EdgeInsets.fromLTRB(
                  horizontalPadding,
                  14,
                  horizontalPadding,
                  34,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints:
                        const BoxConstraints(maxWidth: 850),
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        _buildHeader(),
                        const SizedBox(height: 22),

                        _buildCommandHero(),
                        const SizedBox(height: 18),

                        _buildNavigationStrip(),
                        const SizedBox(height: 28),

                        _buildSectionHeader(
                          eyebrow: 'PROPERTY',
                          title: 'Your saved location',
                          actionText: 'Manage',
                          onAction: () {
                            Navigator.pushNamed(
                              context,
                              '/profile',
                            );
                          },
                        ),

                        const SizedBox(height: 12),

                        _buildPropertyCard(),
                        const SizedBox(height: 26),

                        _buildSafetyFooter(),
                        const SizedBox(height: 86),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
      floatingActionButton: _buildAssistantCard(),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  // =========================================================
  // HEADER
  // =========================================================

  Widget _buildHeader() {
    return Row(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                _navy,
                _blue,
              ],
            ),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: _navy.withValues(alpha: 0.18),
                blurRadius: 18,
                offset: const Offset(0, 7),
              ),
            ],
          ),
          child: const Icon(
            Icons.domain_rounded,
            color: Colors.white,
            size: 25,
          ),
        ),

        const SizedBox(width: 12),

        const Expanded(
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Text(
                'SMART DAMAGE',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: _dark,
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.25,
                ),
              ),
              SizedBox(height: 2),
              Text(
                'Structural intelligence',
                style: TextStyle(
                  color: _muted,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),

        _NotificationButton(
          count: _unreadNotifications,
          onTap: _openNotifications,
        ),

        const SizedBox(width: 8),

        _HeaderButton(
          tooltip: 'Sign Out',
          onTap: _isLoggingOut ? null : _logout,
          child: _isLoggingOut
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: _navy,
                  ),
                )
              : const Icon(
                  Icons.logout_rounded,
                  color: Color(0xFF475569),
                  size: 20,
                ),
        ),
      ],
    );
  }

  // =========================================================
  // HERO
  // =========================================================

  Widget _buildCommandHero() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: _navy.withValues(alpha: 0.24),
            blurRadius: 32,
            offset: const Offset(0, 15),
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
                Color(0xFF071E3D),
                Color(0xFF124E78),
                Color(0xFF0B8C8F),
              ],
              stops: [
                0.0,
                0.55,
                1.0,
              ],
            ),
          ),
          child: Stack(
            children: [
              Positioned(
                right: -70,
                top: -80,
                child: Container(
                  width: 230,
                  height: 230,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white
                        .withValues(alpha: 0.06),
                  ),
                ),
              ),

              Positioned(
                right: -30,
                bottom: -70,
                child: Container(
                  width: 180,
                  height: 180,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFF5EEAD4)
                        .withValues(alpha: 0.08),
                  ),
                ),
              ),

              Positioned(
                right: 12,
                bottom: 48,
                child: Icon(
                  Icons.apartment_rounded,
                  size: 128,
                  color: Colors.white
                      .withValues(alpha: 0.045),
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(22),
                child: _isLoadingProfile
                    ? const SizedBox(
                        height: 255,
                        child: Center(
                          child:
                              CircularProgressIndicator(
                            color: Colors.white,
                          ),
                        ),
                      )
                    : Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 44,
                                height: 44,
                                alignment:
                                    Alignment.center,
                                decoration:
                                    BoxDecoration(
                                  color: Colors.white
                                      .withValues(
                                          alpha: 0.12),
                                  shape:
                                      BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.white
                                        .withValues(
                                            alpha: 0.14),
                                  ),
                                ),
                                child: Text(
                                  _initial,
                                  style:
                                      const TextStyle(
                                    color: Colors.white,
                                    fontSize: 17,
                                    fontWeight:
                                        FontWeight.w900,
                                  ),
                                ),
                              ),

                              const SizedBox(width: 11),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment
                                          .start,
                                  children: [
                                    const Text(
                                      'WELCOME BACK',
                                      style: TextStyle(
                                        color: Color(
                                            0xFF9DDDD9),
                                        fontSize: 9,
                                        fontWeight:
                                            FontWeight
                                                .w900,
                                        letterSpacing:
                                            1.2,
                                      ),
                                    ),
                                    const SizedBox(
                                        height: 2),
                                    Text(
                                      _firstName,
                                      style:
                                          const TextStyle(
                                        color:
                                            Colors.white,
                                        fontSize: 15,
                                        fontWeight:
                                            FontWeight
                                                .w800,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              Container(
                                padding:
                                    const EdgeInsets
                                        .symmetric(
                                  horizontal: 10,
                                  vertical: 7,
                                ),
                                decoration:
                                    BoxDecoration(
                                  color: const Color(
                                          0xFF5EEAD4)
                                      .withValues(
                                          alpha: 0.12),
                                  borderRadius:
                                      BorderRadius
                                          .circular(50),
                                  border: Border.all(
                                    color: const Color(
                                            0xFF5EEAD4)
                                        .withValues(
                                            alpha: 0.2),
                                  ),
                                ),
                                child: const Row(
                                  mainAxisSize:
                                      MainAxisSize.min,
                                  children: [
                                    _StatusDot(),
                                    SizedBox(width: 6),
                                    Text(
                                      'READY',
                                      style: TextStyle(
                                        color: Color(
                                            0xFFB9FFF5),
                                        fontSize: 9,
                                        fontWeight:
                                            FontWeight
                                                .w900,
                                        letterSpacing:
                                            0.7,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 24),

                          const Text(
                            'See damage.\nReport it smarter.',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 29,
                              height: 1.06,
                              fontWeight:
                                  FontWeight.w900,
                              letterSpacing: -0.8,
                            ),
                          ),

                          const SizedBox(height: 11),

                          const SizedBox(
                            width: 360,
                            child: Text(
                              'Capture visible structural damage and let the system assist with crack detection, priority and tracking.',
                              style: TextStyle(
                                color:
                                    Color(0xFFD4E5EC),
                                fontSize: 12.5,
                                height: 1.5,
                                fontWeight:
                                    FontWeight.w500,
                              ),
                            ),
                          ),

                          const SizedBox(height: 22),

                          Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: () {
                                Navigator.pushNamed(
                                  context,
                                  '/report',
                                );
                              },
                              borderRadius:
                                  BorderRadius.circular(
                                      18),
                              child: Ink(
                                height: 58,
                                padding:
                                    const EdgeInsets
                                        .symmetric(
                                  horizontal: 16,
                                ),
                                decoration:
                                    BoxDecoration(
                                  color: Colors.white,
                                  borderRadius:
                                      BorderRadius
                                          .circular(18),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black
                                          .withValues(
                                              alpha:
                                                  0.12),
                                      blurRadius: 20,
                                      offset:
                                          const Offset(
                                              0, 8),
                                    ),
                                  ],
                                ),
                                child: const Row(
                                  children: [
                                    _ScanButtonIcon(),
                                    SizedBox(width: 12),

                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment
                                                .center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment
                                                .start,
                                        children: [
                                          Text(
                                            'REPORT DAMAGE',
                                            style:
                                                TextStyle(
                                              color:
                                                  _dark,
                                              fontSize:
                                                  13,
                                              fontWeight:
                                                  FontWeight
                                                      .w900,
                                              letterSpacing:
                                                  0.35,
                                            ),
                                          ),
                                          SizedBox(
                                              height: 2),
                                          Text(
                                            'Start AI-assisted assessment',
                                            style:
                                                TextStyle(
                                              color:
                                                  _muted,
                                              fontSize:
                                                  9.5,
                                              fontWeight:
                                                  FontWeight
                                                      .w600,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    Icon(
                                      Icons
                                          .arrow_forward_rounded,
                                      color: _teal,
                                      size: 22,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 15),

                          const Row(
                            children: [
                              _MiniFeature(
                                icon: Icons
                                    .psychology_alt_outlined,
                                text: 'AI Detection',
                              ),
                              SizedBox(width: 16),
                              _MiniFeature(
                                icon: Icons
                                    .my_location_rounded,
                                text: 'GPS',
                              ),
                              SizedBox(width: 16),
                              _MiniFeature(
                                icon: Icons
                                    .shield_outlined,
                                text: 'Tracked',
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

  // =========================================================
  // MAIN NAVIGATION
  // =========================================================

  Widget _buildNavigationStrip() {
    return Container(
      padding: const EdgeInsets.all(7),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(23),
        border: Border.all(
          color: const Color(0xFFE4EAF1),
        ),
        boxShadow: [
          BoxShadow(
            color:
                _dark.withValues(alpha: 0.055),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: _NavigationItem(
              icon: Icons
                  .assignment_outlined,
              title: 'Reports',
              subtitle: 'Track',
              color: const Color(0xFF2563EB),
              background:
                  const Color(0xFFEFF6FF),
              onTap: () {
                Navigator.pushNamed(
                  context,
                  '/my-reports',
                );
              },
            ),
          ),

          Container(
            width: 1,
            height: 52,
            color: const Color(0xFFE8EDF3),
          ),

          Expanded(
            child: _NavigationItem(
              icon:
                  Icons.home_work_outlined,
              title: 'Property',
              subtitle: 'Manage',
              color: const Color(0xFF7C3AED),
              background:
                  const Color(0xFFF5F3FF),
              onTap: () {
                Navigator.pushNamed(
                  context,
                  '/profile',
                );
              },
            ),
          ),

          Container(
            width: 1,
            height: 52,
            color: const Color(0xFFE8EDF3),
          ),

          Expanded(
            child: _NavigationItem(
              icon:
                  Icons.auto_awesome_rounded,
              title: 'Assistant',
              subtitle: 'Ask AI',
              color: _teal,
              background:
                  const Color(0xFFECFDFB),
              onTap: _openChatbot,
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // SECTION HEADER
  // =========================================================

  Widget _buildSectionHeader({
    required String eyebrow,
    required String title,
    required String actionText,
    required VoidCallback onAction,
  }) {
    return Row(
      crossAxisAlignment:
          CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Text(
                eyebrow,
                style: const TextStyle(
                  color: _teal,
                  fontSize: 9.5,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.3,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                title,
                style: const TextStyle(
                  color: _dark,
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.35,
                ),
              ),
            ],
          ),
        ),

        TextButton(
          onPressed: onAction,
          style: TextButton.styleFrom(
            foregroundColor: _teal,
            padding: const EdgeInsets.symmetric(
              horizontal: 8,
              vertical: 6,
            ),
          ),
          child: Row(
            children: [
              Text(
                actionText,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(width: 3),
              const Icon(
                Icons.arrow_forward_rounded,
                size: 15,
              ),
            ],
          ),
        ),
      ],
    );
  }

  // =========================================================
  // PROPERTY
  // =========================================================

  Widget _buildPropertyCard() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(
          color: const Color(0xFFE4EAF1),
        ),
        boxShadow: [
          BoxShadow(
            color:
                _dark.withValues(alpha: 0.05),
            blurRadius: 24,
            offset: const Offset(0, 9),
          ),
        ],
      ),
      child: _isLoadingProfile
          ? const Padding(
              padding: EdgeInsets.all(24),
              child: LinearProgressIndicator(),
            )
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(18),
                  child: Row(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(
                          gradient:
                              const LinearGradient(
                            begin:
                                Alignment.topLeft,
                            end:
                                Alignment.bottomRight,
                            colors: [
                              Color(0xFFDDF9F6),
                              Color(0xFFEDF9FF),
                            ],
                          ),
                          borderRadius:
                              BorderRadius.circular(
                                  19),
                        ),
                        child: const Icon(
                          Icons
                              .apartment_rounded,
                          color: _teal,
                          size: 30,
                        ),
                      ),

                      const SizedBox(width: 15),

                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment
                                  .start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    _buildingType
                                            .isNotEmpty
                                        ? _buildingType
                                        : 'Saved Property',
                                    style:
                                        const TextStyle(
                                      color: _dark,
                                      fontSize: 17,
                                      fontWeight:
                                          FontWeight
                                              .w900,
                                    ),
                                  ),
                                ),

                                Container(
                                  padding:
                                      const EdgeInsets
                                          .symmetric(
                                    horizontal: 9,
                                    vertical: 5,
                                  ),
                                  decoration:
                                      BoxDecoration(
                                    color: const Color(
                                        0xFFECFDF5),
                                    borderRadius:
                                        BorderRadius
                                            .circular(
                                                30),
                                  ),
                                  child: const Row(
                                    mainAxisSize:
                                        MainAxisSize
                                            .min,
                                    children: [
                                      Icon(
                                        Icons
                                            .check_circle_rounded,
                                        size: 11,
                                        color: Color(
                                            0xFF059669),
                                      ),
                                      SizedBox(
                                          width: 4),
                                      Text(
                                        'SAVED',
                                        style:
                                            TextStyle(
                                          color: Color(
                                              0xFF047857),
                                          fontSize: 8,
                                          fontWeight:
                                              FontWeight
                                                  .w900,
                                          letterSpacing:
                                              0.5,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 8),

                            Row(
                              crossAxisAlignment:
                                  CrossAxisAlignment
                                      .start,
                              children: [
                                const Icon(
                                  Icons
                                      .location_on_outlined,
                                  size: 16,
                                  color: Color(
                                      0xFF94A3B8),
                                ),
                                const SizedBox(
                                    width: 5),
                                Expanded(
                                  child: Text(
                                    _address.isNotEmpty
                                        ? _address
                                        : 'No address available.',
                                    style:
                                        const TextStyle(
                                      color: _muted,
                                      fontSize: 12,
                                      height: 1.4,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                Container(
                  height: 1,
                  margin: const EdgeInsets.symmetric(
                    horizontal: 18,
                  ),
                  color: const Color(0xFFEEF2F6),
                ),

                InkWell(
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      '/profile',
                    );
                  },
                  borderRadius:
                      const BorderRadius.vertical(
                    bottom: Radius.circular(25),
                  ),
                  child: const Padding(
                    padding: EdgeInsets.fromLTRB(
                      18,
                      13,
                      18,
                      14,
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons
                              .settings_outlined,
                          color: _muted,
                          size: 17,
                        ),
                        SizedBox(width: 7),
                        Expanded(
                          child: Text(
                            'Property details',
                            style: TextStyle(
                              color: _muted,
                              fontSize: 11,
                              fontWeight:
                                  FontWeight.w700,
                            ),
                          ),
                        ),
                        Text(
                          'View & manage',
                          style: TextStyle(
                            color: _teal,
                            fontSize: 11,
                            fontWeight:
                                FontWeight.w800,
                          ),
                        ),
                        SizedBox(width: 5),
                        Icon(
                          Icons
                              .arrow_forward_ios_rounded,
                          color: _teal,
                          size: 12,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  // =========================================================
  // ASSISTANT
  // =========================================================

  Widget _buildAssistantCard() {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: _openChatbot,
        borderRadius: BorderRadius.circular(20),
        child: Ink(
          height: 58,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            color: _navy,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: _navy.withValues(alpha: 0.22),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.auto_awesome_rounded, color: Colors.white, size: 21),
              SizedBox(width: 9),
              Text(
                'AI Assistant',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.1,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSafetyFooter() {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.verified_user_outlined,
          size: 13,
          color: Color(0xFF94A3B8),
        ),
        SizedBox(width: 5),
        Flexible(
          child: Text(
            'AI-assisted reporting • Professional inspection may still be required',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFF94A3B8),
              fontSize: 9,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}

// ===========================================================
// NAVIGATION ITEM
// ===========================================================

class _NavigationItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final Color background;
  final VoidCallback onTap;

  const _NavigationItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.background,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(17),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            vertical: 12,
            horizontal: 4,
          ),
          child: Column(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: background,
                  borderRadius:
                      BorderRadius.circular(13),
                ),
                child: Icon(
                  icon,
                  color: color,
                  size: 20,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: _UserHomeScreenState._dark,
                  fontSize: 11,
                  fontWeight: FontWeight.w900,
                ),
              ),

              const SizedBox(height: 2),

              Text(
                subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: _UserHomeScreenState._muted,
                  fontSize: 8.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ===========================================================
// HEADER BUTTON
// ===========================================================

class _HeaderButton extends StatelessWidget {
  final String tooltip;
  final VoidCallback? onTap;
  final Widget child;

  const _HeaderButton({
    required this.tooltip,
    required this.onTap,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14),
          child: Container(
            width: 43,
            height: 43,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius:
                  BorderRadius.circular(14),
              border: Border.all(
                color: const Color(0xFFE3E9F0),
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF0F172A)
                      .withValues(alpha: 0.035),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}

// ===========================================================
// NOTIFICATIONS
// ===========================================================

class _NotificationButton extends StatelessWidget {
  final int count;
  final VoidCallback onTap;

  const _NotificationButton({
    required this.count,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        _HeaderButton(
          tooltip: 'Notifications',
          onTap: onTap,
          child: const Icon(
            Icons.notifications_none_rounded,
            color: Color(0xFF475569),
            size: 21,
          ),
        ),

        if (count > 0)
          Positioned(
            right: -4,
            top: -5,
            child: Container(
              constraints: const BoxConstraints(
                minWidth: 19,
                minHeight: 19,
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: 5,
              ),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: const Color(0xFFEF4444),
                borderRadius:
                    BorderRadius.circular(20),
                border: Border.all(
                  color:
                      _UserHomeScreenState._background,
                  width: 2,
                ),
              ),
              child: Text(
                count > 99 ? '99+' : '$count',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 8,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

// ===========================================================
// SMALL HERO COMPONENTS
// ===========================================================

class _StatusDot extends StatelessWidget {
  const _StatusDot();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 7,
      height: 7,
      decoration: BoxDecoration(
        color: const Color(0xFF5EEAD4),
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF5EEAD4)
                .withValues(alpha: 0.8),
            blurRadius: 7,
          ),
        ],
      ),
    );
  }
}

class _ScanButtonIcon extends StatelessWidget {
  const _ScanButtonIcon();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF0B6E75),
            Color(0xFF13A8A5),
          ],
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Icon(
        Icons.document_scanner_outlined,
        color: Colors.white,
        size: 20,
      ),
    );
  }
}

class _MiniFeature extends StatelessWidget {
  final IconData icon;
  final String text;

  const _MiniFeature({
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          color: const Color(0xFF8EE7DF),
          size: 13,
        ),
        const SizedBox(width: 5),
        Text(
          text,
          style: const TextStyle(
            color: Color(0xFFC9DDE4),
            fontSize: 9,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _AssistantOnlineDot extends StatelessWidget {
  const _AssistantOnlineDot();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 7,
      height: 7,
      decoration: const BoxDecoration(
        color: Color(0xFF5EEAD4),
        shape: BoxShape.circle,
      ),
    );
  }
}

class _DialogIcon extends StatelessWidget {
  const _DialogIcon();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        color: const Color(0xFFFEE2E2),
        borderRadius: BorderRadius.circular(13),
      ),
      child: const Icon(
        Icons.logout_rounded,
        color: Color(0xFFEF4444),
        size: 21,
      ),
    );
  }
}