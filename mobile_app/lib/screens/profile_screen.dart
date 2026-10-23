// import 'package:flutter/material.dart';

// import '../services/session_service.dart';
// import '../theme/app_theme.dart';

// class ProfileScreen extends StatefulWidget {
//   const ProfileScreen({
//     super.key,
//   });

//   @override
//   State<ProfileScreen> createState() =>
//       _ProfileScreenState();
// }

// class _ProfileScreenState
//     extends State<ProfileScreen> {
//   bool _isLoading = true;
//   String? _error;

//   String _fullName = '';
//   String _email = '';
//   String _flatNumber = '';
//   String _address = '';
//   String _buildingType = '';
//   String _locationSensitivity = '';

//   double? _latitude;
//   double? _longitude;

//   @override
//   void initState() {
//     super.initState();
//     _loadProfile();
//   }

//   // ==================================================
//   // LOAD PROFILE
//   // ==================================================

//   Future<void> _loadProfile() async {
//     if (mounted) {
//       setState(() {
//         _isLoading = true;
//         _error = null;
//       });
//     }

//     try {
//       final fullName =
//           await SessionService.getFullName();

//       final email =
//           await SessionService.getEmail();

//       final flatNumber =
//           await SessionService.getFlatNumber();

//       final address =
//           await SessionService.getAddress();

//       final buildingType =
//           await SessionService.getBuildingType();

//       final locationSensitivity =
//           await SessionService
//               .getLocationSensitivity();

//       final latitude =
//           await SessionService.getLatitude();

//       final longitude =
//           await SessionService.getLongitude();

//       if (!mounted) return;

//       setState(() {
//         _fullName =
//             _cleanValue(fullName);

//         _email =
//             _cleanValue(email);

//         _flatNumber =
//             _cleanValue(flatNumber);

//         _address =
//             _cleanValue(address);

//         _buildingType =
//             _cleanValue(buildingType);

//         _locationSensitivity =
//             _cleanValue(
//           locationSensitivity,
//         );

//         _latitude = latitude;
//         _longitude = longitude;

//         _isLoading = false;
//       });
//     } catch (e) {
//       if (!mounted) return;

//       setState(() {
//         _isLoading = false;
//         _error = e
//             .toString()
//             .replaceFirst(
//               'Exception: ',
//               '',
//             );
//       });
//     }
//   }

//   String _cleanValue(String? value) {
//     final cleaned =
//         value?.trim() ?? '';

//     if (cleaned.isEmpty ||
//         cleaned.toLowerCase() == 'null') {
//       return 'Not available';
//     }

//     return cleaned;
//   }

//   String get _initials {
//     if (_fullName.isEmpty ||
//         _fullName == 'Not available') {
//       return 'U';
//     }

//     final parts = _fullName
//         .trim()
//         .split(RegExp(r'\s+'))
//         .where(
//           (part) => part.isNotEmpty,
//         )
//         .toList();

//     if (parts.isEmpty) {
//       return 'U';
//     }

//     if (parts.length == 1) {
//       return parts.first[0]
//           .toUpperCase();
//     }

//     return '${parts.first[0]}${parts.last[0]}'
//         .toUpperCase();
//   }

//   String get _savedCoordinates {
//     if (_latitude == null ||
//         _longitude == null) {
//       return 'Not available';
//     }

//     return '${_latitude!.toStringAsFixed(6)}, '
//         '${_longitude!.toStringAsFixed(6)}';
//   }

//   // ==================================================
//   // UI
//   // ==================================================

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor:
//           AppTheme.background,

//       appBar: AppBar(
//         title: const Text(
//           'My Profile',
//         ),
//         actions: [
//           IconButton(
//             tooltip: 'Refresh Profile',
//             onPressed:
//                 _isLoading
//                     ? null
//                     : _loadProfile,
//             icon: const Icon(
//               Icons.refresh_rounded,
//             ),
//           ),
//           const SizedBox(
//             width: 6,
//           ),
//         ],
//       ),

//       body: SafeArea(
//         top: false,
//         child: _isLoading
//             ? const Center(
//                 child:
//                     CircularProgressIndicator(),
//               )
//             : RefreshIndicator(
//                 onRefresh: _loadProfile,
//                 child: ListView(
//                   physics:
//                       const AlwaysScrollableScrollPhysics(),
//                   padding:
//                       const EdgeInsets.fromLTRB(
//                     20,
//                     20,
//                     20,
//                     32,
//                   ),
//                   children: [
//                     if (_error != null) ...[
//                       _ErrorCard(
//                         message: _error!,
//                         onRetry:
//                             _loadProfile,
//                       ),
//                       const SizedBox(
//                         height: 18,
//                       ),
//                     ],

//                     // ================================
//                     // PROFILE HEADER
//                     // ================================

//                     Container(
//                       width: double.infinity,
//                       padding:
//                           const EdgeInsets.all(
//                         22,
//                       ),
//                       decoration:
//                           BoxDecoration(
//                         color:
//                             AppTheme.primary,
//                         borderRadius:
//                             BorderRadius
//                                 .circular(
//                           22,
//                         ),
//                         boxShadow: [
//                           BoxShadow(
//                             color: AppTheme
//                                 .primary
//                                 .withValues(
//                               alpha: 0.18,
//                             ),
//                             blurRadius: 24,
//                             offset:
//                                 const Offset(
//                               0,
//                               10,
//                             ),
//                           ),
//                         ],
//                       ),
//                       child: Column(
//                         children: [
//                           Container(
//                             width: 74,
//                             height: 74,
//                             alignment:
//                                 Alignment.center,
//                             decoration:
//                                 BoxDecoration(
//                               color: Colors
//                                   .white
//                                   .withValues(
//                                 alpha: 0.14,
//                               ),
//                               shape:
//                                   BoxShape.circle,
//                               border:
//                                   Border.all(
//                                 color: Colors
//                                     .white
//                                     .withValues(
//                                   alpha: 0.20,
//                                 ),
//                               ),
//                             ),
//                             child: Text(
//                               _initials,
//                               style:
//                                   const TextStyle(
//                                 color:
//                                     Colors.white,
//                                 fontSize: 24,
//                                 fontWeight:
//                                     FontWeight
//                                         .w900,
//                               ),
//                             ),
//                           ),

//                           const SizedBox(
//                             height: 14,
//                           ),

//                           Text(
//                             _fullName,
//                             textAlign:
//                                 TextAlign.center,
//                             style:
//                                 const TextStyle(
//                               color:
//                                   Colors.white,
//                               fontSize: 20,
//                               fontWeight:
//                                   FontWeight
//                                       .w800,
//                             ),
//                           ),

//                           const SizedBox(
//                             height: 5,
//                           ),

//                           Text(
//                             _email,
//                             textAlign:
//                                 TextAlign.center,
//                             style:
//                                 const TextStyle(
//                               color:
//                                   Colors.white70,
//                               fontSize: 12,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),

//                     const SizedBox(
//                       height: 28,
//                     ),

//                     // ================================
//                     // ACCOUNT
//                     // ================================

//                     const _SectionHeading(
//                       icon:
//                           Icons.person_outline_rounded,
//                       title:
//                           'Account Information',
//                       subtitle:
//                           'Your registered account details.',
//                     ),

//                     const SizedBox(
//                       height: 12,
//                     ),

//                     _ProfileCard(
//                       children: [
//                         _ProfileItem(
//                           icon:
//                               Icons.person_outline,
//                           label:
//                               'Full Name',
//                           value:
//                               _fullName,
//                         ),

//                         const _ItemDivider(),

//                         _ProfileItem(
//                           icon:
//                               Icons.email_outlined,
//                           label:
//                               'Email Address',
//                           value:
//                               _email,
//                         ),
//                       ],
//                     ),

//                     const SizedBox(
//                       height: 28,
//                     ),

//                     // ================================
//                     // SAVED PROPERTY
//                     // ================================

//                     const _SectionHeading(
//                       icon:
//                           Icons.home_work_outlined,
//                       title:
//                           'Saved Property',
//                       subtitle:
//                           'These details can be reused when submitting a damage report.',
//                     ),

//                     const SizedBox(
//                       height: 12,
//                     ),

//                     _ProfileCard(
//                       children: [
//                         _ProfileItem(
//                           icon:
//                               Icons.home_outlined,
//                           label:
//                               'Flat / House Number',
//                           value:
//                               _flatNumber,
//                         ),

//                         const _ItemDivider(),

//                         _ProfileItem(
//                           icon:
//                               Icons.signpost_outlined,
//                           label:
//                               'Address / Area',
//                           value:
//                               _address,
//                         ),

//                         const _ItemDivider(),

//                         _ProfileItem(
//                           icon:
//                               Icons.apartment_outlined,
//                           label:
//                               'Building Type',
//                           value:
//                               _buildingType,
//                         ),

//                         const _ItemDivider(),

//                         _ProfileItem(
//                           icon:
//                               Icons.shield_outlined,
//                           label:
//                               'Location Sensitivity',
//                           value:
//                               _locationSensitivity,
//                         ),
//                       ],
//                     ),

//                     const SizedBox(
//                       height: 28,
//                     ),

//                     // ================================
//                     // SAVED LOCATION
//                     // ================================

//                     const _SectionHeading(
//                       icon:
//                           Icons.location_on_outlined,
//                       title:
//                           'Saved Location',
//                       subtitle:
//                           'GPS coordinates recorded with your saved property.',
//                     ),

//                     const SizedBox(
//                       height: 12,
//                     ),

//                     _ProfileCard(
//                       children: [
//                         _ProfileItem(
//                           icon:
//                               Icons.my_location_rounded,
//                           label:
//                               'Saved GPS Coordinates',
//                           value:
//                               _savedCoordinates,
//                         ),
//                       ],
//                     ),

//                     const SizedBox(
//                       height: 18,
//                     ),

//                     // ================================
//                     // INFORMATION NOTE
//                     // ================================

//                     Container(
//                       width: double.infinity,
//                       padding:
//                           const EdgeInsets.all(
//                         15,
//                       ),
//                       decoration:
//                           BoxDecoration(
//                         color: AppTheme.accent
//                             .withValues(
//                           alpha: 0.06,
//                         ),
//                         borderRadius:
//                             BorderRadius
//                                 .circular(
//                           14,
//                         ),
//                         border:
//                             Border.all(
//                           color: AppTheme
//                               .accent
//                               .withValues(
//                             alpha: 0.14,
//                           ),
//                         ),
//                       ),
//                       child: const Row(
//                         crossAxisAlignment:
//                             CrossAxisAlignment
//                                 .start,
//                         children: [
//                           Icon(
//                             Icons
//                                 .info_outline_rounded,
//                             color:
//                                 AppTheme.accent,
//                             size: 20,
//                           ),

//                           SizedBox(
//                             width: 10,
//                           ),

//                           Expanded(
//                             child: Text(
//                               'When you choose Use Saved Property while reporting damage, the property details above are reused. The report still captures fresh GPS coordinates from the phone.',
//                               style:
//                                   TextStyle(
//                                 color: AppTheme
//                                     .textSecondary,
//                                 fontSize: 12,
//                                 height: 1.45,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),

//                     const SizedBox(
//                       height: 16,
//                     ),

//                     const Center(
//                       child: Text(
//                         'Profile information is linked to your authenticated account.',
//                         textAlign:
//                             TextAlign.center,
//                         style:
//                             TextStyle(
//                           color: AppTheme
//                               .textSecondary,
//                           fontSize: 11,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//       ),
//     );
//   }
// }

// // ====================================================
// // SECTION HEADING
// // ====================================================

// class _SectionHeading
//     extends StatelessWidget {
//   final IconData icon;
//   final String title;
//   final String subtitle;

//   const _SectionHeading({
//     required this.icon,
//     required this.title,
//     required this.subtitle,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       crossAxisAlignment:
//           CrossAxisAlignment.start,
//       children: [
//         Container(
//           width: 38,
//           height: 38,
//           decoration:
//               BoxDecoration(
//             color: AppTheme.primary
//                 .withValues(
//               alpha: 0.07,
//             ),
//             borderRadius:
//                 BorderRadius.circular(
//               11,
//             ),
//           ),
//           child: Icon(
//             icon,
//             color:
//                 AppTheme.primary,
//             size: 20,
//           ),
//         ),

//         const SizedBox(
//           width: 11,
//         ),

//         Expanded(
//           child: Column(
//             crossAxisAlignment:
//                 CrossAxisAlignment.start,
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
//                 height: 2,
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
// // PROFILE CARD
// // ====================================================

// class _ProfileCard
//     extends StatelessWidget {
//   final List<Widget> children;

//   const _ProfileCard({
//     required this.children,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       padding:
//           const EdgeInsets.symmetric(
//         horizontal: 16,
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
//             blurRadius: 20,
//             offset:
//                 const Offset(
//               0,
//               6,
//             ),
//           ),
//         ],
//       ),
//       child: Column(
//         children: children,
//       ),
//     );
//   }
// }

// // ====================================================
// // PROFILE ITEM
// // ====================================================

// class _ProfileItem
//     extends StatelessWidget {
//   final IconData icon;
//   final String label;
//   final String value;

//   const _ProfileItem({
//     required this.icon,
//     required this.label,
//     required this.value,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding:
//           const EdgeInsets.symmetric(
//         vertical: 15,
//       ),
//       child: Row(
//         crossAxisAlignment:
//             CrossAxisAlignment.start,
//         children: [
//           Container(
//             width: 40,
//             height: 40,
//             decoration:
//                 BoxDecoration(
//               color: AppTheme.accent
//                   .withValues(
//                 alpha: 0.07,
//               ),
//               borderRadius:
//                   BorderRadius.circular(
//                 11,
//               ),
//             ),
//             child: Icon(
//               icon,
//               color:
//                   AppTheme.accent,
//               size: 20,
//             ),
//           ),

//           const SizedBox(
//             width: 12,
//           ),

//           Expanded(
//             child: Column(
//               crossAxisAlignment:
//                   CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   label,
//                   style:
//                       const TextStyle(
//                     color: AppTheme
//                         .textSecondary,
//                     fontSize: 11,
//                     fontWeight:
//                         FontWeight.w600,
//                   ),
//                 ),

//                 const SizedBox(
//                   height: 4,
//                 ),

//                 Text(
//                   value,
//                   style:
//                       const TextStyle(
//                     color: AppTheme
//                         .textPrimary,
//                     fontSize: 14,
//                     fontWeight:
//                         FontWeight.w700,
//                     height: 1.35,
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

// class _ItemDivider
//     extends StatelessWidget {
//   const _ItemDivider();

//   @override
//   Widget build(BuildContext context) {
//     return const Divider(
//       height: 1,
//       color: AppTheme.border,
//     );
//   }
// }

// // ====================================================
// // ERROR
// // ====================================================

// class _ErrorCard extends StatelessWidget {
//   final String message;
//   final Future<void> Function()
//       onRetry;

//   const _ErrorCard({
//     required this.message,
//     required this.onRetry,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding:
//           const EdgeInsets.all(
//         14,
//       ),
//       decoration:
//           BoxDecoration(
//         color: AppTheme.danger
//             .withValues(
//           alpha: 0.06,
//         ),
//         borderRadius:
//             BorderRadius.circular(
//           14,
//         ),
//         border: Border.all(
//           color: AppTheme.danger
//               .withValues(
//             alpha: 0.15,
//           ),
//         ),
//       ),
//       child: Row(
//         children: [
//           const Icon(
//             Icons.error_outline_rounded,
//             color:
//                 AppTheme.danger,
//           ),

//           const SizedBox(
//             width: 10,
//           ),

//           Expanded(
//             child: Text(
//               message,
//               style:
//                   const TextStyle(
//                 color: AppTheme
//                     .textSecondary,
//                 fontSize: 11,
//               ),
//             ),
//           ),

//           TextButton(
//             onPressed: () {
//               onRetry();
//             },
//             child:
//                 const Text(
//               'Retry',
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

import '../services/session_service.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({
    super.key,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const Color _navy = Color(0xFF071E3D);
  static const Color _navyLight = Color(0xFF124E78);
  static const Color _teal = Color(0xFF0B8C8F);
  static const Color _accent = Color(0xFF0EA5A4);
  static const Color _dark = Color(0xFF0F172A);
  static const Color _muted = Color(0xFF64748B);
  static const Color _background = Color(0xFFF4F7FB);
  static const Color _border = Color(0xFFE3E9F0);
  static const Color _danger = Color(0xFFDC2626);

  bool _isLoading = true;
  String? _error;

  String _fullName = '';
  String _email = '';
  String _flatNumber = '';
  String _address = '';
  String _buildingType = '';
  String _locationSensitivity = '';

  double? _latitude;
  double? _longitude;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    if (mounted) {
      setState(() {
        _isLoading = true;
        _error = null;
      });
    }

    try {
      final fullName = await SessionService.getFullName();
      final email = await SessionService.getEmail();
      final flatNumber = await SessionService.getFlatNumber();
      final address = await SessionService.getAddress();
      final buildingType = await SessionService.getBuildingType();
      final locationSensitivity =
          await SessionService.getLocationSensitivity();
      final latitude = await SessionService.getLatitude();
      final longitude = await SessionService.getLongitude();

      if (!mounted) return;

      setState(() {
        _fullName = _cleanValue(fullName);
        _email = _cleanValue(email);
        _flatNumber = _cleanValue(flatNumber);
        _address = _cleanValue(address);
        _buildingType = _cleanValue(buildingType);
        _locationSensitivity = _cleanValue(locationSensitivity);
        _latitude = latitude;
        _longitude = longitude;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _isLoading = false;
        _error = e.toString().replaceFirst('Exception: ', '');
      });
    }
  }

  String _cleanValue(String? value) {
    final cleaned = value?.trim() ?? '';

    if (cleaned.isEmpty || cleaned.toLowerCase() == 'null') {
      return 'Not available';
    }

    return cleaned;
  }

  String get _initials {
    if (_fullName.isEmpty || _fullName == 'Not available') {
      return 'U';
    }

    final parts = _fullName
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .toList();

    if (parts.isEmpty) return 'U';

    if (parts.length == 1) {
      return parts.first[0].toUpperCase();
    }

    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  String get _savedCoordinates {
    if (_latitude == null || _longitude == null) {
      return 'Not available';
    }

    return '${_latitude!.toStringAsFixed(6)}, '
        '${_longitude!.toStringAsFixed(6)}';
  }

  bool get _hasSavedProperty {
    return _address != 'Not available' ||
        _flatNumber != 'Not available' ||
        _buildingType != 'Not available';
  }

  bool get _hasSavedLocation =>
      _latitude != null && _longitude != null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      body: SafeArea(
        child: _isLoading
            ? const _ProfileLoadingState()
            : RefreshIndicator(
                onRefresh: _loadProfile,
                color: _accent,
                child: CustomScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  slivers: [
                    SliverToBoxAdapter(
                      child: _buildTopHeader(context),
                    ),
                    SliverToBoxAdapter(
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(
                            maxWidth: 850,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(
                              18,
                              18,
                              18,
                              34,
                            ),
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.stretch,
                              children: [
                                if (_error != null) ...[
                                  _ErrorCard(
                                    message: _error!,
                                    onRetry: _loadProfile,
                                  ),
                                  const SizedBox(height: 16),
                                ],
                                _buildProfileHero(),
                                const SizedBox(height: 20),
                                _buildPropertySnapshot(),
                                const SizedBox(height: 24),
                                const _SectionHeading(
                                  icon: Icons.person_outline_rounded,
                                  title: 'Account Information',
                                  subtitle:
                                      'Identity linked to your authenticated account.',
                                ),
                                const SizedBox(height: 11),
                                _ProfileCard(
                                  children: [
                                    _ProfileItem(
                                      icon: Icons.person_outline_rounded,
                                      label: 'Full Name',
                                      value: _fullName,
                                    ),
                                    const _ItemDivider(),
                                    _ProfileItem(
                                      icon: Icons.alternate_email_rounded,
                                      label: 'Email Address',
                                      value: _email,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 24),
                                const _SectionHeading(
                                  icon: Icons.home_work_outlined,
                                  title: 'Saved Property',
                                  subtitle:
                                      'Property information available for faster damage reporting.',
                                ),
                                const SizedBox(height: 11),
                                _ProfileCard(
                                  children: [
                                    _ProfileItem(
                                      icon: Icons.home_outlined,
                                      label: 'Flat / House Number',
                                      value: _flatNumber,
                                    ),
                                    const _ItemDivider(),
                                    _ProfileItem(
                                      icon: Icons.signpost_outlined,
                                      label: 'Address / Area',
                                      value: _address,
                                    ),
                                    const _ItemDivider(),
                                    _ProfileItem(
                                      icon: Icons.apartment_rounded,
                                      label: 'Building Type',
                                      value: _buildingType,
                                    ),
                                    const _ItemDivider(),
                                    _ProfileItem(
                                      icon: Icons.shield_outlined,
                                      label: 'Location Sensitivity',
                                      value: _locationSensitivity,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 24),
                                const _SectionHeading(
                                  icon: Icons.location_on_outlined,
                                  title: 'Saved Location',
                                  subtitle:
                                      'GPS coordinates associated with your saved property.',
                                ),
                                const SizedBox(height: 11),
                                _buildLocationCard(),
                                const SizedBox(height: 18),
                                _buildInfoNote(),
                                const SizedBox(height: 18),
                                const _ProfileFooter(),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _buildTopHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(10, 8, 12, 9),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: _border),
        ),
      ),
      child: Row(
        children: [
          IconButton(
            tooltip: 'Back',
            onPressed: () => Navigator.maybePop(context),
            icon: const Icon(
              Icons.arrow_back_rounded,
              color: _dark,
            ),
          ),
          Container(
            width: 39,
            height: 39,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [_navyLight, _teal],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.person_rounded,
              color: Colors.white,
              size: 20,
            ),
          ),
          const SizedBox(width: 11),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'MY PROFILE',
                  style: TextStyle(
                    color: _dark,
                    fontSize: 15,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0.4,
                  ),
                ),
                SizedBox(height: 1),
                Text(
                  'Account & saved property',
                  style: TextStyle(
                    color: _muted,
                    fontSize: 9.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          Material(
            color: const Color(0xFFF1F5F9),
            borderRadius: BorderRadius.circular(12),
            child: IconButton(
              tooltip: 'Refresh Profile',
              onPressed: _loadProfile,
              icon: const Icon(
                Icons.refresh_rounded,
                color: _navyLight,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileHero() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: _navy.withValues(alpha: 0.18),
            blurRadius: 28,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [_navy, _navyLight, _teal],
              stops: [0, 0.58, 1],
            ),
          ),
          child: Stack(
            children: [
              Positioned(
                right: -55,
                top: -75,
                child: Container(
                  width: 190,
                  height: 190,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withValues(alpha: 0.055),
                  ),
                ),
              ),
              Positioned(
                right: 18,
                bottom: -4,
                child: Icon(
                  Icons.apartment_rounded,
                  size: 110,
                  color: Colors.white.withValues(alpha: 0.045),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(22),
                child: Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          width: 76,
                          height: 76,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withValues(alpha: 0.13),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.20),
                              width: 1.4,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.10),
                                blurRadius: 18,
                                offset: const Offset(0, 7),
                              ),
                            ],
                          ),
                          child: Text(
                            _initials,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 9,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF5EEAD4)
                                      .withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(30),
                                  border: Border.all(
                                    color: const Color(0xFF5EEAD4)
                                        .withValues(alpha: 0.18),
                                  ),
                                ),
                                child: const Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.verified_user_outlined,
                                      color: Color(0xFFA7F3E8),
                                      size: 12,
                                    ),
                                    SizedBox(width: 5),
                                    Text(
                                      'ACCOUNT PROFILE',
                                      style: TextStyle(
                                        color: Color(0xFFA7F3E8),
                                        fontSize: 7.5,
                                        fontWeight: FontWeight.w900,
                                        letterSpacing: 0.55,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 9),
                              Text(
                                _fullName,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 21,
                                  height: 1.1,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: -0.35,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                _email,
                                style: const TextStyle(
                                  color: Color(0xFFC9DDE4),
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.075),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.09),
                        ),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.info_outline_rounded,
                            color: Color(0xFF8EE7DF),
                            size: 17,
                          ),
                          const SizedBox(width: 9),
                          Expanded(
                            child: Text(
                              _hasSavedProperty
                                  ? 'Your saved property is ready to reuse in a new damage report.'
                                  : 'Complete property information to speed up future damage reports.',
                              style: const TextStyle(
                                color: Color(0xFFD7E7EB),
                                fontSize: 9.5,
                                height: 1.4,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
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

  Widget _buildPropertySnapshot() {
    return Row(
      children: [
        Expanded(
          child: _SnapshotCard(
            icon: Icons.apartment_rounded,
            label: 'BUILDING',
            value: _buildingType,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _SnapshotCard(
            icon: Icons.shield_outlined,
            label: 'SENSITIVITY',
            value: _locationSensitivity,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _SnapshotCard(
            icon: Icons.my_location_rounded,
            label: 'GPS',
            value: _hasSavedLocation ? 'Saved' : 'Missing',
          ),
        ),
      ],
    );
  }

  Widget _buildLocationCard() {
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _border),
        boxShadow: [
          BoxShadow(
            color: _dark.withValues(alpha: 0.04),
            blurRadius: 22,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  _accent.withValues(alpha: 0.14),
                  _navyLight.withValues(alpha: 0.08),
                ],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.my_location_rounded,
              color: _accent,
              size: 24,
            ),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'SAVED GPS COORDINATES',
                  style: TextStyle(
                    color: _muted,
                    fontSize: 8.5,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0.65,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  _savedCoordinates,
                  style: const TextStyle(
                    color: _dark,
                    fontSize: 13,
                    height: 1.35,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  _hasSavedLocation
                      ? 'Saved property location available'
                      : 'No saved GPS location available',
                  style: const TextStyle(
                    color: _muted,
                    fontSize: 9.5,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 9,
            height: 9,
            decoration: BoxDecoration(
              color: _hasSavedLocation
                  ? const Color(0xFF16A34A)
                  : const Color(0xFFF59E0B),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: (_hasSavedLocation
                          ? const Color(0xFF16A34A)
                          : const Color(0xFFF59E0B))
                      .withValues(alpha: 0.25),
                  blurRadius: 7,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoNote() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            _accent.withValues(alpha: 0.075),
            _navyLight.withValues(alpha: 0.035),
          ],
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: _accent.withValues(alpha: 0.16),
        ),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _InfoIcon(),
          SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'How saved property works',
                  style: TextStyle(
                    color: _dark,
                    fontSize: 12,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'When you choose Use Saved Property while reporting damage, these property details are reused. The new report still captures fresh GPS coordinates from the phone.',
                  style: TextStyle(
                    color: _muted,
                    fontSize: 10.5,
                    height: 1.5,
                    fontWeight: FontWeight.w500,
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

class _SnapshotCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _SnapshotCard({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 94),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _ProfileScreenState._border),
        boxShadow: [
          BoxShadow(
            color: _ProfileScreenState._dark.withValues(alpha: 0.035),
            blurRadius: 16,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: _ProfileScreenState._accent.withValues(alpha: 0.09),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              icon,
              color: _ProfileScreenState._accent,
              size: 17,
            ),
          ),
          const SizedBox(height: 9),
          Text(
            label,
            style: const TextStyle(
              color: _ProfileScreenState._muted,
              fontSize: 7.5,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.55,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            value,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: _ProfileScreenState._dark,
              fontSize: 10.5,
              height: 1.2,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _SectionHeading({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                _ProfileScreenState._navyLight.withValues(alpha: 0.10),
                _ProfileScreenState._accent.withValues(alpha: 0.10),
              ],
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: _ProfileScreenState._navyLight,
            size: 20,
          ),
        ),
        const SizedBox(width: 11),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: _ProfileScreenState._dark,
                  fontSize: 15.5,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.15,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                subtitle,
                style: const TextStyle(
                  color: _ProfileScreenState._muted,
                  fontSize: 10.5,
                  height: 1.35,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ProfileCard extends StatelessWidget {
  final List<Widget> children;

  const _ProfileCard({
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _ProfileScreenState._border),
        boxShadow: [
          BoxShadow(
            color: _ProfileScreenState._dark.withValues(alpha: 0.04),
            blurRadius: 22,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }
}

class _ProfileItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _ProfileItem({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final unavailable = value == 'Not available';

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: _ProfileScreenState._accent.withValues(alpha: 0.075),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(
              icon,
              color: _ProfileScreenState._accent,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label.toUpperCase(),
                  style: const TextStyle(
                    color: _ProfileScreenState._muted,
                    fontSize: 8,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0.65,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  value,
                  style: TextStyle(
                    color: unavailable
                        ? const Color(0xFF94A3B8)
                        : _ProfileScreenState._dark,
                    fontSize: 13.5,
                    height: 1.35,
                    fontWeight:
                        unavailable ? FontWeight.w600 : FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
          if (!unavailable)
            const Icon(
              Icons.check_circle_rounded,
              color: Color(0xFF16A34A),
              size: 16,
            ),
        ],
      ),
    );
  }
}

class _ItemDivider extends StatelessWidget {
  const _ItemDivider();

  @override
  Widget build(BuildContext context) {
    return const Divider(
      height: 1,
      thickness: 1,
      color: _ProfileScreenState._border,
    );
  }
}

class _InfoIcon extends StatelessWidget {
  const _InfoIcon();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(
        color: _ProfileScreenState._accent.withValues(alpha: 0.11),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Icon(
        Icons.lightbulb_outline_rounded,
        color: _ProfileScreenState._accent,
        size: 20,
      ),
    );
  }
}

class _ErrorCard extends StatelessWidget {
  final String message;
  final Future<void> Function() onRetry;

  const _ErrorCard({
    required this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: _ProfileScreenState._danger.withValues(alpha: 0.055),
        borderRadius: BorderRadius.circular(17),
        border: Border.all(
          color: _ProfileScreenState._danger.withValues(alpha: 0.15),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: _ProfileScreenState._danger.withValues(alpha: 0.09),
              borderRadius: BorderRadius.circular(11),
            ),
            child: const Icon(
              Icons.error_outline_rounded,
              color: _ProfileScreenState._danger,
              size: 20,
            ),
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(
                color: _ProfileScreenState._muted,
                fontSize: 10.5,
                height: 1.4,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(width: 8),
          TextButton(
            onPressed: () => onRetry(),
            child: const Text(
              'Retry',
              style: TextStyle(
                color: _ProfileScreenState._danger,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileLoadingState extends StatelessWidget {
  const _ProfileLoadingState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 22,
          vertical: 18,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: _ProfileScreenState._border),
          boxShadow: [
            BoxShadow(
              color: _ProfileScreenState._dark.withValues(alpha: 0.05),
              blurRadius: 22,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 21,
              height: 21,
              child: CircularProgressIndicator(
                strokeWidth: 2.3,
                color: _ProfileScreenState._accent,
              ),
            ),
            SizedBox(width: 13),
            Text(
              'Loading your profile...',
              style: TextStyle(
                color: _ProfileScreenState._dark,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileFooter extends StatelessWidget {
  const _ProfileFooter();

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.lock_outline_rounded,
              color: _ProfileScreenState._muted,
              size: 13,
            ),
            SizedBox(width: 6),
            Flexible(
              child: Text(
                'Profile information is linked to your authenticated account.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: _ProfileScreenState._muted,
                  fontSize: 9.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 5),
        Text(
          'Smart Damage • Structural Monitoring System',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Color(0xFF94A3B8),
            fontSize: 8.5,
          ),
        ),
      ],
    );
  }
}
