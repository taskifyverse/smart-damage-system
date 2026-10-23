// // // // // // import 'package:flutter/material.dart';

// // // // // // import '../services/auth_service.dart';
// // // // // // import '../services/session_service.dart';
// // // // // // import '../theme/app_theme.dart';

// // // // // // class AdminHomeScreen
// // // // // //     extends StatefulWidget {
// // // // // //   const AdminHomeScreen({
// // // // // //     super.key,
// // // // // //   });

// // // // // //   @override
// // // // // //   State<AdminHomeScreen> createState() =>
// // // // // //       _AdminHomeScreenState();
// // // // // // }

// // // // // // class _AdminHomeScreenState
// // // // // //     extends State<AdminHomeScreen> {
// // // // // //   String _fullName = 'Administrator';

// // // // // //   bool _isLoading = true;
// // // // // //   bool _isLoggingOut = false;

// // // // // //   @override
// // // // // //   void initState() {
// // // // // //     super.initState();

// // // // // //     _loadAdmin();
// // // // // //   }

// // // // // //   // ==================================================
// // // // // //   // LOAD ADMIN
// // // // // //   // ==================================================

// // // // // //   Future<void> _loadAdmin() async {
// // // // // //     final name =
// // // // // //         await SessionService.getFullName();

// // // // // //     if (!mounted) return;

// // // // // //     setState(() {
// // // // // //       _fullName =
// // // // // //           name?.trim().isNotEmpty == true
// // // // // //               ? name!
// // // // // //               : 'Administrator';

// // // // // //       _isLoading = false;
// // // // // //     });
// // // // // //   }

// // // // // //   // ==================================================
// // // // // //   // LOGOUT
// // // // // //   // ==================================================

// // // // // //   Future<void> _logout() async {
// // // // // //     if (_isLoggingOut) return;

// // // // // //     final confirmed =
// // // // // //         await showDialog<bool>(
// // // // // //       context: context,

// // // // // //       builder: (context) {
// // // // // //         return AlertDialog(
// // // // // //           title:
// // // // // //               const Text(
// // // // // //             'Sign Out',
// // // // // //           ),

// // // // // //           content:
// // // // // //               const Text(
// // // // // //             'Are you sure you want to sign out of the admin account?',
// // // // // //           ),

// // // // // //           actions: [
// // // // // //             TextButton(
// // // // // //               onPressed: () {
// // // // // //                 Navigator.pop(
// // // // // //                   context,
// // // // // //                   false,
// // // // // //                 );
// // // // // //               },

// // // // // //               child:
// // // // // //                   const Text(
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

// // // // // //               child:
// // // // // //                   const Text(
// // // // // //                 'Sign Out',
// // // // // //               ),
// // // // // //             ),
// // // // // //           ],
// // // // // //         );
// // // // // //       },
// // // // // //     );

// // // // // //     if (confirmed != true ||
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

// // // // // //   String get _firstName {
// // // // // //     final value = _fullName.trim();

// // // // // //     if (value.isEmpty) {
// // // // // //       return 'Admin';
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

// // // // // //         title:
// // // // // //             const Text(
// // // // // //           'Admin Dashboard',
// // // // // //         ),

// // // // // //         actions: [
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
// // // // // //         child: ListView(
// // // // // //           padding:
// // // // // //               const EdgeInsets.fromLTRB(
// // // // // //             20,
// // // // // //             20,
// // // // // //             20,
// // // // // //             32,
// // // // // //           ),

// // // // // //           children: [
// // // // // //             // ========================================
// // // // // //             // ADMIN HEADER
// // // // // //             // ========================================

// // // // // //             Container(
// // // // // //               padding:
// // // // // //                   const EdgeInsets.all(
// // // // // //                 22,
// // // // // //               ),

// // // // // //               decoration:
// // // // // //                   BoxDecoration(
// // // // // //                 color:
// // // // // //                     AppTheme.primary,

// // // // // //                 borderRadius:
// // // // // //                     BorderRadius.circular(
// // // // // //                   22,
// // // // // //                 ),

// // // // // //                 boxShadow: [
// // // // // //                   BoxShadow(
// // // // // //                     color:
// // // // // //                         AppTheme.primary
// // // // // //                             .withValues(
// // // // // //                       alpha: 0.18,
// // // // // //                     ),

// // // // // //                     blurRadius: 24,

// // // // // //                     offset:
// // // // // //                         const Offset(
// // // // // //                       0,
// // // // // //                       10,
// // // // // //                     ),
// // // // // //                   ),
// // // // // //                 ],
// // // // // //               ),

// // // // // //               child: Row(
// // // // // //                 children: [
// // // // // //                   Container(
// // // // // //                     width: 58,
// // // // // //                     height: 58,

// // // // // //                     decoration:
// // // // // //                         BoxDecoration(
// // // // // //                       color: Colors.white
// // // // // //                           .withValues(
// // // // // //                         alpha: 0.12,
// // // // // //                       ),

// // // // // //                       borderRadius:
// // // // // //                           BorderRadius
// // // // // //                               .circular(
// // // // // //                         17,
// // // // // //                       ),
// // // // // //                     ),

// // // // // //                     child: const Icon(
// // // // // //                       Icons
// // // // // //                           .admin_panel_settings_outlined,
// // // // // //                       color:
// // // // // //                           Colors.white,
// // // // // //                       size: 30,
// // // // // //                     ),
// // // // // //                   ),

// // // // // //                   const SizedBox(
// // // // // //                     width: 16,
// // // // // //                   ),

// // // // // //                   Expanded(
// // // // // //                     child: Column(
// // // // // //                       crossAxisAlignment:
// // // // // //                           CrossAxisAlignment
// // // // // //                               .start,

// // // // // //                       children: [
// // // // // //                         Text(
// // // // // //                           _isLoading
// // // // // //                               ? 'Loading...'
// // // // // //                               : 'Welcome, $_firstName',

// // // // // //                           style:
// // // // // //                               const TextStyle(
// // // // // //                             color:
// // // // // //                                 Colors.white,
// // // // // //                             fontSize: 21,
// // // // // //                             fontWeight:
// // // // // //                                 FontWeight
// // // // // //                                     .w800,
// // // // // //                           ),
// // // // // //                         ),

// // // // // //                         const SizedBox(
// // // // // //                           height: 5,
// // // // // //                         ),

// // // // // //                         const Text(
// // // // // //                           'Review reports, monitor locations and manage the damage workflow.',
// // // // // //                           style:
// // // // // //                               TextStyle(
// // // // // //                             color:
// // // // // //                                 Colors.white70,
// // // // // //                             fontSize: 12,
// // // // // //                             height: 1.4,
// // // // // //                           ),
// // // // // //                         ),
// // // // // //                       ],
// // // // // //                     ),
// // // // // //                   ),
// // // // // //                 ],
// // // // // //               ),
// // // // // //             ),

// // // // // //             const SizedBox(
// // // // // //               height: 28,
// // // // // //             ),

// // // // // //             // ========================================
// // // // // //             // OVERVIEW
// // // // // //             // ========================================

// // // // // //             const _AdminSectionHeading(
// // // // // //               title: 'Overview',
// // // // // //               subtitle:
// // // // // //                   'Live report statistics will appear here after API integration.',
// // // // // //             ),

// // // // // //             const SizedBox(
// // // // // //               height: 12,
// // // // // //             ),

// // // // // //             const Row(
// // // // // //               children: [
// // // // // //                 Expanded(
// // // // // //                   child: _SummaryCard(
// // // // // //                     icon: Icons
// // // // // //                         .description_outlined,
// // // // // //                     title:
// // // // // //                         'Total Reports',
// // // // // //                     value: '—',
// // // // // //                   ),
// // // // // //                 ),

// // // // // //                 SizedBox(
// // // // // //                   width: 12,
// // // // // //                 ),

// // // // // //                 Expanded(
// // // // // //                   child: _SummaryCard(
// // // // // //                     icon: Icons
// // // // // //                         .schedule_rounded,
// // // // // //                     title: 'Pending',
// // // // // //                     value: '—',
// // // // // //                   ),
// // // // // //                 ),
// // // // // //               ],
// // // // // //             ),

// // // // // //             const SizedBox(
// // // // // //               height: 12,
// // // // // //             ),

// // // // // //             const Row(
// // // // // //               children: [
// // // // // //                 Expanded(
// // // // // //                   child: _SummaryCard(
// // // // // //                     icon: Icons
// // // // // //                         .manage_search_rounded,
// // // // // //                     title:
// // // // // //                         'Under Review',
// // // // // //                     value: '—',
// // // // // //                   ),
// // // // // //                 ),

// // // // // //                 SizedBox(
// // // // // //                   width: 12,
// // // // // //                 ),

// // // // // //                 Expanded(
// // // // // //                   child: _SummaryCard(
// // // // // //                     icon: Icons
// // // // // //                         .check_circle_outline_rounded,
// // // // // //                     title: 'Resolved',
// // // // // //                     value: '—',
// // // // // //                   ),
// // // // // //                 ),
// // // // // //               ],
// // // // // //             ),

// // // // // //             const SizedBox(
// // // // // //               height: 30,
// // // // // //             ),

// // // // // //             // ========================================
// // // // // //             // MANAGEMENT
// // // // // //             // ========================================

// // // // // //             const _AdminSectionHeading(
// // // // // //               title: 'Report Management',
// // // // // //               subtitle:
// // // // // //                   'Review structural damage reports and manage their workflow.',
// // // // // //             ),

// // // // // //             const SizedBox(
// // // // // //               height: 12,
// // // // // //             ),

// // // // // //             _AdminActionTile(
// // // // // //               icon:
// // // // // //                   Icons.list_alt_rounded,
// // // // // //               title:
// // // // // //                   'All Damage Reports',
// // // // // //               description:
// // // // // //                   'Review all submitted reports and update their status.',

// // // // // //               onTap: () {
// // // // // //                 Navigator.pushNamed(
// // // // // //                   context,
// // // // // //                   '/reports',
// // // // // //                 );
// // // // // //               },
// // // // // //             ),

// // // // // //             const SizedBox(
// // // // // //               height: 12,
// // // // // //             ),

// // // // // //             _AdminActionTile(
// // // // // //               icon:
// // // // // //                   Icons.map_outlined,
// // // // // //               title:
// // // // // //                   'Damage Map',
// // // // // //               description:
// // // // // //                   'View reported structural damage locations on the map.',

// // // // // //               onTap: () {
// // // // // //                 Navigator.pushNamed(
// // // // // //                   context,
// // // // // //                   '/map',
// // // // // //                 );
// // // // // //               },
// // // // // //             ),

// // // // // //             const SizedBox(
// // // // // //               height: 12,
// // // // // //             ),

// // // // // //             _AdminActionTile(
// // // // // //               icon: Icons
// // // // // //                   .published_with_changes_outlined,
// // // // // //               title:
// // // // // //                   'Status Workflow',
// // // // // //               description:
// // // // // //                   'Manage Pending, Under Review and Resolved reports.',

// // // // // //               onTap: () {
// // // // // //                 Navigator.pushNamed(
// // // // // //                   context,
// // // // // //                   '/reports',
// // // // // //                 );
// // // // // //               },
// // // // // //             ),

// // // // // //             const SizedBox(
// // // // // //               height: 24,
// // // // // //             ),

// // // // // //             // ========================================
// // // // // //             // ADMIN NOTE
// // // // // //             // ========================================

// // // // // //             Container(
// // // // // //               padding:
// // // // // //                   const EdgeInsets.all(
// // // // // //                 16,
// // // // // //               ),

// // // // // //               decoration:
// // // // // //                   BoxDecoration(
// // // // // //                 color: AppTheme
// // // // // //                     .accent
// // // // // //                     .withValues(
// // // // // //                   alpha: 0.06,
// // // // // //                 ),

// // // // // //                 borderRadius:
// // // // // //                     BorderRadius.circular(
// // // // // //                   16,
// // // // // //                 ),

// // // // // //                 border: Border.all(
// // // // // //                   color: AppTheme
// // // // // //                       .accent
// // // // // //                       .withValues(
// // // // // //                     alpha: 0.14,
// // // // // //                   ),
// // // // // //                 ),
// // // // // //               ),

// // // // // //               child: const Row(
// // // // // //                 crossAxisAlignment:
// // // // // //                     CrossAxisAlignment.start,

// // // // // //                 children: [
// // // // // //                   Icon(
// // // // // //                     Icons
// // // // // //                         .security_outlined,
// // // // // //                     color:
// // // // // //                         AppTheme.accent,
// // // // // //                     size: 21,
// // // // // //                   ),

// // // // // //                   SizedBox(
// // // // // //                     width: 11,
// // // // // //                   ),

// // // // // //                   Expanded(
// // // // // //                     child: Text(
// // // // // //                       'Administrative actions are protected by role-based backend authorization.',
// // // // // //                       style:
// // // // // //                           TextStyle(
// // // // // //                         color: AppTheme
// // // // // //                             .textSecondary,
// // // // // //                         fontSize: 12,
// // // // // //                         height: 1.4,
// // // // // //                       ),
// // // // // //                     ),
// // // // // //                   ),
// // // // // //                 ],
// // // // // //               ),
// // // // // //             ),
// // // // // //           ],
// // // // // //         ),
// // // // // //       ),
// // // // // //     );
// // // // // //   }
// // // // // // }

// // // // // // // ====================================================
// // // // // // // SECTION HEADING
// // // // // // // ====================================================

// // // // // // class _AdminSectionHeading
// // // // // //     extends StatelessWidget {
// // // // // //   final String title;
// // // // // //   final String subtitle;

// // // // // //   const _AdminSectionHeading({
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
// // // // // // // SUMMARY CARD
// // // // // // // ====================================================

// // // // // // class _SummaryCard
// // // // // //     extends StatelessWidget {
// // // // // //   final IconData icon;
// // // // // //   final String title;
// // // // // //   final String value;

// // // // // //   const _SummaryCard({
// // // // // //     required this.icon,
// // // // // //     required this.title,
// // // // // //     required this.value,
// // // // // //   });

// // // // // //   @override
// // // // // //   Widget build(BuildContext context) {
// // // // // //     return Container(
// // // // // //       constraints:
// // // // // //           const BoxConstraints(
// // // // // //         minHeight: 126,
// // // // // //       ),

// // // // // //       padding:
// // // // // //           const EdgeInsets.all(
// // // // // //         16,
// // // // // //       ),

// // // // // //       decoration:
// // // // // //           BoxDecoration(
// // // // // //         color: Colors.white,

// // // // // //         borderRadius:
// // // // // //             BorderRadius.circular(
// // // // // //           17,
// // // // // //         ),

// // // // // //         border: Border.all(
// // // // // //           color:
// // // // // //               AppTheme.border,
// // // // // //         ),
// // // // // //       ),

// // // // // //       child: Column(
// // // // // //         crossAxisAlignment:
// // // // // //             CrossAxisAlignment.start,

// // // // // //         children: [
// // // // // //           Icon(
// // // // // //             icon,
// // // // // //             color:
// // // // // //                 AppTheme.accent,
// // // // // //             size: 23,
// // // // // //           ),

// // // // // //         const SizedBox(
// // // // // //           height: 18,
// // // // // //         ),
// // // // // //           Text(
// // // // // //             value,

// // // // // //             style:
// // // // // //                 const TextStyle(
// // // // // //               color:
// // // // // //                   AppTheme.textPrimary,
// // // // // //               fontSize: 24,
// // // // // //               fontWeight:
// // // // // //                   FontWeight.w900,
// // // // // //             ),
// // // // // //           ),

// // // // // //           const SizedBox(
// // // // // //             height: 3,
// // // // // //           ),

// // // // // //           Text(
// // // // // //             title,

// // // // // //             style:
// // // // // //                 const TextStyle(
// // // // // //               color:
// // // // // //                   AppTheme.textSecondary,
// // // // // //               fontSize: 11,
// // // // // //               fontWeight:
// // // // // //                   FontWeight.w600,
// // // // // //             ),
// // // // // //           ),
// // // // // //         ],
// // // // // //       ),
// // // // // //     );
// // // // // //   }
// // // // // // }

// // // // // // // ====================================================
// // // // // // // ADMIN ACTION
// // // // // // // ====================================================

// // // // // // class _AdminActionTile
// // // // // //     extends StatelessWidget {
// // // // // //   final IconData icon;
// // // // // //   final String title;
// // // // // //   final String description;
// // // // // //   final VoidCallback onTap;

// // // // // //   const _AdminActionTile({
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
// // // // // //         onTap: onTap,

// // // // // //         borderRadius:
// // // // // //             BorderRadius.circular(
// // // // // //           18,
// // // // // //         ),

// // // // // //         child: Container(
// // // // // //           padding:
// // // // // //               const EdgeInsets.all(
// // // // // //             17,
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

// // // // // //           child: Row(
// // // // // //             children: [
// // // // // //               Container(
// // // // // //                 width: 48,
// // // // // //                 height: 48,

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
// // // // // //                     14,
// // // // // //                   ),
// // // // // //                 ),

// // // // // //                 child: Icon(
// // // // // //                   icon,
// // // // // //                   color:
// // // // // //                       AppTheme.accent,
// // // // // //                   size: 23,
// // // // // //                 ),
// // // // // //               ),

// // // // // //               const SizedBox(
// // // // // //                 width: 14,
// // // // // //               ),

// // // // // //               Expanded(
// // // // // //                 child: Column(
// // // // // //                   crossAxisAlignment:
// // // // // //                       CrossAxisAlignment
// // // // // //                           .start,

// // // // // //                   children: [
// // // // // //                     Text(
// // // // // //                       title,

// // // // // //                       style:
// // // // // //                           const TextStyle(
// // // // // //                         color: AppTheme
// // // // // //                             .textPrimary,
// // // // // //                         fontSize: 14,
// // // // // //                         fontWeight:
// // // // // //                             FontWeight
// // // // // //                                 .w800,
// // // // // //                       ),
// // // // // //                     ),

// // // // // //                     const SizedBox(
// // // // // //                       height: 4,
// // // // // //                     ),

// // // // // //                     Text(
// // // // // //                       description,

// // // // // //                       style:
// // // // // //                           const TextStyle(
// // // // // //                         color: AppTheme
// // // // // //                             .textSecondary,
// // // // // //                         fontSize: 11,
// // // // // //                         height: 1.35,
// // // // // //                       ),
// // // // // //                     ),
// // // // // //                   ],
// // // // // //                 ),
// // // // // //               ),

// // // // // //               const SizedBox(
// // // // // //                 width: 8,
// // // // // //               ),

// // // // // //               const Icon(
// // // // // //                 Icons
// // // // // //                     .chevron_right_rounded,
// // // // // //                 color:
// // // // // //                     AppTheme.textSecondary,
// // // // // //               ),
// // // // // //             ],
// // // // // //           ),
// // // // // //         ),
// // // // // //       ),
// // // // // //     );
// // // // // //   }
// // // // // // }


// // // // // import 'package:flutter/material.dart';

// // // // // import '../services/api_service.dart';
// // // // // import '../services/auth_service.dart';
// // // // // import '../services/session_service.dart';
// // // // // import '../theme/app_theme.dart';

// // // // // class AdminHomeScreen extends StatefulWidget {
// // // // //   const AdminHomeScreen({
// // // // //     super.key,
// // // // //   });

// // // // //   @override
// // // // //   State<AdminHomeScreen> createState() =>
// // // // //       _AdminHomeScreenState();
// // // // // }

// // // // // class _AdminHomeScreenState
// // // // //     extends State<AdminHomeScreen> {
// // // // //   String _fullName = 'Administrator';

// // // // //   bool _isLoading = true;
// // // // //   bool _isLoggingOut = false;
// // // // //   bool _isSummaryLoading = true;

// // // // //   String? _summaryError;

// // // // //   int _totalReports = 0;
// // // // //   int _pendingReports = 0;
// // // // //   int _underReviewReports = 0;
// // // // //   int _resolvedReports = 0;

// // // // //   @override
// // // // //   void initState() {
// // // // //     super.initState();

// // // // //     _loadDashboard();
// // // // //   }

// // // // //   // ==================================================
// // // // //   // LOAD COMPLETE DASHBOARD
// // // // //   // ==================================================

// // // // //   Future<void> _loadDashboard() async {
// // // // //     await Future.wait([
// // // // //       _loadAdmin(),
// // // // //       _loadSummary(),
// // // // //     ]);
// // // // //   }

// // // // //   // ==================================================
// // // // //   // LOAD ADMIN
// // // // //   // ==================================================

// // // // //   Future<void> _loadAdmin() async {
// // // // //     final name =
// // // // //         await SessionService.getFullName();

// // // // //     if (!mounted) return;

// // // // //     setState(() {
// // // // //       _fullName =
// // // // //           name?.trim().isNotEmpty == true
// // // // //               ? name!
// // // // //               : 'Administrator';

// // // // //       _isLoading = false;
// // // // //     });
// // // // //   }

// // // // //   // ==================================================
// // // // //   // LOAD ADMIN SUMMARY
// // // // //   // ==================================================

// // // // //   Future<void> _loadSummary() async {
// // // // //     if (mounted) {
// // // // //       setState(() {
// // // // //         _isSummaryLoading = true;
// // // // //         _summaryError = null;
// // // // //       });
// // // // //     }

// // // // //     try {
// // // // //       final summary =
// // // // //           await ApiService.getAdminSummary();

// // // // //       if (!mounted) return;

// // // // //       setState(() {
// // // // //         _totalReports =
// // // // //             _toInt(summary['total_reports']);

// // // // //         _pendingReports =
// // // // //             _toInt(summary['pending']);

// // // // //         _underReviewReports =
// // // // //             _toInt(summary['under_review']);

// // // // //         _resolvedReports =
// // // // //             _toInt(summary['resolved']);

// // // // //         _isSummaryLoading = false;
// // // // //         _summaryError = null;
// // // // //       });
// // // // //     } catch (e) {
// // // // //       if (!mounted) return;

// // // // //       setState(() {
// // // // //         _isSummaryLoading = false;
// // // // //         _summaryError = e
// // // // //             .toString()
// // // // //             .replaceFirst(
// // // // //               'Exception: ',
// // // // //               '',
// // // // //             );
// // // // //       });
// // // // //     }
// // // // //   }

// // // // //   int _toInt(dynamic value) {
// // // // //     if (value is int) {
// // // // //       return value;
// // // // //     }

// // // // //     if (value is num) {
// // // // //       return value.toInt();
// // // // //     }

// // // // //     return int.tryParse(
// // // // //           value?.toString() ?? '',
// // // // //         ) ??
// // // // //         0;
// // // // //   }

// // // // //   // ==================================================
// // // // //   // REFRESH
// // // // //   // ==================================================

// // // // //   Future<void> _refreshDashboard() async {
// // // // //     await _loadSummary();
// // // // //   }

// // // // //   // ==================================================
// // // // //   // LOGOUT
// // // // //   // ==================================================

// // // // //   Future<void> _logout() async {
// // // // //     if (_isLoggingOut) return;

// // // // //     final confirmed =
// // // // //         await showDialog<bool>(
// // // // //       context: context,
// // // // //       builder: (context) {
// // // // //         return AlertDialog(
// // // // //           title: const Text(
// // // // //             'Sign Out',
// // // // //           ),
// // // // //           content: const Text(
// // // // //             'Are you sure you want to sign out of the admin account?',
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

// // // // //     if (confirmed != true ||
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

// // // // //   String get _firstName {
// // // // //     final value = _fullName.trim();

// // // // //     if (value.isEmpty) {
// // // // //       return 'Admin';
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

// // // // //       appBar: AppBar(
// // // // //         automaticallyImplyLeading:
// // // // //             false,

// // // // //         title: const Text(
// // // // //           'Admin Dashboard',
// // // // //         ),

// // // // //         actions: [
// // // // //           IconButton(
// // // // //             tooltip: 'Refresh Dashboard',
// // // // //             onPressed:
// // // // //                 _isSummaryLoading
// // // // //                     ? null
// // // // //                     : _refreshDashboard,
// // // // //             icon: const Icon(
// // // // //               Icons.refresh_rounded,
// // // // //             ),
// // // // //           ),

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
// // // // //                     Icons.logout_rounded,
// // // // //                   ),
// // // // //           ),

// // // // //           const SizedBox(
// // // // //             width: 8,
// // // // //           ),
// // // // //         ],
// // // // //       ),

// // // // //       body: SafeArea(
// // // // //         child: RefreshIndicator(
// // // // //           onRefresh: _refreshDashboard,

// // // // //           child: ListView(
// // // // //             physics:
// // // // //                 const AlwaysScrollableScrollPhysics(),

// // // // //             padding:
// // // // //                 const EdgeInsets.fromLTRB(
// // // // //               20,
// // // // //               20,
// // // // //               20,
// // // // //               32,
// // // // //             ),

// // // // //             children: [
// // // // //               // ========================================
// // // // //               // ADMIN HEADER
// // // // //               // ========================================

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

// // // // //                       child: const Icon(
// // // // //                         Icons
// // // // //                             .admin_panel_settings_outlined,
// // // // //                         color:
// // // // //                             Colors.white,
// // // // //                         size: 30,
// // // // //                       ),
// // // // //                     ),

// // // // //                     const SizedBox(
// // // // //                       width: 16,
// // // // //                     ),

// // // // //                     Expanded(
// // // // //                       child: Column(
// // // // //                         crossAxisAlignment:
// // // // //                             CrossAxisAlignment
// // // // //                                 .start,

// // // // //                         children: [
// // // // //                           Text(
// // // // //                             _isLoading
// // // // //                                 ? 'Loading...'
// // // // //                                 : 'Welcome, $_firstName',

// // // // //                             style:
// // // // //                                 const TextStyle(
// // // // //                               color:
// // // // //                                   Colors.white,
// // // // //                               fontSize: 21,
// // // // //                               fontWeight:
// // // // //                                   FontWeight
// // // // //                                       .w800,
// // // // //                             ),
// // // // //                           ),

// // // // //                           const SizedBox(
// // // // //                             height: 5,
// // // // //                           ),

// // // // //                           const Text(
// // // // //                             'Review reports, monitor locations and manage the damage workflow.',
// // // // //                             style:
// // // // //                                 TextStyle(
// // // // //                               color:
// // // // //                                   Colors.white70,
// // // // //                               fontSize: 12,
// // // // //                               height: 1.4,
// // // // //                             ),
// // // // //                           ),
// // // // //                         ],
// // // // //                       ),
// // // // //                     ),
// // // // //                   ],
// // // // //                 ),
// // // // //               ),

// // // // //               const SizedBox(
// // // // //                 height: 28,
// // // // //               ),

// // // // //               // ========================================
// // // // //               // OVERVIEW
// // // // //               // ========================================

// // // // //               const _AdminSectionHeading(
// // // // //                 title: 'Overview',
// // // // //                 subtitle:
// // // // //                     'Live statistics from all damage reports in the system.',
// // // // //               ),

// // // // //               const SizedBox(
// // // // //                 height: 12,
// // // // //               ),

// // // // //               if (_summaryError != null)
// // // // //                 _SummaryError(
// // // // //                   message:
// // // // //                       _summaryError!,
// // // // //                   onRetry:
// // // // //                       _loadSummary,
// // // // //                 ),

// // // // //               if (_summaryError != null)
// // // // //                 const SizedBox(
// // // // //                   height: 12,
// // // // //                 ),

// // // // //               Row(
// // // // //                 children: [
// // // // //                   Expanded(
// // // // //                     child: _SummaryCard(
// // // // //                       icon: Icons
// // // // //                           .description_outlined,
// // // // //                       title:
// // // // //                           'Total Reports',
// // // // //                       value:
// // // // //                           _isSummaryLoading
// // // // //                               ? '—'
// // // // //                               : _totalReports
// // // // //                                   .toString(),
// // // // //                     ),
// // // // //                   ),

// // // // //                   const SizedBox(
// // // // //                     width: 12,
// // // // //                   ),

// // // // //                   Expanded(
// // // // //                     child: _SummaryCard(
// // // // //                       icon: Icons
// // // // //                           .schedule_rounded,
// // // // //                       title: 'Pending',
// // // // //                       value:
// // // // //                           _isSummaryLoading
// // // // //                               ? '—'
// // // // //                               : _pendingReports
// // // // //                                   .toString(),
// // // // //                     ),
// // // // //                   ),
// // // // //                 ],
// // // // //               ),

// // // // //               const SizedBox(
// // // // //                 height: 12,
// // // // //               ),

// // // // //               Row(
// // // // //                 children: [
// // // // //                   Expanded(
// // // // //                     child: _SummaryCard(
// // // // //                       icon: Icons
// // // // //                           .manage_search_rounded,
// // // // //                       title:
// // // // //                           'Under Review',
// // // // //                       value:
// // // // //                           _isSummaryLoading
// // // // //                               ? '—'
// // // // //                               : _underReviewReports
// // // // //                                   .toString(),
// // // // //                     ),
// // // // //                   ),

// // // // //                   const SizedBox(
// // // // //                     width: 12,
// // // // //                   ),

// // // // //                   Expanded(
// // // // //                     child: _SummaryCard(
// // // // //                       icon: Icons
// // // // //                           .check_circle_outline_rounded,
// // // // //                       title: 'Resolved',
// // // // //                       value:
// // // // //                           _isSummaryLoading
// // // // //                               ? '—'
// // // // //                               : _resolvedReports
// // // // //                                   .toString(),
// // // // //                     ),
// // // // //                   ),
// // // // //                 ],
// // // // //               ),

// // // // //               if (_isSummaryLoading) ...[
// // // // //                 const SizedBox(
// // // // //                   height: 14,
// // // // //                 ),

// // // // //                 const LinearProgressIndicator(
// // // // //                   minHeight: 2,
// // // // //                 ),
// // // // //               ],

// // // // //               const SizedBox(
// // // // //                 height: 30,
// // // // //               ),

// // // // //               // ========================================
// // // // //               // MANAGEMENT
// // // // //               // ========================================

// // // // //               const _AdminSectionHeading(
// // // // //                 title:
// // // // //                     'Report Management',
// // // // //                 subtitle:
// // // // //                     'Review structural damage reports and manage their workflow.',
// // // // //               ),

// // // // //               const SizedBox(
// // // // //                 height: 12,
// // // // //               ),

// // // // //               _AdminActionTile(
// // // // //                 icon:
// // // // //                     Icons.list_alt_rounded,
// // // // //                 title:
// // // // //                     'All Damage Reports',
// // // // //                 description:
// // // // //                     'Review all submitted reports and update their status.',
// // // // //                 onTap: () async {
// // // // //                   await Navigator.pushNamed(
// // // // //                     context,
// // // // //                     '/reports',
// // // // //                   );

// // // // //                   if (!mounted) return;

// // // // //                   await _loadSummary();
// // // // //                 },
// // // // //               ),

// // // // //               const SizedBox(
// // // // //                 height: 12,
// // // // //               ),

// // // // //               _AdminActionTile(
// // // // //                 icon:
// // // // //                     Icons.map_outlined,
// // // // //                 title:
// // // // //                     'Damage Map',
// // // // //                 description:
// // // // //                     'View reported structural damage locations on the map.',
// // // // //                 onTap: () {
// // // // //                   Navigator.pushNamed(
// // // // //                     context,
// // // // //                     '/map',
// // // // //                   );
// // // // //                 },
// // // // //               ),

// // // // //               const SizedBox(
// // // // //                 height: 12,
// // // // //               ),

// // // // //               _AdminActionTile(
// // // // //                 icon: Icons
// // // // //                     .published_with_changes_outlined,
// // // // //                 title:
// // // // //                     'Status Workflow',
// // // // //                 description:
// // // // //                     'Manage Pending, Under Review and Resolved reports.',
// // // // //                 onTap: () async {
// // // // //                   await Navigator.pushNamed(
// // // // //                     context,
// // // // //                     '/reports',
// // // // //                   );

// // // // //                   if (!mounted) return;

// // // // //                   await _loadSummary();
// // // // //                 },
// // // // //               ),

// // // // //               const SizedBox(
// // // // //                 height: 24,
// // // // //               ),

// // // // //               // ========================================
// // // // //               // ADMIN NOTE
// // // // //               // ========================================

// // // // //               Container(
// // // // //                 padding:
// // // // //                     const EdgeInsets.all(
// // // // //                   16,
// // // // //                 ),

// // // // //                 decoration:
// // // // //                     BoxDecoration(
// // // // //                   color: AppTheme
// // // // //                       .accent
// // // // //                       .withValues(
// // // // //                     alpha: 0.06,
// // // // //                   ),

// // // // //                   borderRadius:
// // // // //                       BorderRadius.circular(
// // // // //                     16,
// // // // //                   ),

// // // // //                   border: Border.all(
// // // // //                     color: AppTheme
// // // // //                         .accent
// // // // //                         .withValues(
// // // // //                       alpha: 0.14,
// // // // //                     ),
// // // // //                   ),
// // // // //                 ),

// // // // //                 child: const Row(
// // // // //                   crossAxisAlignment:
// // // // //                       CrossAxisAlignment
// // // // //                           .start,

// // // // //                   children: [
// // // // //                     Icon(
// // // // //                       Icons
// // // // //                           .security_outlined,
// // // // //                       color:
// // // // //                           AppTheme.accent,
// // // // //                       size: 21,
// // // // //                     ),

// // // // //                     SizedBox(
// // // // //                       width: 11,
// // // // //                     ),

// // // // //                     Expanded(
// // // // //                       child: Text(
// // // // //                         'Administrative actions are protected by role-based backend authorization.',
// // // // //                         style:
// // // // //                             TextStyle(
// // // // //                           color: AppTheme
// // // // //                               .textSecondary,
// // // // //                           fontSize: 12,
// // // // //                           height: 1.4,
// // // // //                         ),
// // // // //                       ),
// // // // //                     ),
// // // // //                   ],
// // // // //                 ),
// // // // //               ),
// // // // //             ],
// // // // //           ),
// // // // //         ),
// // // // //       ),
// // // // //     );
// // // // //   }
// // // // // }

// // // // // // ====================================================
// // // // // // SECTION HEADING
// // // // // // ====================================================

// // // // // class _AdminSectionHeading
// // // // //     extends StatelessWidget {
// // // // //   final String title;
// // // // //   final String subtitle;

// // // // //   const _AdminSectionHeading({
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
// // // // // // SUMMARY CARD
// // // // // // ====================================================

// // // // // class _SummaryCard
// // // // //     extends StatelessWidget {
// // // // //   final IconData icon;
// // // // //   final String title;
// // // // //   final String value;

// // // // //   const _SummaryCard({
// // // // //     required this.icon,
// // // // //     required this.title,
// // // // //     required this.value,
// // // // //   });

// // // // //   @override
// // // // //   Widget build(BuildContext context) {
// // // // //     return Container(
// // // // //       constraints:
// // // // //           const BoxConstraints(
// // // // //         minHeight: 126,
// // // // //       ),

// // // // //       padding:
// // // // //           const EdgeInsets.all(
// // // // //         16,
// // // // //       ),

// // // // //       decoration:
// // // // //           BoxDecoration(
// // // // //         color: Colors.white,

// // // // //         borderRadius:
// // // // //             BorderRadius.circular(
// // // // //           17,
// // // // //         ),

// // // // //         border: Border.all(
// // // // //           color:
// // // // //               AppTheme.border,
// // // // //         ),
// // // // //       ),

// // // // //       child: Column(
// // // // //         crossAxisAlignment:
// // // // //             CrossAxisAlignment.start,

// // // // //         children: [
// // // // //           Icon(
// // // // //             icon,
// // // // //             color:
// // // // //                 AppTheme.accent,
// // // // //             size: 23,
// // // // //           ),

// // // // //           const SizedBox(
// // // // //             height: 18,
// // // // //           ),

// // // // //           Text(
// // // // //             value,
// // // // //             style:
// // // // //                 const TextStyle(
// // // // //               color:
// // // // //                   AppTheme.textPrimary,
// // // // //               fontSize: 24,
// // // // //               fontWeight:
// // // // //                   FontWeight.w900,
// // // // //             ),
// // // // //           ),

// // // // //           const SizedBox(
// // // // //             height: 3,
// // // // //           ),

// // // // //           Text(
// // // // //             title,
// // // // //             style:
// // // // //                 const TextStyle(
// // // // //               color:
// // // // //                   AppTheme.textSecondary,
// // // // //               fontSize: 11,
// // // // //               fontWeight:
// // // // //                   FontWeight.w600,
// // // // //             ),
// // // // //           ),
// // // // //         ],
// // // // //       ),
// // // // //     );
// // // // //   }
// // // // // }

// // // // // // ====================================================
// // // // // // SUMMARY ERROR
// // // // // // ====================================================

// // // // // class _SummaryError
// // // // //     extends StatelessWidget {
// // // // //   final String message;
// // // // //   final Future<void> Function()
// // // // //       onRetry;

// // // // //   const _SummaryError({
// // // // //     required this.message,
// // // // //     required this.onRetry,
// // // // //   });

// // // // //   @override
// // // // //   Widget build(BuildContext context) {
// // // // //     return Container(
// // // // //       padding:
// // // // //           const EdgeInsets.all(
// // // // //         14,
// // // // //       ),

// // // // //       decoration:
// // // // //           BoxDecoration(
// // // // //         color: AppTheme.danger
// // // // //             .withValues(
// // // // //           alpha: 0.06,
// // // // //         ),

// // // // //         borderRadius:
// // // // //             BorderRadius.circular(
// // // // //           14,
// // // // //         ),

// // // // //         border: Border.all(
// // // // //           color: AppTheme.danger
// // // // //               .withValues(
// // // // //             alpha: 0.15,
// // // // //           ),
// // // // //         ),
// // // // //       ),

// // // // //       child: Row(
// // // // //         crossAxisAlignment:
// // // // //             CrossAxisAlignment.start,

// // // // //         children: [
// // // // //           const Icon(
// // // // //             Icons.error_outline_rounded,
// // // // //             color:
// // // // //                 AppTheme.danger,
// // // // //             size: 20,
// // // // //           ),

// // // // //           const SizedBox(
// // // // //             width: 10,
// // // // //           ),

// // // // //           Expanded(
// // // // //             child: Column(
// // // // //               crossAxisAlignment:
// // // // //                   CrossAxisAlignment.start,

// // // // //               children: [
// // // // //                 const Text(
// // // // //                   'Unable to load statistics',
// // // // //                   style:
// // // // //                       TextStyle(
// // // // //                     color: AppTheme
// // // // //                         .textPrimary,
// // // // //                     fontSize: 12,
// // // // //                     fontWeight:
// // // // //                         FontWeight.w800,
// // // // //                   ),
// // // // //                 ),

// // // // //                 const SizedBox(
// // // // //                   height: 3,
// // // // //                 ),

// // // // //                 Text(
// // // // //                   message,
// // // // //                   maxLines: 2,
// // // // //                   overflow:
// // // // //                       TextOverflow
// // // // //                           .ellipsis,
// // // // //                   style:
// // // // //                       const TextStyle(
// // // // //                     color: AppTheme
// // // // //                         .textSecondary,
// // // // //                     fontSize: 10,
// // // // //                   ),
// // // // //                 ),
// // // // //               ],
// // // // //             ),
// // // // //           ),

// // // // //           const SizedBox(
// // // // //             width: 8,
// // // // //           ),

// // // // //           TextButton(
// // // // //             onPressed: () {
// // // // //               onRetry();
// // // // //             },
// // // // //             child:
// // // // //                 const Text(
// // // // //               'Retry',
// // // // //             ),
// // // // //           ),
// // // // //         ],
// // // // //       ),
// // // // //     );
// // // // //   }
// // // // // }

// // // // // // ====================================================
// // // // // // ADMIN ACTION
// // // // // // ====================================================

// // // // // class _AdminActionTile
// // // // //     extends StatelessWidget {
// // // // //   final IconData icon;
// // // // //   final String title;
// // // // //   final String description;
// // // // //   final VoidCallback onTap;

// // // // //   const _AdminActionTile({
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
// // // // //         onTap: onTap,

// // // // //         borderRadius:
// // // // //             BorderRadius.circular(
// // // // //           18,
// // // // //         ),

// // // // //         child: Container(
// // // // //           padding:
// // // // //               const EdgeInsets.all(
// // // // //             17,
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

// // // // //           child: Row(
// // // // //             children: [
// // // // //               Container(
// // // // //                 width: 48,
// // // // //                 height: 48,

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
// // // // //                     14,
// // // // //                   ),
// // // // //                 ),

// // // // //                 child: Icon(
// // // // //                   icon,
// // // // //                   color:
// // // // //                       AppTheme.accent,
// // // // //                   size: 23,
// // // // //                 ),
// // // // //               ),

// // // // //               const SizedBox(
// // // // //                 width: 14,
// // // // //               ),

// // // // //               Expanded(
// // // // //                 child: Column(
// // // // //                   crossAxisAlignment:
// // // // //                       CrossAxisAlignment
// // // // //                           .start,

// // // // //                   children: [
// // // // //                     Text(
// // // // //                       title,

// // // // //                       style:
// // // // //                           const TextStyle(
// // // // //                         color: AppTheme
// // // // //                             .textPrimary,
// // // // //                         fontSize: 14,
// // // // //                         fontWeight:
// // // // //                             FontWeight
// // // // //                                 .w800,
// // // // //                       ),
// // // // //                     ),

// // // // //                     const SizedBox(
// // // // //                       height: 4,
// // // // //                     ),

// // // // //                     Text(
// // // // //                       description,

// // // // //                       style:
// // // // //                           const TextStyle(
// // // // //                         color: AppTheme
// // // // //                             .textSecondary,
// // // // //                         fontSize: 11,
// // // // //                         height: 1.35,
// // // // //                       ),
// // // // //                     ),
// // // // //                   ],
// // // // //                 ),
// // // // //               ),

// // // // //               const SizedBox(
// // // // //                 width: 8,
// // // // //               ),

// // // // //               const Icon(
// // // // //                 Icons
// // // // //                     .chevron_right_rounded,
// // // // //                 color:
// // // // //                     AppTheme.textSecondary,
// // // // //               ),
// // // // //             ],
// // // // //           ),
// // // // //         ),
// // // // //       ),
// // // // //     );
// // // // //   }
// // // // // }

// // // // import 'package:flutter/material.dart';

// // // // import '../services/api_service.dart';
// // // // import '../services/auth_service.dart';
// // // // import '../services/session_service.dart';
// // // // import '../theme/app_theme.dart';

// // // // class AdminHomeScreen
// // // //     extends StatefulWidget {
// // // //   const AdminHomeScreen({
// // // //     super.key,
// // // //   });

// // // //   @override
// // // //   State<AdminHomeScreen> createState() =>
// // // //       _AdminHomeScreenState();
// // // // }

// // // // class _AdminHomeScreenState
// // // //     extends State<AdminHomeScreen> {
// // // //   String _fullName = 'Administrator';

// // // //   bool _isLoading = true;
// // // //   bool _isLoggingOut = false;
// // // //   bool _isSummaryLoading = true;

// // // //   Map<String, dynamic> _summary = {};

// // // //   @override
// // // //   void initState() {
// // // //     super.initState();

// // // //     _loadAdmin();
// // // //     _loadSummary();
// // // //   }

// // // //   // ==================================================
// // // //   // LOAD ADMIN
// // // //   // ==================================================

// // // //   Future<void> _loadAdmin() async {
// // // //     final name =
// // // //         await SessionService.getFullName();

// // // //     if (!mounted) return;

// // // //     setState(() {
// // // //       _fullName =
// // // //           name?.trim().isNotEmpty == true
// // // //               ? name!
// // // //               : 'Administrator';

// // // //       _isLoading = false;
// // // //     });
// // // //   }

// // // //   // ==================================================
// // // //   // LOAD DASHBOARD ANALYTICS
// // // //   // ==================================================

// // // //   Future<void> _loadSummary() async {
// // // //     try {
// // // //       final data =
// // // //           await ApiService.getAdminSummary();

// // // //       if (!mounted) return;

// // // //       setState(() {
// // // //         _summary = data;
// // // //         _isSummaryLoading = false;
// // // //       });
// // // //     } catch (e) {
// // // //       if (!mounted) return;

// // // //       setState(() {
// // // //         _isSummaryLoading = false;
// // // //       });

// // // //       ScaffoldMessenger.of(context)
// // // //           .showSnackBar(
// // // //         SnackBar(
// // // //           content: Text(
// // // //             'Unable to load dashboard analytics: $e',
// // // //           ),
// // // //         ),
// // // //       );
// // // //     }
// // // //   }

// // // //   int _count(String key) {
// // // //     final value = _summary[key];

// // // //     if (value is int) return value;
// // // //     if (value is num) return value.toInt();

// // // //     return int.tryParse(
// // // //           value?.toString() ?? '',
// // // //         ) ??
// // // //         0;
// // // //   }

// // // //   String _displayCount(String key) {
// // // //     if (_isSummaryLoading) return '—';
// // // //     return _count(key).toString();
// // // //   }

// // // //   Future<void> _refreshDashboard() async {
// // // //     await _loadSummary();
// // // //   }

// // // //   // ==================================================
// // // //   // LOGOUT
// // // //   // ==================================================

// // // //   Future<void> _logout() async {
// // // //     if (_isLoggingOut) return;

// // // //     final confirmed =
// // // //         await showDialog<bool>(
// // // //       context: context,

// // // //       builder: (context) {
// // // //         return AlertDialog(
// // // //           title:
// // // //               const Text(
// // // //             'Sign Out',
// // // //           ),

// // // //           content:
// // // //               const Text(
// // // //             'Are you sure you want to sign out of the admin account?',
// // // //           ),

// // // //           actions: [
// // // //             TextButton(
// // // //               onPressed: () {
// // // //                 Navigator.pop(
// // // //                   context,
// // // //                   false,
// // // //                 );
// // // //               },

// // // //               child:
// // // //                   const Text(
// // // //                 'Cancel',
// // // //               ),
// // // //             ),

// // // //             ElevatedButton(
// // // //               onPressed: () {
// // // //                 Navigator.pop(
// // // //                   context,
// // // //                   true,
// // // //                 );
// // // //               },

// // // //               child:
// // // //                   const Text(
// // // //                 'Sign Out',
// // // //               ),
// // // //             ),
// // // //           ],
// // // //         );
// // // //       },
// // // //     );

// // // //     if (confirmed != true ||
// // // //         !mounted) {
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
// // // //       return 'Admin';
// // // //     }

// // // //     return value.split(' ').first;
// // // //   }

// // // //   // ==================================================
// // // //   // UI
// // // //   // ==================================================

// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //     return Scaffold(
// // // //       backgroundColor:
// // // //           AppTheme.background,

// // // //       appBar: AppBar(
// // // //         automaticallyImplyLeading:
// // // //             false,

// // // //         title:
// // // //             const Text(
// // // //           'Admin Dashboard',
// // // //         ),

// // // //         actions: [
// // // //           IconButton(
// // // //             tooltip: 'Sign Out',

// // // //             onPressed:
// // // //                 _isLoggingOut
// // // //                     ? null
// // // //                     : _logout,

// // // //             icon: _isLoggingOut
// // // //                 ? const SizedBox(
// // // //                     width: 20,
// // // //                     height: 20,

// // // //                     child:
// // // //                         CircularProgressIndicator(
// // // //                       strokeWidth: 2,
// // // //                     ),
// // // //                   )
// // // //                 : const Icon(
// // // //                     Icons.logout_rounded,
// // // //                   ),
// // // //           ),

// // // //           const SizedBox(
// // // //             width: 8,
// // // //           ),
// // // //         ],
// // // //       ),

// // // //       body: SafeArea(
// // // //         child: ListView(
// // // //           padding:
// // // //               const EdgeInsets.fromLTRB(
// // // //             20,
// // // //             20,
// // // //             20,
// // // //             32,
// // // //           ),

// // // //           children: [
// // // //             // ========================================
// // // //             // ADMIN HEADER
// // // //             // ========================================

// // // //             Container(
// // // //               padding:
// // // //                   const EdgeInsets.all(
// // // //                 22,
// // // //               ),

// // // //               decoration:
// // // //                   BoxDecoration(
// // // //                 color:
// // // //                     AppTheme.primary,

// // // //                 borderRadius:
// // // //                     BorderRadius.circular(
// // // //                   22,
// // // //                 ),

// // // //                 boxShadow: [
// // // //                   BoxShadow(
// // // //                     color:
// // // //                         AppTheme.primary
// // // //                             .withValues(
// // // //                       alpha: 0.18,
// // // //                     ),

// // // //                     blurRadius: 24,

// // // //                     offset:
// // // //                         const Offset(
// // // //                       0,
// // // //                       10,
// // // //                     ),
// // // //                   ),
// // // //                 ],
// // // //               ),

// // // //               child: Row(
// // // //                 children: [
// // // //                   Container(
// // // //                     width: 58,
// // // //                     height: 58,

// // // //                     decoration:
// // // //                         BoxDecoration(
// // // //                       color: Colors.white
// // // //                           .withValues(
// // // //                         alpha: 0.12,
// // // //                       ),

// // // //                       borderRadius:
// // // //                           BorderRadius
// // // //                               .circular(
// // // //                         17,
// // // //                       ),
// // // //                     ),

// // // //                     child: const Icon(
// // // //                       Icons
// // // //                           .admin_panel_settings_outlined,
// // // //                       color:
// // // //                           Colors.white,
// // // //                       size: 30,
// // // //                     ),
// // // //                   ),

// // // //                   const SizedBox(
// // // //                     width: 16,
// // // //                   ),

// // // //                   Expanded(
// // // //                     child: Column(
// // // //                       crossAxisAlignment:
// // // //                           CrossAxisAlignment
// // // //                               .start,

// // // //                       children: [
// // // //                         Text(
// // // //                           _isLoading
// // // //                               ? 'Loading...'
// // // //                               : 'Welcome, $_firstName',

// // // //                           style:
// // // //                               const TextStyle(
// // // //                             color:
// // // //                                 Colors.white,
// // // //                             fontSize: 21,
// // // //                             fontWeight:
// // // //                                 FontWeight
// // // //                                     .w800,
// // // //                           ),
// // // //                         ),

// // // //                         const SizedBox(
// // // //                           height: 5,
// // // //                         ),

// // // //                         const Text(
// // // //                           'Review reports, monitor locations and manage the damage workflow.',
// // // //                           style:
// // // //                               TextStyle(
// // // //                             color:
// // // //                                 Colors.white70,
// // // //                             fontSize: 12,
// // // //                             height: 1.4,
// // // //                           ),
// // // //                         ),
// // // //                       ],
// // // //                     ),
// // // //                   ),
// // // //                 ],
// // // //               ),
// // // //             ),

// // // //             const SizedBox(
// // // //               height: 28,
// // // //             ),

// // // //             // ========================================
// // // //             // OVERVIEW
// // // //             // ========================================

// // // //             _AdminSectionHeading(
// // // //               title: 'Overview',
// // // //               subtitle:
// // // //                   'Live structural damage and workflow statistics.',
// // // //               trailing: IconButton(
// // // //                 tooltip: 'Refresh',
// // // //                 onPressed: _isSummaryLoading
// // // //                     ? null
// // // //                     : _refreshDashboard,
// // // //                 icon: const Icon(
// // // //                   Icons.refresh_rounded,
// // // //                 ),
// // // //               ),
// // // //             ),

// // // //             const SizedBox(height: 12),

// // // //             Row(
// // // //               children: [
// // // //                 Expanded(
// // // //                   child: _SummaryCard(
// // // //                     icon: Icons.description_outlined,
// // // //                     title: 'Total Reports',
// // // //                     value: _displayCount(
// // // //                       'total_reports',
// // // //                     ),
// // // //                   ),
// // // //                 ),
// // // //                 const SizedBox(width: 12),
// // // //                 Expanded(
// // // //                   child: _SummaryCard(
// // // //                     icon: Icons.warning_amber_rounded,
// // // //                     title: 'High Priority',
// // // //                     value: _displayCount(
// // // //                       'high_priority',
// // // //                     ),
// // // //                   ),
// // // //                 ),
// // // //               ],
// // // //             ),

// // // //             const SizedBox(height: 12),

// // // //             Row(
// // // //               children: [
// // // //                 Expanded(
// // // //                   child: _SummaryCard(
// // // //                     icon: Icons.priority_high_rounded,
// // // //                     title: 'Medium Priority',
// // // //                     value: _displayCount(
// // // //                       'medium_priority',
// // // //                     ),
// // // //                   ),
// // // //                 ),
// // // //                 const SizedBox(width: 12),
// // // //                 Expanded(
// // // //                   child: _SummaryCard(
// // // //                     icon: Icons.low_priority_rounded,
// // // //                     title: 'Low Priority',
// // // //                     value: _displayCount(
// // // //                       'low_priority',
// // // //                     ),
// // // //                   ),
// // // //                 ),
// // // //               ],
// // // //             ),

// // // //             const SizedBox(height: 12),

// // // //             Row(
// // // //               children: [
// // // //                 Expanded(
// // // //                   child: _SummaryCard(
// // // //                     icon: Icons.schedule_rounded,
// // // //                     title: 'Pending',
// // // //                     value: _displayCount(
// // // //                       'pending',
// // // //                     ),
// // // //                   ),
// // // //                 ),
// // // //                 const SizedBox(width: 12),
// // // //                 Expanded(
// // // //                   child: _SummaryCard(
// // // //                     icon: Icons.manage_search_rounded,
// // // //                     title: 'Under Review',
// // // //                     value: _displayCount(
// // // //                       'under_review',
// // // //                     ),
// // // //                   ),
// // // //                 ),
// // // //               ],
// // // //             ),

// // // //             const SizedBox(height: 12),

// // // //             Row(
// // // //               children: [
// // // //                 Expanded(
// // // //                   child: _SummaryCard(
// // // //                     icon: Icons.check_circle_outline_rounded,
// // // //                     title: 'Resolved',
// // // //                     value: _displayCount(
// // // //                       'resolved',
// // // //                     ),
// // // //                   ),
// // // //                 ),
// // // //                 const SizedBox(width: 12),
// // // //                 Expanded(
// // // //                   child: _SummaryCard(
// // // //                     icon: Icons.crisis_alert_rounded,
// // // //                     title: 'Crack Detected',
// // // //                     value: _displayCount(
// // // //                       'crack_reports',
// // // //                     ),
// // // //                   ),
// // // //                 ),
// // // //               ],
// // // //             ),

// // // //             const SizedBox(height: 12),

// // // //             Row(
// // // //               children: [
// // // //                 Expanded(
// // // //                   child: _SummaryCard(
// // // //                     icon: Icons.verified_outlined,
// // // //                     title: 'No Crack',
// // // //                     value: _displayCount(
// // // //                       'no_crack_reports',
// // // //                     ),
// // // //                   ),
// // // //                 ),
// // // //                 const SizedBox(width: 12),
// // // //                 Expanded(
// // // //                   child: _SummaryCard(
// // // //                     icon: Icons.people_outline_rounded,
// // // //                     title: 'Users',
// // // //                     value: _displayCount(
// // // //                       'registered_users',
// // // //                     ),
// // // //                   ),
// // // //                 ),
// // // //               ],
// // // //             ),

// // // //             const SizedBox(height: 24),

// // // //             _PriorityDistributionCard(
// // // //               high: _count('high_priority'),
// // // //               medium: _count('medium_priority'),
// // // //               low: _count('low_priority'),
// // // //               loading: _isSummaryLoading,
// // // //             ),

// // // //             const SizedBox(height: 30),

// // // //             // ========================================
// // // //             // MANAGEMENT
// // // //             // ========================================

// // // //             const _AdminSectionHeading(
// // // //               title: 'Report Management',
// // // //               subtitle:
// // // //                   'Review structural damage reports and manage their workflow.',
// // // //             ),

// // // //             const SizedBox(
// // // //               height: 12,
// // // //             ),

// // // //             _AdminActionTile(
// // // //               icon:
// // // //                   Icons.list_alt_rounded,
// // // //               title:
// // // //                   'All Damage Reports',
// // // //               description:
// // // //                   'Review all submitted reports and update their status.',

// // // //               onTap: () {
// // // //                 Navigator.pushNamed(
// // // //                   context,
// // // //                   '/reports',
// // // //                 );
// // // //               },
// // // //             ),

// // // //             const SizedBox(
// // // //               height: 12,
// // // //             ),

// // // //             _AdminActionTile(
// // // //               icon:
// // // //                   Icons.map_outlined,
// // // //               title:
// // // //                   'Damage Map',
// // // //               description:
// // // //                   'View reported structural damage locations on the map.',

// // // //               onTap: () {
// // // //                 Navigator.pushNamed(
// // // //                   context,
// // // //                   '/map',
// // // //                 );
// // // //               },
// // // //             ),

// // // //             const SizedBox(
// // // //               height: 12,
// // // //             ),

// // // //             _AdminActionTile(
// // // //               icon: Icons
// // // //                   .published_with_changes_outlined,
// // // //               title:
// // // //                   'Status Workflow',
// // // //               description:
// // // //                   'Manage Pending, Under Review and Resolved reports.',

// // // //               onTap: () {
// // // //                 Navigator.pushNamed(
// // // //                   context,
// // // //                   '/reports',
// // // //                 );
// // // //               },
// // // //             ),

// // // //             const SizedBox(
// // // //               height: 24,
// // // //             ),

// // // //             // ========================================
// // // //             // ADMIN NOTE
// // // //             // ========================================

// // // //             Container(
// // // //               padding:
// // // //                   const EdgeInsets.all(
// // // //                 16,
// // // //               ),

// // // //               decoration:
// // // //                   BoxDecoration(
// // // //                 color: AppTheme
// // // //                     .accent
// // // //                     .withValues(
// // // //                   alpha: 0.06,
// // // //                 ),

// // // //                 borderRadius:
// // // //                     BorderRadius.circular(
// // // //                   16,
// // // //                 ),

// // // //                 border: Border.all(
// // // //                   color: AppTheme
// // // //                       .accent
// // // //                       .withValues(
// // // //                     alpha: 0.14,
// // // //                   ),
// // // //                 ),
// // // //               ),

// // // //               child: const Row(
// // // //                 crossAxisAlignment:
// // // //                     CrossAxisAlignment.start,

// // // //                 children: [
// // // //                   Icon(
// // // //                     Icons
// // // //                         .security_outlined,
// // // //                     color:
// // // //                         AppTheme.accent,
// // // //                     size: 21,
// // // //                   ),

// // // //                   SizedBox(
// // // //                     width: 11,
// // // //                   ),

// // // //                   Expanded(
// // // //                     child: Text(
// // // //                       'Administrative actions are protected by role-based backend authorization.',
// // // //                       style:
// // // //                           TextStyle(
// // // //                         color: AppTheme
// // // //                             .textSecondary,
// // // //                         fontSize: 12,
// // // //                         height: 1.4,
// // // //                       ),
// // // //                     ),
// // // //                   ),
// // // //                 ],
// // // //               ),
// // // //             ),
// // // //           ],
// // // //         ),
// // // //       ),
// // // //     );
// // // //   }
// // // // }

// // // // // ====================================================
// // // // // SECTION HEADING
// // // // // ====================================================

// // // // class _AdminSectionHeading
// // // //     extends StatelessWidget {
// // // //   final String title;
// // // //   final String subtitle;
// // // //   final Widget? trailing;

// // // //   const _AdminSectionHeading({
// // // //     required this.title,
// // // //     required this.subtitle,
// // // //     this.trailing,
// // // //   });

// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //     return Row(
// // // //       crossAxisAlignment:
// // // //           CrossAxisAlignment.start,
// // // //       children: [
// // // //         Expanded(
// // // //           child: Column(
// // // //             crossAxisAlignment:
// // // //                 CrossAxisAlignment.start,
// // // //             children: [
// // // //               Text(
// // // //                 title,
// // // //                 style: const TextStyle(
// // // //                   fontSize: 18,
// // // //                   fontWeight:
// // // //                       FontWeight.w800,
// // // //                 ),
// // // //               ),
// // // //               const SizedBox(height: 4),
// // // //               Text(
// // // //                 subtitle,
// // // //                 style: TextStyle(
// // // //                   color: Colors.grey.shade600,
// // // //                   fontSize: 12,
// // // //                   height: 1.4,
// // // //                 ),
// // // //               ),
// // // //             ],
// // // //           ),
// // // //         ),
// // // //         if (trailing != null) trailing!,
// // // //       ],
// // // //     );
// // // //   }
// // // // }

// // // // // ====================================================
// // // // // SUMMARY CARD
// // // // // ====================================================

// // // // class _SummaryCard
// // // //     extends StatelessWidget {
// // // //   final IconData icon;
// // // //   final String title;
// // // //   final String value;

// // // //   const _SummaryCard({
// // // //     required this.icon,
// // // //     required this.title,
// // // //     required this.value,
// // // //   });

// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //     return Container(
// // // //       constraints:
// // // //           const BoxConstraints(
// // // //         minHeight: 126,
// // // //       ),

// // // //       padding:
// // // //           const EdgeInsets.all(
// // // //         16,
// // // //       ),

// // // //       decoration:
// // // //           BoxDecoration(
// // // //         color: Colors.white,

// // // //         borderRadius:
// // // //             BorderRadius.circular(
// // // //           17,
// // // //         ),

// // // //         border: Border.all(
// // // //           color:
// // // //               AppTheme.border,
// // // //         ),
// // // //       ),

// // // //       child: Column(
// // // //         crossAxisAlignment:
// // // //             CrossAxisAlignment.start,

// // // //         children: [
// // // //           Icon(
// // // //             icon,
// // // //             color:
// // // //                 AppTheme.accent,
// // // //             size: 23,
// // // //           ),

// // // //         const SizedBox(
// // // //           height: 18,
// // // //         ),
// // // //           Text(
// // // //             value,

// // // //             style:
// // // //                 const TextStyle(
// // // //               color:
// // // //                   AppTheme.textPrimary,
// // // //               fontSize: 24,
// // // //               fontWeight:
// // // //                   FontWeight.w900,
// // // //             ),
// // // //           ),

// // // //           const SizedBox(
// // // //             height: 3,
// // // //           ),

// // // //           Text(
// // // //             title,

// // // //             style:
// // // //                 const TextStyle(
// // // //               color:
// // // //                   AppTheme.textSecondary,
// // // //               fontSize: 11,
// // // //               fontWeight:
// // // //                   FontWeight.w600,
// // // //             ),
// // // //           ),
// // // //         ],
// // // //       ),
// // // //     );
// // // //   }
// // // // }

// // // // // ====================================================
// // // // // ADMIN ACTION
// // // // // ====================================================

// // // // class _AdminActionTile
// // // //     extends StatelessWidget {
// // // //   final IconData icon;
// // // //   final String title;
// // // //   final String description;
// // // //   final VoidCallback onTap;

// // // //   const _AdminActionTile({
// // // //     required this.icon,
// // // //     required this.title,
// // // //     required this.description,
// // // //     required this.onTap,
// // // //   });

// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //     return Material(
// // // //       color: Colors.white,

// // // //       borderRadius:
// // // //           BorderRadius.circular(
// // // //         18,
// // // //       ),

// // // //       child: InkWell(
// // // //         onTap: onTap,

// // // //         borderRadius:
// // // //             BorderRadius.circular(
// // // //           18,
// // // //         ),

// // // //         child: Container(
// // // //           padding:
// // // //               const EdgeInsets.all(
// // // //             17,
// // // //           ),

// // // //           decoration:
// // // //               BoxDecoration(
// // // //             borderRadius:
// // // //                 BorderRadius.circular(
// // // //               18,
// // // //             ),

// // // //             border: Border.all(
// // // //               color:
// // // //                   AppTheme.border,
// // // //             ),
// // // //           ),

// // // //           child: Row(
// // // //             children: [
// // // //               Container(
// // // //                 width: 48,
// // // //                 height: 48,

// // // //                 decoration:
// // // //                     BoxDecoration(
// // // //                   color: AppTheme
// // // //                       .accent
// // // //                       .withValues(
// // // //                     alpha: 0.09,
// // // //                   ),

// // // //                   borderRadius:
// // // //                       BorderRadius
// // // //                           .circular(
// // // //                     14,
// // // //                   ),
// // // //                 ),

// // // //                 child: Icon(
// // // //                   icon,
// // // //                   color:
// // // //                       AppTheme.accent,
// // // //                   size: 23,
// // // //                 ),
// // // //               ),

// // // //               const SizedBox(
// // // //                 width: 14,
// // // //               ),

// // // //               Expanded(
// // // //                 child: Column(
// // // //                   crossAxisAlignment:
// // // //                       CrossAxisAlignment
// // // //                           .start,

// // // //                   children: [
// // // //                     Text(
// // // //                       title,

// // // //                       style:
// // // //                           const TextStyle(
// // // //                         color: AppTheme
// // // //                             .textPrimary,
// // // //                         fontSize: 14,
// // // //                         fontWeight:
// // // //                             FontWeight
// // // //                                 .w800,
// // // //                       ),
// // // //                     ),

// // // //                     const SizedBox(
// // // //                       height: 4,
// // // //                     ),

// // // //                     Text(
// // // //                       description,

// // // //                       style:
// // // //                           const TextStyle(
// // // //                         color: AppTheme
// // // //                             .textSecondary,
// // // //                         fontSize: 11,
// // // //                         height: 1.35,
// // // //                       ),
// // // //                     ),
// // // //                   ],
// // // //                 ),
// // // //               ),

// // // //               const SizedBox(
// // // //                 width: 8,
// // // //               ),

// // // //               const Icon(
// // // //                 Icons
// // // //                     .chevron_right_rounded,
// // // //                 color:
// // // //                     AppTheme.textSecondary,
// // // //               ),
// // // //             ],
// // // //           ),
// // // //         ),
// // // //       ),
// // // //     );
// // // //   }
// // // // }

// // // // class _PriorityDistributionCard
// // // //     extends StatelessWidget {
// // // //   final int high;
// // // //   final int medium;
// // // //   final int low;
// // // //   final bool loading;

// // // //   const _PriorityDistributionCard({
// // // //     required this.high,
// // // //     required this.medium,
// // // //     required this.low,
// // // //     required this.loading,
// // // //   });

// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //     final maxValue = [
// // // //       high,
// // // //       medium,
// // // //       low,
// // // //       1,
// // // //     ].reduce((a, b) => a > b ? a : b);

// // // //     return Container(
// // // //       padding: const EdgeInsets.all(18),
// // // //       decoration: BoxDecoration(
// // // //         color: Colors.white,
// // // //         borderRadius:
// // // //             BorderRadius.circular(18),
// // // //         border: Border.all(
// // // //           color: Colors.grey.shade200,
// // // //         ),
// // // //       ),
// // // //       child: Column(
// // // //         crossAxisAlignment:
// // // //             CrossAxisAlignment.start,
// // // //         children: [
// // // //           const Text(
// // // //             'Priority Distribution',
// // // //             style: TextStyle(
// // // //               fontSize: 16,
// // // //               fontWeight: FontWeight.w800,
// // // //             ),
// // // //           ),
// // // //           const SizedBox(height: 4),
// // // //           Text(
// // // //             'Reports grouped by calculated repair priority.',
// // // //             style: TextStyle(
// // // //               color: Colors.grey.shade600,
// // // //               fontSize: 12,
// // // //             ),
// // // //           ),
// // // //           const SizedBox(height: 18),
// // // //           if (loading)
// // // //             const Center(
// // // //               child: Padding(
// // // //                 padding:
// // // //                     EdgeInsets.all(16),
// // // //                 child:
// // // //                     CircularProgressIndicator(),
// // // //               ),
// // // //             )
// // // //           else ...[
// // // //             _PriorityBar(
// // // //               label: 'High',
// // // //               value: high,
// // // //               maxValue: maxValue,
// // // //             ),
// // // //             const SizedBox(height: 14),
// // // //             _PriorityBar(
// // // //               label: 'Medium',
// // // //               value: medium,
// // // //               maxValue: maxValue,
// // // //             ),
// // // //             const SizedBox(height: 14),
// // // //             _PriorityBar(
// // // //               label: 'Low',
// // // //               value: low,
// // // //               maxValue: maxValue,
// // // //             ),
// // // //           ],
// // // //         ],
// // // //       ),
// // // //     );
// // // //   }
// // // // }

// // // // class _PriorityBar
// // // //     extends StatelessWidget {
// // // //   final String label;
// // // //   final int value;
// // // //   final int maxValue;

// // // //   const _PriorityBar({
// // // //     required this.label,
// // // //     required this.value,
// // // //     required this.maxValue,
// // // //   });

// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //     final fraction =
// // // //         maxValue == 0
// // // //             ? 0.0
// // // //             : value / maxValue;

// // // //     return Row(
// // // //       children: [
// // // //         SizedBox(
// // // //           width: 62,
// // // //           child: Text(
// // // //             label,
// // // //             style: const TextStyle(
// // // //               fontWeight: FontWeight.w600,
// // // //             ),
// // // //           ),
// // // //         ),
// // // //         Expanded(
// // // //           child: ClipRRect(
// // // //             borderRadius:
// // // //                 BorderRadius.circular(8),
// // // //             child: Container(
// // // //               height: 12,
// // // //               color: Colors.grey.shade200,
// // // //               alignment:
// // // //                   Alignment.centerLeft,
// // // //               child: FractionallySizedBox(
// // // //                 widthFactor: fraction,
// // // //                 child: Container(
// // // //                   color: Theme.of(context)
// // // //                       .colorScheme
// // // //                       .primary,
// // // //                 ),
// // // //               ),
// // // //             ),
// // // //           ),
// // // //         ),
// // // //         const SizedBox(width: 12),
// // // //         SizedBox(
// // // //           width: 28,
// // // //           child: Text(
// // // //             '$value',
// // // //             textAlign: TextAlign.right,
// // // //             style: const TextStyle(
// // // //               fontWeight: FontWeight.w700,
// // // //             ),
// // // //           ),
// // // //         ),
// // // //       ],
// // // //     );
// // // //   }
// // // // }
// // // import 'package:flutter/material.dart';

// // // import '../services/api_service.dart';
// // // import '../services/auth_service.dart';
// // // import '../services/session_service.dart';
// // // import '../theme/app_theme.dart';

// // // class AdminHomeScreen extends StatefulWidget {
// // //   const AdminHomeScreen({super.key});

// // //   @override
// // //   State<AdminHomeScreen> createState() => _AdminHomeScreenState();
// // // }

// // // class _AdminHomeScreenState extends State<AdminHomeScreen> {
// // //   String _fullName = 'Administrator';

// // //   bool _isLoading = true;
// // //   bool _isLoggingOut = false;
// // //   bool _isAnalyticsLoading = true;

// // //   String? _analyticsError;
// // //   Map<String, dynamic> _analytics = {};

// // //   @override
// // //   void initState() {
// // //     super.initState();
// // //     _loadDashboard();
// // //   }

// // //   Future<void> _loadDashboard() async {
// // //     await Future.wait([
// // //       _loadAdmin(),
// // //       _loadAnalytics(),
// // //     ]);
// // //   }

// // //   Future<void> _loadAdmin() async {
// // //     final name = await SessionService.getFullName();

// // //     if (!mounted) return;

// // //     setState(() {
// // //       _fullName = name?.trim().isNotEmpty == true
// // //           ? name!
// // //           : 'Administrator';
// // //       _isLoading = false;
// // //     });
// // //   }

// // //   Future<void> _loadAnalytics() async {
// // //     if (mounted) {
// // //       setState(() {
// // //         _isAnalyticsLoading = true;
// // //         _analyticsError = null;
// // //       });
// // //     }

// // //     try {
// // //       final data =
// // //           await ApiService.getAdminDashboardAnalytics();

// // //       if (!mounted) return;

// // //       setState(() {
// // //         _analytics = data;
// // //         _isAnalyticsLoading = false;
// // //         _analyticsError = null;
// // //       });
// // //     } catch (e) {
// // //       if (!mounted) return;

// // //       setState(() {
// // //         _isAnalyticsLoading = false;
// // //         _analyticsError = e
// // //             .toString()
// // //             .replaceFirst('Exception: ', '');
// // //       });
// // //     }
// // //   }

// // //   Future<void> _refreshDashboard() async {
// // //     await _loadAnalytics();
// // //   }

// // //   int _toInt(dynamic value) {
// // //     if (value is int) return value;
// // //     if (value is num) return value.toInt();
// // //     return int.tryParse(value?.toString() ?? '') ?? 0;
// // //   }

// // //   Map<String, dynamic> _map(String key) {
// // //     final value = _analytics[key];
// // //     if (value is Map) {
// // //       return Map<String, dynamic>.from(value);
// // //     }
// // //     return {};
// // //   }

// // //   List<Map<String, dynamic>> get _recentReports {
// // //     final value = _analytics['recent_reports'];
// // //     if (value is! List) return [];

// // //     return value
// // //         .whereType<Map>()
// // //         .map((item) => Map<String, dynamic>.from(item))
// // //         .toList();
// // //   }

// // //   String _value(dynamic value) {
// // //     if (_isAnalyticsLoading) return '—';
// // //     return _toInt(value).toString();
// // //   }

// // //   String get _firstName {
// // //     final value = _fullName.trim();
// // //     if (value.isEmpty) return 'Admin';
// // //     return value.split(' ').first;
// // //   }

// // //   Future<void> _logout() async {
// // //     if (_isLoggingOut) return;

// // //     final confirmed = await showDialog<bool>(
// // //       context: context,
// // //       builder: (context) {
// // //         return AlertDialog(
// // //           title: const Text('Sign Out'),
// // //           content: const Text(
// // //             'Are you sure you want to sign out of the admin account?',
// // //           ),
// // //           actions: [
// // //             TextButton(
// // //               onPressed: () => Navigator.pop(context, false),
// // //               child: const Text('Cancel'),
// // //             ),
// // //             ElevatedButton(
// // //               onPressed: () => Navigator.pop(context, true),
// // //               child: const Text('Sign Out'),
// // //             ),
// // //           ],
// // //         );
// // //       },
// // //     );

// // //     if (confirmed != true || !mounted) return;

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

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     final status = _map('status_distribution');
// // //     final priority = _map('priority_distribution');
// // //     final prediction = _map('prediction_distribution');

// // //     return Scaffold(
// // //       backgroundColor: AppTheme.background,
// // //       appBar: AppBar(
// // //         automaticallyImplyLeading: false,
// // //         title: const Text('Admin Dashboard'),
// // //         actions: [
// // //           IconButton(
// // //             tooltip: 'Refresh Dashboard',
// // //             onPressed:
// // //                 _isAnalyticsLoading ? null : _refreshDashboard,
// // //             icon: const Icon(Icons.refresh_rounded),
// // //           ),
// // //           IconButton(
// // //             tooltip: 'Sign Out',
// // //             onPressed: _isLoggingOut ? null : _logout,
// // //             icon: _isLoggingOut
// // //                 ? const SizedBox(
// // //                     width: 20,
// // //                     height: 20,
// // //                     child: CircularProgressIndicator(
// // //                       strokeWidth: 2,
// // //                     ),
// // //                   )
// // //                 : const Icon(Icons.logout_rounded),
// // //           ),
// // //           const SizedBox(width: 8),
// // //         ],
// // //       ),
// // //       body: SafeArea(
// // //         child: RefreshIndicator(
// // //           onRefresh: _refreshDashboard,
// // //           child: ListView(
// // //             physics:
// // //                 const AlwaysScrollableScrollPhysics(),
// // //             padding: const EdgeInsets.fromLTRB(
// // //               20,
// // //               20,
// // //               20,
// // //               32,
// // //             ),
// // //             children: [
// // //               _buildHeader(),
// // //               const SizedBox(height: 28),

// // //               const _AdminSectionHeading(
// // //                 title: 'Overview',
// // //                 subtitle:
// // //                     'Live statistics calculated from all damage reports.',
// // //               ),
// // //               const SizedBox(height: 12),

// // //               if (_analyticsError != null) ...[
// // //                 _AnalyticsError(
// // //                   message: _analyticsError!,
// // //                   onRetry: _loadAnalytics,
// // //                 ),
// // //                 const SizedBox(height: 12),
// // //               ],

// // //               Row(
// // //                 children: [
// // //                   Expanded(
// // //                     child: _SummaryCard(
// // //                       icon: Icons.description_outlined,
// // //                       title: 'Total Reports',
// // //                       value: _value(
// // //                         _analytics['total_reports'],
// // //                       ),
// // //                     ),
// // //                   ),
// // //                   const SizedBox(width: 12),
// // //                   Expanded(
// // //                     child: _SummaryCard(
// // //                       icon: Icons.people_outline_rounded,
// // //                       title: 'Registered Users',
// // //                       value: _value(
// // //                         _analytics['registered_users'],
// // //                       ),
// // //                     ),
// // //                   ),
// // //                 ],
// // //               ),

// // //               const SizedBox(height: 24),

// // //               const _AdminSectionHeading(
// // //                 title: 'Report Status',
// // //                 subtitle:
// // //                     'Current workflow state of submitted reports.',
// // //               ),
// // //               const SizedBox(height: 12),

// // //               Row(
// // //                 children: [
// // //                   Expanded(
// // //                     child: _SummaryCard(
// // //                       icon: Icons.schedule_rounded,
// // //                       title: 'Pending',
// // //                       value: _value(status['pending']),
// // //                     ),
// // //                   ),
// // //                   const SizedBox(width: 12),
// // //                   Expanded(
// // //                     child: _SummaryCard(
// // //                       icon: Icons.manage_search_rounded,
// // //                       title: 'Under Review',
// // //                       value:
// // //                           _value(status['under_review']),
// // //                     ),
// // //                   ),
// // //                 ],
// // //               ),
// // //               const SizedBox(height: 12),
// // //               _WideStatCard(
// // //                 icon: Icons.check_circle_outline_rounded,
// // //                 title: 'Resolved',
// // //                 value: _value(status['resolved']),
// // //               ),

// // //               const SizedBox(height: 24),

// // //               const _AdminSectionHeading(
// // //                 title: 'Priority Distribution',
// // //                 subtitle:
// // //                     'Reports grouped by calculated repair priority.',
// // //               ),
// // //               const SizedBox(height: 12),

// // //               _DistributionCard(
// // //                 loading: _isAnalyticsLoading,
// // //                 items: [
// // //                   _DistributionItem(
// // //                     label: 'High',
// // //                     value: _toInt(priority['high']),
// // //                   ),
// // //                   _DistributionItem(
// // //                     label: 'Medium',
// // //                     value: _toInt(priority['medium']),
// // //                   ),
// // //                   _DistributionItem(
// // //                     label: 'Low',
// // //                     value: _toInt(priority['low']),
// // //                   ),
// // //                   _DistributionItem(
// // //                     label: 'Normal',
// // //                     value: _toInt(priority['normal']),
// // //                   ),
// // //                 ],
// // //               ),

// // //               const SizedBox(height: 24),

// // //               const _AdminSectionHeading(
// // //                 title: 'AI Detection',
// // //                 subtitle:
// // //                     'Distribution of model predictions across reports.',
// // //               ),
// // //               const SizedBox(height: 12),

// // //               Row(
// // //                 children: [
// // //                   Expanded(
// // //                     child: _SummaryCard(
// // //                       icon: Icons.warning_amber_rounded,
// // //                       title: 'Crack',
// // //                       value:
// // //                           _value(prediction['crack']),
// // //                     ),
// // //                   ),
// // //                   const SizedBox(width: 12),
// // //                   Expanded(
// // //                     child: _SummaryCard(
// // //                       icon: Icons.verified_outlined,
// // //                       title: 'No Crack',
// // //                       value:
// // //                           _value(prediction['no_crack']),
// // //                     ),
// // //                   ),
// // //                 ],
// // //               ),

// // //               const SizedBox(height: 24),

// // //               const _AdminSectionHeading(
// // //                 title: 'Recent Reports',
// // //                 subtitle:
// // //                     'Five most recently submitted damage reports.',
// // //               ),
// // //               const SizedBox(height: 12),

// // //               _RecentReportsCard(
// // //                 loading: _isAnalyticsLoading,
// // //                 reports: _recentReports,
// // //               ),

// // //               const SizedBox(height: 30),

// // //               const _AdminSectionHeading(
// // //                 title: 'Report Management',
// // //                 subtitle:
// // //                     'Review reports, inspect locations and manage workflow.',
// // //               ),
// // //               const SizedBox(height: 12),

// // //               _AdminActionTile(
// // //                 icon: Icons.list_alt_rounded,
// // //                 title: 'All Damage Reports',
// // //                 description:
// // //                     'Review all submitted reports and update their status.',
// // //                 onTap: () async {
// // //                   await Navigator.pushNamed(
// // //                     context,
// // //                     '/reports',
// // //                   );
// // //                   if (!mounted) return;
// // //                   await _loadAnalytics();
// // //                 },
// // //               ),
// // //               const SizedBox(height: 12),

// // //               _AdminActionTile(
// // //                 icon: Icons.map_outlined,
// // //                 title: 'Damage Map',
// // //                 description:
// // //                     'View reported structural damage locations on the map.',
// // //                 onTap: () {
// // //                   Navigator.pushNamed(
// // //                     context,
// // //                     '/map',
// // //                   );
// // //                 },
// // //               ),
// // //               const SizedBox(height: 12),

// // //               _AdminActionTile(
// // //                 icon:
// // //                     Icons.published_with_changes_outlined,
// // //                 title: 'Status Workflow',
// // //                 description:
// // //                     'Manage Pending, Under Review and Resolved reports.',
// // //                 onTap: () async {
// // //                   await Navigator.pushNamed(
// // //                     context,
// // //                     '/reports',
// // //                   );
// // //                   if (!mounted) return;
// // //                   await _loadAnalytics();
// // //                 },
// // //               ),

// // //               const SizedBox(height: 24),

// // //               Container(
// // //                 padding: const EdgeInsets.all(16),
// // //                 decoration: BoxDecoration(
// // //                   color: AppTheme.accent.withValues(
// // //                     alpha: 0.06,
// // //                   ),
// // //                   borderRadius:
// // //                       BorderRadius.circular(16),
// // //                   border: Border.all(
// // //                     color: AppTheme.accent.withValues(
// // //                       alpha: 0.14,
// // //                     ),
// // //                   ),
// // //                 ),
// // //                 child: const Row(
// // //                   crossAxisAlignment:
// // //                       CrossAxisAlignment.start,
// // //                   children: [
// // //                     Icon(
// // //                       Icons.security_outlined,
// // //                       color: AppTheme.accent,
// // //                       size: 21,
// // //                     ),
// // //                     SizedBox(width: 11),
// // //                     Expanded(
// // //                       child: Text(
// // //                         'Administrative analytics and actions are protected by role-based backend authorization.',
// // //                         style: TextStyle(
// // //                           color:
// // //                               AppTheme.textSecondary,
// // //                           fontSize: 12,
// // //                           height: 1.4,
// // //                         ),
// // //                       ),
// // //                     ),
// // //                   ],
// // //                 ),
// // //               ),
// // //             ],
// // //           ),
// // //         ),
// // //       ),
// // //     );
// // //   }

// // //   Widget _buildHeader() {
// // //     return Container(
// // //       padding: const EdgeInsets.all(22),
// // //       decoration: BoxDecoration(
// // //         color: AppTheme.primary,
// // //         borderRadius: BorderRadius.circular(22),
// // //         boxShadow: [
// // //           BoxShadow(
// // //             color: AppTheme.primary.withValues(
// // //               alpha: 0.18,
// // //             ),
// // //             blurRadius: 24,
// // //             offset: const Offset(0, 10),
// // //           ),
// // //         ],
// // //       ),
// // //       child: Row(
// // //         children: [
// // //           Container(
// // //             width: 58,
// // //             height: 58,
// // //             decoration: BoxDecoration(
// // //               color: Colors.white.withValues(
// // //                 alpha: 0.12,
// // //               ),
// // //               borderRadius:
// // //                   BorderRadius.circular(17),
// // //             ),
// // //             child: const Icon(
// // //               Icons.admin_panel_settings_outlined,
// // //               color: Colors.white,
// // //               size: 30,
// // //             ),
// // //           ),
// // //           const SizedBox(width: 16),
// // //           Expanded(
// // //             child: Column(
// // //               crossAxisAlignment:
// // //                   CrossAxisAlignment.start,
// // //               children: [
// // //                 Text(
// // //                   _isLoading
// // //                       ? 'Loading...'
// // //                       : 'Welcome, $_firstName',
// // //                   style: const TextStyle(
// // //                     color: Colors.white,
// // //                     fontSize: 21,
// // //                     fontWeight: FontWeight.w800,
// // //                   ),
// // //                 ),
// // //                 const SizedBox(height: 5),
// // //                 const Text(
// // //                   'Monitor system analytics, reports and damage workflow.',
// // //                   style: TextStyle(
// // //                     color: Colors.white70,
// // //                     fontSize: 12,
// // //                     height: 1.4,
// // //                   ),
// // //                 ),
// // //               ],
// // //             ),
// // //           ),
// // //         ],
// // //       ),
// // //     );
// // //   }
// // // }

// // // class _AdminSectionHeading extends StatelessWidget {
// // //   final String title;
// // //   final String subtitle;

// // //   const _AdminSectionHeading({
// // //     required this.title,
// // //     required this.subtitle,
// // //   });

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Column(
// // //       crossAxisAlignment:
// // //           CrossAxisAlignment.start,
// // //       children: [
// // //         Text(
// // //           title,
// // //           style: const TextStyle(
// // //             color: AppTheme.textPrimary,
// // //             fontSize: 17,
// // //             fontWeight: FontWeight.w800,
// // //           ),
// // //         ),
// // //         const SizedBox(height: 4),
// // //         Text(
// // //           subtitle,
// // //           style: const TextStyle(
// // //             color: AppTheme.textSecondary,
// // //             fontSize: 12,
// // //             height: 1.4,
// // //           ),
// // //         ),
// // //       ],
// // //     );
// // //   }
// // // }

// // // class _SummaryCard extends StatelessWidget {
// // //   final IconData icon;
// // //   final String title;
// // //   final String value;

// // //   const _SummaryCard({
// // //     required this.icon,
// // //     required this.title,
// // //     required this.value,
// // //   });

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Container(
// // //       constraints:
// // //           const BoxConstraints(minHeight: 126),
// // //       padding: const EdgeInsets.all(16),
// // //       decoration: BoxDecoration(
// // //         color: Colors.white,
// // //         borderRadius: BorderRadius.circular(17),
// // //         border: Border.all(
// // //           color: AppTheme.border,
// // //         ),
// // //       ),
// // //       child: Column(
// // //         crossAxisAlignment:
// // //             CrossAxisAlignment.start,
// // //         children: [
// // //           Icon(
// // //             icon,
// // //             color: AppTheme.accent,
// // //             size: 23,
// // //           ),
// // //           const SizedBox(height: 18),
// // //           Text(
// // //             value,
// // //             style: const TextStyle(
// // //               color: AppTheme.textPrimary,
// // //               fontSize: 24,
// // //               fontWeight: FontWeight.w900,
// // //             ),
// // //           ),
// // //           const SizedBox(height: 3),
// // //           Text(
// // //             title,
// // //             style: const TextStyle(
// // //               color: AppTheme.textSecondary,
// // //               fontSize: 11,
// // //               fontWeight: FontWeight.w600,
// // //             ),
// // //           ),
// // //         ],
// // //       ),
// // //     );
// // //   }
// // // }

// // // class _WideStatCard extends StatelessWidget {
// // //   final IconData icon;
// // //   final String title;
// // //   final String value;

// // //   const _WideStatCard({
// // //     required this.icon,
// // //     required this.title,
// // //     required this.value,
// // //   });

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Container(
// // //       padding: const EdgeInsets.all(17),
// // //       decoration: BoxDecoration(
// // //         color: Colors.white,
// // //         borderRadius: BorderRadius.circular(17),
// // //         border: Border.all(
// // //           color: AppTheme.border,
// // //         ),
// // //       ),
// // //       child: Row(
// // //         children: [
// // //           Icon(
// // //             icon,
// // //             color: AppTheme.accent,
// // //             size: 24,
// // //           ),
// // //           const SizedBox(width: 14),
// // //           Expanded(
// // //             child: Text(
// // //               title,
// // //               style: const TextStyle(
// // //                 color: AppTheme.textSecondary,
// // //                 fontWeight: FontWeight.w600,
// // //               ),
// // //             ),
// // //           ),
// // //           Text(
// // //             value,
// // //             style: const TextStyle(
// // //               color: AppTheme.textPrimary,
// // //               fontSize: 22,
// // //               fontWeight: FontWeight.w900,
// // //             ),
// // //           ),
// // //         ],
// // //       ),
// // //     );
// // //   }
// // // }

// // // class _DistributionItem {
// // //   final String label;
// // //   final int value;

// // //   const _DistributionItem({
// // //     required this.label,
// // //     required this.value,
// // //   });
// // // }

// // // class _DistributionCard extends StatelessWidget {
// // //   final bool loading;
// // //   final List<_DistributionItem> items;

// // //   const _DistributionCard({
// // //     required this.loading,
// // //     required this.items,
// // //   });

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     final maxValue = items.isEmpty
// // //         ? 1
// // //         : items
// // //             .map((item) => item.value)
// // //             .fold<int>(
// // //               1,
// // //               (a, b) => a > b ? a : b,
// // //             );

// // //     return Container(
// // //       padding: const EdgeInsets.all(18),
// // //       decoration: BoxDecoration(
// // //         color: Colors.white,
// // //         borderRadius: BorderRadius.circular(18),
// // //         border: Border.all(
// // //           color: AppTheme.border,
// // //         ),
// // //       ),
// // //       child: loading
// // //           ? const Center(
// // //               child: Padding(
// // //                 padding: EdgeInsets.all(18),
// // //                 child:
// // //                     CircularProgressIndicator(),
// // //               ),
// // //             )
// // //           : Column(
// // //               children: [
// // //                 for (int i = 0;
// // //                     i < items.length;
// // //                     i++) ...[
// // //                   _DistributionBar(
// // //                     label: items[i].label,
// // //                     value: items[i].value,
// // //                     maxValue: maxValue,
// // //                   ),
// // //                   if (i != items.length - 1)
// // //                     const SizedBox(height: 14),
// // //                 ],
// // //               ],
// // //             ),
// // //     );
// // //   }
// // // }

// // // class _DistributionBar extends StatelessWidget {
// // //   final String label;
// // //   final int value;
// // //   final int maxValue;

// // //   const _DistributionBar({
// // //     required this.label,
// // //     required this.value,
// // //     required this.maxValue,
// // //   });

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     final fraction = maxValue <= 0
// // //         ? 0.0
// // //         : value / maxValue;

// // //     return Row(
// // //       children: [
// // //         SizedBox(
// // //           width: 66,
// // //           child: Text(
// // //             label,
// // //             style: const TextStyle(
// // //               fontWeight: FontWeight.w600,
// // //             ),
// // //           ),
// // //         ),
// // //         Expanded(
// // //           child: ClipRRect(
// // //             borderRadius:
// // //                 BorderRadius.circular(8),
// // //             child: Container(
// // //               height: 12,
// // //               color: AppTheme.border,
// // //               alignment: Alignment.centerLeft,
// // //               child: FractionallySizedBox(
// // //                 widthFactor:
// // //                     fraction.clamp(0.0, 1.0),
// // //                 child: Container(
// // //                   color: AppTheme.accent,
// // //                 ),
// // //               ),
// // //             ),
// // //           ),
// // //         ),
// // //         const SizedBox(width: 12),
// // //         SizedBox(
// // //           width: 30,
// // //           child: Text(
// // //             '$value',
// // //             textAlign: TextAlign.right,
// // //             style: const TextStyle(
// // //               fontWeight: FontWeight.w800,
// // //             ),
// // //           ),
// // //         ),
// // //       ],
// // //     );
// // //   }
// // // }

// // // class _RecentReportsCard extends StatelessWidget {
// // //   final bool loading;
// // //   final List<Map<String, dynamic>> reports;

// // //   const _RecentReportsCard({
// // //     required this.loading,
// // //     required this.reports,
// // //   });

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Container(
// // //       decoration: BoxDecoration(
// // //         color: Colors.white,
// // //         borderRadius: BorderRadius.circular(18),
// // //         border: Border.all(
// // //           color: AppTheme.border,
// // //         ),
// // //       ),
// // //       child: loading
// // //           ? const Padding(
// // //               padding: EdgeInsets.all(30),
// // //               child: Center(
// // //                 child:
// // //                     CircularProgressIndicator(),
// // //               ),
// // //             )
// // //           : reports.isEmpty
// // //               ? const Padding(
// // //                   padding: EdgeInsets.all(22),
// // //                   child: Text(
// // //                     'No reports available.',
// // //                     style: TextStyle(
// // //                       color:
// // //                           AppTheme.textSecondary,
// // //                     ),
// // //                   ),
// // //                 )
// // //               : Column(
// // //                   children: [
// // //                     for (int i = 0;
// // //                         i < reports.length;
// // //                         i++) ...[
// // //                       _RecentReportTile(
// // //                         report: reports[i],
// // //                       ),
// // //                       if (i != reports.length - 1)
// // //                         Divider(
// // //                           height: 1,
// // //                           color: AppTheme.border,
// // //                         ),
// // //                     ],
// // //                   ],
// // //                 ),
// // //     );
// // //   }
// // // }

// // // class _RecentReportTile extends StatelessWidget {
// // //   final Map<String, dynamic> report;

// // //   const _RecentReportTile({
// // //     required this.report,
// // //   });

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     final id = report['id']?.toString() ?? '—';
// // //     final prediction =
// // //         report['prediction']?.toString() ?? 'Unknown';
// // //     final status =
// // //         report['status']?.toString() ?? 'Unknown';
// // //     final priority =
// // //         report['priority_level']?.toString() ??
// // //             'Unknown';
// // //     final address =
// // //         report['address']?.toString() ?? '';

// // //     return Padding(
// // //       padding: const EdgeInsets.symmetric(
// // //         horizontal: 16,
// // //         vertical: 14,
// // //       ),
// // //       child: Row(
// // //         crossAxisAlignment:
// // //             CrossAxisAlignment.start,
// // //         children: [
// // //           Container(
// // //             width: 42,
// // //             height: 42,
// // //             decoration: BoxDecoration(
// // //               color: AppTheme.accent.withValues(
// // //                 alpha: 0.08,
// // //               ),
// // //               borderRadius:
// // //                   BorderRadius.circular(12),
// // //             ),
// // //             child: const Icon(
// // //               Icons.description_outlined,
// // //               color: AppTheme.accent,
// // //               size: 21,
// // //             ),
// // //           ),
// // //           const SizedBox(width: 12),
// // //           Expanded(
// // //             child: Column(
// // //               crossAxisAlignment:
// // //                   CrossAxisAlignment.start,
// // //               children: [
// // //                 Text(
// // //                   'Report #$id',
// // //                   style: const TextStyle(
// // //                     color: AppTheme.textPrimary,
// // //                     fontSize: 13,
// // //                     fontWeight: FontWeight.w800,
// // //                   ),
// // //                 ),
// // //                 const SizedBox(height: 4),
// // //                 Text(
// // //                   '$prediction • $priority • $status',
// // //                   style: const TextStyle(
// // //                     color:
// // //                         AppTheme.textSecondary,
// // //                     fontSize: 11,
// // //                     fontWeight: FontWeight.w600,
// // //                   ),
// // //                 ),
// // //                 if (address.trim().isNotEmpty) ...[
// // //                   const SizedBox(height: 4),
// // //                   Text(
// // //                     address,
// // //                     maxLines: 1,
// // //                     overflow:
// // //                         TextOverflow.ellipsis,
// // //                     style: const TextStyle(
// // //                       color:
// // //                           AppTheme.textSecondary,
// // //                       fontSize: 10,
// // //                     ),
// // //                   ),
// // //                 ],
// // //               ],
// // //             ),
// // //           ),
// // //         ],
// // //       ),
// // //     );
// // //   }
// // // }

// // // class _AnalyticsError extends StatelessWidget {
// // //   final String message;
// // //   final Future<void> Function() onRetry;

// // //   const _AnalyticsError({
// // //     required this.message,
// // //     required this.onRetry,
// // //   });

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Container(
// // //       padding: const EdgeInsets.all(14),
// // //       decoration: BoxDecoration(
// // //         color: AppTheme.danger.withValues(
// // //           alpha: 0.06,
// // //         ),
// // //         borderRadius: BorderRadius.circular(14),
// // //         border: Border.all(
// // //           color: AppTheme.danger.withValues(
// // //             alpha: 0.15,
// // //           ),
// // //         ),
// // //       ),
// // //       child: Row(
// // //         children: [
// // //           const Icon(
// // //             Icons.error_outline_rounded,
// // //             color: AppTheme.danger,
// // //             size: 20,
// // //           ),
// // //           const SizedBox(width: 10),
// // //           Expanded(
// // //             child: Text(
// // //               message,
// // //               maxLines: 3,
// // //               overflow: TextOverflow.ellipsis,
// // //               style: const TextStyle(
// // //                 color: AppTheme.textSecondary,
// // //                 fontSize: 11,
// // //               ),
// // //             ),
// // //           ),
// // //           TextButton(
// // //             onPressed: () {
// // //               onRetry();
// // //             },
// // //             child: const Text('Retry'),
// // //           ),
// // //         ],
// // //       ),
// // //     );
// // //   }
// // // }

// // // class _AdminActionTile extends StatelessWidget {
// // //   final IconData icon;
// // //   final String title;
// // //   final String description;
// // //   final VoidCallback onTap;

// // //   const _AdminActionTile({
// // //     required this.icon,
// // //     required this.title,
// // //     required this.description,
// // //     required this.onTap,
// // //   });

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Material(
// // //       color: Colors.white,
// // //       borderRadius: BorderRadius.circular(18),
// // //       child: InkWell(
// // //         onTap: onTap,
// // //         borderRadius: BorderRadius.circular(18),
// // //         child: Container(
// // //           padding: const EdgeInsets.all(17),
// // //           decoration: BoxDecoration(
// // //             borderRadius:
// // //                 BorderRadius.circular(18),
// // //             border: Border.all(
// // //               color: AppTheme.border,
// // //             ),
// // //           ),
// // //           child: Row(
// // //             children: [
// // //               Container(
// // //                 width: 48,
// // //                 height: 48,
// // //                 decoration: BoxDecoration(
// // //                   color: AppTheme.accent.withValues(
// // //                     alpha: 0.09,
// // //                   ),
// // //                   borderRadius:
// // //                       BorderRadius.circular(14),
// // //                 ),
// // //                 child: Icon(
// // //                   icon,
// // //                   color: AppTheme.accent,
// // //                   size: 23,
// // //                 ),
// // //               ),
// // //               const SizedBox(width: 14),
// // //               Expanded(
// // //                 child: Column(
// // //                   crossAxisAlignment:
// // //                       CrossAxisAlignment.start,
// // //                   children: [
// // //                     Text(
// // //                       title,
// // //                       style: const TextStyle(
// // //                         color:
// // //                             AppTheme.textPrimary,
// // //                         fontSize: 14,
// // //                         fontWeight:
// // //                             FontWeight.w800,
// // //                       ),
// // //                     ),
// // //                     const SizedBox(height: 4),
// // //                     Text(
// // //                       description,
// // //                       style: const TextStyle(
// // //                         color: AppTheme
// // //                             .textSecondary,
// // //                         fontSize: 11,
// // //                         height: 1.35,
// // //                       ),
// // //                     ),
// // //                   ],
// // //                 ),
// // //               ),
// // //               const SizedBox(width: 8),
// // //               const Icon(
// // //                 Icons.chevron_right_rounded,
// // //                 color: AppTheme.textSecondary,
// // //               ),
// // //             ],
// // //           ),
// // //         ),
// // //       ),
// // //     );
// // //   }
// // // }
// // import 'package:flutter/material.dart';

// // import '../services/api_service.dart';
// // import '../services/auth_service.dart';
// // import '../services/session_service.dart';
// // import '../theme/app_theme.dart';

// // class AdminHomeScreen extends StatefulWidget {
// //   const AdminHomeScreen({super.key});

// //   @override
// //   State<AdminHomeScreen> createState() => _AdminHomeScreenState();
// // }

// // class _AdminHomeScreenState extends State<AdminHomeScreen> {
// //   String _fullName = 'Administrator';

// //   bool _isLoading = true;
// //   bool _isLoggingOut = false;
// //   bool _isAnalyticsLoading = true;

// //   String? _analyticsError;
// //   Map<String, dynamic> _analytics = {};

// //   @override
// //   void initState() {
// //     super.initState();
// //     _loadDashboard();
// //   }

// //   Future<void> _loadDashboard() async {
// //     await Future.wait([
// //       _loadAdmin(),
// //       _loadAnalytics(),
// //     ]);
// //   }

// //   Future<void> _loadAdmin() async {
// //     final name = await SessionService.getFullName();

// //     if (!mounted) return;

// //     setState(() {
// //       _fullName = name?.trim().isNotEmpty == true
// //           ? name!
// //           : 'Administrator';
// //       _isLoading = false;
// //     });
// //   }

// //   Future<void> _loadAnalytics() async {
// //     if (mounted) {
// //       setState(() {
// //         _isAnalyticsLoading = true;
// //         _analyticsError = null;
// //       });
// //     }

// //     try {
// //       final data =
// //           await ApiService.getAdminDashboardAnalytics();

// //       if (!mounted) return;

// //       setState(() {
// //         _analytics = data;
// //         _isAnalyticsLoading = false;
// //         _analyticsError = null;
// //       });
// //     } catch (e) {
// //       if (!mounted) return;

// //       setState(() {
// //         _isAnalyticsLoading = false;
// //         _analyticsError = e
// //             .toString()
// //             .replaceFirst('Exception: ', '');
// //       });
// //     }
// //   }

// //   Future<void> _refreshDashboard() async {
// //     await _loadAnalytics();
// //   }

// //   int _toInt(dynamic value) {
// //     if (value is int) return value;
// //     if (value is num) return value.toInt();
// //     return int.tryParse(value?.toString() ?? '') ?? 0;
// //   }

// //   Map<String, dynamic> _map(String key) {
// //     final value = _analytics[key];
// //     if (value is Map) {
// //       return Map<String, dynamic>.from(value);
// //     }
// //     return {};
// //   }

// //   List<Map<String, dynamic>> get _recentReports {
// //     final value = _analytics['recent_reports'];
// //     if (value is! List) return [];

// //     return value
// //         .whereType<Map>()
// //         .map((item) => Map<String, dynamic>.from(item))
// //         .toList();
// //   }

// //   String _value(dynamic value) {
// //     if (_isAnalyticsLoading) return '—';
// //     return _toInt(value).toString();
// //   }

// //   String get _firstName {
// //     final value = _fullName.trim();
// //     if (value.isEmpty) return 'Admin';
// //     return value.split(' ').first;
// //   }

// //   Future<void> _logout() async {
// //     if (_isLoggingOut) return;

// //     final confirmed = await showDialog<bool>(
// //       context: context,
// //       builder: (context) {
// //         return AlertDialog(
// //           title: const Text('Sign Out'),
// //           content: const Text(
// //             'Are you sure you want to sign out of the admin account?',
// //           ),
// //           actions: [
// //             TextButton(
// //               onPressed: () => Navigator.pop(context, false),
// //               child: const Text('Cancel'),
// //             ),
// //             ElevatedButton(
// //               onPressed: () => Navigator.pop(context, true),
// //               child: const Text('Sign Out'),
// //             ),
// //           ],
// //         );
// //       },
// //     );

// //     if (confirmed != true || !mounted) return;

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

// //   @override
// //   Widget build(BuildContext context) {
// //     final status = _map('status_distribution');
// //     final priority = _map('priority_distribution');
// //     final prediction = _map('prediction_distribution');

// //     return Scaffold(
// //       backgroundColor: AppTheme.background,
// //       appBar: AppBar(
// //         automaticallyImplyLeading: false,
// //         title: const Text('Admin Dashboard'),
// //         actions: [
// //           IconButton(
// //             tooltip: 'Refresh Dashboard',
// //             onPressed:
// //                 _isAnalyticsLoading ? null : _refreshDashboard,
// //             icon: const Icon(Icons.refresh_rounded),
// //           ),
// //           IconButton(
// //             tooltip: 'Sign Out',
// //             onPressed: _isLoggingOut ? null : _logout,
// //             icon: _isLoggingOut
// //                 ? const SizedBox(
// //                     width: 20,
// //                     height: 20,
// //                     child: CircularProgressIndicator(
// //                       strokeWidth: 2,
// //                     ),
// //                   )
// //                 : const Icon(Icons.logout_rounded),
// //           ),
// //           const SizedBox(width: 8),
// //         ],
// //       ),
// //       body: SafeArea(
// //         child: RefreshIndicator(
// //           onRefresh: _refreshDashboard,
// //           child: ListView(
// //             physics:
// //                 const AlwaysScrollableScrollPhysics(),
// //             padding: const EdgeInsets.fromLTRB(
// //               20,
// //               20,
// //               20,
// //               32,
// //             ),
// //             children: [
// //               _buildHeader(),
// //               const SizedBox(height: 28),

// //               const _AdminSectionHeading(
// //                 title: 'Overview',
// //                 subtitle:
// //                     'Live statistics calculated from all damage reports.',
// //               ),
// //               const SizedBox(height: 12),

// //               if (_analyticsError != null) ...[
// //                 _AnalyticsError(
// //                   message: _analyticsError!,
// //                   onRetry: _loadAnalytics,
// //                 ),
// //                 const SizedBox(height: 12),
// //               ],

// //               Row(
// //                 children: [
// //                   Expanded(
// //                     child: _SummaryCard(
// //                       icon: Icons.description_outlined,
// //                       title: 'Total Reports',
// //                       value: _value(
// //                         _analytics['total_reports'],
// //                       ),
// //                     ),
// //                   ),
// //                   const SizedBox(width: 12),
// //                   Expanded(
// //                     child: _SummaryCard(
// //                       icon: Icons.people_outline_rounded,
// //                       title: 'Registered Users',
// //                       value: _value(
// //                         _analytics['registered_users'],
// //                       ),
// //                     ),
// //                   ),
// //                 ],
// //               ),

// //               const SizedBox(height: 24),

// //               const _AdminSectionHeading(
// //                 title: 'Report Status',
// //                 subtitle:
// //                     'Current workflow state of submitted reports.',
// //               ),
// //               const SizedBox(height: 12),

// //               _DonutAnalyticsCard(
// //                 loading: _isAnalyticsLoading,
// //                 centerLabel: 'Reports',
// //                 items: [
// //                   _DonutItem(
// //                     label: 'Pending',
// //                     value: _toInt(status['pending']),
// //                   ),
// //                   _DonutItem(
// //                     label: 'Under Review',
// //                     value: _toInt(status['under_review']),
// //                   ),
// //                   _DonutItem(
// //                     label: 'Resolved',
// //                     value: _toInt(status['resolved']),
// //                   ),
// //                 ],
// //               ),

// //               const SizedBox(height: 24),

// //               const _AdminSectionHeading(
// //                 title: 'Priority Distribution',
// //                 subtitle:
// //                     'Reports grouped by calculated repair priority.',
// //               ),
// //               const SizedBox(height: 12),

// //               _DistributionCard(
// //                 loading: _isAnalyticsLoading,
// //                 items: [
// //                   _DistributionItem(
// //                     label: 'High',
// //                     value: _toInt(priority['high']),
// //                   ),
// //                   _DistributionItem(
// //                     label: 'Medium',
// //                     value: _toInt(priority['medium']),
// //                   ),
// //                   _DistributionItem(
// //                     label: 'Low',
// //                     value: _toInt(priority['low']),
// //                   ),
// //                   _DistributionItem(
// //                     label: 'Normal',
// //                     value: _toInt(priority['normal']),
// //                   ),
// //                 ],
// //               ),

// //               const SizedBox(height: 24),

// //               const _AdminSectionHeading(
// //                 title: 'AI Detection',
// //                 subtitle:
// //                     'Distribution of model predictions across reports.',
// //               ),
// //               const SizedBox(height: 12),

// //               _DonutAnalyticsCard(
// //                 loading: _isAnalyticsLoading,
// //                 centerLabel: 'Detections',
// //                 items: [
// //                   _DonutItem(
// //                     label: 'Crack',
// //                     value: _toInt(prediction['crack']),
// //                   ),
// //                   _DonutItem(
// //                     label: 'No Crack',
// //                     value: _toInt(prediction['no_crack']),
// //                   ),
// //                 ],
// //               ),

// //               const SizedBox(height: 24),

// //               const _AdminSectionHeading(
// //                 title: 'Recent Reports',
// //                 subtitle:
// //                     'Five most recently submitted damage reports.',
// //               ),
// //               const SizedBox(height: 12),

// //               _RecentReportsCard(
// //                 loading: _isAnalyticsLoading,
// //                 reports: _recentReports,
// //               ),

// //               const SizedBox(height: 30),

// //               const _AdminSectionHeading(
// //                 title: 'Report Management',
// //                 subtitle:
// //                     'Review reports, inspect locations and manage workflow.',
// //               ),
// //               const SizedBox(height: 12),

// //               _AdminActionTile(
// //                 icon: Icons.list_alt_rounded,
// //                 title: 'All Damage Reports',
// //                 description:
// //                     'Review all submitted reports and update their status.',
// //                 onTap: () async {
// //                   await Navigator.pushNamed(
// //                     context,
// //                     '/reports',
// //                   );
// //                   if (!mounted) return;
// //                   await _loadAnalytics();
// //                 },
// //               ),
// //               const SizedBox(height: 12),

// //               _AdminActionTile(
// //                 icon: Icons.map_outlined,
// //                 title: 'Damage Map',
// //                 description:
// //                     'View reported structural damage locations on the map.',
// //                 onTap: () {
// //                   Navigator.pushNamed(
// //                     context,
// //                     '/map',
// //                   );
// //                 },
// //               ),
// //               const SizedBox(height: 12),

// //               _AdminActionTile(
// //                 icon:
// //                     Icons.published_with_changes_outlined,
// //                 title: 'Status Workflow',
// //                 description:
// //                     'Manage Pending, Under Review and Resolved reports.',
// //                 onTap: () async {
// //                   await Navigator.pushNamed(
// //                     context,
// //                     '/reports',
// //                   );
// //                   if (!mounted) return;
// //                   await _loadAnalytics();
// //                 },
// //               ),

// //               const SizedBox(height: 24),

// //               Container(
// //                 padding: const EdgeInsets.all(16),
// //                 decoration: BoxDecoration(
// //                   color: AppTheme.accent.withValues(
// //                     alpha: 0.06,
// //                   ),
// //                   borderRadius:
// //                       BorderRadius.circular(16),
// //                   border: Border.all(
// //                     color: AppTheme.accent.withValues(
// //                       alpha: 0.14,
// //                     ),
// //                   ),
// //                 ),
// //                 child: const Row(
// //                   crossAxisAlignment:
// //                       CrossAxisAlignment.start,
// //                   children: [
// //                     Icon(
// //                       Icons.security_outlined,
// //                       color: AppTheme.accent,
// //                       size: 21,
// //                     ),
// //                     SizedBox(width: 11),
// //                     Expanded(
// //                       child: Text(
// //                         'Administrative analytics and actions are protected by role-based backend authorization.',
// //                         style: TextStyle(
// //                           color:
// //                               AppTheme.textSecondary,
// //                           fontSize: 12,
// //                           height: 1.4,
// //                         ),
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }

// //   Widget _buildHeader() {
// //     return Container(
// //       padding: const EdgeInsets.all(22),
// //       decoration: BoxDecoration(
// //         color: AppTheme.primary,
// //         borderRadius: BorderRadius.circular(22),
// //         boxShadow: [
// //           BoxShadow(
// //             color: AppTheme.primary.withValues(
// //               alpha: 0.18,
// //             ),
// //             blurRadius: 24,
// //             offset: const Offset(0, 10),
// //           ),
// //         ],
// //       ),
// //       child: Row(
// //         children: [
// //           Container(
// //             width: 58,
// //             height: 58,
// //             decoration: BoxDecoration(
// //               color: Colors.white.withValues(
// //                 alpha: 0.12,
// //               ),
// //               borderRadius:
// //                   BorderRadius.circular(17),
// //             ),
// //             child: const Icon(
// //               Icons.admin_panel_settings_outlined,
// //               color: Colors.white,
// //               size: 30,
// //             ),
// //           ),
// //           const SizedBox(width: 16),
// //           Expanded(
// //             child: Column(
// //               crossAxisAlignment:
// //                   CrossAxisAlignment.start,
// //               children: [
// //                 Text(
// //                   _isLoading
// //                       ? 'Loading...'
// //                       : 'Welcome, $_firstName',
// //                   style: const TextStyle(
// //                     color: Colors.white,
// //                     fontSize: 21,
// //                     fontWeight: FontWeight.w800,
// //                   ),
// //                 ),
// //                 const SizedBox(height: 5),
// //                 const Text(
// //                   'Monitor system analytics, reports and damage workflow.',
// //                   style: TextStyle(
// //                     color: Colors.white70,
// //                     fontSize: 12,
// //                     height: 1.4,
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // class _AdminSectionHeading extends StatelessWidget {
// //   final String title;
// //   final String subtitle;

// //   const _AdminSectionHeading({
// //     required this.title,
// //     required this.subtitle,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return Column(
// //       crossAxisAlignment:
// //           CrossAxisAlignment.start,
// //       children: [
// //         Text(
// //           title,
// //           style: const TextStyle(
// //             color: AppTheme.textPrimary,
// //             fontSize: 17,
// //             fontWeight: FontWeight.w800,
// //           ),
// //         ),
// //         const SizedBox(height: 4),
// //         Text(
// //           subtitle,
// //           style: const TextStyle(
// //             color: AppTheme.textSecondary,
// //             fontSize: 12,
// //             height: 1.4,
// //           ),
// //         ),
// //       ],
// //     );
// //   }
// // }

// // class _SummaryCard extends StatelessWidget {
// //   final IconData icon;
// //   final String title;
// //   final String value;

// //   const _SummaryCard({
// //     required this.icon,
// //     required this.title,
// //     required this.value,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       constraints:
// //           const BoxConstraints(minHeight: 126),
// //       padding: const EdgeInsets.all(16),
// //       decoration: BoxDecoration(
// //         color: Colors.white,
// //         borderRadius: BorderRadius.circular(17),
// //         border: Border.all(
// //           color: AppTheme.border,
// //         ),
// //       ),
// //       child: Column(
// //         crossAxisAlignment:
// //             CrossAxisAlignment.start,
// //         children: [
// //           Icon(
// //             icon,
// //             color: AppTheme.accent,
// //             size: 23,
// //           ),
// //           const SizedBox(height: 18),
// //           Text(
// //             value,
// //             style: const TextStyle(
// //               color: AppTheme.textPrimary,
// //               fontSize: 24,
// //               fontWeight: FontWeight.w900,
// //             ),
// //           ),
// //           const SizedBox(height: 3),
// //           Text(
// //             title,
// //             style: const TextStyle(
// //               color: AppTheme.textSecondary,
// //               fontSize: 11,
// //               fontWeight: FontWeight.w600,
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // class _WideStatCard extends StatelessWidget {
// //   final IconData icon;
// //   final String title;
// //   final String value;

// //   const _WideStatCard({
// //     required this.icon,
// //     required this.title,
// //     required this.value,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       padding: const EdgeInsets.all(17),
// //       decoration: BoxDecoration(
// //         color: Colors.white,
// //         borderRadius: BorderRadius.circular(17),
// //         border: Border.all(
// //           color: AppTheme.border,
// //         ),
// //       ),
// //       child: Row(
// //         children: [
// //           Icon(
// //             icon,
// //             color: AppTheme.accent,
// //             size: 24,
// //           ),
// //           const SizedBox(width: 14),
// //           Expanded(
// //             child: Text(
// //               title,
// //               style: const TextStyle(
// //                 color: AppTheme.textSecondary,
// //                 fontWeight: FontWeight.w600,
// //               ),
// //             ),
// //           ),
// //           Text(
// //             value,
// //             style: const TextStyle(
// //               color: AppTheme.textPrimary,
// //               fontSize: 22,
// //               fontWeight: FontWeight.w900,
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }


// // class _DonutItem {
// //   final String label;
// //   final int value;

// //   const _DonutItem({
// //     required this.label,
// //     required this.value,
// //   });
// // }

// // class _DonutAnalyticsCard extends StatelessWidget {
// //   final bool loading;
// //   final String centerLabel;
// //   final List<_DonutItem> items;

// //   const _DonutAnalyticsCard({
// //     required this.loading,
// //     required this.centerLabel,
// //     required this.items,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     final total = items.fold<int>(
// //       0,
// //       (sum, item) => sum + item.value,
// //     );

// //     final palette = <Color>[
// //       AppTheme.accent,
// //       const Color(0xFFF59E0B),
// //       const Color(0xFF22A06B),
// //       const Color(0xFF8B5CF6),
// //     ];

// //     return Container(
// //       padding: const EdgeInsets.all(18),
// //       decoration: BoxDecoration(
// //         color: Colors.white,
// //         borderRadius: BorderRadius.circular(18),
// //         border: Border.all(color: AppTheme.border),
// //       ),
// //       child: loading
// //           ? const SizedBox(
// //               height: 190,
// //               child: Center(
// //                 child: CircularProgressIndicator(),
// //               ),
// //             )
// //           : LayoutBuilder(
// //               builder: (context, constraints) {
// //                 final compact = constraints.maxWidth < 390;

// //                 final chart = SizedBox(
// //                   width: 170,
// //                   height: 170,
// //                   child: CustomPaint(
// //                     painter: _DonutChartPainter(
// //                       values: items
// //                           .map((item) => item.value)
// //                           .toList(),
// //                       colors: [
// //                         for (int i = 0; i < items.length; i++)
// //                           palette[i % palette.length],
// //                       ],
// //                     ),
// //                     child: Center(
// //                       child: Column(
// //                         mainAxisSize: MainAxisSize.min,
// //                         children: [
// //                           Text(
// //                             '$total',
// //                             style: const TextStyle(
// //                               color: AppTheme.textPrimary,
// //                               fontSize: 28,
// //                               fontWeight: FontWeight.w900,
// //                             ),
// //                           ),
// //                           const SizedBox(height: 2),
// //                           Text(
// //                             centerLabel,
// //                             style: const TextStyle(
// //                               color: AppTheme.textSecondary,
// //                               fontSize: 11,
// //                               fontWeight: FontWeight.w600,
// //                             ),
// //                           ),
// //                         ],
// //                       ),
// //                     ),
// //                   ),
// //                 );

// //                 final legend = Column(
// //                   children: [
// //                     for (int i = 0; i < items.length; i++) ...[
// //                       _DonutLegendRow(
// //                         color: palette[i % palette.length],
// //                         label: items[i].label,
// //                         value: items[i].value,
// //                         total: total,
// //                       ),
// //                       if (i != items.length - 1)
// //                         const SizedBox(height: 13),
// //                     ],
// //                   ],
// //                 );

// //                 if (compact) {
// //                   return Column(
// //                     children: [
// //                       chart,
// //                       const SizedBox(height: 18),
// //                       legend,
// //                     ],
// //                   );
// //                 }

// //                 return Row(
// //                   children: [
// //                     chart,
// //                     const SizedBox(width: 22),
// //                     Expanded(child: legend),
// //                   ],
// //                 );
// //               },
// //             ),
// //     );
// //   }
// // }

// // class _DonutLegendRow extends StatelessWidget {
// //   final Color color;
// //   final String label;
// //   final int value;
// //   final int total;

// //   const _DonutLegendRow({
// //     required this.color,
// //     required this.label,
// //     required this.value,
// //     required this.total,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     final percentage =
// //         total <= 0 ? 0.0 : (value / total) * 100;

// //     return Row(
// //       children: [
// //         Container(
// //           width: 11,
// //           height: 11,
// //           decoration: BoxDecoration(
// //             color: color,
// //             shape: BoxShape.circle,
// //           ),
// //         ),
// //         const SizedBox(width: 9),
// //         Expanded(
// //           child: Text(
// //             label,
// //             style: const TextStyle(
// //               color: AppTheme.textSecondary,
// //               fontSize: 12,
// //               fontWeight: FontWeight.w600,
// //             ),
// //           ),
// //         ),
// //         Text(
// //           '$value',
// //           style: const TextStyle(
// //             color: AppTheme.textPrimary,
// //             fontSize: 13,
// //             fontWeight: FontWeight.w800,
// //           ),
// //         ),
// //         const SizedBox(width: 8),
// //         SizedBox(
// //           width: 42,
// //           child: Text(
// //             '${percentage.toStringAsFixed(0)}%',
// //             textAlign: TextAlign.right,
// //             style: const TextStyle(
// //               color: AppTheme.textSecondary,
// //               fontSize: 11,
// //               fontWeight: FontWeight.w600,
// //             ),
// //           ),
// //         ),
// //       ],
// //     );
// //   }
// // }

// // class _DonutChartPainter extends CustomPainter {
// //   final List<int> values;
// //   final List<Color> colors;

// //   const _DonutChartPainter({
// //     required this.values,
// //     required this.colors,
// //   });

// //   @override
// //   void paint(Canvas canvas, Size size) {
// //     final total = values.fold<int>(
// //       0,
// //       (sum, value) => sum + value,
// //     );

// //     final center = Offset(
// //       size.width / 2,
// //       size.height / 2,
// //     );
// //     final radius =
// //         (size.shortestSide / 2) - 13;
// //     const strokeWidth = 22.0;

// //     final backgroundPaint = Paint()
// //       ..color = AppTheme.border
// //       ..style = PaintingStyle.stroke
// //       ..strokeWidth = strokeWidth
// //       ..strokeCap = StrokeCap.butt;

// //     canvas.drawCircle(
// //       center,
// //       radius,
// //       backgroundPaint,
// //     );

// //     if (total <= 0) return;

// //     final rect = Rect.fromCircle(
// //       center: center,
// //       radius: radius,
// //     );

// //     var startAngle = -1.5707963267948966;

// //     for (int i = 0; i < values.length; i++) {
// //       if (values[i] <= 0) continue;

// //       final sweep =
// //           (values[i] / total) * 6.283185307179586;

// //       final paint = Paint()
// //         ..color = colors[i % colors.length]
// //         ..style = PaintingStyle.stroke
// //         ..strokeWidth = strokeWidth
// //         ..strokeCap = StrokeCap.butt;

// //       canvas.drawArc(
// //         rect,
// //         startAngle,
// //         sweep,
// //         false,
// //         paint,
// //       );

// //       startAngle += sweep;
// //     }
// //   }

// //   @override
// //   bool shouldRepaint(
// //     covariant _DonutChartPainter oldDelegate,
// //   ) {
// //     return oldDelegate.values.toString() !=
// //             values.toString() ||
// //         oldDelegate.colors.toString() !=
// //             colors.toString();
// //   }
// // }

// // class _DistributionItem {
// //   final String label;
// //   final int value;

// //   const _DistributionItem({
// //     required this.label,
// //     required this.value,
// //   });
// // }

// // class _DistributionCard extends StatelessWidget {
// //   final bool loading;
// //   final List<_DistributionItem> items;

// //   const _DistributionCard({
// //     required this.loading,
// //     required this.items,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     final maxValue = items.isEmpty
// //         ? 1
// //         : items
// //             .map((item) => item.value)
// //             .fold<int>(
// //               1,
// //               (a, b) => a > b ? a : b,
// //             );

// //     return Container(
// //       padding: const EdgeInsets.all(18),
// //       decoration: BoxDecoration(
// //         color: Colors.white,
// //         borderRadius: BorderRadius.circular(18),
// //         border: Border.all(
// //           color: AppTheme.border,
// //         ),
// //       ),
// //       child: loading
// //           ? const Center(
// //               child: Padding(
// //                 padding: EdgeInsets.all(18),
// //                 child:
// //                     CircularProgressIndicator(),
// //               ),
// //             )
// //           : Column(
// //               children: [
// //                 for (int i = 0;
// //                     i < items.length;
// //                     i++) ...[
// //                   _DistributionBar(
// //                     label: items[i].label,
// //                     value: items[i].value,
// //                     maxValue: maxValue,
// //                   ),
// //                   if (i != items.length - 1)
// //                     const SizedBox(height: 14),
// //                 ],
// //               ],
// //             ),
// //     );
// //   }
// // }

// // class _DistributionBar extends StatelessWidget {
// //   final String label;
// //   final int value;
// //   final int maxValue;

// //   const _DistributionBar({
// //     required this.label,
// //     required this.value,
// //     required this.maxValue,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     final fraction = maxValue <= 0
// //         ? 0.0
// //         : value / maxValue;

// //     return Row(
// //       children: [
// //         SizedBox(
// //           width: 66,
// //           child: Text(
// //             label,
// //             style: const TextStyle(
// //               fontWeight: FontWeight.w600,
// //             ),
// //           ),
// //         ),
// //         Expanded(
// //           child: ClipRRect(
// //             borderRadius:
// //                 BorderRadius.circular(8),
// //             child: Container(
// //               height: 12,
// //               color: AppTheme.border,
// //               alignment: Alignment.centerLeft,
// //               child: FractionallySizedBox(
// //                 widthFactor:
// //                     fraction.clamp(0.0, 1.0),
// //                 child: Container(
// //                   color: AppTheme.accent,
// //                 ),
// //               ),
// //             ),
// //           ),
// //         ),
// //         const SizedBox(width: 12),
// //         SizedBox(
// //           width: 30,
// //           child: Text(
// //             '$value',
// //             textAlign: TextAlign.right,
// //             style: const TextStyle(
// //               fontWeight: FontWeight.w800,
// //             ),
// //           ),
// //         ),
// //       ],
// //     );
// //   }
// // }

// // class _RecentReportsCard extends StatelessWidget {
// //   final bool loading;
// //   final List<Map<String, dynamic>> reports;

// //   const _RecentReportsCard({
// //     required this.loading,
// //     required this.reports,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       decoration: BoxDecoration(
// //         color: Colors.white,
// //         borderRadius: BorderRadius.circular(18),
// //         border: Border.all(
// //           color: AppTheme.border,
// //         ),
// //       ),
// //       child: loading
// //           ? const Padding(
// //               padding: EdgeInsets.all(30),
// //               child: Center(
// //                 child:
// //                     CircularProgressIndicator(),
// //               ),
// //             )
// //           : reports.isEmpty
// //               ? const Padding(
// //                   padding: EdgeInsets.all(22),
// //                   child: Text(
// //                     'No reports available.',
// //                     style: TextStyle(
// //                       color:
// //                           AppTheme.textSecondary,
// //                     ),
// //                   ),
// //                 )
// //               : Column(
// //                   children: [
// //                     for (int i = 0;
// //                         i < reports.length;
// //                         i++) ...[
// //                       _RecentReportTile(
// //                         report: reports[i],
// //                       ),
// //                       if (i != reports.length - 1)
// //                         Divider(
// //                           height: 1,
// //                           color: AppTheme.border,
// //                         ),
// //                     ],
// //                   ],
// //                 ),
// //     );
// //   }
// // }

// // class _RecentReportTile extends StatelessWidget {
// //   final Map<String, dynamic> report;

// //   const _RecentReportTile({
// //     required this.report,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     final id = report['id']?.toString() ?? '—';
// //     final prediction =
// //         report['prediction']?.toString() ?? 'Unknown';
// //     final status =
// //         report['status']?.toString() ?? 'Unknown';
// //     final priority =
// //         report['priority_level']?.toString() ??
// //             'Unknown';
// //     final address =
// //         report['address']?.toString() ?? '';

// //     return Padding(
// //       padding: const EdgeInsets.symmetric(
// //         horizontal: 16,
// //         vertical: 14,
// //       ),
// //       child: Row(
// //         crossAxisAlignment:
// //             CrossAxisAlignment.start,
// //         children: [
// //           Container(
// //             width: 42,
// //             height: 42,
// //             decoration: BoxDecoration(
// //               color: AppTheme.accent.withValues(
// //                 alpha: 0.08,
// //               ),
// //               borderRadius:
// //                   BorderRadius.circular(12),
// //             ),
// //             child: const Icon(
// //               Icons.description_outlined,
// //               color: AppTheme.accent,
// //               size: 21,
// //             ),
// //           ),
// //           const SizedBox(width: 12),
// //           Expanded(
// //             child: Column(
// //               crossAxisAlignment:
// //                   CrossAxisAlignment.start,
// //               children: [
// //                 Text(
// //                   'Report #$id',
// //                   style: const TextStyle(
// //                     color: AppTheme.textPrimary,
// //                     fontSize: 13,
// //                     fontWeight: FontWeight.w800,
// //                   ),
// //                 ),
// //                 const SizedBox(height: 4),
// //                 Text(
// //                   '$prediction • $priority • $status',
// //                   style: const TextStyle(
// //                     color:
// //                         AppTheme.textSecondary,
// //                     fontSize: 11,
// //                     fontWeight: FontWeight.w600,
// //                   ),
// //                 ),
// //                 if (address.trim().isNotEmpty) ...[
// //                   const SizedBox(height: 4),
// //                   Text(
// //                     address,
// //                     maxLines: 1,
// //                     overflow:
// //                         TextOverflow.ellipsis,
// //                     style: const TextStyle(
// //                       color:
// //                           AppTheme.textSecondary,
// //                       fontSize: 10,
// //                     ),
// //                   ),
// //                 ],
// //               ],
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // class _AnalyticsError extends StatelessWidget {
// //   final String message;
// //   final Future<void> Function() onRetry;

// //   const _AnalyticsError({
// //     required this.message,
// //     required this.onRetry,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       padding: const EdgeInsets.all(14),
// //       decoration: BoxDecoration(
// //         color: AppTheme.danger.withValues(
// //           alpha: 0.06,
// //         ),
// //         borderRadius: BorderRadius.circular(14),
// //         border: Border.all(
// //           color: AppTheme.danger.withValues(
// //             alpha: 0.15,
// //           ),
// //         ),
// //       ),
// //       child: Row(
// //         children: [
// //           const Icon(
// //             Icons.error_outline_rounded,
// //             color: AppTheme.danger,
// //             size: 20,
// //           ),
// //           const SizedBox(width: 10),
// //           Expanded(
// //             child: Text(
// //               message,
// //               maxLines: 3,
// //               overflow: TextOverflow.ellipsis,
// //               style: const TextStyle(
// //                 color: AppTheme.textSecondary,
// //                 fontSize: 11,
// //               ),
// //             ),
// //           ),
// //           TextButton(
// //             onPressed: () {
// //               onRetry();
// //             },
// //             child: const Text('Retry'),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // class _AdminActionTile extends StatelessWidget {
// //   final IconData icon;
// //   final String title;
// //   final String description;
// //   final VoidCallback onTap;

// //   const _AdminActionTile({
// //     required this.icon,
// //     required this.title,
// //     required this.description,
// //     required this.onTap,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return Material(
// //       color: Colors.white,
// //       borderRadius: BorderRadius.circular(18),
// //       child: InkWell(
// //         onTap: onTap,
// //         borderRadius: BorderRadius.circular(18),
// //         child: Container(
// //           padding: const EdgeInsets.all(17),
// //           decoration: BoxDecoration(
// //             borderRadius:
// //                 BorderRadius.circular(18),
// //             border: Border.all(
// //               color: AppTheme.border,
// //             ),
// //           ),
// //           child: Row(
// //             children: [
// //               Container(
// //                 width: 48,
// //                 height: 48,
// //                 decoration: BoxDecoration(
// //                   color: AppTheme.accent.withValues(
// //                     alpha: 0.09,
// //                   ),
// //                   borderRadius:
// //                       BorderRadius.circular(14),
// //                 ),
// //                 child: Icon(
// //                   icon,
// //                   color: AppTheme.accent,
// //                   size: 23,
// //                 ),
// //               ),
// //               const SizedBox(width: 14),
// //               Expanded(
// //                 child: Column(
// //                   crossAxisAlignment:
// //                       CrossAxisAlignment.start,
// //                   children: [
// //                     Text(
// //                       title,
// //                       style: const TextStyle(
// //                         color:
// //                             AppTheme.textPrimary,
// //                         fontSize: 14,
// //                         fontWeight:
// //                             FontWeight.w800,
// //                       ),
// //                     ),
// //                     const SizedBox(height: 4),
// //                     Text(
// //                       description,
// //                       style: const TextStyle(
// //                         color: AppTheme
// //                             .textSecondary,
// //                         fontSize: 11,
// //                         height: 1.35,
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //               const SizedBox(width: 8),
// //               const Icon(
// //                 Icons.chevron_right_rounded,
// //                 color: AppTheme.textSecondary,
// //               ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
// import 'package:flutter/material.dart';

// import '../services/api_service.dart';
// import '../services/auth_service.dart';
// import '../services/session_service.dart';
// import '../theme/app_theme.dart';

// class AdminHomeScreen extends StatefulWidget {
//   const AdminHomeScreen({super.key});

//   @override
//   State<AdminHomeScreen> createState() => _AdminHomeScreenState();
// }

// class _AdminHomeScreenState extends State<AdminHomeScreen> {
//   String _fullName = 'Administrator';

//   bool _isLoading = true;
//   bool _isLoggingOut = false;
//   bool _isAnalyticsLoading = true;

//   String? _analyticsError;
//   Map<String, dynamic> _analytics = {};

//   @override
//   void initState() {
//     super.initState();
//     _loadDashboard();
//   }

//   Future<void> _loadDashboard() async {
//     await Future.wait([
//       _loadAdmin(),
//       _loadAnalytics(),
//     ]);
//   }

//   Future<void> _loadAdmin() async {
//     final name = await SessionService.getFullName();

//     if (!mounted) return;

//     setState(() {
//       _fullName = name?.trim().isNotEmpty == true
//           ? name!
//           : 'Administrator';
//       _isLoading = false;
//     });
//   }

//   Future<void> _loadAnalytics() async {
//     if (mounted) {
//       setState(() {
//         _isAnalyticsLoading = true;
//         _analyticsError = null;
//       });
//     }

//     try {
//       final data =
//           await ApiService.getAdminDashboardAnalytics();

//       if (!mounted) return;

//       setState(() {
//         _analytics = data;
//         _isAnalyticsLoading = false;
//         _analyticsError = null;
//       });
//     } catch (e) {
//       if (!mounted) return;

//       setState(() {
//         _isAnalyticsLoading = false;
//         _analyticsError = e
//             .toString()
//             .replaceFirst('Exception: ', '');
//       });
//     }
//   }

//   Future<void> _refreshDashboard() async {
//     await _loadAnalytics();
//   }

//   int _toInt(dynamic value) {
//     if (value is int) return value;
//     if (value is num) return value.toInt();
//     return int.tryParse(value?.toString() ?? '') ?? 0;
//   }

//   Map<String, dynamic> _map(String key) {
//     final value = _analytics[key];
//     if (value is Map) {
//       return Map<String, dynamic>.from(value);
//     }
//     return {};
//   }

//   List<Map<String, dynamic>> get _recentReports {
//     final value = _analytics['recent_reports'];
//     if (value is! List) return [];

//     return value
//         .whereType<Map>()
//         .map((item) => Map<String, dynamic>.from(item))
//         .toList();
//   }

//   String _value(dynamic value) {
//     if (_isAnalyticsLoading) return '—';
//     return _toInt(value).toString();
//   }

//   String get _firstName {
//     final value = _fullName.trim();
//     if (value.isEmpty) return 'Admin';
//     return value.split(' ').first;
//   }

//   Future<void> _logout() async {
//     if (_isLoggingOut) return;

//     final confirmed = await showDialog<bool>(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           title: const Text('Sign Out'),
//           content: const Text(
//             'Are you sure you want to sign out of the admin account?',
//           ),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.pop(context, false),
//               child: const Text('Cancel'),
//             ),
//             ElevatedButton(
//               onPressed: () => Navigator.pop(context, true),
//               child: const Text('Sign Out'),
//             ),
//           ],
//         );
//       },
//     );

//     if (confirmed != true || !mounted) return;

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

//   @override
//   Widget build(BuildContext context) {
//     final status = _map('status_distribution');
//     final priority = _map('priority_distribution');
//     final prediction = _map('prediction_distribution');

//     return Scaffold(
//       backgroundColor: AppTheme.background,
//       appBar: AppBar(
//         automaticallyImplyLeading: false,
//         title: const Text('Admin Dashboard'),
//         actions: [
//           IconButton(
//             tooltip: 'Refresh Dashboard',
//             onPressed:
//                 _isAnalyticsLoading ? null : _refreshDashboard,
//             icon: const Icon(Icons.refresh_rounded),
//           ),
//           IconButton(
//             tooltip: 'Sign Out',
//             onPressed: _isLoggingOut ? null : _logout,
//             icon: _isLoggingOut
//                 ? const SizedBox(
//                     width: 20,
//                     height: 20,
//                     child: CircularProgressIndicator(
//                       strokeWidth: 2,
//                     ),
//                   )
//                 : const Icon(Icons.logout_rounded),
//           ),
//           const SizedBox(width: 8),
//         ],
//       ),
//       body: SafeArea(
//         child: RefreshIndicator(
//           onRefresh: _refreshDashboard,
//           child: ListView(
//             physics:
//                 const AlwaysScrollableScrollPhysics(),
//             padding: const EdgeInsets.fromLTRB(
//               20,
//               20,
//               20,
//               32,
//             ),
//             children: [
//               _buildHeader(),
//               const SizedBox(height: 28),

//               const _AdminSectionHeading(
//                 title: 'Overview',
//                 subtitle:
//                     'Live statistics calculated from all damage reports.',
//               ),
//               const SizedBox(height: 12),

//               if (_analyticsError != null) ...[
//                 _AnalyticsError(
//                   message: _analyticsError!,
//                   onRetry: _loadAnalytics,
//                 ),
//                 const SizedBox(height: 12),
//               ],

//               Row(
//                 children: [
//                   Expanded(
//                     child: _SummaryCard(
//                       icon: Icons.description_outlined,
//                       title: 'Total Reports',
//                       value: _value(
//                         _analytics['total_reports'],
//                       ),
//                     ),
//                   ),
//                   const SizedBox(width: 12),
//                   Expanded(
//                     child: _SummaryCard(
//                       icon: Icons.people_outline_rounded,
//                       title: 'Registered Users',
//                       value: _value(
//                         _analytics['registered_users'],
//                       ),
//                     ),
//                   ),
//                 ],
//               ),

//               const SizedBox(height: 24),

//               const _AdminSectionHeading(
//                 title: 'Report Status',
//                 subtitle:
//                     'Current workflow state of submitted reports.',
//               ),
//               const SizedBox(height: 12),

//               _DonutAnalyticsCard(
//                 loading: _isAnalyticsLoading,
//                 centerLabel: 'Reports',
//                 items: [
//                   _DonutItem(
//                     label: 'Pending',
//                     value: _toInt(status['pending']),
//                   ),
//                   _DonutItem(
//                     label: 'Under Review',
//                     value: _toInt(status['under_review']),
//                   ),
//                   _DonutItem(
//                     label: 'Resolved',
//                     value: _toInt(status['resolved']),
//                   ),
//                 ],
//               ),

//               const SizedBox(height: 24),

//               const _AdminSectionHeading(
//                 title: 'Priority Distribution',
//                 subtitle:
//                     'Reports grouped by calculated repair priority.',
//               ),
//               const SizedBox(height: 12),

//               _DistributionCard(
//                 loading: _isAnalyticsLoading,
//                 items: [
//                   _DistributionItem(
//                     label: 'High',
//                     value: _toInt(priority['high']),
//                   ),
//                   _DistributionItem(
//                     label: 'Medium',
//                     value: _toInt(priority['medium']),
//                   ),
//                   _DistributionItem(
//                     label: 'Low',
//                     value: _toInt(priority['low']),
//                   ),
//                   _DistributionItem(
//                     label: 'Normal',
//                     value: _toInt(priority['normal']),
//                   ),
//                 ],
//               ),

//               const SizedBox(height: 24),

//               const _AdminSectionHeading(
//                 title: 'AI Detection',
//                 subtitle:
//                     'Distribution of model predictions across reports.',
//               ),
//               const SizedBox(height: 12),

//               _DetectionComparisonCard(
//                 loading: _isAnalyticsLoading,
//                 crack: _toInt(prediction['crack']),
//                 noCrack: _toInt(prediction['no_crack']),
//               ),

//               const SizedBox(height: 24),

//               const _AdminSectionHeading(
//                 title: 'Recent Reports',
//                 subtitle:
//                     'Five most recently submitted damage reports.',
//               ),
//               const SizedBox(height: 12),

//               _RecentReportsCard(
//                 loading: _isAnalyticsLoading,
//                 reports: _recentReports,
//               ),

//               const SizedBox(height: 30),

//               const _AdminSectionHeading(
//                 title: 'Report Management',
//                 subtitle:
//                     'Review reports, inspect locations and manage workflow.',
//               ),
//               const SizedBox(height: 12),

//               _AdminActionTile(
//                 icon: Icons.list_alt_rounded,
//                 title: 'All Damage Reports',
//                 description:
//                     'Review all submitted reports and update their status.',
//                 onTap: () async {
//                   await Navigator.pushNamed(
//                     context,
//                     '/reports',
//                   );
//                   if (!mounted) return;
//                   await _loadAnalytics();
//                 },
//               ),
//               const SizedBox(height: 12),

//               _AdminActionTile(
//                 icon: Icons.map_outlined,
//                 title: 'Damage Map',
//                 description:
//                     'View reported structural damage locations on the map.',
//                 onTap: () {
//                   Navigator.pushNamed(
//                     context,
//                     '/map',
//                   );
//                 },
//               ),
//               const SizedBox(height: 12),

//               _AdminActionTile(
//                 icon:
//                     Icons.published_with_changes_outlined,
//                 title: 'Status Workflow',
//                 description:
//                     'Manage Pending, Under Review and Resolved reports.',
//                 onTap: () async {
//                   await Navigator.pushNamed(
//                     context,
//                     '/reports',
//                   );
//                   if (!mounted) return;
//                   await _loadAnalytics();
//                 },
//               ),

//               const SizedBox(height: 24),

//               Container(
//                 padding: const EdgeInsets.all(16),
//                 decoration: BoxDecoration(
//                   color: AppTheme.accent.withValues(
//                     alpha: 0.06,
//                   ),
//                   borderRadius:
//                       BorderRadius.circular(16),
//                   border: Border.all(
//                     color: AppTheme.accent.withValues(
//                       alpha: 0.14,
//                     ),
//                   ),
//                 ),
//                 child: const Row(
//                   crossAxisAlignment:
//                       CrossAxisAlignment.start,
//                   children: [
//                     Icon(
//                       Icons.security_outlined,
//                       color: AppTheme.accent,
//                       size: 21,
//                     ),
//                     SizedBox(width: 11),
//                     Expanded(
//                       child: Text(
//                         'Administrative analytics and actions are protected by role-based backend authorization.',
//                         style: TextStyle(
//                           color:
//                               AppTheme.textSecondary,
//                           fontSize: 12,
//                           height: 1.4,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildHeader() {
//     return Container(
//       padding: const EdgeInsets.all(22),
//       decoration: BoxDecoration(
//         color: AppTheme.primary,
//         borderRadius: BorderRadius.circular(22),
//         boxShadow: [
//           BoxShadow(
//             color: AppTheme.primary.withValues(
//               alpha: 0.18,
//             ),
//             blurRadius: 24,
//             offset: const Offset(0, 10),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           Container(
//             width: 58,
//             height: 58,
//             decoration: BoxDecoration(
//               color: Colors.white.withValues(
//                 alpha: 0.12,
//               ),
//               borderRadius:
//                   BorderRadius.circular(17),
//             ),
//             child: const Icon(
//               Icons.admin_panel_settings_outlined,
//               color: Colors.white,
//               size: 30,
//             ),
//           ),
//           const SizedBox(width: 16),
//           Expanded(
//             child: Column(
//               crossAxisAlignment:
//                   CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   _isLoading
//                       ? 'Loading...'
//                       : 'Welcome, $_firstName',
//                   style: const TextStyle(
//                     color: Colors.white,
//                     fontSize: 21,
//                     fontWeight: FontWeight.w800,
//                   ),
//                 ),
//                 const SizedBox(height: 5),
//                 const Text(
//                   'Monitor system analytics, reports and damage workflow.',
//                   style: TextStyle(
//                     color: Colors.white70,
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

// class _AdminSectionHeading extends StatelessWidget {
//   final String title;
//   final String subtitle;

//   const _AdminSectionHeading({
//     required this.title,
//     required this.subtitle,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment:
//           CrossAxisAlignment.start,
//       children: [
//         Text(
//           title,
//           style: const TextStyle(
//             color: AppTheme.textPrimary,
//             fontSize: 17,
//             fontWeight: FontWeight.w800,
//           ),
//         ),
//         const SizedBox(height: 4),
//         Text(
//           subtitle,
//           style: const TextStyle(
//             color: AppTheme.textSecondary,
//             fontSize: 12,
//             height: 1.4,
//           ),
//         ),
//       ],
//     );
//   }
// }

// class _SummaryCard extends StatelessWidget {
//   final IconData icon;
//   final String title;
//   final String value;

//   const _SummaryCard({
//     required this.icon,
//     required this.title,
//     required this.value,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       constraints:
//           const BoxConstraints(minHeight: 126),
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(17),
//         border: Border.all(
//           color: AppTheme.border,
//         ),
//       ),
//       child: Column(
//         crossAxisAlignment:
//             CrossAxisAlignment.start,
//         children: [
//           Icon(
//             icon,
//             color: AppTheme.accent,
//             size: 23,
//           ),
//           const SizedBox(height: 18),
//           Text(
//             value,
//             style: const TextStyle(
//               color: AppTheme.textPrimary,
//               fontSize: 24,
//               fontWeight: FontWeight.w900,
//             ),
//           ),
//           const SizedBox(height: 3),
//           Text(
//             title,
//             style: const TextStyle(
//               color: AppTheme.textSecondary,
//               fontSize: 11,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _WideStatCard extends StatelessWidget {
//   final IconData icon;
//   final String title;
//   final String value;

//   const _WideStatCard({
//     required this.icon,
//     required this.title,
//     required this.value,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(17),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(17),
//         border: Border.all(
//           color: AppTheme.border,
//         ),
//       ),
//       child: Row(
//         children: [
//           Icon(
//             icon,
//             color: AppTheme.accent,
//             size: 24,
//           ),
//           const SizedBox(width: 14),
//           Expanded(
//             child: Text(
//               title,
//               style: const TextStyle(
//                 color: AppTheme.textSecondary,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//           ),
//           Text(
//             value,
//             style: const TextStyle(
//               color: AppTheme.textPrimary,
//               fontSize: 22,
//               fontWeight: FontWeight.w900,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }



// class _DetectionComparisonCard extends StatelessWidget {
//   final bool loading;
//   final int crack;
//   final int noCrack;

//   const _DetectionComparisonCard({
//     required this.loading,
//     required this.crack,
//     required this.noCrack,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final total = crack + noCrack;
//     final maxValue = crack > noCrack ? crack : noCrack;
//     final crackPercent =
//         total <= 0 ? 0.0 : (crack / total) * 100;
//     final noCrackPercent =
//         total <= 0 ? 0.0 : (noCrack / total) * 100;

//     return Container(
//       padding: const EdgeInsets.all(18),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(18),
//         border: Border.all(color: AppTheme.border),
//       ),
//       child: loading
//           ? const SizedBox(
//               height: 145,
//               child: Center(
//                 child: CircularProgressIndicator(),
//               ),
//             )
//           : Column(
//               children: [
//                 _DetectionBar(
//                   icon: Icons.warning_amber_rounded,
//                   label: 'Crack',
//                   value: crack,
//                   percentage: crackPercent,
//                   fraction: maxValue <= 0
//                       ? 0.0
//                       : crack / maxValue,
//                   barColor: AppTheme.danger,
//                 ),
//                 const SizedBox(height: 20),
//                 _DetectionBar(
//                   icon: Icons.verified_outlined,
//                   label: 'No Crack',
//                   value: noCrack,
//                   percentage: noCrackPercent,
//                   fraction: maxValue <= 0
//                       ? 0.0
//                       : noCrack / maxValue,
//                   barColor: const Color(0xFF22A06B),
//                 ),
//               ],
//             ),
//     );
//   }
// }

// class _DetectionBar extends StatelessWidget {
//   final IconData icon;
//   final String label;
//   final int value;
//   final double percentage;
//   final double fraction;
//   final Color barColor;

//   const _DetectionBar({
//     required this.icon,
//     required this.label,
//     required this.value,
//     required this.percentage,
//     required this.fraction,
//     required this.barColor,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         Container(
//           width: 42,
//           height: 42,
//           decoration: BoxDecoration(
//             color: barColor.withValues(alpha: 0.09),
//             borderRadius: BorderRadius.circular(12),
//           ),
//           child: Icon(
//             icon,
//             color: barColor,
//             size: 21,
//           ),
//         ),
//         const SizedBox(width: 12),
//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Row(
//                 children: [
//                   Expanded(
//                     child: Text(
//                       label,
//                       style: const TextStyle(
//                         color: AppTheme.textPrimary,
//                         fontSize: 13,
//                         fontWeight: FontWeight.w800,
//                       ),
//                     ),
//                   ),
//                   Text(
//                     '$value  •  ${percentage.toStringAsFixed(0)}%',
//                     style: const TextStyle(
//                       color: AppTheme.textSecondary,
//                       fontSize: 11,
//                       fontWeight: FontWeight.w700,
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 9),
//               ClipRRect(
//                 borderRadius: BorderRadius.circular(8),
//                 child: Container(
//                   height: 13,
//                   color: AppTheme.border,
//                   alignment: Alignment.centerLeft,
//                   child: FractionallySizedBox(
//                     widthFactor: fraction.clamp(0.0, 1.0),
//                     child: Container(
//                       color: barColor,
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }

// class _DonutItem {
//   final String label;
//   final int value;

//   const _DonutItem({
//     required this.label,
//     required this.value,
//   });
// }

// class _DonutAnalyticsCard extends StatelessWidget {
//   final bool loading;
//   final String centerLabel;
//   final List<_DonutItem> items;

//   const _DonutAnalyticsCard({
//     required this.loading,
//     required this.centerLabel,
//     required this.items,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final total = items.fold<int>(
//       0,
//       (sum, item) => sum + item.value,
//     );

//     final palette = <Color>[
//       AppTheme.accent,
//       const Color(0xFFF59E0B),
//       const Color(0xFF22A06B),
//       const Color(0xFF8B5CF6),
//     ];

//     return Container(
//       padding: const EdgeInsets.all(18),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(18),
//         border: Border.all(color: AppTheme.border),
//       ),
//       child: loading
//           ? const SizedBox(
//               height: 190,
//               child: Center(
//                 child: CircularProgressIndicator(),
//               ),
//             )
//           : LayoutBuilder(
//               builder: (context, constraints) {
//                 final compact = constraints.maxWidth < 390;

//                 final chart = SizedBox(
//                   width: 170,
//                   height: 170,
//                   child: CustomPaint(
//                     painter: _DonutChartPainter(
//                       values: items
//                           .map((item) => item.value)
//                           .toList(),
//                       colors: [
//                         for (int i = 0; i < items.length; i++)
//                           palette[i % palette.length],
//                       ],
//                     ),
//                     child: Center(
//                       child: Column(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           Text(
//                             '$total',
//                             style: const TextStyle(
//                               color: AppTheme.textPrimary,
//                               fontSize: 28,
//                               fontWeight: FontWeight.w900,
//                             ),
//                           ),
//                           const SizedBox(height: 2),
//                           Text(
//                             centerLabel,
//                             style: const TextStyle(
//                               color: AppTheme.textSecondary,
//                               fontSize: 11,
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 );

//                 final legend = Column(
//                   children: [
//                     for (int i = 0; i < items.length; i++) ...[
//                       _DonutLegendRow(
//                         color: palette[i % palette.length],
//                         label: items[i].label,
//                         value: items[i].value,
//                         total: total,
//                       ),
//                       if (i != items.length - 1)
//                         const SizedBox(height: 13),
//                     ],
//                   ],
//                 );

//                 if (compact) {
//                   return Column(
//                     children: [
//                       chart,
//                       const SizedBox(height: 18),
//                       legend,
//                     ],
//                   );
//                 }

//                 return Row(
//                   children: [
//                     chart,
//                     const SizedBox(width: 22),
//                     Expanded(child: legend),
//                   ],
//                 );
//               },
//             ),
//     );
//   }
// }

// class _DonutLegendRow extends StatelessWidget {
//   final Color color;
//   final String label;
//   final int value;
//   final int total;

//   const _DonutLegendRow({
//     required this.color,
//     required this.label,
//     required this.value,
//     required this.total,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final percentage =
//         total <= 0 ? 0.0 : (value / total) * 100;

//     return Row(
//       children: [
//         Container(
//           width: 11,
//           height: 11,
//           decoration: BoxDecoration(
//             color: color,
//             shape: BoxShape.circle,
//           ),
//         ),
//         const SizedBox(width: 9),
//         Expanded(
//           child: Text(
//             label,
//             style: const TextStyle(
//               color: AppTheme.textSecondary,
//               fontSize: 12,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//         ),
//         Text(
//           '$value',
//           style: const TextStyle(
//             color: AppTheme.textPrimary,
//             fontSize: 13,
//             fontWeight: FontWeight.w800,
//           ),
//         ),
//         const SizedBox(width: 8),
//         SizedBox(
//           width: 42,
//           child: Text(
//             '${percentage.toStringAsFixed(0)}%',
//             textAlign: TextAlign.right,
//             style: const TextStyle(
//               color: AppTheme.textSecondary,
//               fontSize: 11,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }

// class _DonutChartPainter extends CustomPainter {
//   final List<int> values;
//   final List<Color> colors;

//   const _DonutChartPainter({
//     required this.values,
//     required this.colors,
//   });

//   @override
//   void paint(Canvas canvas, Size size) {
//     final total = values.fold<int>(
//       0,
//       (sum, value) => sum + value,
//     );

//     final center = Offset(
//       size.width / 2,
//       size.height / 2,
//     );
//     final radius =
//         (size.shortestSide / 2) - 13;
//     const strokeWidth = 22.0;

//     final backgroundPaint = Paint()
//       ..color = AppTheme.border
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = strokeWidth
//       ..strokeCap = StrokeCap.butt;

//     canvas.drawCircle(
//       center,
//       radius,
//       backgroundPaint,
//     );

//     if (total <= 0) return;

//     final rect = Rect.fromCircle(
//       center: center,
//       radius: radius,
//     );

//     var startAngle = -1.5707963267948966;

//     for (int i = 0; i < values.length; i++) {
//       if (values[i] <= 0) continue;

//       final sweep =
//           (values[i] / total) * 6.283185307179586;

//       final paint = Paint()
//         ..color = colors[i % colors.length]
//         ..style = PaintingStyle.stroke
//         ..strokeWidth = strokeWidth
//         ..strokeCap = StrokeCap.butt;

//       canvas.drawArc(
//         rect,
//         startAngle,
//         sweep,
//         false,
//         paint,
//       );

//       startAngle += sweep;
//     }
//   }

//   @override
//   bool shouldRepaint(
//     covariant _DonutChartPainter oldDelegate,
//   ) {
//     return oldDelegate.values.toString() !=
//             values.toString() ||
//         oldDelegate.colors.toString() !=
//             colors.toString();
//   }
// }

// class _DistributionItem {
//   final String label;
//   final int value;

//   const _DistributionItem({
//     required this.label,
//     required this.value,
//   });
// }

// class _DistributionCard extends StatelessWidget {
//   final bool loading;
//   final List<_DistributionItem> items;

//   const _DistributionCard({
//     required this.loading,
//     required this.items,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final maxValue = items.isEmpty
//         ? 1
//         : items
//             .map((item) => item.value)
//             .fold<int>(
//               1,
//               (a, b) => a > b ? a : b,
//             );

//     return Container(
//       padding: const EdgeInsets.all(18),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(18),
//         border: Border.all(
//           color: AppTheme.border,
//         ),
//       ),
//       child: loading
//           ? const Center(
//               child: Padding(
//                 padding: EdgeInsets.all(18),
//                 child:
//                     CircularProgressIndicator(),
//               ),
//             )
//           : Column(
//               children: [
//                 for (int i = 0;
//                     i < items.length;
//                     i++) ...[
//                   _DistributionBar(
//                     label: items[i].label,
//                     value: items[i].value,
//                     maxValue: maxValue,
//                   ),
//                   if (i != items.length - 1)
//                     const SizedBox(height: 14),
//                 ],
//               ],
//             ),
//     );
//   }
// }

// class _DistributionBar extends StatelessWidget {
//   final String label;
//   final int value;
//   final int maxValue;

//   const _DistributionBar({
//     required this.label,
//     required this.value,
//     required this.maxValue,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final fraction = maxValue <= 0
//         ? 0.0
//         : value / maxValue;

//     return Row(
//       children: [
//         SizedBox(
//           width: 66,
//           child: Text(
//             label,
//             style: const TextStyle(
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//         ),
//         Expanded(
//           child: ClipRRect(
//             borderRadius:
//                 BorderRadius.circular(8),
//             child: Container(
//               height: 12,
//               color: AppTheme.border,
//               alignment: Alignment.centerLeft,
//               child: FractionallySizedBox(
//                 widthFactor:
//                     fraction.clamp(0.0, 1.0),
//                 child: Container(
//                   color: AppTheme.accent,
//                 ),
//               ),
//             ),
//           ),
//         ),
//         const SizedBox(width: 12),
//         SizedBox(
//           width: 30,
//           child: Text(
//             '$value',
//             textAlign: TextAlign.right,
//             style: const TextStyle(
//               fontWeight: FontWeight.w800,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }

// class _RecentReportsCard extends StatelessWidget {
//   final bool loading;
//   final List<Map<String, dynamic>> reports;

//   const _RecentReportsCard({
//     required this.loading,
//     required this.reports,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(18),
//         border: Border.all(
//           color: AppTheme.border,
//         ),
//       ),
//       child: loading
//           ? const Padding(
//               padding: EdgeInsets.all(30),
//               child: Center(
//                 child:
//                     CircularProgressIndicator(),
//               ),
//             )
//           : reports.isEmpty
//               ? const Padding(
//                   padding: EdgeInsets.all(22),
//                   child: Text(
//                     'No reports available.',
//                     style: TextStyle(
//                       color:
//                           AppTheme.textSecondary,
//                     ),
//                   ),
//                 )
//               : Column(
//                   children: [
//                     for (int i = 0;
//                         i < reports.length;
//                         i++) ...[
//                       _RecentReportTile(
//                         report: reports[i],
//                       ),
//                       if (i != reports.length - 1)
//                         Divider(
//                           height: 1,
//                           color: AppTheme.border,
//                         ),
//                     ],
//                   ],
//                 ),
//     );
//   }
// }

// class _RecentReportTile extends StatelessWidget {
//   final Map<String, dynamic> report;

//   const _RecentReportTile({
//     required this.report,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final id = report['id']?.toString() ?? '—';
//     final prediction =
//         report['prediction']?.toString() ?? 'Unknown';
//     final status =
//         report['status']?.toString() ?? 'Unknown';
//     final priority =
//         report['priority_level']?.toString() ??
//             'Unknown';
//     final address =
//         report['address']?.toString() ?? '';

//     return Padding(
//       padding: const EdgeInsets.symmetric(
//         horizontal: 16,
//         vertical: 14,
//       ),
//       child: Row(
//         crossAxisAlignment:
//             CrossAxisAlignment.start,
//         children: [
//           Container(
//             width: 42,
//             height: 42,
//             decoration: BoxDecoration(
//               color: AppTheme.accent.withValues(
//                 alpha: 0.08,
//               ),
//               borderRadius:
//                   BorderRadius.circular(12),
//             ),
//             child: const Icon(
//               Icons.description_outlined,
//               color: AppTheme.accent,
//               size: 21,
//             ),
//           ),
//           const SizedBox(width: 12),
//           Expanded(
//             child: Column(
//               crossAxisAlignment:
//                   CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   'Report #$id',
//                   style: const TextStyle(
//                     color: AppTheme.textPrimary,
//                     fontSize: 13,
//                     fontWeight: FontWeight.w800,
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   '$prediction • $priority • $status',
//                   style: const TextStyle(
//                     color:
//                         AppTheme.textSecondary,
//                     fontSize: 11,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//                 if (address.trim().isNotEmpty) ...[
//                   const SizedBox(height: 4),
//                   Text(
//                     address,
//                     maxLines: 1,
//                     overflow:
//                         TextOverflow.ellipsis,
//                     style: const TextStyle(
//                       color:
//                           AppTheme.textSecondary,
//                       fontSize: 10,
//                     ),
//                   ),
//                 ],
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _AnalyticsError extends StatelessWidget {
//   final String message;
//   final Future<void> Function() onRetry;

//   const _AnalyticsError({
//     required this.message,
//     required this.onRetry,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         color: AppTheme.danger.withValues(
//           alpha: 0.06,
//         ),
//         borderRadius: BorderRadius.circular(14),
//         border: Border.all(
//           color: AppTheme.danger.withValues(
//             alpha: 0.15,
//           ),
//         ),
//       ),
//       child: Row(
//         children: [
//           const Icon(
//             Icons.error_outline_rounded,
//             color: AppTheme.danger,
//             size: 20,
//           ),
//           const SizedBox(width: 10),
//           Expanded(
//             child: Text(
//               message,
//               maxLines: 3,
//               overflow: TextOverflow.ellipsis,
//               style: const TextStyle(
//                 color: AppTheme.textSecondary,
//                 fontSize: 11,
//               ),
//             ),
//           ),
//           TextButton(
//             onPressed: () {
//               onRetry();
//             },
//             child: const Text('Retry'),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _AdminActionTile extends StatelessWidget {
//   final IconData icon;
//   final String title;
//   final String description;
//   final VoidCallback onTap;

//   const _AdminActionTile({
//     required this.icon,
//     required this.title,
//     required this.description,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Material(
//       color: Colors.white,
//       borderRadius: BorderRadius.circular(18),
//       child: InkWell(
//         onTap: onTap,
//         borderRadius: BorderRadius.circular(18),
//         child: Container(
//           padding: const EdgeInsets.all(17),
//           decoration: BoxDecoration(
//             borderRadius:
//                 BorderRadius.circular(18),
//             border: Border.all(
//               color: AppTheme.border,
//             ),
//           ),
//           child: Row(
//             children: [
//               Container(
//                 width: 48,
//                 height: 48,
//                 decoration: BoxDecoration(
//                   color: AppTheme.accent.withValues(
//                     alpha: 0.09,
//                   ),
//                   borderRadius:
//                       BorderRadius.circular(14),
//                 ),
//                 child: Icon(
//                   icon,
//                   color: AppTheme.accent,
//                   size: 23,
//                 ),
//               ),
//               const SizedBox(width: 14),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment:
//                       CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       title,
//                       style: const TextStyle(
//                         color:
//                             AppTheme.textPrimary,
//                         fontSize: 14,
//                         fontWeight:
//                             FontWeight.w800,
//                       ),
//                     ),
//                     const SizedBox(height: 4),
//                     Text(
//                       description,
//                       style: const TextStyle(
//                         color: AppTheme
//                             .textSecondary,
//                         fontSize: 11,
//                         height: 1.35,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               const SizedBox(width: 8),
//               const Icon(
//                 Icons.chevron_right_rounded,
//                 color: AppTheme.textSecondary,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';

import '../services/api_service.dart';
import '../services/auth_service.dart';
import '../services/session_service.dart';

class AdminHomeScreen extends StatefulWidget {
  const AdminHomeScreen({super.key});

  @override
  State<AdminHomeScreen> createState() => _AdminHomeScreenState();
}

class _AdminHomeScreenState extends State<AdminHomeScreen> {
  static const Color _deepNavy = Color(0xFF071E3D);
  static const Color _navy = Color(0xFF0B2545);
  static const Color _navyLight = Color(0xFF124E78);
  static const Color _teal = Color(0xFF0B8C8F);
  static const Color _accent = Color(0xFF0EA5A4);
  static const Color _dark = Color(0xFF0F172A);
  static const Color _muted = Color(0xFF64748B);
  static const Color _background = Color(0xFFF4F7FB);
  static const Color _border = Color(0xFFE2E8F0);
  static const Color _danger = Color(0xFFDC2626);
  static const Color _warning = Color(0xFFF59E0B);
  static const Color _success = Color(0xFF16A34A);

  String _fullName = 'Administrator';
  bool _isLoading = true;
  bool _isLoggingOut = false;
  bool _isSummaryLoading = true;
  Map<String, dynamic> _summary = {};

  @override
  void initState() {
    super.initState();
    _loadAdmin();
    _loadSummary();
  }

  Future<void> _loadAdmin() async {
    final name = await SessionService.getFullName();
    if (!mounted) return;

    setState(() {
      _fullName =
          name?.trim().isNotEmpty == true ? name! : 'Administrator';
      _isLoading = false;
    });
  }

  Future<void> _loadSummary() async {
    try {
      final data = await ApiService.getAdminSummary();
      if (!mounted) return;

      setState(() {
        _summary = data;
        _isSummaryLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _isSummaryLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Unable to load dashboard analytics: $e'),
        ),
      );
    }
  }

  int _count(String key) {
    final value = _summary[key];
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }

  String _displayCount(String key) {
    if (_isSummaryLoading) return '—';
    return _count(key).toString();
  }

  Future<void> _refreshDashboard() async {
    setState(() {
      _isSummaryLoading = true;
    });
    await _loadSummary();
  }

  Future<void> _logout() async {
    if (_isLoggingOut) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),
          titlePadding: const EdgeInsets.fromLTRB(22, 22, 22, 0),
          contentPadding: const EdgeInsets.fromLTRB(22, 12, 22, 8),
          actionsPadding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
          title: const Row(
            children: [
              _DialogIcon(),
              SizedBox(width: 12),
              Text(
                'Sign Out',
                style: TextStyle(
                  color: _dark,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
          content: const Text(
            'Are you sure you want to sign out of the admin account?',
            style: TextStyle(
              color: _muted,
              height: 1.45,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              style: TextButton.styleFrom(foregroundColor: _muted),
              child: const Text(
                'Cancel',
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
            ),
            ElevatedButton.icon(
              onPressed: () => Navigator.pop(dialogContext, true),
              style: ElevatedButton.styleFrom(
                backgroundColor: _danger,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              icon: const Icon(Icons.logout_rounded, size: 18),
              label: const Text(
                'Sign Out',
                style: TextStyle(fontWeight: FontWeight.w900),
              ),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !mounted) return;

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
    if (value.isEmpty) return 'Admin';
    return value.split(' ').first;
  }

  Future<void> _openReports() async {
    await Navigator.pushNamed(context, '/reports');
    if (!mounted) return;
    await _refreshDashboard();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      body: SafeArea(
        child: Column(
          children: [
            _AdminTopBar(
              isLoggingOut: _isLoggingOut,
              onLogout: _logout,
              onRefresh: _isSummaryLoading ? null : _refreshDashboard,
            ),
            Expanded(
              child: RefreshIndicator(
                onRefresh: _refreshDashboard,
                color: _accent,
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.fromLTRB(18, 16, 18, 34),
                      children: [
                        Center(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 900),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _AdminHero(
                                  firstName: _firstName,
                                  loading: _isLoading,
                                  totalReports:
                                      _displayCount('total_reports'),
                                  pending: _displayCount('pending'),
                                  highPriority:
                                      _displayCount('high_priority'),
                                ),
                                const SizedBox(height: 24),
                                _SectionHeading(
                                  eyebrow: 'LIVE OVERVIEW',
                                  title: 'System at a glance',
                                  subtitle:
                                      'Real-time structural damage and workflow statistics.',
                                  trailing: _RefreshButton(
                                    loading: _isSummaryLoading,
                                    onTap: _isSummaryLoading
                                        ? null
                                        : _refreshDashboard,
                                  ),
                                ),
                                const SizedBox(height: 14),
                                _StatsGrid(
                                  children: [
                                    _StatCard(
                                      icon: Icons.description_outlined,
                                      title: 'Total Reports',
                                      value: _displayCount('total_reports'),
                                      color: _navyLight,
                                    ),
                                    _StatCard(
                                      icon: Icons.warning_amber_rounded,
                                      title: 'High Priority',
                                      value: _displayCount('high_priority'),
                                      color: _danger,
                                    ),
                                    _StatCard(
                                      icon: Icons.priority_high_rounded,
                                      title: 'Medium Priority',
                                      value: _displayCount('medium_priority'),
                                      color: _warning,
                                    ),
                                    _StatCard(
                                      icon: Icons.low_priority_rounded,
                                      title: 'Low Priority',
                                      value: _displayCount('low_priority'),
                                      color: const Color(0xFFE3A008),
                                    ),
                                    _StatCard(
                                      icon: Icons.schedule_rounded,
                                      title: 'Pending',
                                      value: _displayCount('pending'),
                                      color: _warning,
                                    ),
                                    _StatCard(
                                      icon: Icons.manage_search_rounded,
                                      title: 'Under Review',
                                      value: _displayCount('under_review'),
                                      color: _accent,
                                    ),
                                    _StatCard(
                                      icon: Icons.check_circle_outline_rounded,
                                      title: 'Resolved',
                                      value: _displayCount('resolved'),
                                      color: _success,
                                    ),
                                    _StatCard(
                                      icon: Icons.crisis_alert_rounded,
                                      title: 'Crack Detected',
                                      value: _displayCount('crack_reports'),
                                      color: _danger,
                                    ),
                                    _StatCard(
                                      icon: Icons.verified_outlined,
                                      title: 'No Crack',
                                      value: _displayCount('no_crack_reports'),
                                      color: _success,
                                    ),
                                    _StatCard(
                                      icon: Icons.people_outline_rounded,
                                      title: 'Registered Users',
                                      value: _displayCount('registered_users'),
                                      color: _navyLight,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 18),
                                _PriorityDistributionCard(
                                  high: _count('high_priority'),
                                  medium: _count('medium_priority'),
                                  low: _count('low_priority'),
                                  loading: _isSummaryLoading,
                                ),
                                const SizedBox(height: 28),
                                const _SectionHeading(
                                  eyebrow: 'ADMIN TOOLS',
                                  title: 'Management center',
                                  subtitle:
                                      'Review reports, monitor locations and control the damage workflow.',
                                ),
                                const SizedBox(height: 14),
                                _ManagementGrid(
                                  reportsTap: _openReports,
                                  mapTap: () {
                                    Navigator.pushNamed(context, '/map');
                                  },
                                  workflowTap: _openReports,
                                ),
                                const SizedBox(height: 22),
                                const _SecurityNote(),
                                const SizedBox(height: 14),
                                const _SystemFooter(),
                              ],
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ],
        ),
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
        color: _AdminHomeScreenState._danger.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(13),
      ),
      child: const Icon(
        Icons.logout_rounded,
        color: _AdminHomeScreenState._danger,
        size: 21,
      ),
    );
  }
}

class _AdminTopBar extends StatelessWidget {
  final bool isLoggingOut;
  final VoidCallback onLogout;
  final VoidCallback? onRefresh;

  const _AdminTopBar({
    required this.isLoggingOut,
    required this.onLogout,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 11, 14, 11),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: _AdminHomeScreenState._border),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  _AdminHomeScreenState._navyLight,
                  _AdminHomeScreenState._accent,
                ],
              ),
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color:
                      _AdminHomeScreenState._accent.withValues(alpha: 0.16),
                  blurRadius: 12,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: const Icon(
              Icons.domain_verification_outlined,
              color: Colors.white,
              size: 23,
            ),
          ),
          const SizedBox(width: 11),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'SMART DAMAGE',
                  style: TextStyle(
                    color: _AdminHomeScreenState._navy,
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0.7,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Admin Control Center',
                  style: TextStyle(
                    color: _AdminHomeScreenState._muted,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          _TopBarButton(
            icon: Icons.refresh_rounded,
            tooltip: 'Refresh dashboard',
            onTap: onRefresh,
          ),
          const SizedBox(width: 8),
          _TopBarButton(
            icon: Icons.logout_rounded,
            tooltip: 'Sign Out',
            onTap: isLoggingOut ? null : onLogout,
            danger: true,
            loading: isLoggingOut,
          ),
        ],
      ),
    );
  }
}

class _TopBarButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback? onTap;
  final bool danger;
  final bool loading;

  const _TopBarButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
    this.danger = false,
    this.loading = false,
  });

  @override
  Widget build(BuildContext context) {
    final color =
        danger ? _AdminHomeScreenState._danger : _AdminHomeScreenState._navy;

    return Tooltip(
      message: tooltip,
      child: Material(
        color: danger
            ? _AdminHomeScreenState._danger.withValues(alpha: 0.055)
            : _AdminHomeScreenState._background,
        borderRadius: BorderRadius.circular(13),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(13),
          child: Container(
            width: 42,
            height: 42,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(13),
              border: Border.all(
                color: danger
                    ? _AdminHomeScreenState._danger.withValues(alpha: 0.13)
                    : _AdminHomeScreenState._border,
              ),
            ),
            child: loading
                ? SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: color,
                    ),
                  )
                : Icon(icon, color: color, size: 20),
          ),
        ),
      ),
    );
  }
}

class _AdminHero extends StatelessWidget {
  final String firstName;
  final bool loading;
  final String totalReports;
  final String pending;
  final String highPriority;

  const _AdminHero({
    required this.firstName,
    required this.loading,
    required this.totalReports,
    required this.pending,
    required this.highPriority,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            _AdminHomeScreenState._deepNavy,
            _AdminHomeScreenState._navyLight,
            _AdminHomeScreenState._teal,
          ],
        ),
        borderRadius: BorderRadius.circular(27),
        boxShadow: [
          BoxShadow(
            color: _AdminHomeScreenState._navy.withValues(alpha: 0.20),
            blurRadius: 28,
            offset: const Offset(0, 13),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -48,
            top: -55,
            child: Container(
              width: 180,
              height: 180,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.05),
              ),
            ),
          ),
          Positioned(
            right: 30,
            bottom: -65,
            child: Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.035),
              ),
            ),
          ),
          Positioned(
            right: 25,
            top: 62,
            child: Icon(
              Icons.apartment_rounded,
              size: 120,
              color: Colors.white.withValues(alpha: 0.035),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(21, 22, 21, 21),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 57,
                      height: 57,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.13),
                        ),
                      ),
                      child: Text(
                        loading
                            ? 'A'
                            : firstName.substring(0, 1).toUpperCase(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Flexible(
                                child: Text(
                                  loading
                                      ? 'WELCOME, ADMIN'
                                      : 'WELCOME, ${firstName.toUpperCase()}',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color:
                                        Colors.white.withValues(alpha: 0.70),
                                    fontSize: 9.5,
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: 1.2,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF22C55E)
                                      .withValues(alpha: 0.16),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: const Color(0xFF86EFAC)
                                        .withValues(alpha: 0.20),
                                  ),
                                ),
                                child: const Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.circle,
                                      color: Color(0xFF86EFAC),
                                      size: 6,
                                    ),
                                    SizedBox(width: 5),
                                    Text(
                                      'ADMIN',
                                      style: TextStyle(
                                        color: Color(0xFFDCFCE7),
                                        fontSize: 8,
                                        fontWeight: FontWeight.w900,
                                        letterSpacing: 0.6,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Command the damage workflow.',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              height: 1.12,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                Text(
                  'Monitor structural damage reports, prioritize critical cases and keep every report moving toward resolution.',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.77),
                    fontSize: 12.5,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 19),
                Row(
                  children: [
                    Expanded(
                      child: _HeroMetric(
                        label: 'REPORTS',
                        value: totalReports,
                        icon: Icons.description_outlined,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _HeroMetric(
                        label: 'PENDING',
                        value: pending,
                        icon: Icons.schedule_rounded,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _HeroMetric(
                        label: 'HIGH RISK',
                        value: highPriority,
                        icon: Icons.warning_amber_rounded,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroMetric extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _HeroMetric({
    required this.label,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 11),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white70, size: 17),
          const SizedBox(width: 7),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w900,
                    height: 1,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.58),
                    fontSize: 7.5,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0.6,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  final String eyebrow;
  final String title;
  final String subtitle;
  final Widget? trailing;

  const _SectionHeading({
    required this.eyebrow,
    required this.title,
    required this.subtitle,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                eyebrow,
                style: const TextStyle(
                  color: _AdminHomeScreenState._accent,
                  fontSize: 9,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                title,
                style: const TextStyle(
                  color: _AdminHomeScreenState._dark,
                  fontSize: 19,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: const TextStyle(
                  color: _AdminHomeScreenState._muted,
                  fontSize: 11.5,
                  height: 1.35,
                ),
              ),
            ],
          ),
        ),
        if (trailing != null) ...[
          const SizedBox(width: 10),
          trailing!,
        ],
      ],
    );
  }
}

class _RefreshButton extends StatelessWidget {
  final bool loading;
  final VoidCallback? onTap;

  const _RefreshButton({
    required this.loading,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(13),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(13),
        child: Container(
          width: 43,
          height: 43,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            border: Border.all(color: _AdminHomeScreenState._border),
            borderRadius: BorderRadius.circular(13),
          ),
          child: loading
              ? const SizedBox(
                  width: 17,
                  height: 17,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: _AdminHomeScreenState._accent,
                  ),
                )
              : const Icon(
                  Icons.refresh_rounded,
                  color: _AdminHomeScreenState._navy,
                  size: 20,
                ),
        ),
      ),
    );
  }
}

class _StatsGrid extends StatelessWidget {
  final List<Widget> children;

  const _StatsGrid({
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final int columns;
        if (constraints.maxWidth >= 780) {
          columns = 5;
        } else if (constraints.maxWidth >= 560) {
          columns = 3;
        } else {
          columns = 2;
        }

        const spacing = 10.0;
        final width =
            (constraints.maxWidth - (spacing * (columns - 1))) / columns;

        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: children
              .map(
                (child) => SizedBox(
                  width: width,
                  child: child,
                ),
              )
              .toList(),
        );
      },
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final Color color;

  const _StatCard({
    required this.icon,
    required this.title,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 116),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _AdminHomeScreenState._border),
        boxShadow: [
          BoxShadow(
            color: _AdminHomeScreenState._navy.withValues(alpha: 0.035),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 37,
                height: 37,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.085),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(icon, color: color, size: 19),
              ),
              const Spacer(),
              Container(
                width: 7,
                height: 7,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.65),
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
          const SizedBox(height: 13),
          Text(
            value,
            style: const TextStyle(
              color: _AdminHomeScreenState._dark,
              fontSize: 22,
              height: 1,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: _AdminHomeScreenState._muted,
              fontSize: 10,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _PriorityDistributionCard extends StatelessWidget {
  final int high;
  final int medium;
  final int low;
  final bool loading;

  const _PriorityDistributionCard({
    required this.high,
    required this.medium,
    required this.low,
    required this.loading,
  });

  @override
  Widget build(BuildContext context) {
    final maxValue = [high, medium, low, 1].reduce((a, b) => a > b ? a : b);
    final total = high + medium + low;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(21),
        border: Border.all(color: _AdminHomeScreenState._border),
        boxShadow: [
          BoxShadow(
            color: _AdminHomeScreenState._navy.withValues(alpha: 0.04),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 43,
                height: 43,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      _AdminHomeScreenState._navyLight,
                      _AdminHomeScreenState._accent,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: const Icon(
                  Icons.bar_chart_rounded,
                  color: Colors.white,
                  size: 22,
                ),
              ),
              const SizedBox(width: 11),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Priority Distribution',
                      style: TextStyle(
                        color: _AdminHomeScreenState._dark,
                        fontSize: 15,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      'Calculated repair priority across submitted reports.',
                      style: TextStyle(
                        color: _AdminHomeScreenState._muted,
                        fontSize: 10.5,
                      ),
                    ),
                  ],
                ),
              ),
              if (!loading)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
                  decoration: BoxDecoration(
                    color: _AdminHomeScreenState._background,
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: Text(
                    '$total PRIORITIZED',
                    style: const TextStyle(
                      color: _AdminHomeScreenState._navy,
                      fontSize: 8.5,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 21),
          if (loading)
            const SizedBox(
              height: 110,
              child: Center(
                child: CircularProgressIndicator(
                  color: _AdminHomeScreenState._accent,
                  strokeWidth: 2.5,
                ),
              ),
            )
          else ...[
            _PriorityBar(
              label: 'High',
              value: high,
              maxValue: maxValue,
              color: _AdminHomeScreenState._danger,
            ),
            const SizedBox(height: 15),
            _PriorityBar(
              label: 'Medium',
              value: medium,
              maxValue: maxValue,
              color: _AdminHomeScreenState._warning,
            ),
            const SizedBox(height: 15),
            _PriorityBar(
              label: 'Low',
              value: low,
              maxValue: maxValue,
              color: const Color(0xFFE3A008),
            ),
          ],
        ],
      ),
    );
  }
}

class _PriorityBar extends StatelessWidget {
  final String label;
  final int value;
  final int maxValue;
  final Color color;

  const _PriorityBar({
    required this.label,
    required this.value,
    required this.maxValue,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final fraction = maxValue == 0 ? 0.0 : value / maxValue;

    return Row(
      children: [
        SizedBox(
          width: 64,
          child: Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 7),
              Text(
                label,
                style: const TextStyle(
                  color: _AdminHomeScreenState._dark,
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 7),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Container(
              height: 9,
              color: _AdminHomeScreenState._background,
              alignment: Alignment.centerLeft,
              child: FractionallySizedBox(
                widthFactor: fraction,
                child: Container(color: color),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        SizedBox(
          width: 30,
          child: Text(
            '$value',
            textAlign: TextAlign.right,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
      ],
    );
  }
}

class _ManagementGrid extends StatelessWidget {
  final VoidCallback reportsTap;
  final VoidCallback mapTap;
  final VoidCallback workflowTap;

  const _ManagementGrid({
    required this.reportsTap,
    required this.mapTap,
    required this.workflowTap,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool wide = constraints.maxWidth >= 700;

        final cards = [
          _AdminActionCard(
            icon: Icons.assignment_outlined,
            eyebrow: 'REPORTS',
            title: 'All Damage Reports',
            description:
                'Review evidence, AI results, priority and report details.',
            actionText: 'Open reports',
            onTap: reportsTap,
          ),
          _AdminActionCard(
            icon: Icons.map_outlined,
            eyebrow: 'LOCATION INTELLIGENCE',
            title: 'Damage Map',
            description:
                'Explore reported structural damage locations geographically.',
            actionText: 'Open map',
            onTap: mapTap,
          ),
          _AdminActionCard(
            icon: Icons.account_tree_outlined,
            eyebrow: 'WORKFLOW',
            title: 'Status Management',
            description:
                'Move reports through Pending, Under Review and Resolved.',
            actionText: 'Manage workflow',
            onTap: workflowTap,
          ),
        ];

        if (wide) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: cards[0]),
              const SizedBox(width: 11),
              Expanded(child: cards[1]),
              const SizedBox(width: 11),
              Expanded(child: cards[2]),
            ],
          );
        }

        return Column(
          children: [
            cards[0],
            const SizedBox(height: 11),
            cards[1],
            const SizedBox(height: 11),
            cards[2],
          ],
        );
      },
    );
  }
}

class _AdminActionCard extends StatelessWidget {
  final IconData icon;
  final String eyebrow;
  final String title;
  final String description;
  final String actionText;
  final VoidCallback onTap;

  const _AdminActionCard({
    required this.icon,
    required this.eyebrow,
    required this.title,
    required this.description,
    required this.actionText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.all(17),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: _AdminHomeScreenState._border),
            boxShadow: [
              BoxShadow(
                color: _AdminHomeScreenState._navy.withValues(alpha: 0.035),
                blurRadius: 15,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 47,
                    height: 47,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          _AdminHomeScreenState._navyLight
                              .withValues(alpha: 0.11),
                          _AdminHomeScreenState._accent
                              .withValues(alpha: 0.09),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      icon,
                      color: _AdminHomeScreenState._accent,
                      size: 23,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    width: 31,
                    height: 31,
                    decoration: BoxDecoration(
                      color: _AdminHomeScreenState._background,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.arrow_outward_rounded,
                      color: _AdminHomeScreenState._navy,
                      size: 16,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                eyebrow,
                style: const TextStyle(
                  color: _AdminHomeScreenState._accent,
                  fontSize: 8,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.9,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                title,
                style: const TextStyle(
                  color: _AdminHomeScreenState._dark,
                  fontSize: 14,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                description,
                style: const TextStyle(
                  color: _AdminHomeScreenState._muted,
                  fontSize: 10.5,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Text(
                    actionText,
                    style: const TextStyle(
                      color: _AdminHomeScreenState._navy,
                      fontSize: 10.5,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(width: 5),
                  const Icon(
                    Icons.arrow_forward_rounded,
                    color: _AdminHomeScreenState._accent,
                    size: 15,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SecurityNote extends StatelessWidget {
  const _SecurityNote();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            _AdminHomeScreenState._accent.withValues(alpha: 0.065),
            _AdminHomeScreenState._navyLight.withValues(alpha: 0.035),
          ],
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: _AdminHomeScreenState._accent.withValues(alpha: 0.14),
        ),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SecurityIcon(),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Role-Protected Administration',
                  style: TextStyle(
                    color: _AdminHomeScreenState._dark,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Administrative actions are protected by role-based backend authorization.',
                  style: TextStyle(
                    color: _AdminHomeScreenState._muted,
                    fontSize: 10.5,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SecurityIcon extends StatelessWidget {
  const _SecurityIcon();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: _AdminHomeScreenState._accent.withValues(alpha: 0.09),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Icon(
        Icons.security_rounded,
        color: _AdminHomeScreenState._accent,
        size: 20,
      ),
    );
  }
}

class _SystemFooter extends StatelessWidget {
  const _SystemFooter();

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.circle,
          color: _AdminHomeScreenState._success,
          size: 7,
        ),
        SizedBox(width: 7),
        Text(
          'ADMIN SYSTEM READY',
          style: TextStyle(
            color: _AdminHomeScreenState._muted,
            fontSize: 8.5,
            fontWeight: FontWeight.w900,
            letterSpacing: 0.9,
          ),
        ),
      ],
    );
  }
}
