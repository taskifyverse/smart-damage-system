// // import 'package:flutter/material.dart';

// // class HomeScreen extends StatelessWidget {
// //   const HomeScreen({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: const Text("Smart Damage System"),
// //       ),

// //       body: Center(
// //         child: Padding(
// //           padding: const EdgeInsets.all(24.0),

// //           child: Column(
// //             mainAxisAlignment: MainAxisAlignment.center,
// //             crossAxisAlignment: CrossAxisAlignment.stretch,

// //             children: [

// //               // ==========================================
// //               // REPORT DAMAGE
// //               // ==========================================
// //               ElevatedButton(
// //                 onPressed: () {
// //                   Navigator.pushNamed(
// //                     context,
// //                     '/report',
// //                   );
// //                 },
// //                 child: const Text(
// //                   "Report Damage",
// //                 ),
// //               ),

// //               const SizedBox(height: 16),

// //               // ==========================================
// //               // VIEW MAP
// //               // ==========================================
// //               ElevatedButton(
// //                 onPressed: () {
// //                   Navigator.pushNamed(
// //                     context,
// //                     '/map',
// //                   );
// //                 },
// //                 child: const Text(
// //                   "View Map",
// //                 ),
// //               ),

// //               const SizedBox(height: 16),

// //               // ==========================================
// //               // VIEW REPORT HISTORY
// //               // ==========================================
// //               ElevatedButton(
// //                 onPressed: () {
// //                   Navigator.pushNamed(
// //                     context,
// //                     '/reports',
// //                   );
// //                 },
// //                 child: const Text(
// //                   "View Reports",
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }


// import 'package:flutter/material.dart';

// import '../theme/app_theme.dart';

// class HomeScreen
//     extends StatelessWidget {
//   const HomeScreen({
//     super.key,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(
//         child:
//             SingleChildScrollView(
//           padding:
//               const EdgeInsets.fromLTRB(
//             20,
//             18,
//             20,
//             28,
//           ),

//           child: Column(
//             crossAxisAlignment:
//                 CrossAxisAlignment.start,

//             children: [
//               // ========================================
//               // HEADER
//               // ========================================

//               Row(
//                 children: [
//                   Container(
//                     width: 48,
//                     height: 48,

//                     decoration:
//                         BoxDecoration(
//                       color:
//                           AppTheme.primary,

//                       borderRadius:
//                           BorderRadius
//                               .circular(
//                         14,
//                       ),
//                     ),

//                     child: const Icon(
//                       Icons
//                           .domain_verification_outlined,
//                       color:
//                           Colors.white,
//                       size: 26,
//                     ),
//                   ),

//                   const SizedBox(
//                     width: 12,
//                   ),

//                   const Expanded(
//                     child: Column(
//                       crossAxisAlignment:
//                           CrossAxisAlignment
//                               .start,

//                       children: [
//                         Text(
//                           "Smart Damage",
//                           style:
//                               TextStyle(
//                             color:
//                                 AppTheme
//                                     .textPrimary,
//                             fontSize:
//                                 20,
//                             fontWeight:
//                                 FontWeight
//                                     .w800,
//                           ),
//                         ),

//                         SizedBox(
//                           height: 2,
//                         ),

//                         Text(
//                           "Infrastructure Monitoring",
//                           style:
//                               TextStyle(
//                             color:
//                                 AppTheme
//                                     .textSecondary,
//                             fontSize:
//                                 12,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),

//                   Container(
//                     width: 42,
//                     height: 42,

//                     decoration:
//                         BoxDecoration(
//                       color:
//                           Colors.white,

//                       borderRadius:
//                           BorderRadius
//                               .circular(
//                         12,
//                       ),

//                       border:
//                           Border.all(
//                         color:
//                             AppTheme
//                                 .border,
//                       ),
//                     ),

//                     child: const Icon(
//                       Icons
//                           .notifications_none_rounded,
//                       color:
//                           AppTheme
//                               .textPrimary,
//                     ),
//                   ),
//                 ],
//               ),

//               const SizedBox(
//                 height: 32,
//               ),

//               // ========================================
//               // TITLE
//               // ========================================

//               const Text(
//                 "Damage Monitoring",
//                 style: TextStyle(
//                   color:
//                       AppTheme.textPrimary,
//                   fontSize: 28,
//                   fontWeight:
//                       FontWeight.w800,
//                   height: 1.15,
//                 ),
//               ),

//               const SizedBox(
//                 height: 7,
//               ),

//               const Text(
//                 "Capture, analyze and monitor structural damage reports.",
//                 style: TextStyle(
//                   color:
//                       AppTheme
//                           .textSecondary,
//                   fontSize: 14,
//                   height: 1.45,
//                 ),
//               ),

//               const SizedBox(
//                 height: 26,
//               ),

//               // ========================================
//               // PRIMARY ACTION
//               // ========================================

//               _ReportDamageCard(
//                 onTap: () {
//                   Navigator.pushNamed(
//                     context,
//                     '/report',
//                   );
//                 },
//               ),

//               const SizedBox(
//                 height: 30,
//               ),

//               // ========================================
//               // QUICK ACCESS
//               // ========================================

//               const Text(
//                 "Quick Access",
//                 style: TextStyle(
//                   color:
//                       AppTheme.textPrimary,
//                   fontSize: 18,
//                   fontWeight:
//                       FontWeight.w800,
//                 ),
//               ),

//               const SizedBox(
//                 height: 6,
//               ),

//               const Text(
//                 "Access your monitoring tools.",
//                 style: TextStyle(
//                   color:
//                       AppTheme
//                           .textSecondary,
//                   fontSize: 13,
//                 ),
//               ),

//               const SizedBox(
//                 height: 16,
//               ),

//               Row(
//                 children: [
//                   Expanded(
//                     child:
//                         _QuickAccessCard(
//                       icon: Icons
//                           .map_outlined,
//                       title:
//                           "Damage Map",
//                       description:
//                           "View report locations",
//                       onTap: () {
//                         Navigator
//                             .pushNamed(
//                           context,
//                           '/map',
//                         );
//                       },
//                     ),
//                   ),

//                   const SizedBox(
//                     width: 14,
//                   ),

//                   Expanded(
//                     child:
//                         _QuickAccessCard(
//                       icon: Icons
//                           .description_outlined,
//                       title:
//                           "Reports",
//                       description:
//                           "Track report history",
//                       onTap: () {
//                         Navigator
//                             .pushNamed(
//                           context,
//                           '/reports',
//                         );
//                       },
//                     ),
//                   ),
//                 ],
//               ),

//               const SizedBox(
//                 height: 30,
//               ),

//               // ========================================
//               // SYSTEM WORKFLOW
//               // ========================================

//               const Text(
//                 "How it works",
//                 style: TextStyle(
//                   color:
//                       AppTheme.textPrimary,
//                   fontSize: 18,
//                   fontWeight:
//                       FontWeight.w800,
//                 ),
//               ),

//               const SizedBox(
//                 height: 16,
//               ),

//               Container(
//                 width:
//                     double.infinity,

//                 padding:
//                     const EdgeInsets.all(
//                   18,
//                 ),

//                 decoration:
//                     BoxDecoration(
//                   color:
//                       Colors.white,

//                   borderRadius:
//                       BorderRadius
//                           .circular(
//                     18,
//                   ),

//                   border:
//                       Border.all(
//                     color:
//                         AppTheme.border,
//                   ),
//                 ),

//                 child: const Column(
//                   children: [
//                     _WorkflowRow(
//                       number: "1",
//                       title:
//                           "Capture",
//                       description:
//                           "Photograph visible damage.",
//                       icon: Icons
//                           .camera_alt_outlined,
//                     ),

//                     _WorkflowDivider(),

//                     _WorkflowRow(
//                       number: "2",
//                       title:
//                           "Analyze",
//                       description:
//                           "AI detects crack patterns.",
//                       icon: Icons
//                           .psychology_alt_outlined,
//                     ),

//                     _WorkflowDivider(),

//                     _WorkflowRow(
//                       number: "3",
//                       title:
//                           "Prioritize",
//                       description:
//                           "Context determines report priority.",
//                       icon: Icons
//                           .priority_high_rounded,
//                     ),

//                     _WorkflowDivider(),

//                     _WorkflowRow(
//                       number: "4",
//                       title:
//                           "Track",
//                       description:
//                           "Monitor location and workflow status.",
//                       icon: Icons
//                           .track_changes_outlined,
//                     ),
//                   ],
//                 ),
//               ),

//               const SizedBox(
//                 height: 24,
//               ),

//               // ========================================
//               // SYSTEM STATUS
//               // ========================================

//               Container(
//                 padding:
//                     const EdgeInsets.symmetric(
//                   horizontal: 16,
//                   vertical: 13,
//                 ),

//                 decoration:
//                     BoxDecoration(
//                   color: AppTheme.success
//                       .withValues(
//                     alpha: 0.08,
//                   ),

//                   borderRadius:
//                       BorderRadius.circular(
//                     14,
//                   ),

//                   border:
//                       Border.all(
//                     color: AppTheme.success
//                         .withValues(
//                       alpha: 0.20,
//                     ),
//                   ),
//                 ),

//                 child: const Row(
//                   children: [
//                     Icon(
//                       Icons
//                           .check_circle_outline,
//                       color:
//                           AppTheme.success,
//                       size: 20,
//                     ),

//                     SizedBox(
//                       width: 10,
//                     ),

//                     Expanded(
//                       child: Text(
//                         "System ready for damage assessment",
//                         style:
//                             TextStyle(
//                           color:
//                               AppTheme
//                                   .success,
//                           fontSize:
//                               13,
//                           fontWeight:
//                               FontWeight
//                                   .w700,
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
// }

// // ====================================================
// // REPORT DAMAGE HERO CARD
// // ====================================================

// class _ReportDamageCard
//     extends StatelessWidget {
//   final VoidCallback onTap;

//   const _ReportDamageCard({
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Material(
//       color:
//           Colors.transparent,

//       child: InkWell(
//         onTap: onTap,

//         borderRadius:
//             BorderRadius.circular(
//           22,
//         ),

//         child: Ink(
//           width:
//               double.infinity,

//           padding:
//               const EdgeInsets.all(
//             22,
//           ),

//           decoration:
//               BoxDecoration(
//             gradient:
//                 const LinearGradient(
//               begin:
//                   Alignment.topLeft,
//               end:
//                   Alignment.bottomRight,

//               colors: [
//                 AppTheme.primary,
//                 Color(0xFF245E85),
//               ],
//             ),

//             borderRadius:
//                 BorderRadius.circular(
//               22,
//             ),

//             boxShadow: [
//               BoxShadow(
//                 color: AppTheme.primary
//                     .withValues(
//                   alpha: 0.18,
//                 ),
//                 blurRadius: 25,
//                 offset:
//                     const Offset(
//                   0,
//                   10,
//                 ),
//               ),
//             ],
//           ),

//           child: Row(
//             children: [
//               Container(
//                 width: 58,
//                 height: 58,

//                 decoration:
//                     BoxDecoration(
//                   color: Colors.white
//                       .withValues(
//                     alpha: 0.14,
//                   ),

//                   borderRadius:
//                       BorderRadius
//                           .circular(
//                     17,
//                   ),
//                 ),

//                 child:
//                     const Icon(
//                   Icons
//                       .add_a_photo_outlined,
//                   color:
//                       Colors.white,
//                   size: 29,
//                 ),
//               ),

//               const SizedBox(
//                 width: 17,
//               ),

//               const Expanded(
//                 child: Column(
//                   crossAxisAlignment:
//                       CrossAxisAlignment
//                           .start,

//                   children: [
//                     Text(
//                       "Report New Damage",
//                       style:
//                           TextStyle(
//                         color:
//                             Colors.white,
//                         fontSize:
//                             18,
//                         fontWeight:
//                             FontWeight
//                                 .w800,
//                       ),
//                     ),

//                     SizedBox(
//                       height: 5,
//                     ),

//                     Text(
//                       "Capture • Analyze • Track",
//                       style:
//                           TextStyle(
//                         color:
//                             Color(
//                           0xFFD6E8F5,
//                         ),
//                         fontSize:
//                             13,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//               const Icon(
//                 Icons
//                     .arrow_forward_rounded,
//                 color:
//                     Colors.white,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// // ====================================================
// // QUICK ACCESS CARD
// // ====================================================

// class _QuickAccessCard
//     extends StatelessWidget {
//   final IconData icon;
//   final String title;
//   final String description;
//   final VoidCallback onTap;

//   const _QuickAccessCard({
//     required this.icon,
//     required this.title,
//     required this.description,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Material(
//       color:
//           Colors.transparent,

//       child: InkWell(
//         onTap: onTap,

//         borderRadius:
//             BorderRadius.circular(
//           18,
//         ),

//         child: Ink(
//           padding:
//               const EdgeInsets.all(
//             17,
//           ),

//           decoration:
//               BoxDecoration(
//             color:
//                 Colors.white,

//             borderRadius:
//                 BorderRadius.circular(
//               18,
//             ),

//             border:
//                 Border.all(
//               color:
//                   AppTheme.border,
//             ),
//           ),

//           child: Column(
//             crossAxisAlignment:
//                 CrossAxisAlignment.start,

//             children: [
//               Container(
//                 width: 45,
//                 height: 45,

//                 decoration:
//                     BoxDecoration(
//                   color: AppTheme.accent
//                       .withValues(
//                     alpha: 0.09,
//                   ),

//                   borderRadius:
//                       BorderRadius
//                           .circular(
//                     13,
//                   ),
//                 ),

//                 child: Icon(
//                   icon,
//                   color:
//                       AppTheme.accent,
//                   size: 23,
//                 ),
//               ),

//               const SizedBox(
//                 height: 18,
//               ),

//               Text(
//                 title,
//                 style:
//                     const TextStyle(
//                   color:
//                       AppTheme
//                           .textPrimary,
//                   fontSize: 15,
//                   fontWeight:
//                       FontWeight
//                           .w800,
//                 ),
//               ),

//               const SizedBox(
//                 height: 5,
//               ),

//               Text(
//                 description,
//                 style:
//                     const TextStyle(
//                   color:
//                       AppTheme
//                           .textSecondary,
//                   fontSize: 12,
//                   height: 1.3,
//                 ),
//               ),

//               const SizedBox(
//                 height: 12,
//               ),

//               const Align(
//                 alignment:
//                     Alignment
//                         .centerRight,

//                 child: Icon(
//                   Icons
//                       .arrow_forward_rounded,
//                   color:
//                       AppTheme
//                           .textSecondary,
//                   size: 18,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// // ====================================================
// // WORKFLOW ROW
// // ====================================================

// class _WorkflowRow
//     extends StatelessWidget {
//   final String number;
//   final String title;
//   final String description;
//   final IconData icon;

//   const _WorkflowRow({
//     required this.number,
//     required this.title,
//     required this.description,
//     required this.icon,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         Container(
//           width: 38,
//           height: 38,

//           decoration:
//               BoxDecoration(
//             color: AppTheme.primary
//                 .withValues(
//               alpha: 0.08,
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
//           width: 13,
//         ),

//         Expanded(
//           child: Column(
//             crossAxisAlignment:
//                 CrossAxisAlignment.start,

//             children: [
//               Row(
//                 children: [
//                   Text(
//                     "$number. ",
//                     style:
//                         const TextStyle(
//                       color:
//                           AppTheme
//                               .accent,
//                       fontWeight:
//                           FontWeight
//                               .w800,
//                     ),
//                   ),

//                   Text(
//                     title,
//                     style:
//                         const TextStyle(
//                       color:
//                           AppTheme
//                               .textPrimary,
//                       fontSize: 14,
//                       fontWeight:
//                           FontWeight
//                               .w800,
//                     ),
//                   ),
//                 ],
//               ),

//               const SizedBox(
//                 height: 3,
//               ),

//               Text(
//                 description,
//                 style:
//                     const TextStyle(
//                   color:
//                       AppTheme
//                           .textSecondary,
//                   fontSize: 12,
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
// // WORKFLOW DIVIDER
// // ====================================================

// class _WorkflowDivider
//     extends StatelessWidget {
//   const _WorkflowDivider();

//   @override
//   Widget build(BuildContext context) {
//     return const Padding(
//       padding:
//           EdgeInsets.only(
//         left: 18,
//       ),

//       child: SizedBox(
//         height: 18,

//         child: VerticalDivider(
//           width: 1,
//           thickness: 1,
//           color:
//               AppTheme.border,
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const Color _navy = Color(0xFF071E3D);
  static const Color _navyLight = Color(0xFF124E78);
  static const Color _teal = Color(0xFF0B8C8F);
  static const Color _accent = Color(0xFF0EA5A4);
  static const Color _dark = Color(0xFF0F172A);
  static const Color _muted = Color(0xFF64748B);
  static const Color _background = Color(0xFFF4F7FB);
  static const Color _border = Color(0xFFE3E9F0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final double horizontalPadding =
                constraints.maxWidth > 700 ? 32 : 18;

            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.fromLTRB(
                horizontalPadding,
                14,
                horizontalPadding,
                34,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: 850,
                  ),
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      // =========================================
                      // TOP HEADER
                      // =========================================

                      _buildHeader(context),

                      const SizedBox(height: 22),

                      // =========================================
                      // PREMIUM HERO
                      // =========================================

                      _buildHero(context),

                      const SizedBox(height: 25),

                      // =========================================
                      // QUICK ACCESS TITLE
                      // =========================================

                      const _SectionHeader(
                        eyebrow: 'MONITORING TOOLS',
                        title: 'Everything in one place',
                        subtitle:
                            'Access your damage monitoring and reporting tools.',
                      ),

                      const SizedBox(height: 14),

                      // =========================================
                      // QUICK ACCESS
                      // =========================================

                      Row(
                        children: [
                          Expanded(
                            child: _QuickAccessCard(
                              icon: Icons.map_outlined,
                              title: 'Damage Map',
                              description:
                                  'Explore reported damage locations.',
                              badge: 'MAP',
                              iconColor:
                                  const Color(0xFF2563EB),
                              iconBackground:
                                  const Color(0xFFEFF6FF),
                              onTap: () {
                                Navigator.pushNamed(
                                  context,
                                  '/map',
                                );
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _QuickAccessCard(
                              icon:
                                  Icons.description_outlined,
                              title: 'Reports',
                              description:
                                  'Track assessment history and status.',
                              badge: 'TRACK',
                              iconColor:
                                  const Color(0xFF7C3AED),
                              iconBackground:
                                  const Color(0xFFF5F3FF),
                              onTap: () {
                                Navigator.pushNamed(
                                  context,
                                  '/reports',
                                );
                              },
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 28),

                      // =========================================
                      // HOW IT WORKS
                      // =========================================

                      const _SectionHeader(
                        eyebrow: 'SMART WORKFLOW',
                        title: 'From damage to action',
                        subtitle:
                            'A simple four-step assessment workflow.',
                      ),

                      const SizedBox(height: 14),

                      const _WorkflowCard(),

                      const SizedBox(height: 20),

                      // =========================================
                      // SYSTEM STATUS
                      // =========================================

                      const _SystemReadyCard(),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  // ===========================================================
  // HEADER
  // ===========================================================

  Widget _buildHeader(BuildContext context) {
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
                Color(0xFF155E8A),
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
            Icons.domain_verification_outlined,
            color: Colors.white,
            size: 25,
          ),
        ),

        const SizedBox(width: 12),

        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'SMART DAMAGE',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: _dark,
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.3,
                ),
              ),
              SizedBox(height: 2),
              Text(
                'Structural Monitoring System',
                style: TextStyle(
                  color: _muted,
                  fontSize: 10.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),

        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 7,
          ),
          decoration: BoxDecoration(
            color: const Color(0xFFECFDF5),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(
              color: const Color(0xFFD1FAE5),
            ),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _StatusDot(),
              SizedBox(width: 6),
              Text(
                'ONLINE',
                style: TextStyle(
                  color: Color(0xFF047857),
                  fontSize: 8,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.6,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ===========================================================
  // HERO
  // ===========================================================

  Widget _buildHero(BuildContext context) {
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
                _navy,
                _navyLight,
                _teal,
              ],
              stops: [
                0,
                0.56,
                1,
              ],
            ),
          ),
          child: Stack(
            children: [
              // Background decoration
              Positioned(
                right: -75,
                top: -85,
                child: Container(
                  width: 240,
                  height: 240,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withValues(
                      alpha: 0.055,
                    ),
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
                        .withValues(alpha: 0.075),
                  ),
                ),
              ),

              Positioned(
                right: 15,
                bottom: 80,
                child: Icon(
                  Icons.apartment_rounded,
                  size: 135,
                  color: Colors.white.withValues(
                    alpha: 0.045,
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(22),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    // Status
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF5EEAD4)
                            .withValues(alpha: 0.12),
                        borderRadius:
                            BorderRadius.circular(30),
                        border: Border.all(
                          color: const Color(0xFF5EEAD4)
                              .withValues(alpha: 0.18),
                        ),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons
                                .verified_user_outlined,
                            color: Color(0xFF8FF5EA),
                            size: 13,
                          ),
                          SizedBox(width: 6),
                          Text(
                            'SYSTEM READY',
                            style: TextStyle(
                              color: Color(0xFFB9FFF5),
                              fontSize: 8.5,
                              fontWeight:
                                  FontWeight.w900,
                              letterSpacing: 0.8,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 22),

                    const Text(
                      'Detect damage.\nAct with confidence.',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 29,
                        height: 1.05,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -0.8,
                      ),
                    ),

                    const SizedBox(height: 11),

                    const SizedBox(
                      width: 365,
                      child: Text(
                        'Capture visible structural damage, run AI-assisted crack detection and monitor each report through its workflow.',
                        style: TextStyle(
                          color: Color(0xFFD1E3E9),
                          fontSize: 12,
                          height: 1.5,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),

                    const SizedBox(height: 22),

                    // Primary action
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
                            BorderRadius.circular(18),
                        child: Ink(
                          height: 61,
                          padding:
                              const EdgeInsets.symmetric(
                            horizontal: 14,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius:
                                BorderRadius.circular(18),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black
                                    .withValues(
                                  alpha: 0.13,
                                ),
                                blurRadius: 20,
                                offset:
                                    const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: const Row(
                            children: [
                              _ReportIcon(),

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
                                      'REPORT NEW DAMAGE',
                                      style: TextStyle(
                                        color: _dark,
                                        fontSize: 12.5,
                                        fontWeight:
                                            FontWeight
                                                .w900,
                                        letterSpacing:
                                            0.35,
                                      ),
                                    ),
                                    SizedBox(height: 3),
                                    Text(
                                      'Capture • Analyze • Prioritize • Track',
                                      style: TextStyle(
                                        color: _muted,
                                        fontSize: 9,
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
                                color: _accent,
                                size: 22,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    const Row(
                      children: [
                        _HeroFeature(
                          icon: Icons
                              .psychology_alt_outlined,
                          label: 'AI Assisted',
                        ),
                        SizedBox(width: 16),
                        _HeroFeature(
                          icon: Icons
                              .my_location_rounded,
                          label: 'GPS',
                        ),
                        SizedBox(width: 16),
                        _HeroFeature(
                          icon:
                              Icons.track_changes_rounded,
                          label: 'Live Tracking',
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
}

// =============================================================
// SECTION HEADER
// =============================================================

class _SectionHeader extends StatelessWidget {
  final String eyebrow;
  final String title;
  final String subtitle;

  const _SectionHeader({
    required this.eyebrow,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 4,
              height: 14,
              decoration: BoxDecoration(
                color: HomeScreen._accent,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            const SizedBox(width: 7),
            Text(
              eyebrow,
              style: const TextStyle(
                color: HomeScreen._accent,
                fontSize: 8.5,
                fontWeight: FontWeight.w900,
                letterSpacing: 1.2,
              ),
            ),
          ],
        ),
        const SizedBox(height: 7),
        Text(
          title,
          style: const TextStyle(
            color: HomeScreen._dark,
            fontSize: 20,
            fontWeight: FontWeight.w900,
            letterSpacing: -0.35,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: const TextStyle(
            color: HomeScreen._muted,
            fontSize: 11,
            height: 1.4,
          ),
        ),
      ],
    );
  }
}

// =============================================================
// QUICK ACCESS CARD
// =============================================================

class _QuickAccessCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final String badge;
  final Color iconColor;
  final Color iconBackground;
  final VoidCallback onTap;

  const _QuickAccessCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.badge,
    required this.iconColor,
    required this.iconBackground,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Ink(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: HomeScreen._border,
            ),
            boxShadow: [
              BoxShadow(
                color: HomeScreen._dark.withValues(
                  alpha: 0.045,
                ),
                blurRadius: 20,
                offset: const Offset(0, 7),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: iconBackground,
                      borderRadius:
                          BorderRadius.circular(14),
                    ),
                    child: Icon(
                      icon,
                      color: iconColor,
                      size: 22,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 7,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF1F5F9),
                      borderRadius:
                          BorderRadius.circular(20),
                    ),
                    child: Text(
                      badge,
                      style: const TextStyle(
                        color: Color(0xFF64748B),
                        fontSize: 7,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 0.4,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              Text(
                title,
                style: const TextStyle(
                  color: HomeScreen._dark,
                  fontSize: 14,
                  fontWeight: FontWeight.w900,
                ),
              ),

              const SizedBox(height: 5),

              Text(
                description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: HomeScreen._muted,
                  fontSize: 9.5,
                  height: 1.4,
                ),
              ),

              const SizedBox(height: 13),

              Row(
                children: [
                  Text(
                    title == 'Damage Map'
                        ? 'Open map'
                        : 'View reports',
                    style: TextStyle(
                      color: iconColor,
                      fontSize: 9,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const Spacer(),
                  Icon(
                    Icons.arrow_forward_rounded,
                    color: iconColor,
                    size: 17,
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

// =============================================================
// WORKFLOW
// =============================================================

class _WorkflowCard extends StatelessWidget {
  const _WorkflowCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: HomeScreen._border,
        ),
        boxShadow: [
          BoxShadow(
            color: HomeScreen._dark.withValues(
              alpha: 0.045,
            ),
            blurRadius: 22,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: const Column(
        children: [
          _WorkflowRow(
            number: '01',
            icon: Icons.camera_alt_outlined,
            title: 'Capture',
            description:
                'Photograph the visible structural damage.',
          ),

          _WorkflowConnector(),

          _WorkflowRow(
            number: '02',
            icon: Icons.psychology_alt_outlined,
            title: 'Analyze',
            description:
                'AI checks the image for visible crack patterns.',
          ),

          _WorkflowConnector(),

          _WorkflowRow(
            number: '03',
            icon: Icons.priority_high_rounded,
            title: 'Prioritize',
            description:
                'Report context is used to calculate priority.',
          ),

          _WorkflowConnector(),

          _WorkflowRow(
            number: '04',
            icon: Icons.track_changes_outlined,
            title: 'Track',
            description:
                'Follow the report and its workflow status.',
          ),
        ],
      ),
    );
  }
}

class _WorkflowRow extends StatelessWidget {
  final String number;
  final IconData icon;
  final String title;
  final String description;

  const _WorkflowRow({
    required this.number,
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 45,
          height: 45,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFFDDF9F6),
                Color(0xFFEAF7FB),
              ],
            ),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(
            icon,
            color: HomeScreen._accent,
            size: 21,
          ),
        ),

        const SizedBox(width: 13),

        Expanded(
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    number,
                    style: const TextStyle(
                      color: HomeScreen._accent,
                      fontSize: 8.5,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 0.7,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    title,
                    style: const TextStyle(
                      color: HomeScreen._dark,
                      fontSize: 13.5,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: const TextStyle(
                  color: HomeScreen._muted,
                  fontSize: 10,
                  height: 1.35,
                ),
              ),
            ],
          ),
        ),

        const Icon(
          Icons.check_circle_outline_rounded,
          color: Color(0xFF94A3B8),
          size: 17,
        ),
      ],
    );
  }
}

class _WorkflowConnector extends StatelessWidget {
  const _WorkflowConnector();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.only(
        left: 22,
      ),
      child: SizedBox(
        height: 19,
        child: VerticalDivider(
          width: 1,
          thickness: 1,
          color: Color(0xFFDCE7EA),
        ),
      ),
    );
  }
}

// =============================================================
// SYSTEM READY
// =============================================================

class _SystemReadyCard extends StatelessWidget {
  const _SystemReadyCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFFECFDF5),
            Color(0xFFF0FDFA),
          ],
        ),
        borderRadius: BorderRadius.circular(19),
        border: Border.all(
          color: const Color(0xFFC7F0E5),
        ),
      ),
      child: const Row(
        children: [
          _SystemStatusIcon(),

          SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  'System ready',
                  style: TextStyle(
                    color: Color(0xFF065F46),
                    fontSize: 12,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  'Ready for AI-assisted damage assessment.',
                  style: TextStyle(
                    color: Color(0xFF478274),
                    fontSize: 9.5,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),

          Icon(
            Icons.verified_rounded,
            color: Color(0xFF10B981),
            size: 20,
          ),
        ],
      ),
    );
  }
}

class _SystemStatusIcon extends StatelessWidget {
  const _SystemStatusIcon();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
      ),
      child: const Icon(
        Icons.monitor_heart_outlined,
        color: Color(0xFF059669),
        size: 21,
      ),
    );
  }
}

// =============================================================
// SMALL COMPONENTS
// =============================================================

class _ReportIcon extends StatelessWidget {
  const _ReportIcon();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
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
        size: 21,
      ),
    );
  }
}

class _HeroFeature extends StatelessWidget {
  final IconData icon;
  final String label;

  const _HeroFeature({
    required this.icon,
    required this.label,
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
          label,
          style: const TextStyle(
            color: Color(0xFFC9DDE4),
            fontSize: 8.5,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _StatusDot extends StatelessWidget {
  const _StatusDot();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 7,
      height: 7,
      decoration: BoxDecoration(
        color: const Color(0xFF10B981),
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF10B981)
                .withValues(alpha: 0.45),
            blurRadius: 6,
          ),
        ],
      ),
    );
  }
}