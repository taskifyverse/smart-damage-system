


// // import 'package:flutter/material.dart';
// // import 'package:flutter_map/flutter_map.dart';
// // import 'package:latlong2/latlong.dart';

// // import '../models/report.dart';
// // import '../services/api_service.dart';
// // import '../theme/app_theme.dart';

// // class MapScreen extends StatefulWidget {
// //   const MapScreen({super.key});

// //   @override
// //   State<MapScreen> createState() => _MapScreenState();
// // }

// // class _MapScreenState extends State<MapScreen> {
// //   final MapController _mapController = MapController();

// //   List<DamageReport> _reports = [];

// //   bool _isLoading = true;
// //   bool _isRefreshing = false;

// //   String? _errorMessage;

// //   @override
// //   void initState() {
// //     super.initState();
// //     _loadReports();
// //   }

// //   // ==================================================
// //   // LOAD REPORTS
// //   // ==================================================

// //   Future<void> _loadReports({
// //     bool refresh = false,
// //   }) async {
// //     if (refresh && mounted) {
// //       setState(() {
// //         _isRefreshing = true;
// //       });
// //     }

// //     try {
// //       final reports =
// //           await ApiService.getReports();

// //       final validReports =
// //           reports.where((report) {
// //         return report.latitude >= -90 &&
// //             report.latitude <= 90 &&
// //             report.longitude >= -180 &&
// //             report.longitude <= 180 &&
// //             !(report.latitude == 0 &&
// //                 report.longitude == 0);
// //       }).toList();

// //       if (!mounted) return;

// //       setState(() {
// //         _reports = validReports;
// //         _isLoading = false;
// //         _isRefreshing = false;
// //         _errorMessage = null;
// //       });

// //       if (validReports.isNotEmpty) {
// //         WidgetsBinding.instance
// //             .addPostFrameCallback((_) {
// //           if (!mounted) return;

// //           _moveToReport(
// //             validReports.first,
// //           );
// //         });
// //       }
// //     } catch (e) {
// //       if (!mounted) return;

// //       setState(() {
// //         _isLoading = false;
// //         _isRefreshing = false;
// //         _errorMessage = e.toString();
// //       });
// //     }
// //   }

// //   // ==================================================
// //   // MOVE TO REPORT
// //   // ==================================================

// //   void _moveToReport(
// //     DamageReport report,
// //   ) {
// //     _mapController.move(
// //       LatLng(
// //         report.latitude,
// //         report.longitude,
// //       ),
// //       16,
// //     );
// //   }

// //   // ==================================================
// //   // MARKER COLOR
// //   // ==================================================

// //   Color _markerColor(
// //     DamageReport report,
// //   ) {
// //     if (report.prediction
// //             .toLowerCase() ==
// //         'crack') {
// //       return AppTheme.danger;
// //     }

// //     return AppTheme.success;
// //   }

// //   // ==================================================
// //   // MARKER
// //   // ==================================================

// //   Marker _buildMarker(
// //     DamageReport report,
// //   ) {
// //     final color =
// //         _markerColor(report);

// //     return Marker(
// //       point: LatLng(
// //         report.latitude,
// //         report.longitude,
// //       ),
// //       width: 54,
// //       height: 62,
// //       alignment:
// //           Alignment.topCenter,
// //       child: GestureDetector(
// //         behavior:
// //             HitTestBehavior.opaque,
// //         onTap: () {
// //           _showReportDetails(
// //             report,
// //           );
// //         },
// //         child: Column(
// //           mainAxisSize:
// //               MainAxisSize.min,
// //           children: [
// //             Container(
// //               width: 42,
// //               height: 42,
// //               decoration:
// //                   BoxDecoration(
// //                 color: color,
// //                 shape:
// //                     BoxShape.circle,
// //                 border: Border.all(
// //                   color:
// //                       Colors.white,
// //                   width: 3,
// //                 ),
// //                 boxShadow: [
// //                   BoxShadow(
// //                     color: Colors.black
// //                         .withValues(
// //                       alpha: 0.18,
// //                     ),
// //                     blurRadius: 9,
// //                     offset:
// //                         const Offset(
// //                       0,
// //                       4,
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //               child: Icon(
// //                 report.prediction
// //                             .toLowerCase() ==
// //                         'crack'
// //                     ? Icons
// //                         .warning_amber_rounded
// //                     : Icons
// //                         .check_rounded,
// //                 color:
// //                     Colors.white,
// //                 size: 21,
// //               ),
// //             ),

// //             Container(
// //               width: 3,
// //               height: 8,
// //               color: color,
// //             ),

// //             Container(
// //               width: 8,
// //               height: 8,
// //               decoration:
// //                   BoxDecoration(
// //                 color: color,
// //                 shape:
// //                     BoxShape.circle,
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   // ==================================================
// //   // REPORT DETAILS
// //   // ==================================================

// //   void _showReportDetails(
// //     DamageReport report,
// //   ) {
// //     final bool isCrack =
// //         report.prediction
// //                 .toLowerCase() ==
// //             'crack';

// //     final Color predictionColor =
// //         isCrack
// //             ? AppTheme.danger
// //             : AppTheme.success;

// //     final Color priorityColor =
// //         _priorityColor(
// //       report.priorityLevel,
// //     );

// //     final Color statusColor =
// //         _statusColor(
// //       report.status,
// //     );

// //     showModalBottomSheet(
// //       context: context,
// //       isScrollControlled: true,
// //       backgroundColor:
// //           Colors.transparent,
// //       builder: (context) {
// //         return DraggableScrollableSheet(
// //           initialChildSize: 0.63,
// //           minChildSize: 0.45,
// //           maxChildSize: 0.88,
// //           expand: false,
// //           builder: (
// //             context,
// //             scrollController,
// //           ) {
// //             return Container(
// //               decoration:
// //                   const BoxDecoration(
// //                 color:
// //                     Colors.white,
// //                 borderRadius:
// //                     BorderRadius.vertical(
// //                   top:
// //                       Radius.circular(
// //                     28,
// //                   ),
// //                 ),
// //               ),
// //               child: ListView(
// //                 controller:
// //                     scrollController,
// //                 padding:
// //                     EdgeInsets.fromLTRB(
// //                   20,
// //                   12,
// //                   20,
// //                   20 +
// //                       MediaQuery.of(
// //                         context,
// //                       )
// //                           .padding
// //                           .bottom,
// //                 ),
// //                 children: [
// //                   // ================================
// //                   // HANDLE
// //                   // ================================

// //                   Center(
// //                     child: Container(
// //                       width: 42,
// //                       height: 4,
// //                       decoration:
// //                           BoxDecoration(
// //                         color:
// //                             AppTheme.border,
// //                         borderRadius:
// //                             BorderRadius
// //                                 .circular(
// //                           20,
// //                         ),
// //                       ),
// //                     ),
// //                   ),

// //                   const SizedBox(
// //                     height: 22,
// //                   ),

// //                   // ================================
// //                   // HEADER
// //                   // ================================

// //                   Row(
// //                     crossAxisAlignment:
// //                         CrossAxisAlignment
// //                             .start,
// //                     children: [
// //                       Container(
// //                         width: 52,
// //                         height: 52,
// //                         decoration:
// //                             BoxDecoration(
// //                           color:
// //                               predictionColor
// //                                   .withValues(
// //                             alpha: 0.09,
// //                           ),
// //                           borderRadius:
// //                               BorderRadius
// //                                   .circular(
// //                             15,
// //                           ),
// //                         ),
// //                         child: Icon(
// //                           isCrack
// //                               ? Icons
// //                                   .warning_amber_rounded
// //                               : Icons
// //                                   .verified_rounded,
// //                           color:
// //                               predictionColor,
// //                           size: 27,
// //                         ),
// //                       ),

// //                       const SizedBox(
// //                         width: 13,
// //                       ),

// //                       Expanded(
// //                         child: Column(
// //                           crossAxisAlignment:
// //                               CrossAxisAlignment
// //                                   .start,
// //                           children: [
// //                             Text(
// //                               'Report #${report.id}',
// //                               style:
// //                                   const TextStyle(
// //                                 color: AppTheme
// //                                     .textPrimary,
// //                                 fontSize:
// //                                     20,
// //                                 fontWeight:
// //                                     FontWeight
// //                                         .w900,
// //                               ),
// //                             ),

// //                             const SizedBox(
// //                               height: 4,
// //                             ),

// //                             Text(
// //                               report
// //                                   .prediction,
// //                               style:
// //                                   TextStyle(
// //                                 color:
// //                                     predictionColor,
// //                                 fontSize:
// //                                     13,
// //                                 fontWeight:
// //                                     FontWeight
// //                                         .w800,
// //                               ),
// //                             ),
// //                           ],
// //                         ),
// //                       ),

// //                       _Badge(
// //                         text:
// //                             report.status,
// //                         color:
// //                             statusColor,
// //                       ),
// //                     ],
// //                   ),

// //                   const SizedBox(
// //                     height: 22,
// //                   ),

// //                   // ================================
// //                   // METRICS
// //                   // ================================

// //                   Row(
// //                     children: [
// //                       Expanded(
// //                         child:
// //                             _MetricCard(
// //                           title:
// //                               'Confidence',
// //                           value:
// //                               '${(report.confidence * 100).toStringAsFixed(1)}%',
// //                           icon: Icons
// //                               .psychology_alt_outlined,
// //                           color:
// //                               predictionColor,
// //                         ),
// //                       ),

// //                       const SizedBox(
// //                         width: 10,
// //                       ),

// //                       Expanded(
// //                         child:
// //                             _MetricCard(
// //                           title:
// //                               'Priority',
// //                           value: report
// //                               .priorityLevel,
// //                           icon: Icons
// //                               .priority_high_rounded,
// //                           color:
// //                               priorityColor,
// //                         ),
// //                       ),

// //                       const SizedBox(
// //                         width: 10,
// //                       ),

// //                       Expanded(
// //                         child:
// //                             _MetricCard(
// //                           title:
// //                               'Score',
// //                           value: report
// //                               .priorityScore
// //                               .toStringAsFixed(
// //                             2,
// //                           ),
// //                           icon: Icons
// //                               .speed_rounded,
// //                           color:
// //                               priorityColor,
// //                         ),
// //                       ),
// //                     ],
// //                   ),

// //                   const SizedBox(
// //                     height: 24,
// //                   ),

// //                   const Text(
// //                     'Assessment',
// //                     style:
// //                         TextStyle(
// //                       color: AppTheme
// //                           .textPrimary,
// //                       fontSize: 16,
// //                       fontWeight:
// //                           FontWeight
// //                               .w800,
// //                     ),
// //                   ),

// //                   const SizedBox(
// //                     height: 12,
// //                   ),

// //                   Container(
// //                     padding:
// //                         const EdgeInsets
// //                             .symmetric(
// //                       horizontal: 16,
// //                     ),
// //                     decoration:
// //                         BoxDecoration(
// //                       color:
// //                           AppTheme.background,
// //                       borderRadius:
// //                           BorderRadius
// //                               .circular(
// //                         16,
// //                       ),
// //                     ),
// //                     child: Column(
// //                       children: [
// //                         _DetailRow(
// //                           icon: Icons
// //                               .apartment_outlined,
// //                           label:
// //                               'Building',
// //                           value: report
// //                               .buildingType,
// //                         ),

// //                         const Divider(
// //                           height: 1,
// //                         ),

// //                         _DetailRow(
// //                           icon: Icons
// //                               .warning_amber_rounded,
// //                           label:
// //                               'Condition',
// //                           value: report
// //                               .observedCondition,
// //                         ),

// //                         const Divider(
// //                           height: 1,
// //                         ),

// //                         _DetailRow(
// //                           icon: Icons
// //                               .shield_outlined,
// //                           label:
// //                               'Sensitivity',
// //                           value: report
// //                               .locationSensitivity,
// //                         ),

// //                         const Divider(
// //                           height: 1,
// //                         ),

// //                         _DetailRow(
// //                           icon: Icons
// //                               .repeat_rounded,
// //                           label:
// //                               'Frequency',
// //                           value: report
// //                               .reportFrequency
// //                               .toString(),
// //                         ),
// //                       ],
// //                     ),
// //                   ),

// //                   const SizedBox(
// //                     height: 24,
// //                   ),

// //                   const Text(
// //                     'Location',
// //                     style:
// //                         TextStyle(
// //                       color: AppTheme
// //                           .textPrimary,
// //                       fontSize: 16,
// //                       fontWeight:
// //                           FontWeight
// //                               .w800,
// //                     ),
// //                   ),

// //                   const SizedBox(
// //                     height: 12,
// //                   ),

// //                   Container(
// //                     padding:
// //                         const EdgeInsets
// //                             .all(
// //                       16,
// //                     ),
// //                     decoration:
// //                         BoxDecoration(
// //                       color:
// //                           Colors.white,
// //                       borderRadius:
// //                           BorderRadius
// //                               .circular(
// //                         16,
// //                       ),
// //                       border:
// //                           Border.all(
// //                         color:
// //                             AppTheme
// //                                 .border,
// //                       ),
// //                     ),
// //                     child: Column(
// //                       crossAxisAlignment:
// //                           CrossAxisAlignment
// //                               .start,
// //                       children: [
// //                         Row(
// //                           crossAxisAlignment:
// //                               CrossAxisAlignment
// //                                   .start,
// //                           children: [
// //                             const Icon(
// //                               Icons
// //                                   .location_on_outlined,
// //                               color:
// //                                   AppTheme
// //                                       .accent,
// //                               size:
// //                                   21,
// //                             ),

// //                             const SizedBox(
// //                               width: 9,
// //                             ),

// //                             Expanded(
// //                               child:
// //                                   Text(
// //                                 report
// //                                     .address,
// //                                 style:
// //                                     const TextStyle(
// //                                   color: AppTheme
// //                                       .textPrimary,
// //                                   fontSize:
// //                                       13,
// //                                   fontWeight:
// //                                       FontWeight
// //                                           .w700,
// //                                   height:
// //                                       1.4,
// //                                 ),
// //                               ),
// //                             ),
// //                           ],
// //                         ),

// //                         const SizedBox(
// //                           height: 14,
// //                         ),

// //                         const Divider(
// //                           height: 1,
// //                         ),

// //                         const SizedBox(
// //                           height: 14,
// //                         ),

// //                         Row(
// //                           children: [
// //                             Expanded(
// //                               child:
// //                                   _CoordinateBox(
// //                                 label:
// //                                     'Latitude',
// //                                 value: report
// //                                     .latitude
// //                                     .toStringAsFixed(
// //                                   6,
// //                                 ),
// //                               ),
// //                             ),

// //                             const SizedBox(
// //                               width: 10,
// //                             ),

// //                             Expanded(
// //                               child:
// //                                   _CoordinateBox(
// //                                 label:
// //                                     'Longitude',
// //                                 value: report
// //                                     .longitude
// //                                     .toStringAsFixed(
// //                                   6,
// //                                 ),
// //                               ),
// //                             ),
// //                           ],
// //                         ),
// //                       ],
// //                     ),
// //                   ),

// //                   const SizedBox(
// //                     height: 20,
// //                   ),

// //                   SizedBox(
// //                     height: 50,
// //                     child:
// //                         ElevatedButton.icon(
// //                       onPressed: () {
// //                         Navigator.pop(
// //                           context,
// //                         );

// //                         _moveToReport(
// //                           report,
// //                         );
// //                       },
// //                       icon: const Icon(
// //                         Icons
// //                             .my_location_rounded,
// //                         size: 19,
// //                       ),
// //                       label:
// //                           const Text(
// //                         'Focus on Map',
// //                       ),
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             );
// //           },
// //         );
// //       },
// //     );
// //   }

// //   // ==================================================
// //   // PRIORITY COLOR
// //   // ==================================================

// //   Color _priorityColor(
// //     String priority,
// //   ) {
// //     switch (
// //         priority.toLowerCase()) {
// //       case 'high':
// //         return AppTheme.danger;

// //       case 'medium':
// //         return AppTheme.warning;

// //       case 'low':
// //         return const Color(
// //           0xFFE3A008,
// //         );

// //       case 'normal':
// //         return AppTheme.success;

// //       default:
// //         return AppTheme.textSecondary;
// //     }
// //   }

// //   // ==================================================
// //   // STATUS COLOR
// //   // ==================================================

// //   Color _statusColor(
// //     String status,
// //   ) {
// //     switch (
// //         status.toLowerCase()) {
// //       case 'pending':
// //         return AppTheme.warning;

// //       case 'under review':
// //         return AppTheme.accent;

// //       case 'resolved':
// //         return AppTheme.success;

// //       default:
// //         return AppTheme.textSecondary;
// //     }
// //   }

// //   // ==================================================
// //   // UI
// //   // ==================================================

// //   @override
// //   Widget build(
// //     BuildContext context,
// //   ) {
// //     return Scaffold(
// //       body: _buildBody(),
// //     );
// //   }

// //   // ==================================================
// //   // BODY
// //   // ==================================================

// //   Widget _buildBody() {
// //     if (_isLoading) {
// //       return const _MapLoadingState();
// //     }

// //     if (_errorMessage != null) {
// //       return _MapErrorState(
// //         error: _errorMessage!,
// //         onRetry: () {
// //           setState(() {
// //             _isLoading = true;
// //           });

// //           _loadReports();
// //         },
// //       );
// //     }

// //     if (_reports.isEmpty) {
// //       return _EmptyMapState(
// //         onRefresh: () {
// //           setState(() {
// //             _isLoading = true;
// //           });

// //           _loadReports();
// //         },
// //       );
// //     }

// //     final latestReport =
// //         _reports.first;

// //     final int crackCount =
// //         _reports.where((report) {
// //       return report.prediction
// //               .toLowerCase() ==
// //           'crack';
// //     }).length;

// //     final int noCrackCount =
// //         _reports.length -
// //             crackCount;

// //     return Stack(
// //       children: [
// //         // ============================================
// //         // MAP
// //         // ============================================

// //         FlutterMap(
// //           mapController:
// //               _mapController,
// //           options: MapOptions(
// //             initialCenter: LatLng(
// //               latestReport.latitude,
// //               latestReport.longitude,
// //             ),
// //             initialZoom: 15,
// //           ),
// //           children: [
// //             TileLayer(
// //               urlTemplate:
// //                   'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
// //               userAgentPackageName:
// //                   'com.example.mobile_app',
// //             ),

// //             MarkerLayer(
// //               markers: _reports
// //                   .map(_buildMarker)
// //                   .toList(),
// //             ),

// //             RichAttributionWidget(
// //               attributions: const [
// //                 TextSourceAttribution(
// //                   'OpenStreetMap contributors',
// //                 ),
// //               ],
// //             ),
// //           ],
// //         ),

// //         // ============================================
// //         // TOP HEADER
// //         // ============================================

// //         Positioned(
// //           top: 0,
// //           left: 0,
// //           right: 0,
// //           child: SafeArea(
// //             bottom: false,
// //             child: Padding(
// //               padding:
// //                   const EdgeInsets.fromLTRB(
// //                 14,
// //                 10,
// //                 14,
// //                 0,
// //               ),
// //               child: Row(
// //                 children: [
// //                   _FloatingMapButton(
// //                     icon: Icons
// //                         .arrow_back_rounded,
// //                     tooltip: 'Back',
// //                     onTap: () {
// //                       Navigator.pop(
// //                         context,
// //                       );
// //                     },
// //                   ),

// //                   const SizedBox(
// //                     width: 10,
// //                   ),

// //                   Expanded(
// //                     child: Container(
// //                       height: 50,
// //                       padding:
// //                           const EdgeInsets
// //                               .symmetric(
// //                         horizontal: 15,
// //                       ),
// //                       decoration:
// //                           BoxDecoration(
// //                         color: Colors.white,
// //                         borderRadius:
// //                             BorderRadius
// //                                 .circular(
// //                           15,
// //                         ),
// //                         boxShadow: [
// //                           BoxShadow(
// //                             color: Colors
// //                                 .black
// //                                 .withValues(
// //                               alpha: 0.09,
// //                             ),
// //                             blurRadius:
// //                                 18,
// //                             offset:
// //                                 const Offset(
// //                               0,
// //                               5,
// //                             ),
// //                           ),
// //                         ],
// //                       ),
// //                       child: Row(
// //                         children: [
// //                           const Icon(
// //                             Icons
// //                                 .map_outlined,
// //                             color: AppTheme
// //                                 .primary,
// //                             size: 21,
// //                           ),

// //                           const SizedBox(
// //                             width: 9,
// //                           ),

// //                           const Expanded(
// //                             child: Text(
// //                               'Damage Map',
// //                               style:
// //                                   TextStyle(
// //                                 color: AppTheme
// //                                     .textPrimary,
// //                                 fontSize:
// //                                     15,
// //                                 fontWeight:
// //                                     FontWeight
// //                                         .w800,
// //                               ),
// //                             ),
// //                           ),

// //                           Container(
// //                             padding:
// //                                 const EdgeInsets
// //                                     .symmetric(
// //                               horizontal:
// //                                   8,
// //                               vertical:
// //                                   4,
// //                             ),
// //                             decoration:
// //                                 BoxDecoration(
// //                               color: AppTheme
// //                                   .primary
// //                                   .withValues(
// //                                 alpha:
// //                                     0.07,
// //                               ),
// //                               borderRadius:
// //                                   BorderRadius
// //                                       .circular(
// //                                 20,
// //                               ),
// //                             ),
// //                             child: Text(
// //                               '${_reports.length}',
// //                               style:
// //                                   const TextStyle(
// //                                 color: AppTheme
// //                                     .primary,
// //                                 fontSize:
// //                                     11,
// //                                 fontWeight:
// //                                     FontWeight
// //                                         .w800,
// //                               ),
// //                             ),
// //                           ),
// //                         ],
// //                       ),
// //                     ),
// //                   ),

// //                   const SizedBox(
// //                     width: 10,
// //                   ),

// //                   _FloatingMapButton(
// //                     icon: _isRefreshing
// //                         ? Icons
// //                             .hourglass_top_rounded
// //                         : Icons
// //                             .refresh_rounded,
// //                     tooltip:
// //                         'Refresh',
// //                     onTap:
// //                         _isRefreshing
// //                             ? null
// //                             : () {
// //                                 _loadReports(
// //                                   refresh:
// //                                       true,
// //                                 );
// //                               },
// //                   ),
// //                 ],
// //               ),
// //             ),
// //           ),
// //         ),

// //         // ============================================
// //         // LEGEND
// //         // ============================================

// //         Positioned(
// //           left: 14,
// //           bottom: 24,
// //           child: SafeArea(
// //             top: false,
// //             child: Container(
// //               padding:
// //                   const EdgeInsets.symmetric(
// //                 horizontal: 13,
// //                 vertical: 11,
// //               ),
// //               decoration:
// //                   BoxDecoration(
// //                 color: Colors.white,
// //                 borderRadius:
// //                     BorderRadius.circular(
// //                   15,
// //                 ),
// //                 boxShadow: [
// //                   BoxShadow(
// //                     color: Colors.black
// //                         .withValues(
// //                       alpha: 0.09,
// //                     ),
// //                     blurRadius: 18,
// //                     offset:
// //                         const Offset(
// //                       0,
// //                       5,
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //               child: Row(
// //                 mainAxisSize:
// //                     MainAxisSize.min,
// //                 children: [
// //                   _LegendItem(
// //                     color:
// //                         AppTheme.danger,
// //                     label:
// //                         'Crack',
// //                     count:
// //                         crackCount,
// //                   ),

// //                   const SizedBox(
// //                     width: 13,
// //                   ),

// //                   Container(
// //                     width: 1,
// //                     height: 22,
// //                     color:
// //                         AppTheme.border,
// //                   ),

// //                   const SizedBox(
// //                     width: 13,
// //                   ),

// //                   _LegendItem(
// //                     color:
// //                         AppTheme.success,
// //                     label:
// //                         'No Crack',
// //                     count:
// //                         noCrackCount,
// //                   ),
// //                 ],
// //               ),
// //             ),
// //           ),
// //         ),

// //         // ============================================
// //         // RECENTER
// //         // ============================================

// //         Positioned(
// //           right: 14,
// //           bottom: 24,
// //           child: SafeArea(
// //             top: false,
// //             child: _FloatingMapButton(
// //               icon: Icons
// //                   .my_location_rounded,
// //               tooltip:
// //                   'Latest report',
// //               onTap: () {
// //                 _moveToReport(
// //                   latestReport,
// //                 );
// //               },
// //             ),
// //           ),
// //         ),
// //       ],
// //     );
// //   }
// // }

// // // ====================================================
// // // FLOATING MAP BUTTON
// // // ====================================================

// // class _FloatingMapButton
// //     extends StatelessWidget {
// //   final IconData icon;
// //   final String tooltip;
// //   final VoidCallback? onTap;

// //   const _FloatingMapButton({
// //     required this.icon,
// //     required this.tooltip,
// //     required this.onTap,
// //   });

// //   @override
// //   Widget build(
// //     BuildContext context,
// //   ) {
// //     return Material(
// //       color: Colors.white,
// //       borderRadius:
// //           BorderRadius.circular(
// //         15,
// //       ),
// //       elevation: 4,
// //       shadowColor:
// //           Colors.black.withValues(
// //         alpha: 0.15,
// //       ),
// //       child: InkWell(
// //         onTap: onTap,
// //         borderRadius:
// //             BorderRadius.circular(
// //           15,
// //         ),
// //         child: Tooltip(
// //           message: tooltip,
// //           child: SizedBox(
// //             width: 50,
// //             height: 50,
// //             child: Icon(
// //               icon,
// //               color: onTap == null
// //                   ? AppTheme
// //                       .textSecondary
// //                   : AppTheme.primary,
// //               size: 22,
// //             ),
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }

// // // ====================================================
// // // LEGEND
// // // ====================================================

// // class _LegendItem
// //     extends StatelessWidget {
// //   final Color color;
// //   final String label;
// //   final int count;

// //   const _LegendItem({
// //     required this.color,
// //     required this.label,
// //     required this.count,
// //   });

// //   @override
// //   Widget build(
// //     BuildContext context,
// //   ) {
// //     return Row(
// //       mainAxisSize:
// //           MainAxisSize.min,
// //       children: [
// //         Container(
// //           width: 10,
// //           height: 10,
// //           decoration:
// //               BoxDecoration(
// //             color: color,
// //             shape:
// //                 BoxShape.circle,
// //           ),
// //         ),

// //         const SizedBox(
// //           width: 6,
// //         ),

// //         Text(
// //           '$label ($count)',
// //           style:
// //               const TextStyle(
// //             color: AppTheme
// //                 .textPrimary,
// //             fontSize: 11,
// //             fontWeight:
// //                 FontWeight.w700,
// //           ),
// //         ),
// //       ],
// //     );
// //   }
// // }

// // // ====================================================
// // // BADGE
// // // ====================================================

// // class _Badge
// //     extends StatelessWidget {
// //   final String text;
// //   final Color color;

// //   const _Badge({
// //     required this.text,
// //     required this.color,
// //   });

// //   @override
// //   Widget build(
// //     BuildContext context,
// //   ) {
// //     return Container(
// //       padding:
// //           const EdgeInsets.symmetric(
// //         horizontal: 9,
// //         vertical: 6,
// //       ),
// //       decoration:
// //           BoxDecoration(
// //         color: color.withValues(
// //           alpha: 0.08,
// //         ),
// //         borderRadius:
// //             BorderRadius.circular(
// //           20,
// //         ),
// //         border: Border.all(
// //           color: color.withValues(
// //             alpha: 0.18,
// //           ),
// //         ),
// //       ),
// //       child: Text(
// //         text,
// //         style: TextStyle(
// //           color: color,
// //           fontSize: 10,
// //           fontWeight:
// //               FontWeight.w800,
// //         ),
// //       ),
// //     );
// //   }
// // }

// // // ====================================================
// // // METRIC CARD
// // // ====================================================

// // class _MetricCard
// //     extends StatelessWidget {
// //   final String title;
// //   final String value;
// //   final IconData icon;
// //   final Color color;

// //   const _MetricCard({
// //     required this.title,
// //     required this.value,
// //     required this.icon,
// //     required this.color,
// //   });

// //   @override
// //   Widget build(
// //     BuildContext context,
// //   ) {
// //     return Container(
// //       padding:
// //           const EdgeInsets.symmetric(
// //         horizontal: 8,
// //         vertical: 12,
// //       ),
// //       decoration:
// //           BoxDecoration(
// //         color: color.withValues(
// //           alpha: 0.06,
// //         ),
// //         borderRadius:
// //             BorderRadius.circular(
// //           13,
// //         ),
// //       ),
// //       child: Column(
// //         children: [
// //           Icon(
// //             icon,
// //             color: color,
// //             size: 18,
// //           ),

// //           const SizedBox(
// //             height: 7,
// //           ),

// //           Text(
// //             value,
// //             maxLines: 1,
// //             overflow:
// //                 TextOverflow.ellipsis,
// //             style: TextStyle(
// //               color: color,
// //               fontSize: 13,
// //               fontWeight:
// //                   FontWeight.w900,
// //             ),
// //           ),

// //           const SizedBox(
// //             height: 2,
// //           ),

// //           Text(
// //             title,
// //             style:
// //                 const TextStyle(
// //               color: AppTheme
// //                   .textSecondary,
// //               fontSize: 9,
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // // ====================================================
// // // DETAIL ROW
// // // ====================================================

// // class _DetailRow
// //     extends StatelessWidget {
// //   final IconData icon;
// //   final String label;
// //   final String value;

// //   const _DetailRow({
// //     required this.icon,
// //     required this.label,
// //     required this.value,
// //   });

// //   @override
// //   Widget build(
// //     BuildContext context,
// //   ) {
// //     return Padding(
// //       padding:
// //           const EdgeInsets.symmetric(
// //         vertical: 13,
// //       ),
// //       child: Row(
// //         children: [
// //           Icon(
// //             icon,
// //             color: AppTheme.primary,
// //             size: 19,
// //           ),

// //           const SizedBox(
// //             width: 10,
// //           ),

// //           Expanded(
// //             child: Text(
// //               label,
// //               style:
// //                   const TextStyle(
// //                 color: AppTheme
// //                     .textSecondary,
// //                 fontSize: 12,
// //               ),
// //             ),
// //           ),

// //           const SizedBox(
// //             width: 10,
// //           ),

// //           Flexible(
// //             child: Text(
// //               value,
// //               textAlign:
// //                   TextAlign.right,
// //               style:
// //                   const TextStyle(
// //                 color: AppTheme
// //                     .textPrimary,
// //                 fontSize: 12,
// //                 fontWeight:
// //                     FontWeight.w800,
// //               ),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // // ====================================================
// // // COORDINATE
// // // ====================================================

// // class _CoordinateBox
// //     extends StatelessWidget {
// //   final String label;
// //   final String value;

// //   const _CoordinateBox({
// //     required this.label,
// //     required this.value,
// //   });

// //   @override
// //   Widget build(
// //     BuildContext context,
// //   ) {
// //     return Container(
// //       padding:
// //           const EdgeInsets.all(
// //         11,
// //       ),
// //       decoration:
// //           BoxDecoration(
// //         color:
// //             AppTheme.background,
// //         borderRadius:
// //             BorderRadius.circular(
// //           10,
// //         ),
// //       ),
// //       child: Column(
// //         crossAxisAlignment:
// //             CrossAxisAlignment
// //                 .start,
// //         children: [
// //           Text(
// //             label,
// //             style:
// //                 const TextStyle(
// //               color: AppTheme
// //                   .textSecondary,
// //               fontSize: 9.5,
// //             ),
// //           ),

// //           const SizedBox(
// //             height: 4,
// //           ),

// //           Text(
// //             value,
// //             style:
// //                 const TextStyle(
// //               color: AppTheme
// //                   .textPrimary,
// //               fontSize: 11,
// //               fontWeight:
// //                   FontWeight.w700,
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // // ====================================================
// // // LOADING
// // // ====================================================

// // class _MapLoadingState
// //     extends StatelessWidget {
// //   const _MapLoadingState();

// //   @override
// //   Widget build(
// //     BuildContext context,
// //   ) {
// //     return const Scaffold(
// //       body: SafeArea(
// //         child: Center(
// //           child: Column(
// //             mainAxisSize:
// //                 MainAxisSize.min,
// //             children: [
// //               CircularProgressIndicator(),

// //               SizedBox(
// //                 height: 16,
// //               ),

// //               Text(
// //                 'Loading damage map...',
// //                 style: TextStyle(
// //                   color: AppTheme
// //                       .textSecondary,
// //                   fontSize: 13,
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }

// // // ====================================================
// // // ERROR
// // // ====================================================

// // class _MapErrorState
// //     extends StatelessWidget {
// //   final String error;
// //   final VoidCallback onRetry;

// //   const _MapErrorState({
// //     required this.error,
// //     required this.onRetry,
// //   });

// //   @override
// //   Widget build(
// //     BuildContext context,
// //   ) {
// //     return SafeArea(
// //       child: Center(
// //         child: SingleChildScrollView(
// //           padding:
// //               const EdgeInsets.all(
// //             28,
// //           ),
// //           child: Column(
// //             children: [
// //               Container(
// //                 width: 78,
// //                 height: 78,
// //                 decoration:
// //                     BoxDecoration(
// //                   color: AppTheme.danger
// //                       .withValues(
// //                     alpha: 0.08,
// //                   ),
// //                   shape:
// //                       BoxShape.circle,
// //                 ),
// //                 child: const Icon(
// //                   Icons
// //                       .map_outlined,
// //                   color:
// //                       AppTheme.danger,
// //                   size: 38,
// //                 ),
// //               ),

// //               const SizedBox(
// //                 height: 20,
// //               ),

// //               const Text(
// //                 'Unable to load map',
// //                 style:
// //                     TextStyle(
// //                   color: AppTheme
// //                       .textPrimary,
// //                   fontSize: 20,
// //                   fontWeight:
// //                       FontWeight.w800,
// //                 ),
// //               ),

// //               const SizedBox(
// //                 height: 8,
// //               ),

// //               const Text(
// //                 'Check that the backend is running and your device has an internet connection for map tiles.',
// //                 textAlign:
// //                     TextAlign.center,
// //                 style:
// //                     TextStyle(
// //                   color: AppTheme
// //                       .textSecondary,
// //                   fontSize: 13,
// //                   height: 1.4,
// //                 ),
// //               ),

// //               const SizedBox(
// //                 height: 10,
// //               ),

// //               Text(
// //                 error,
// //                 textAlign:
// //                     TextAlign.center,
// //                 maxLines: 4,
// //                 overflow:
// //                     TextOverflow
// //                         .ellipsis,
// //                 style:
// //                     const TextStyle(
// //                   color: AppTheme
// //                       .textSecondary,
// //                   fontSize: 10,
// //                 ),
// //               ),

// //               const SizedBox(
// //                 height: 24,
// //               ),

// //               SizedBox(
// //                 width: 180,
// //                 child:
// //                     ElevatedButton.icon(
// //                   onPressed:
// //                       onRetry,
// //                   icon: const Icon(
// //                     Icons
// //                         .refresh_rounded,
// //                   ),
// //                   label:
// //                       const Text(
// //                     'Try Again',
// //                   ),
// //                 ),
// //               ),

// //               const SizedBox(
// //                 height: 8,
// //               ),

// //               TextButton.icon(
// //                 onPressed: () {
// //                   Navigator.pop(
// //                     context,
// //                   );
// //                 },
// //                 icon: const Icon(
// //                   Icons
// //                       .arrow_back_rounded,
// //                 ),
// //                 label: const Text(
// //                   'Go Back',
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }

// // // ====================================================
// // // EMPTY MAP
// // // ====================================================

// // class _EmptyMapState
// //     extends StatelessWidget {
// //   final VoidCallback onRefresh;

// //   const _EmptyMapState({
// //     required this.onRefresh,
// //   });

// //   @override
// //   Widget build(
// //     BuildContext context,
// //   ) {
// //     return SafeArea(
// //       child: Padding(
// //         padding:
// //             const EdgeInsets.all(
// //           24,
// //         ),
// //         child: Column(
// //           children: [
// //             Align(
// //               alignment:
// //                   Alignment.centerLeft,
// //               child: IconButton(
// //                 onPressed: () {
// //                   Navigator.pop(
// //                     context,
// //                   );
// //                 },
// //                 icon: const Icon(
// //                   Icons
// //                       .arrow_back_rounded,
// //                 ),
// //               ),
// //             ),

// //             const Spacer(),

// //             Container(
// //               width: 82,
// //               height: 82,
// //               decoration:
// //                   BoxDecoration(
// //                 color: AppTheme.primary
// //                     .withValues(
// //                   alpha: 0.07,
// //                 ),
// //                 shape:
// //                     BoxShape.circle,
// //               ),
// //               child: const Icon(
// //                 Icons
// //                     .location_off_outlined,
// //                 color:
// //                     AppTheme.primary,
// //                 size: 38,
// //               ),
// //             ),

// //             const SizedBox(
// //               height: 20,
// //             ),

// //             const Text(
// //               'No report locations',
// //               style:
// //                   TextStyle(
// //                 color: AppTheme
// //                     .textPrimary,
// //                 fontSize: 20,
// //                 fontWeight:
// //                     FontWeight.w800,
// //               ),
// //             ),

// //             const SizedBox(
// //               height: 7,
// //             ),

// //             const Text(
// //               'Reports with valid GPS coordinates will appear on the damage map.',
// //               textAlign:
// //                   TextAlign.center,
// //               style:
// //                   TextStyle(
// //                 color: AppTheme
// //                     .textSecondary,
// //                 fontSize: 13,
// //                 height: 1.4,
// //               ),
// //             ),

// //             const SizedBox(
// //               height: 22,
// //             ),

// //             SizedBox(
// //               width: 180,
// //               child:
// //                   ElevatedButton.icon(
// //                 onPressed:
// //                     onRefresh,
// //                 icon: const Icon(
// //                   Icons
// //                       .refresh_rounded,
// //                 ),
// //                 label:
// //                     const Text(
// //                   'Refresh',
// //                 ),
// //               ),
// //             ),

// //             const Spacer(),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }





// import 'package:flutter/material.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:latlong2/latlong.dart';

// import '../models/report.dart';
// import '../services/api_service.dart';
// import '../theme/app_theme.dart';

// class MapScreen extends StatefulWidget {
//   const MapScreen({super.key});

//   @override
//   State<MapScreen> createState() => _MapScreenState();
// }

// class _MapScreenState extends State<MapScreen> {
//   final MapController _mapController = MapController();

//   List<DamageReport> _reports = [];

//   bool _isLoading = true;
//   bool _isRefreshing = false;

//   String? _errorMessage;

//   @override
//   void initState() {
//     super.initState();
//     _loadReports();
//   }

//   // ==================================================
//   // LOAD REPORTS
//   // ==================================================

//   Future<void> _loadReports({
//     bool refresh = false,
//   }) async {
//     if (refresh && mounted) {
//       setState(() {
//         _isRefreshing = true;
//       });
//     }

//     try {
//       final reports =
//           await ApiService.getReports();

//       final validReports =
//           reports.where((report) {
//         return report.latitude >= -90 &&
//             report.latitude <= 90 &&
//             report.longitude >= -180 &&
//             report.longitude <= 180 &&
//             !(report.latitude == 0 &&
//                 report.longitude == 0);
//       }).toList();

//       if (!mounted) return;

//       setState(() {
//         _reports = validReports;
//         _isLoading = false;
//         _isRefreshing = false;
//         _errorMessage = null;
//       });

//       if (validReports.isNotEmpty) {
//         WidgetsBinding.instance
//             .addPostFrameCallback((_) {
//           if (!mounted) return;

//           _moveToReport(
//             validReports.first,
//           );
//         });
//       }
//     } catch (e) {
//       if (!mounted) return;

//       setState(() {
//         _isLoading = false;
//         _isRefreshing = false;
//         _errorMessage = e.toString();
//       });
//     }
//   }

//   // ==================================================
//   // MOVE TO REPORT
//   // ==================================================

//   void _moveToReport(
//     DamageReport report,
//   ) {
//     _mapController.move(
//       LatLng(
//         report.latitude,
//         report.longitude,
//       ),
//       16,
//     );
//   }

//   // ==================================================
//   // MARKER COLOR
//   // ==================================================

//   Color _markerColor(
//     DamageReport report,
//   ) {
//     if (report.prediction
//             .toLowerCase() ==
//         'crack') {
//       return AppTheme.danger;
//     }

//     return AppTheme.success;
//   }

//   // ==================================================
//   // MARKER
//   // ==================================================

//   Marker _buildMarker(
//     DamageReport report,
//   ) {
//     final color =
//         _markerColor(report);

//     return Marker(
//       point: LatLng(
//         report.latitude,
//         report.longitude,
//       ),
//       width: 54,
//       height: 62,
//       alignment:
//           Alignment.topCenter,
//       child: GestureDetector(
//         behavior:
//             HitTestBehavior.opaque,
//         onTap: () {
//           _showReportDetails(
//             report,
//           );
//         },
//         child: Column(
//           mainAxisSize:
//               MainAxisSize.min,
//           children: [
//             Container(
//               width: 42,
//               height: 42,
//               decoration:
//                   BoxDecoration(
//                 color: color,
//                 shape:
//                     BoxShape.circle,
//                 border: Border.all(
//                   color:
//                       Colors.white,
//                   width: 3,
//                 ),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black
//                         .withValues(
//                       alpha: 0.18,
//                     ),
//                     blurRadius: 9,
//                     offset:
//                         const Offset(
//                       0,
//                       4,
//                     ),
//                   ),
//                 ],
//               ),
//               child: Icon(
//                 report.prediction
//                             .toLowerCase() ==
//                         'crack'
//                     ? Icons
//                         .warning_amber_rounded
//                     : Icons
//                         .check_rounded,
//                 color:
//                     Colors.white,
//                 size: 21,
//               ),
//             ),

//             Container(
//               width: 3,
//               height: 8,
//               color: color,
//             ),

//             Container(
//               width: 8,
//               height: 8,
//               decoration:
//                   BoxDecoration(
//                 color: color,
//                 shape:
//                     BoxShape.circle,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // ==================================================
//   // GROUP REPORTS AT SAME LOCATION
//   // ==================================================

//   List<Marker> _buildGroupedMarkers() {
//     final groups = <String, List<DamageReport>>{};

//     for (final report in _reports) {
//       final key =
//           '${report.latitude.toStringAsFixed(5)},${report.longitude.toStringAsFixed(5)}';
//       groups.putIfAbsent(key, () => <DamageReport>[]);
//       groups[key]!.add(report);
//     }

//     return groups.values.map((group) {
//       if (group.length == 1) return _buildMarker(group.first);
//       return _buildClusterMarker(group);
//     }).toList();
//   }

//   Marker _buildClusterMarker(List<DamageReport> reports) {
//     final crackCount = reports
//         .where((r) => r.prediction.toLowerCase() == 'crack')
//         .length;
//     final noCrackCount = reports.length - crackCount;
//     final mixed = crackCount > 0 && noCrackCount > 0;
//     final color = mixed
//         ? AppTheme.primary
//         : crackCount > 0
//             ? AppTheme.danger
//             : AppTheme.success;

//     return Marker(
//       point: LatLng(reports.first.latitude, reports.first.longitude),
//       width: 64,
//       height: 68,
//       alignment: Alignment.topCenter,
//       child: GestureDetector(
//         behavior: HitTestBehavior.opaque,
//         onTap: () => _showClusterReports(reports),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Container(
//               width: 50,
//               height: 50,
//               alignment: Alignment.center,
//               decoration: BoxDecoration(
//                 color: color,
//                 shape: BoxShape.circle,
//                 border: Border.all(color: Colors.white, width: 3),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black.withValues(alpha: 0.20),
//                     blurRadius: 10,
//                     offset: const Offset(0, 4),
//                   ),
//                 ],
//               ),
//               child: Text(
//                 '${reports.length}',
//                 style: const TextStyle(
//                   color: Colors.white,
//                   fontSize: 16,
//                   fontWeight: FontWeight.w900,
//                 ),
//               ),
//             ),
//             Container(width: 3, height: 7, color: color),
//             Container(
//               width: 8,
//               height: 8,
//               decoration: BoxDecoration(color: color, shape: BoxShape.circle),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   void _showClusterReports(List<DamageReport> reports) {
//     final crackCount = reports
//         .where((r) => r.prediction.toLowerCase() == 'crack')
//         .length;
//     final noCrackCount = reports.length - crackCount;

//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       backgroundColor: Colors.transparent,
//       builder: (context) {
//         return DraggableScrollableSheet(
//           initialChildSize: 0.58,
//           minChildSize: 0.38,
//           maxChildSize: 0.86,
//           expand: false,
//           builder: (context, scrollController) {
//             return Container(
//               decoration: const BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
//               ),
//               child: ListView(
//                 controller: scrollController,
//                 padding: EdgeInsets.fromLTRB(
//                   20, 12, 20, 20 + MediaQuery.of(context).padding.bottom,
//                 ),
//                 children: [
//                   Center(
//                     child: Container(
//                       width: 42,
//                       height: 4,
//                       decoration: BoxDecoration(
//                         color: AppTheme.border,
//                         borderRadius: BorderRadius.circular(20),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//                   Text(
//                     '${reports.length} Reports at This Location',
//                     style: const TextStyle(
//                       color: AppTheme.textPrimary,
//                       fontSize: 19,
//                       fontWeight: FontWeight.w900,
//                     ),
//                   ),
//                   const SizedBox(height: 6),
//                   Text(
//                     '$crackCount Crack  •  $noCrackCount No Crack',
//                     style: const TextStyle(
//                       color: AppTheme.textSecondary,
//                       fontSize: 12,
//                       fontWeight: FontWeight.w700,
//                     ),
//                   ),
//                   const SizedBox(height: 18),
//                   ...reports.map((report) {
//                     final isCrack =
//                         report.prediction.toLowerCase() == 'crack';
//                     final color =
//                         isCrack ? AppTheme.danger : AppTheme.success;
//                     return Padding(
//                       padding: const EdgeInsets.only(bottom: 10),
//                       child: Material(
//                         color: AppTheme.background,
//                         borderRadius: BorderRadius.circular(15),
//                         child: InkWell(
//                           borderRadius: BorderRadius.circular(15),
//                           onTap: () {
//                             Navigator.pop(context);
//                             _showReportDetails(report);
//                           },
//                           child: Padding(
//                             padding: const EdgeInsets.all(14),
//                             child: Row(
//                               children: [
//                                 Container(
//                                   width: 42,
//                                   height: 42,
//                                   decoration: BoxDecoration(
//                                     color: color.withValues(alpha: 0.09),
//                                     borderRadius: BorderRadius.circular(12),
//                                   ),
//                                   child: Icon(
//                                     isCrack
//                                         ? Icons.warning_amber_rounded
//                                         : Icons.check_circle_outline_rounded,
//                                     color: color,
//                                     size: 21,
//                                   ),
//                                 ),
//                                 const SizedBox(width: 12),
//                                 Expanded(
//                                   child: Column(
//                                     crossAxisAlignment:
//                                         CrossAxisAlignment.start,
//                                     children: [
//                                       Text(
//                                         'Report #${report.id}',
//                                         style: const TextStyle(
//                                           color: AppTheme.textPrimary,
//                                           fontSize: 13,
//                                           fontWeight: FontWeight.w800,
//                                         ),
//                                       ),
//                                       const SizedBox(height: 3),
//                                       Text(
//                                         '${report.prediction}  •  ${report.priorityLevel}  •  ${report.status}',
//                                         maxLines: 1,
//                                         overflow: TextOverflow.ellipsis,
//                                         style: const TextStyle(
//                                           color: AppTheme.textSecondary,
//                                           fontSize: 10.5,
//                                           fontWeight: FontWeight.w600,
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                                 const Icon(
//                                   Icons.chevron_right_rounded,
//                                   color: AppTheme.textSecondary,
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                       ),
//                     );
//                   }),
//                 ],
//               ),
//             );
//           },
//         );
//       },
//     );
//   }

//   // ==================================================
//   // REPORT DETAILS
//   // ==================================================

//   void _showReportDetails(
//     DamageReport report,
//   ) {
//     final bool isCrack =
//         report.prediction
//                 .toLowerCase() ==
//             'crack';

//     final Color predictionColor =
//         isCrack
//             ? AppTheme.danger
//             : AppTheme.success;

//     final Color priorityColor =
//         _priorityColor(
//       report.priorityLevel,
//     );

//     final Color statusColor =
//         _statusColor(
//       report.status,
//     );

//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       backgroundColor:
//           Colors.transparent,
//       builder: (context) {
//         return DraggableScrollableSheet(
//           initialChildSize: 0.63,
//           minChildSize: 0.45,
//           maxChildSize: 0.88,
//           expand: false,
//           builder: (
//             context,
//             scrollController,
//           ) {
//             return Container(
//               decoration:
//                   const BoxDecoration(
//                 color:
//                     Colors.white,
//                 borderRadius:
//                     BorderRadius.vertical(
//                   top:
//                       Radius.circular(
//                     28,
//                   ),
//                 ),
//               ),
//               child: ListView(
//                 controller:
//                     scrollController,
//                 padding:
//                     EdgeInsets.fromLTRB(
//                   20,
//                   12,
//                   20,
//                   20 +
//                       MediaQuery.of(
//                         context,
//                       )
//                           .padding
//                           .bottom,
//                 ),
//                 children: [
//                   // ================================
//                   // HANDLE
//                   // ================================

//                   Center(
//                     child: Container(
//                       width: 42,
//                       height: 4,
//                       decoration:
//                           BoxDecoration(
//                         color:
//                             AppTheme.border,
//                         borderRadius:
//                             BorderRadius
//                                 .circular(
//                           20,
//                         ),
//                       ),
//                     ),
//                   ),

//                   const SizedBox(
//                     height: 22,
//                   ),

//                   // ================================
//                   // HEADER
//                   // ================================

//                   Row(
//                     crossAxisAlignment:
//                         CrossAxisAlignment
//                             .start,
//                     children: [
//                       Container(
//                         width: 52,
//                         height: 52,
//                         decoration:
//                             BoxDecoration(
//                           color:
//                               predictionColor
//                                   .withValues(
//                             alpha: 0.09,
//                           ),
//                           borderRadius:
//                               BorderRadius
//                                   .circular(
//                             15,
//                           ),
//                         ),
//                         child: Icon(
//                           isCrack
//                               ? Icons
//                                   .warning_amber_rounded
//                               : Icons
//                                   .verified_rounded,
//                           color:
//                               predictionColor,
//                           size: 27,
//                         ),
//                       ),

//                       const SizedBox(
//                         width: 13,
//                       ),

//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment:
//                               CrossAxisAlignment
//                                   .start,
//                           children: [
//                             Text(
//                               'Report #${report.id}',
//                               style:
//                                   const TextStyle(
//                                 color: AppTheme
//                                     .textPrimary,
//                                 fontSize:
//                                     20,
//                                 fontWeight:
//                                     FontWeight
//                                         .w900,
//                               ),
//                             ),

//                             const SizedBox(
//                               height: 4,
//                             ),

//                             Text(
//                               report
//                                   .prediction,
//                               style:
//                                   TextStyle(
//                                 color:
//                                     predictionColor,
//                                 fontSize:
//                                     13,
//                                 fontWeight:
//                                     FontWeight
//                                         .w800,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),

//                       _Badge(
//                         text:
//                             report.status,
//                         color:
//                             statusColor,
//                       ),
//                     ],
//                   ),

//                   const SizedBox(
//                     height: 22,
//                   ),

//                   // ================================
//                   // METRICS
//                   // ================================

//                   Row(
//                     children: [
//                       Expanded(
//                         child:
//                             _MetricCard(
//                           title:
//                               'Confidence',
//                           value:
//                               '${(report.confidence * 100).toStringAsFixed(1)}%',
//                           icon: Icons
//                               .psychology_alt_outlined,
//                           color:
//                               predictionColor,
//                         ),
//                       ),

//                       const SizedBox(
//                         width: 10,
//                       ),

//                       Expanded(
//                         child:
//                             _MetricCard(
//                           title:
//                               'Priority',
//                           value: report
//                               .priorityLevel,
//                           icon: Icons
//                               .priority_high_rounded,
//                           color:
//                               priorityColor,
//                         ),
//                       ),

//                       const SizedBox(
//                         width: 10,
//                       ),

//                       Expanded(
//                         child:
//                             _MetricCard(
//                           title:
//                               'Score',
//                           value: report
//                               .priorityScore
//                               .toStringAsFixed(
//                             2,
//                           ),
//                           icon: Icons
//                               .speed_rounded,
//                           color:
//                               priorityColor,
//                         ),
//                       ),
//                     ],
//                   ),

//                   const SizedBox(
//                     height: 24,
//                   ),

//                   const Text(
//                     'Assessment',
//                     style:
//                         TextStyle(
//                       color: AppTheme
//                           .textPrimary,
//                       fontSize: 16,
//                       fontWeight:
//                           FontWeight
//                               .w800,
//                     ),
//                   ),

//                   const SizedBox(
//                     height: 12,
//                   ),

//                   Container(
//                     padding:
//                         const EdgeInsets
//                             .symmetric(
//                       horizontal: 16,
//                     ),
//                     decoration:
//                         BoxDecoration(
//                       color:
//                           AppTheme.background,
//                       borderRadius:
//                           BorderRadius
//                               .circular(
//                         16,
//                       ),
//                     ),
//                     child: Column(
//                       children: [
//                         _DetailRow(
//                           icon: Icons
//                               .apartment_outlined,
//                           label:
//                               'Building',
//                           value: report
//                               .buildingType,
//                         ),

//                         const Divider(
//                           height: 1,
//                         ),

//                         _DetailRow(
//                           icon: Icons
//                               .warning_amber_rounded,
//                           label:
//                               'Condition',
//                           value: report
//                               .observedCondition,
//                         ),

//                         const Divider(
//                           height: 1,
//                         ),

//                         _DetailRow(
//                           icon: Icons
//                               .shield_outlined,
//                           label:
//                               'Sensitivity',
//                           value: report
//                               .locationSensitivity,
//                         ),

//                         const Divider(
//                           height: 1,
//                         ),

//                         _DetailRow(
//                           icon: Icons
//                               .repeat_rounded,
//                           label:
//                               'Frequency',
//                           value: report
//                               .reportFrequency
//                               .toString(),
//                         ),
//                       ],
//                     ),
//                   ),

//                   const SizedBox(
//                     height: 24,
//                   ),

//                   const Text(
//                     'Location',
//                     style:
//                         TextStyle(
//                       color: AppTheme
//                           .textPrimary,
//                       fontSize: 16,
//                       fontWeight:
//                           FontWeight
//                               .w800,
//                     ),
//                   ),

//                   const SizedBox(
//                     height: 12,
//                   ),

//                   Container(
//                     padding:
//                         const EdgeInsets
//                             .all(
//                       16,
//                     ),
//                     decoration:
//                         BoxDecoration(
//                       color:
//                           Colors.white,
//                       borderRadius:
//                           BorderRadius
//                               .circular(
//                         16,
//                       ),
//                       border:
//                           Border.all(
//                         color:
//                             AppTheme
//                                 .border,
//                       ),
//                     ),
//                     child: Column(
//                       crossAxisAlignment:
//                           CrossAxisAlignment
//                               .start,
//                       children: [
//                         Row(
//                           crossAxisAlignment:
//                               CrossAxisAlignment
//                                   .start,
//                           children: [
//                             const Icon(
//                               Icons
//                                   .location_on_outlined,
//                               color:
//                                   AppTheme
//                                       .accent,
//                               size:
//                                   21,
//                             ),

//                             const SizedBox(
//                               width: 9,
//                             ),

//                             Expanded(
//                               child:
//                                   Text(
//                                 report
//                                     .address,
//                                 style:
//                                     const TextStyle(
//                                   color: AppTheme
//                                       .textPrimary,
//                                   fontSize:
//                                       13,
//                                   fontWeight:
//                                       FontWeight
//                                           .w700,
//                                   height:
//                                       1.4,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),

//                         const SizedBox(
//                           height: 14,
//                         ),

//                         const Divider(
//                           height: 1,
//                         ),

//                         const SizedBox(
//                           height: 14,
//                         ),

//                         Row(
//                           children: [
//                             Expanded(
//                               child:
//                                   _CoordinateBox(
//                                 label:
//                                     'Latitude',
//                                 value: report
//                                     .latitude
//                                     .toStringAsFixed(
//                                   6,
//                                 ),
//                               ),
//                             ),

//                             const SizedBox(
//                               width: 10,
//                             ),

//                             Expanded(
//                               child:
//                                   _CoordinateBox(
//                                 label:
//                                     'Longitude',
//                                 value: report
//                                     .longitude
//                                     .toStringAsFixed(
//                                   6,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),

//                   const SizedBox(
//                     height: 20,
//                   ),

//                   SizedBox(
//                     height: 50,
//                     child:
//                         ElevatedButton.icon(
//                       onPressed: () {
//                         Navigator.pop(
//                           context,
//                         );

//                         _moveToReport(
//                           report,
//                         );
//                       },
//                       icon: const Icon(
//                         Icons
//                             .my_location_rounded,
//                         size: 19,
//                       ),
//                       label:
//                           const Text(
//                         'Focus on Map',
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             );
//           },
//         );
//       },
//     );
//   }

//   // ==================================================
//   // PRIORITY COLOR
//   // ==================================================

//   Color _priorityColor(
//     String priority,
//   ) {
//     switch (
//         priority.toLowerCase()) {
//       case 'high':
//         return AppTheme.danger;

//       case 'medium':
//         return AppTheme.warning;

//       case 'low':
//         return const Color(
//           0xFFE3A008,
//         );

//       case 'normal':
//         return AppTheme.success;

//       default:
//         return AppTheme.textSecondary;
//     }
//   }

//   // ==================================================
//   // STATUS COLOR
//   // ==================================================

//   Color _statusColor(
//     String status,
//   ) {
//     switch (
//         status.toLowerCase()) {
//       case 'pending':
//         return AppTheme.warning;

//       case 'under review':
//         return AppTheme.accent;

//       case 'resolved':
//         return AppTheme.success;

//       default:
//         return AppTheme.textSecondary;
//     }
//   }

//   // ==================================================
//   // UI
//   // ==================================================

//   @override
//   Widget build(
//     BuildContext context,
//   ) {
//     return Scaffold(
//       body: _buildBody(),
//     );
//   }

//   // ==================================================
//   // BODY
//   // ==================================================

//   Widget _buildBody() {
//     if (_isLoading) {
//       return const _MapLoadingState();
//     }

//     if (_errorMessage != null) {
//       return _MapErrorState(
//         error: _errorMessage!,
//         onRetry: () {
//           setState(() {
//             _isLoading = true;
//           });

//           _loadReports();
//         },
//       );
//     }

//     if (_reports.isEmpty) {
//       return _EmptyMapState(
//         onRefresh: () {
//           setState(() {
//             _isLoading = true;
//           });

//           _loadReports();
//         },
//       );
//     }

//     final latestReport =
//         _reports.first;

//     final int crackCount =
//         _reports.where((report) {
//       return report.prediction
//               .toLowerCase() ==
//           'crack';
//     }).length;

//     final int noCrackCount =
//         _reports.length -
//             crackCount;

//     return Stack(
//       children: [
//         // ============================================
//         // MAP
//         // ============================================

//         FlutterMap(
//           mapController:
//               _mapController,
//           options: MapOptions(
//             initialCenter: LatLng(
//               latestReport.latitude,
//               latestReport.longitude,
//             ),
//             initialZoom: 15,
//           ),
//           children: [
//             TileLayer(
//               urlTemplate:
//                   'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
//               userAgentPackageName:
//                   'com.example.mobile_app',
//             ),

//             MarkerLayer(
//               markers: _buildGroupedMarkers(),
//             ),

//             RichAttributionWidget(
//               attributions: const [
//                 TextSourceAttribution(
//                   'OpenStreetMap contributors',
//                 ),
//               ],
//             ),
//           ],
//         ),

//         // ============================================
//         // TOP HEADER
//         // ============================================

//         Positioned(
//           top: 0,
//           left: 0,
//           right: 0,
//           child: SafeArea(
//             bottom: false,
//             child: Padding(
//               padding:
//                   const EdgeInsets.fromLTRB(
//                 14,
//                 10,
//                 14,
//                 0,
//               ),
//               child: Row(
//                 children: [
//                   _FloatingMapButton(
//                     icon: Icons
//                         .arrow_back_rounded,
//                     tooltip: 'Back',
//                     onTap: () {
//                       Navigator.pop(
//                         context,
//                       );
//                     },
//                   ),

//                   const SizedBox(
//                     width: 10,
//                   ),

//                   Expanded(
//                     child: Container(
//                       height: 50,
//                       padding:
//                           const EdgeInsets
//                               .symmetric(
//                         horizontal: 15,
//                       ),
//                       decoration:
//                           BoxDecoration(
//                         color: Colors.white,
//                         borderRadius:
//                             BorderRadius
//                                 .circular(
//                           15,
//                         ),
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors
//                                 .black
//                                 .withValues(
//                               alpha: 0.09,
//                             ),
//                             blurRadius:
//                                 18,
//                             offset:
//                                 const Offset(
//                               0,
//                               5,
//                             ),
//                           ),
//                         ],
//                       ),
//                       child: Row(
//                         children: [
//                           const Icon(
//                             Icons
//                                 .map_outlined,
//                             color: AppTheme
//                                 .primary,
//                             size: 21,
//                           ),

//                           const SizedBox(
//                             width: 9,
//                           ),

//                           const Expanded(
//                             child: Text(
//                               'Damage Map',
//                               style:
//                                   TextStyle(
//                                 color: AppTheme
//                                     .textPrimary,
//                                 fontSize:
//                                     15,
//                                 fontWeight:
//                                     FontWeight
//                                         .w800,
//                               ),
//                             ),
//                           ),

//                           Container(
//                             padding:
//                                 const EdgeInsets
//                                     .symmetric(
//                               horizontal:
//                                   8,
//                               vertical:
//                                   4,
//                             ),
//                             decoration:
//                                 BoxDecoration(
//                               color: AppTheme
//                                   .primary
//                                   .withValues(
//                                 alpha:
//                                     0.07,
//                               ),
//                               borderRadius:
//                                   BorderRadius
//                                       .circular(
//                                 20,
//                               ),
//                             ),
//                             child: Text(
//                               '${_reports.length}',
//                               style:
//                                   const TextStyle(
//                                 color: AppTheme
//                                     .primary,
//                                 fontSize:
//                                     11,
//                                 fontWeight:
//                                     FontWeight
//                                         .w800,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),

//                   const SizedBox(
//                     width: 10,
//                   ),

//                   _FloatingMapButton(
//                     icon: _isRefreshing
//                         ? Icons
//                             .hourglass_top_rounded
//                         : Icons
//                             .refresh_rounded,
//                     tooltip:
//                         'Refresh',
//                     onTap:
//                         _isRefreshing
//                             ? null
//                             : () {
//                                 _loadReports(
//                                   refresh:
//                                       true,
//                                 );
//                               },
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),

//         // ============================================
//         // LEGEND
//         // ============================================

//         Positioned(
//           left: 14,
//           bottom: 24,
//           child: SafeArea(
//             top: false,
//             child: Container(
//               padding:
//                   const EdgeInsets.symmetric(
//                 horizontal: 13,
//                 vertical: 11,
//               ),
//               decoration:
//                   BoxDecoration(
//                 color: Colors.white,
//                 borderRadius:
//                     BorderRadius.circular(
//                   15,
//                 ),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black
//                         .withValues(
//                       alpha: 0.09,
//                     ),
//                     blurRadius: 18,
//                     offset:
//                         const Offset(
//                       0,
//                       5,
//                     ),
//                   ),
//                 ],
//               ),
//               child: Row(
//                 mainAxisSize:
//                     MainAxisSize.min,
//                 children: [
//                   _LegendItem(
//                     color:
//                         AppTheme.danger,
//                     label:
//                         'Crack',
//                     count:
//                         crackCount,
//                   ),

//                   const SizedBox(
//                     width: 13,
//                   ),

//                   Container(
//                     width: 1,
//                     height: 22,
//                     color:
//                         AppTheme.border,
//                   ),

//                   const SizedBox(
//                     width: 13,
//                   ),

//                   _LegendItem(
//                     color:
//                         AppTheme.success,
//                     label:
//                         'No Crack',
//                     count:
//                         noCrackCount,
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),

//         // ============================================
//         // RECENTER
//         // ============================================

//         Positioned(
//           right: 14,
//           bottom: 24,
//           child: SafeArea(
//             top: false,
//             child: _FloatingMapButton(
//               icon: Icons
//                   .my_location_rounded,
//               tooltip:
//                   'Latest report',
//               onTap: () {
//                 _moveToReport(
//                   latestReport,
//                 );
//               },
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }

// // ====================================================
// // FLOATING MAP BUTTON
// // ====================================================

// class _FloatingMapButton
//     extends StatelessWidget {
//   final IconData icon;
//   final String tooltip;
//   final VoidCallback? onTap;

//   const _FloatingMapButton({
//     required this.icon,
//     required this.tooltip,
//     required this.onTap,
//   });

//   @override
//   Widget build(
//     BuildContext context,
//   ) {
//     return Material(
//       color: Colors.white,
//       borderRadius:
//           BorderRadius.circular(
//         15,
//       ),
//       elevation: 4,
//       shadowColor:
//           Colors.black.withValues(
//         alpha: 0.15,
//       ),
//       child: InkWell(
//         onTap: onTap,
//         borderRadius:
//             BorderRadius.circular(
//           15,
//         ),
//         child: Tooltip(
//           message: tooltip,
//           child: SizedBox(
//             width: 50,
//             height: 50,
//             child: Icon(
//               icon,
//               color: onTap == null
//                   ? AppTheme
//                       .textSecondary
//                   : AppTheme.primary,
//               size: 22,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// // ====================================================
// // LEGEND
// // ====================================================

// class _LegendItem
//     extends StatelessWidget {
//   final Color color;
//   final String label;
//   final int count;

//   const _LegendItem({
//     required this.color,
//     required this.label,
//     required this.count,
//   });

//   @override
//   Widget build(
//     BuildContext context,
//   ) {
//     return Row(
//       mainAxisSize:
//           MainAxisSize.min,
//       children: [
//         Container(
//           width: 10,
//           height: 10,
//           decoration:
//               BoxDecoration(
//             color: color,
//             shape:
//                 BoxShape.circle,
//           ),
//         ),

//         const SizedBox(
//           width: 6,
//         ),

//         Text(
//           '$label ($count)',
//           style:
//               const TextStyle(
//             color: AppTheme
//                 .textPrimary,
//             fontSize: 11,
//             fontWeight:
//                 FontWeight.w700,
//           ),
//         ),
//       ],
//     );
//   }
// }

// // ====================================================
// // BADGE
// // ====================================================

// class _Badge
//     extends StatelessWidget {
//   final String text;
//   final Color color;

//   const _Badge({
//     required this.text,
//     required this.color,
//   });

//   @override
//   Widget build(
//     BuildContext context,
//   ) {
//     return Container(
//       padding:
//           const EdgeInsets.symmetric(
//         horizontal: 9,
//         vertical: 6,
//       ),
//       decoration:
//           BoxDecoration(
//         color: color.withValues(
//           alpha: 0.08,
//         ),
//         borderRadius:
//             BorderRadius.circular(
//           20,
//         ),
//         border: Border.all(
//           color: color.withValues(
//             alpha: 0.18,
//           ),
//         ),
//       ),
//       child: Text(
//         text,
//         style: TextStyle(
//           color: color,
//           fontSize: 10,
//           fontWeight:
//               FontWeight.w800,
//         ),
//       ),
//     );
//   }
// }

// // ====================================================
// // METRIC CARD
// // ====================================================

// class _MetricCard
//     extends StatelessWidget {
//   final String title;
//   final String value;
//   final IconData icon;
//   final Color color;

//   const _MetricCard({
//     required this.title,
//     required this.value,
//     required this.icon,
//     required this.color,
//   });

//   @override
//   Widget build(
//     BuildContext context,
//   ) {
//     return Container(
//       padding:
//           const EdgeInsets.symmetric(
//         horizontal: 8,
//         vertical: 12,
//       ),
//       decoration:
//           BoxDecoration(
//         color: color.withValues(
//           alpha: 0.06,
//         ),
//         borderRadius:
//             BorderRadius.circular(
//           13,
//         ),
//       ),
//       child: Column(
//         children: [
//           Icon(
//             icon,
//             color: color,
//             size: 18,
//           ),

//           const SizedBox(
//             height: 7,
//           ),

//           Text(
//             value,
//             maxLines: 1,
//             overflow:
//                 TextOverflow.ellipsis,
//             style: TextStyle(
//               color: color,
//               fontSize: 13,
//               fontWeight:
//                   FontWeight.w900,
//             ),
//           ),

//           const SizedBox(
//             height: 2,
//           ),

//           Text(
//             title,
//             style:
//                 const TextStyle(
//               color: AppTheme
//                   .textSecondary,
//               fontSize: 9,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ====================================================
// // DETAIL ROW
// // ====================================================

// class _DetailRow
//     extends StatelessWidget {
//   final IconData icon;
//   final String label;
//   final String value;

//   const _DetailRow({
//     required this.icon,
//     required this.label,
//     required this.value,
//   });

//   @override
//   Widget build(
//     BuildContext context,
//   ) {
//     return Padding(
//       padding:
//           const EdgeInsets.symmetric(
//         vertical: 13,
//       ),
//       child: Row(
//         children: [
//           Icon(
//             icon,
//             color: AppTheme.primary,
//             size: 19,
//           ),

//           const SizedBox(
//             width: 10,
//           ),

//           Expanded(
//             child: Text(
//               label,
//               style:
//                   const TextStyle(
//                 color: AppTheme
//                     .textSecondary,
//                 fontSize: 12,
//               ),
//             ),
//           ),

//           const SizedBox(
//             width: 10,
//           ),

//           Flexible(
//             child: Text(
//               value,
//               textAlign:
//                   TextAlign.right,
//               style:
//                   const TextStyle(
//                 color: AppTheme
//                     .textPrimary,
//                 fontSize: 12,
//                 fontWeight:
//                     FontWeight.w800,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ====================================================
// // COORDINATE
// // ====================================================

// class _CoordinateBox
//     extends StatelessWidget {
//   final String label;
//   final String value;

//   const _CoordinateBox({
//     required this.label,
//     required this.value,
//   });

//   @override
//   Widget build(
//     BuildContext context,
//   ) {
//     return Container(
//       padding:
//           const EdgeInsets.all(
//         11,
//       ),
//       decoration:
//           BoxDecoration(
//         color:
//             AppTheme.background,
//         borderRadius:
//             BorderRadius.circular(
//           10,
//         ),
//       ),
//       child: Column(
//         crossAxisAlignment:
//             CrossAxisAlignment
//                 .start,
//         children: [
//           Text(
//             label,
//             style:
//                 const TextStyle(
//               color: AppTheme
//                   .textSecondary,
//               fontSize: 9.5,
//             ),
//           ),

//           const SizedBox(
//             height: 4,
//           ),

//           Text(
//             value,
//             style:
//                 const TextStyle(
//               color: AppTheme
//                   .textPrimary,
//               fontSize: 11,
//               fontWeight:
//                   FontWeight.w700,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ====================================================
// // LOADING
// // ====================================================

// class _MapLoadingState
//     extends StatelessWidget {
//   const _MapLoadingState();

//   @override
//   Widget build(
//     BuildContext context,
//   ) {
//     return const Scaffold(
//       body: SafeArea(
//         child: Center(
//           child: Column(
//             mainAxisSize:
//                 MainAxisSize.min,
//             children: [
//               CircularProgressIndicator(),

//               SizedBox(
//                 height: 16,
//               ),

//               Text(
//                 'Loading damage map...',
//                 style: TextStyle(
//                   color: AppTheme
//                       .textSecondary,
//                   fontSize: 13,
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
// // ERROR
// // ====================================================

// class _MapErrorState
//     extends StatelessWidget {
//   final String error;
//   final VoidCallback onRetry;

//   const _MapErrorState({
//     required this.error,
//     required this.onRetry,
//   });

//   @override
//   Widget build(
//     BuildContext context,
//   ) {
//     return SafeArea(
//       child: Center(
//         child: SingleChildScrollView(
//           padding:
//               const EdgeInsets.all(
//             28,
//           ),
//           child: Column(
//             children: [
//               Container(
//                 width: 78,
//                 height: 78,
//                 decoration:
//                     BoxDecoration(
//                   color: AppTheme.danger
//                       .withValues(
//                     alpha: 0.08,
//                   ),
//                   shape:
//                       BoxShape.circle,
//                 ),
//                 child: const Icon(
//                   Icons
//                       .map_outlined,
//                   color:
//                       AppTheme.danger,
//                   size: 38,
//                 ),
//               ),

//               const SizedBox(
//                 height: 20,
//               ),

//               const Text(
//                 'Unable to load map',
//                 style:
//                     TextStyle(
//                   color: AppTheme
//                       .textPrimary,
//                   fontSize: 20,
//                   fontWeight:
//                       FontWeight.w800,
//                 ),
//               ),

//               const SizedBox(
//                 height: 8,
//               ),

//               const Text(
//                 'Check that the backend is running and your device has an internet connection for map tiles.',
//                 textAlign:
//                     TextAlign.center,
//                 style:
//                     TextStyle(
//                   color: AppTheme
//                       .textSecondary,
//                   fontSize: 13,
//                   height: 1.4,
//                 ),
//               ),

//               const SizedBox(
//                 height: 10,
//               ),

//               Text(
//                 error,
//                 textAlign:
//                     TextAlign.center,
//                 maxLines: 4,
//                 overflow:
//                     TextOverflow
//                         .ellipsis,
//                 style:
//                     const TextStyle(
//                   color: AppTheme
//                       .textSecondary,
//                   fontSize: 10,
//                 ),
//               ),

//               const SizedBox(
//                 height: 24,
//               ),

//               SizedBox(
//                 width: 180,
//                 child:
//                     ElevatedButton.icon(
//                   onPressed:
//                       onRetry,
//                   icon: const Icon(
//                     Icons
//                         .refresh_rounded,
//                   ),
//                   label:
//                       const Text(
//                     'Try Again',
//                   ),
//                 ),
//               ),

//               const SizedBox(
//                 height: 8,
//               ),

//               TextButton.icon(
//                 onPressed: () {
//                   Navigator.pop(
//                     context,
//                   );
//                 },
//                 icon: const Icon(
//                   Icons
//                       .arrow_back_rounded,
//                 ),
//                 label: const Text(
//                   'Go Back',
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
// // EMPTY MAP
// // ====================================================

// class _EmptyMapState
//     extends StatelessWidget {
//   final VoidCallback onRefresh;

//   const _EmptyMapState({
//     required this.onRefresh,
//   });

//   @override
//   Widget build(
//     BuildContext context,
//   ) {
//     return SafeArea(
//       child: Padding(
//         padding:
//             const EdgeInsets.all(
//           24,
//         ),
//         child: Column(
//           children: [
//             Align(
//               alignment:
//                   Alignment.centerLeft,
//               child: IconButton(
//                 onPressed: () {
//                   Navigator.pop(
//                     context,
//                   );
//                 },
//                 icon: const Icon(
//                   Icons
//                       .arrow_back_rounded,
//                 ),
//               ),
//             ),

//             const Spacer(),

//             Container(
//               width: 82,
//               height: 82,
//               decoration:
//                   BoxDecoration(
//                 color: AppTheme.primary
//                     .withValues(
//                   alpha: 0.07,
//                 ),
//                 shape:
//                     BoxShape.circle,
//               ),
//               child: const Icon(
//                 Icons
//                     .location_off_outlined,
//                 color:
//                     AppTheme.primary,
//                 size: 38,
//               ),
//             ),

//             const SizedBox(
//               height: 20,
//             ),

//             const Text(
//               'No report locations',
//               style:
//                   TextStyle(
//                 color: AppTheme
//                     .textPrimary,
//                 fontSize: 20,
//                 fontWeight:
//                     FontWeight.w800,
//               ),
//             ),

//             const SizedBox(
//               height: 7,
//             ),

//             const Text(
//               'Reports with valid GPS coordinates will appear on the damage map.',
//               textAlign:
//                   TextAlign.center,
//               style:
//                   TextStyle(
//                 color: AppTheme
//                     .textSecondary,
//                 fontSize: 13,
//                 height: 1.4,
//               ),
//             ),

//             const SizedBox(
//               height: 22,
//             ),

//             SizedBox(
//               width: 180,
//               child:
//                   ElevatedButton.icon(
//                 onPressed:
//                     onRefresh,
//                 icon: const Icon(
//                   Icons
//                       .refresh_rounded,
//                 ),
//                 label:
//                     const Text(
//                   'Refresh',
//                 ),
//               ),
//             ),

//             const Spacer(),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../models/report.dart';
import '../services/api_service.dart';
import '../theme/app_theme.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final MapController _mapController = MapController();

  List<DamageReport> _reports = [];

  bool _isLoading = true;
  bool _isRefreshing = false;

  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadReports();
  }

  // ==================================================
  // LOAD REPORTS
  // ==================================================

  Future<void> _loadReports({
    bool refresh = false,
  }) async {
    if (refresh && mounted) {
      setState(() {
        _isRefreshing = true;
      });
    }

    try {
      final reports =
          await ApiService.getReports();

      final validReports =
          reports.where((report) {
        return report.latitude >= -90 &&
            report.latitude <= 90 &&
            report.longitude >= -180 &&
            report.longitude <= 180 &&
            !(report.latitude == 0 &&
                report.longitude == 0);
      }).toList();

      if (!mounted) return;

      setState(() {
        _reports = validReports;
        _isLoading = false;
        _isRefreshing = false;
        _errorMessage = null;
      });

      if (validReports.isNotEmpty) {
        WidgetsBinding.instance
            .addPostFrameCallback((_) {
          if (!mounted) return;

          _moveToReport(
            validReports.first,
          );
        });
      }
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _isLoading = false;
        _isRefreshing = false;
        _errorMessage = e.toString();
      });
    }
  }

  // ==================================================
  // MOVE TO REPORT
  // ==================================================

  void _moveToReport(
    DamageReport report,
  ) {
    _mapController.move(
      LatLng(
        report.latitude,
        report.longitude,
      ),
      16,
    );
  }

  // ==================================================
  // MARKER COLOR
  // ==================================================

  Color _markerColor(
    DamageReport report,
  ) {
    if (report.prediction
            .toLowerCase() ==
        'crack') {
      return AppTheme.danger;
    }

    return AppTheme.success;
  }

  // ==================================================
  // MARKER
  // ==================================================

  Marker _buildMarker(
    DamageReport report,
  ) {
    final color =
        _markerColor(report);

    return Marker(
      point: LatLng(
        report.latitude,
        report.longitude,
      ),
      width: 58,
      height: 68,
      alignment:
          Alignment.topCenter,
      child: GestureDetector(
        behavior:
            HitTestBehavior.opaque,
        onTap: () {
          _showReportDetails(
            report,
          );
        },
        child: Column(
          mainAxisSize:
              MainAxisSize.min,
          children: [
            Container(
              width: 46,
              height: 46,
              decoration:
                  BoxDecoration(
                color: color,
                shape:
                    BoxShape.circle,
                border: Border.all(
                  color: Colors.white,
                  width: 3.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black
                        .withValues(
                      alpha: 0.18,
                    ),
                    blurRadius: 14,
                    offset:
                        const Offset(
                      0,
                      4,
                    ),
                  ),
                ],
              ),
              child: Icon(
                report.prediction
                            .toLowerCase() ==
                        'crack'
                    ? Icons
                        .warning_amber_rounded
                    : Icons
                        .check_rounded,
                color:
                    Colors.white,
                size: 23,
              ),
            ),

            Container(
              width: 3,
              height: 8,
              color: color,
            ),

            Container(
              width: 8,
              height: 8,
              decoration:
                  BoxDecoration(
                color: color,
                shape:
                    BoxShape.circle,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==================================================
  // GROUP REPORTS AT SAME LOCATION
  // ==================================================

  List<Marker> _buildGroupedMarkers() {
    final groups = <String, List<DamageReport>>{};

    for (final report in _reports) {
      final key =
          '${report.latitude.toStringAsFixed(5)},${report.longitude.toStringAsFixed(5)}';
      groups.putIfAbsent(key, () => <DamageReport>[]);
      groups[key]!.add(report);
    }

    return groups.values.map((group) {
      if (group.length == 1) return _buildMarker(group.first);
      return _buildClusterMarker(group);
    }).toList();
  }

  Marker _buildClusterMarker(List<DamageReport> reports) {
    final crackCount = reports
        .where((r) => r.prediction.toLowerCase() == 'crack')
        .length;
    final noCrackCount = reports.length - crackCount;
    final mixed = crackCount > 0 && noCrackCount > 0;
    final color = mixed
        ? AppTheme.primary
        : crackCount > 0
            ? AppTheme.danger
            : AppTheme.success;

    return Marker(
      point: LatLng(reports.first.latitude, reports.first.longitude),
      width: 68,
      height: 74,
      alignment: Alignment.topCenter,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => _showClusterReports(reports),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 54,
              height: 54,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 3.5),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.20),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Text(
                '${reports.length}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
            Container(width: 3, height: 7, color: color),
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            ),
          ],
        ),
      ),
    );
  }

  void _showClusterReports(List<DamageReport> reports) {
    final crackCount = reports
        .where((r) => r.prediction.toLowerCase() == 'crack')
        .length;
    final noCrackCount = reports.length - crackCount;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.58,
          minChildSize: 0.38,
          maxChildSize: 0.86,
          expand: false,
          builder: (context, scrollController) {
            return Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              child: ListView(
                controller: scrollController,
                padding: EdgeInsets.fromLTRB(
                  20, 12, 20, 20 + MediaQuery.of(context).padding.bottom,
                ),
                children: [
                  Center(
                    child: Container(
                      width: 42,
                      height: 4,
                      decoration: BoxDecoration(
                        color: AppTheme.border,
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    '${reports.length} Reports at This Location',
                    style: const TextStyle(
                      color: AppTheme.textPrimary,
                      fontSize: 19,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '$crackCount Crack  •  $noCrackCount No Crack',
                    style: const TextStyle(
                      color: AppTheme.textSecondary,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 18),
                  ...reports.map((report) {
                    final isCrack =
                        report.prediction.toLowerCase() == 'crack';
                    final color =
                        isCrack ? AppTheme.danger : AppTheme.success;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Material(
                        color: AppTheme.background,
                        borderRadius: BorderRadius.circular(15),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(15),
                          onTap: () {
                            Navigator.pop(context);
                            _showReportDetails(report);
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(14),
                            child: Row(
                              children: [
                                Container(
                                  width: 42,
                                  height: 42,
                                  decoration: BoxDecoration(
                                    color: color.withValues(alpha: 0.09),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Icon(
                                    isCrack
                                        ? Icons.warning_amber_rounded
                                        : Icons.check_circle_outline_rounded,
                                    color: color,
                                    size: 21,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Report #${report.id}',
                                        style: const TextStyle(
                                          color: AppTheme.textPrimary,
                                          fontSize: 13,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                      const SizedBox(height: 3),
                                      Text(
                                        '${report.prediction}  •  ${report.priorityLevel}  •  ${report.status}',
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          color: AppTheme.textSecondary,
                                          fontSize: 10.5,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const Icon(
                                  Icons.chevron_right_rounded,
                                  color: AppTheme.textSecondary,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ],
              ),
            );
          },
        );
      },
    );
  }

  // ==================================================
  // REPORT DETAILS
  // ==================================================

  void _showReportDetails(
    DamageReport report,
  ) {
    final bool isCrack =
        report.prediction
                .toLowerCase() ==
            'crack';

    final Color predictionColor =
        isCrack
            ? AppTheme.danger
            : AppTheme.success;

    final Color priorityColor =
        _priorityColor(
      report.priorityLevel,
    );

    final Color statusColor =
        _statusColor(
      report.status,
    );

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor:
          Colors.transparent,
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.63,
          minChildSize: 0.45,
          maxChildSize: 0.88,
          expand: false,
          builder: (
            context,
            scrollController,
          ) {
            return Container(
              decoration:
                  const BoxDecoration(
                color:
                    Colors.white,
                borderRadius:
                    BorderRadius.vertical(
                  top:
                      Radius.circular(
                    28,
                  ),
                ),
              ),
              child: ListView(
                controller:
                    scrollController,
                padding:
                    EdgeInsets.fromLTRB(
                  20,
                  12,
                  20,
                  20 +
                      MediaQuery.of(
                        context,
                      )
                          .padding
                          .bottom,
                ),
                children: [
                  // ================================
                  // HANDLE
                  // ================================

                  Center(
                    child: Container(
                      width: 42,
                      height: 4,
                      decoration:
                          BoxDecoration(
                        color:
                            AppTheme.border,
                        borderRadius:
                            BorderRadius
                                .circular(
                          20,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(
                    height: 22,
                  ),

                  // ================================
                  // HEADER
                  // ================================

                  Row(
                    crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                    children: [
                      Container(
                        width: 52,
                        height: 52,
                        decoration:
                            BoxDecoration(
                          color:
                              predictionColor
                                  .withValues(
                            alpha: 0.09,
                          ),
                          borderRadius:
                              BorderRadius
                                  .circular(
                            15,
                          ),
                        ),
                        child: Icon(
                          isCrack
                              ? Icons
                                  .warning_amber_rounded
                              : Icons
                                  .verified_rounded,
                          color:
                              predictionColor,
                          size: 27,
                        ),
                      ),

                      const SizedBox(
                        width: 13,
                      ),

                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment
                                  .start,
                          children: [
                            Text(
                              'Report #${report.id}',
                              style:
                                  const TextStyle(
                                color: AppTheme
                                    .textPrimary,
                                fontSize:
                                    20,
                                fontWeight:
                                    FontWeight
                                        .w900,
                              ),
                            ),

                            const SizedBox(
                              height: 4,
                            ),

                            Text(
                              report
                                  .prediction,
                              style:
                                  TextStyle(
                                color:
                                    predictionColor,
                                fontSize:
                                    13,
                                fontWeight:
                                    FontWeight
                                        .w800,
                              ),
                            ),
                          ],
                        ),
                      ),

                      _Badge(
                        text:
                            report.status,
                        color:
                            statusColor,
                      ),
                    ],
                  ),

                  const SizedBox(
                    height: 22,
                  ),

                  // ================================
                  // METRICS
                  // ================================

                  Row(
                    children: [
                      Expanded(
                        child:
                            _MetricCard(
                          title:
                              'Confidence',
                          value:
                              '${(report.confidence * 100).toStringAsFixed(1)}%',
                          icon: Icons
                              .psychology_alt_outlined,
                          color:
                              predictionColor,
                        ),
                      ),

                      const SizedBox(
                        width: 10,
                      ),

                      Expanded(
                        child:
                            _MetricCard(
                          title:
                              'Priority',
                          value: report
                              .priorityLevel,
                          icon: Icons
                              .priority_high_rounded,
                          color:
                              priorityColor,
                        ),
                      ),

                      const SizedBox(
                        width: 10,
                      ),

                      Expanded(
                        child:
                            _MetricCard(
                          title:
                              'Score',
                          value: report
                              .priorityScore
                              .toStringAsFixed(
                            2,
                          ),
                          icon: Icons
                              .speed_rounded,
                          color:
                              priorityColor,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(
                    height: 24,
                  ),

                  const Text(
                    'Assessment',
                    style:
                        TextStyle(
                      color: AppTheme
                          .textPrimary,
                      fontSize: 16,
                      fontWeight:
                          FontWeight
                              .w800,
                    ),
                  ),

                  const SizedBox(
                    height: 12,
                  ),

                  Container(
                    padding:
                        const EdgeInsets
                            .symmetric(
                      horizontal: 16,
                    ),
                    decoration:
                        BoxDecoration(
                      color:
                          AppTheme.background,
                      borderRadius:
                          BorderRadius
                              .circular(
                        16,
                      ),
                    ),
                    child: Column(
                      children: [
                        _DetailRow(
                          icon: Icons
                              .apartment_outlined,
                          label:
                              'Building',
                          value: report
                              .buildingType,
                        ),

                        const Divider(
                          height: 1,
                        ),

                        _DetailRow(
                          icon: Icons
                              .warning_amber_rounded,
                          label:
                              'Condition',
                          value: report
                              .observedCondition,
                        ),

                        const Divider(
                          height: 1,
                        ),

                        _DetailRow(
                          icon: Icons
                              .shield_outlined,
                          label:
                              'Sensitivity',
                          value: report
                              .locationSensitivity,
                        ),

                        const Divider(
                          height: 1,
                        ),

                        _DetailRow(
                          icon: Icons
                              .repeat_rounded,
                          label:
                              'Frequency',
                          value: report
                              .reportFrequency
                              .toString(),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(
                    height: 24,
                  ),

                  const Text(
                    'Location',
                    style:
                        TextStyle(
                      color: AppTheme
                          .textPrimary,
                      fontSize: 16,
                      fontWeight:
                          FontWeight
                              .w800,
                    ),
                  ),

                  const SizedBox(
                    height: 12,
                  ),

                  Container(
                    padding:
                        const EdgeInsets
                            .all(
                      16,
                    ),
                    decoration:
                        BoxDecoration(
                      color:
                          Colors.white,
                      borderRadius:
                          BorderRadius
                              .circular(
                        16,
                      ),
                      border:
                          Border.all(
                        color:
                            AppTheme
                                .border,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment
                              .start,
                      children: [
                        Row(
                          crossAxisAlignment:
                              CrossAxisAlignment
                                  .start,
                          children: [
                            const Icon(
                              Icons
                                  .location_on_outlined,
                              color:
                                  AppTheme
                                      .accent,
                              size:
                                  21,
                            ),

                            const SizedBox(
                              width: 9,
                            ),

                            Expanded(
                              child:
                                  Text(
                                report
                                    .address,
                                style:
                                    const TextStyle(
                                  color: AppTheme
                                      .textPrimary,
                                  fontSize:
                                      13,
                                  fontWeight:
                                      FontWeight
                                          .w700,
                                  height:
                                      1.4,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(
                          height: 14,
                        ),

                        const Divider(
                          height: 1,
                        ),

                        const SizedBox(
                          height: 14,
                        ),

                        Row(
                          children: [
                            Expanded(
                              child:
                                  _CoordinateBox(
                                label:
                                    'Latitude',
                                value: report
                                    .latitude
                                    .toStringAsFixed(
                                  6,
                                ),
                              ),
                            ),

                            const SizedBox(
                              width: 10,
                            ),

                            Expanded(
                              child:
                                  _CoordinateBox(
                                label:
                                    'Longitude',
                                value: report
                                    .longitude
                                    .toStringAsFixed(
                                  6,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(
                    height: 20,
                  ),

                  SizedBox(
                    height: 50,
                    child:
                        ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pop(
                          context,
                        );

                        _moveToReport(
                          report,
                        );
                      },
                      icon: const Icon(
                        Icons
                            .my_location_rounded,
                        size: 19,
                      ),
                      label:
                          const Text(
                        'Focus on Map',
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  // ==================================================
  // PRIORITY COLOR
  // ==================================================

  Color _priorityColor(
    String priority,
  ) {
    switch (
        priority.toLowerCase()) {
      case 'high':
        return AppTheme.danger;

      case 'medium':
        return AppTheme.warning;

      case 'low':
        return const Color(
          0xFFE3A008,
        );

      case 'normal':
        return AppTheme.success;

      default:
        return AppTheme.textSecondary;
    }
  }

  // ==================================================
  // STATUS COLOR
  // ==================================================

  Color _statusColor(
    String status,
  ) {
    switch (
        status.toLowerCase()) {
      case 'pending':
        return AppTheme.warning;

      case 'under review':
        return AppTheme.accent;

      case 'resolved':
        return AppTheme.success;

      default:
        return AppTheme.textSecondary;
    }
  }

  // ==================================================
  // UI
  // ==================================================

  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      body: _buildBody(),
    );
  }

  // ==================================================
  // BODY
  // ==================================================

  Widget _buildBody() {
    if (_isLoading) {
      return const _MapLoadingState();
    }

    if (_errorMessage != null) {
      return _MapErrorState(
        error: _errorMessage!,
        onRetry: () {
          setState(() {
            _isLoading = true;
          });

          _loadReports();
        },
      );
    }

    if (_reports.isEmpty) {
      return _EmptyMapState(
        onRefresh: () {
          setState(() {
            _isLoading = true;
          });

          _loadReports();
        },
      );
    }

    final latestReport =
        _reports.first;

    final int crackCount =
        _reports.where((report) {
      return report.prediction
              .toLowerCase() ==
          'crack';
    }).length;

    final int noCrackCount =
        _reports.length -
            crackCount;

    return Stack(
      children: [
        // ============================================
        // MAP
        // ============================================

        FlutterMap(
          mapController:
              _mapController,
          options: MapOptions(
            initialCenter: LatLng(
              latestReport.latitude,
              latestReport.longitude,
            ),
            initialZoom: 15,
          ),
          children: [
            TileLayer(
              urlTemplate:
                  'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName:
                  'com.example.mobile_app',
            ),

            MarkerLayer(
              markers: _buildGroupedMarkers(),
            ),

            RichAttributionWidget(
              attributions: const [
                TextSourceAttribution(
                  'OpenStreetMap contributors',
                ),
              ],
            ),
          ],
        ),

        // ============================================
        // TOP HEADER
        // ============================================

        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding:
                  const EdgeInsets.fromLTRB(
                14,
                10,
                14,
                0,
              ),
              child: Row(
                children: [
                  _FloatingMapButton(
                    icon: Icons
                        .arrow_back_rounded,
                    tooltip: 'Back',
                    onTap: () {
                      Navigator.pop(
                        context,
                      );
                    },
                  ),

                  const SizedBox(
                    width: 10,
                  ),

                  Expanded(
                    child: Container(
                      height: 58,
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF071E3D), Color(0xFF124E78), Color(0xFF0B8C8F)],
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                        ),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.18),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF071E3D).withValues(alpha: 0.24),
                            blurRadius: 22,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(11),
                            ),
                            child: const Icon(
                              Icons.radar_rounded,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 10),
                          const Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'DAMAGE MAP',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: 0.7,
                                  ),
                                ),
                                SizedBox(height: 2),
                                Text(
                                  'Live structural report locations',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: Color(0xFFD7EEF2),
                                    fontSize: 9.5,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.18),
                              ),
                            ),
                            child: Text(
                              '${_reports.length}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(
                    width: 10,
                  ),

                  _FloatingMapButton(
                    icon: _isRefreshing
                        ? Icons
                            .hourglass_top_rounded
                        : Icons
                            .refresh_rounded,
                    tooltip:
                        'Refresh',
                    onTap:
                        _isRefreshing
                            ? null
                            : () {
                                _loadReports(
                                  refresh:
                                      true,
                                );
                              },
                  ),
                ],
              ),
            ),
          ),
        ),

        // ============================================
        // LEGEND
        // ============================================

        Positioned(
          left: 14,
          bottom: 24,
          child: SafeArea(
            top: false,
            child: Container(
              padding:
                  const EdgeInsets.symmetric(
                horizontal: 13,
                vertical: 11,
              ),
              decoration: BoxDecoration(
                color: const Color(0xFFF9FBFD).withValues(alpha: 0.96),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.9),
                  width: 1.2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF0B2545).withValues(alpha: 0.13),
                    blurRadius: 22,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize:
                    MainAxisSize.min,
                children: [
                  _LegendItem(
                    color:
                        AppTheme.danger,
                    label:
                        'Crack',
                    count:
                        crackCount,
                  ),

                  const SizedBox(
                    width: 13,
                  ),

                  Container(
                    width: 1,
                    height: 22,
                    color:
                        AppTheme.border,
                  ),

                  const SizedBox(
                    width: 13,
                  ),

                  _LegendItem(
                    color:
                        AppTheme.success,
                    label:
                        'No Crack',
                    count:
                        noCrackCount,
                  ),
                ],
              ),
            ),
          ),
        ),

        // ============================================
        // RECENTER
        // ============================================

        Positioned(
          right: 14,
          bottom: 24,
          child: SafeArea(
            top: false,
            child: _FloatingMapButton(
              icon: Icons
                  .my_location_rounded,
              tooltip:
                  'Latest report',
              onTap: () {
                _moveToReport(
                  latestReport,
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}

// ====================================================
// FLOATING MAP BUTTON
// ====================================================

class _FloatingMapButton
    extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback? onTap;

  const _FloatingMapButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Material(
      color: const Color(0xFFF9FBFD).withValues(alpha: 0.97),
      borderRadius: BorderRadius.circular(16),
      elevation: 6,
      shadowColor: const Color(0xFF0B2545).withValues(alpha: 0.18),
      child: InkWell(
        onTap: onTap,
        borderRadius:
            BorderRadius.circular(
          15,
        ),
        child: Tooltip(
          message: tooltip,
          child: SizedBox(
            width: 50,
            height: 50,
            child: Icon(
              icon,
              color: onTap == null
                  ? AppTheme
                      .textSecondary
                  : AppTheme.primary,
              size: 22,
            ),
          ),
        ),
      ),
    );
  }
}

// ====================================================
// LEGEND
// ====================================================

class _LegendItem
    extends StatelessWidget {
  final Color color;
  final String label;
  final int count;

  const _LegendItem({
    required this.color,
    required this.label,
    required this.count,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Row(
      mainAxisSize:
          MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration:
              BoxDecoration(
            color: color,
            shape:
                BoxShape.circle,
          ),
        ),

        const SizedBox(
          width: 6,
        ),

        Text(
          '$label ($count)',
          style:
              const TextStyle(
            color: AppTheme
                .textPrimary,
            fontSize: 11,
            fontWeight:
                FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

// ====================================================
// BADGE
// ====================================================

class _Badge
    extends StatelessWidget {
  final String text;
  final Color color;

  const _Badge({
    required this.text,
    required this.color,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Container(
      padding:
          const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 6,
      ),
      decoration:
          BoxDecoration(
        color: color.withValues(
          alpha: 0.08,
        ),
        borderRadius:
            BorderRadius.circular(
          20,
        ),
        border: Border.all(
          color: color.withValues(
            alpha: 0.18,
          ),
        ),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 10,
          fontWeight:
              FontWeight.w800,
        ),
      ),
    );
  }
}

// ====================================================
// METRIC CARD
// ====================================================

class _MetricCard
    extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _MetricCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Container(
      padding:
          const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 12,
      ),
      decoration:
          BoxDecoration(
        color: color.withValues(
          alpha: 0.06,
        ),
        borderRadius:
            BorderRadius.circular(
          13,
        ),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            color: color,
            size: 18,
          ),

          const SizedBox(
            height: 7,
          ),

          Text(
            value,
            maxLines: 1,
            overflow:
                TextOverflow.ellipsis,
            style: TextStyle(
              color: color,
              fontSize: 13,
              fontWeight:
                  FontWeight.w900,
            ),
          ),

          const SizedBox(
            height: 2,
          ),

          Text(
            title,
            style:
                const TextStyle(
              color: AppTheme
                  .textSecondary,
              fontSize: 9,
            ),
          ),
        ],
      ),
    );
  }
}

// ====================================================
// DETAIL ROW
// ====================================================

class _DetailRow
    extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Padding(
      padding:
          const EdgeInsets.symmetric(
        vertical: 13,
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: AppTheme.primary,
            size: 19,
          ),

          const SizedBox(
            width: 10,
          ),

          Expanded(
            child: Text(
              label,
              style:
                  const TextStyle(
                color: AppTheme
                    .textSecondary,
                fontSize: 12,
              ),
            ),
          ),

          const SizedBox(
            width: 10,
          ),

          Flexible(
            child: Text(
              value,
              textAlign:
                  TextAlign.right,
              style:
                  const TextStyle(
                color: AppTheme
                    .textPrimary,
                fontSize: 12,
                fontWeight:
                    FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ====================================================
// COORDINATE
// ====================================================

class _CoordinateBox
    extends StatelessWidget {
  final String label;
  final String value;

  const _CoordinateBox({
    required this.label,
    required this.value,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Container(
      padding:
          const EdgeInsets.all(
        11,
      ),
      decoration:
          BoxDecoration(
        color:
            AppTheme.background,
        borderRadius:
            BorderRadius.circular(
          10,
        ),
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment
                .start,
        children: [
          Text(
            label,
            style:
                const TextStyle(
              color: AppTheme
                  .textSecondary,
              fontSize: 9.5,
            ),
          ),

          const SizedBox(
            height: 4,
          ),

          Text(
            value,
            style:
                const TextStyle(
              color: AppTheme
                  .textPrimary,
              fontSize: 11,
              fontWeight:
                  FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

// ====================================================
// LOADING
// ====================================================

class _MapLoadingState
    extends StatelessWidget {
  const _MapLoadingState();

  @override
  Widget build(
    BuildContext context,
  ) {
    return const Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisSize:
                MainAxisSize.min,
            children: [
              CircularProgressIndicator(),

              SizedBox(
                height: 16,
              ),

              Text(
                'Loading damage map...',
                style: TextStyle(
                  color: AppTheme
                      .textSecondary,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ====================================================
// ERROR
// ====================================================

class _MapErrorState
    extends StatelessWidget {
  final String error;
  final VoidCallback onRetry;

  const _MapErrorState({
    required this.error,
    required this.onRetry,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return SafeArea(
      child: Center(
        child: SingleChildScrollView(
          padding:
              const EdgeInsets.all(
            28,
          ),
          child: Column(
            children: [
              Container(
                width: 78,
                height: 78,
                decoration:
                    BoxDecoration(
                  color: AppTheme.danger
                      .withValues(
                    alpha: 0.08,
                  ),
                  shape:
                      BoxShape.circle,
                ),
                child: const Icon(
                  Icons
                      .map_outlined,
                  color:
                      AppTheme.danger,
                  size: 38,
                ),
              ),

              const SizedBox(
                height: 20,
              ),

              const Text(
                'Unable to load map',
                style:
                    TextStyle(
                  color: AppTheme
                      .textPrimary,
                  fontSize: 20,
                  fontWeight:
                      FontWeight.w800,
                ),
              ),

              const SizedBox(
                height: 8,
              ),

              const Text(
                'Check that the backend is running and your device has an internet connection for map tiles.',
                textAlign:
                    TextAlign.center,
                style:
                    TextStyle(
                  color: AppTheme
                      .textSecondary,
                  fontSize: 13,
                  height: 1.4,
                ),
              ),

              const SizedBox(
                height: 10,
              ),

              Text(
                error,
                textAlign:
                    TextAlign.center,
                maxLines: 4,
                overflow:
                    TextOverflow
                        .ellipsis,
                style:
                    const TextStyle(
                  color: AppTheme
                      .textSecondary,
                  fontSize: 10,
                ),
              ),

              const SizedBox(
                height: 24,
              ),

              SizedBox(
                width: 180,
                child:
                    ElevatedButton.icon(
                  onPressed:
                      onRetry,
                  icon: const Icon(
                    Icons
                        .refresh_rounded,
                  ),
                  label:
                      const Text(
                    'Try Again',
                  ),
                ),
              ),

              const SizedBox(
                height: 8,
              ),

              TextButton.icon(
                onPressed: () {
                  Navigator.pop(
                    context,
                  );
                },
                icon: const Icon(
                  Icons
                      .arrow_back_rounded,
                ),
                label: const Text(
                  'Go Back',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ====================================================
// EMPTY MAP
// ====================================================

class _EmptyMapState
    extends StatelessWidget {
  final VoidCallback onRefresh;

  const _EmptyMapState({
    required this.onRefresh,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return SafeArea(
      child: Padding(
        padding:
            const EdgeInsets.all(
          24,
        ),
        child: Column(
          children: [
            Align(
              alignment:
                  Alignment.centerLeft,
              child: IconButton(
                onPressed: () {
                  Navigator.pop(
                    context,
                  );
                },
                icon: const Icon(
                  Icons
                      .arrow_back_rounded,
                ),
              ),
            ),

            const Spacer(),

            Container(
              width: 82,
              height: 82,
              decoration:
                  BoxDecoration(
                color: AppTheme.primary
                    .withValues(
                  alpha: 0.07,
                ),
                shape:
                    BoxShape.circle,
              ),
              child: const Icon(
                Icons
                    .location_off_outlined,
                color:
                    AppTheme.primary,
                size: 38,
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            const Text(
              'No report locations',
              style:
                  TextStyle(
                color: AppTheme
                    .textPrimary,
                fontSize: 20,
                fontWeight:
                    FontWeight.w800,
              ),
            ),

            const SizedBox(
              height: 7,
            ),

            const Text(
              'Reports with valid GPS coordinates will appear on the damage map.',
              textAlign:
                  TextAlign.center,
              style:
                  TextStyle(
                color: AppTheme
                    .textSecondary,
                fontSize: 13,
                height: 1.4,
              ),
            ),

            const SizedBox(
              height: 22,
            ),

            SizedBox(
              width: 180,
              child:
                  ElevatedButton.icon(
                onPressed:
                    onRefresh,
                icon: const Icon(
                  Icons
                      .refresh_rounded,
                ),
                label:
                    const Text(
                  'Refresh',
                ),
              ),
            ),

            const Spacer(),
          ],
        ),
      ),
    );
  }
}