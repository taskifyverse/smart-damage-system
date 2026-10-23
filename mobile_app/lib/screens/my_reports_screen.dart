


// // import 'package:flutter/material.dart';

// // import '../models/report.dart';
// // import '../services/api_service.dart';
// // import '../theme/app_theme.dart';

// // class MyReportsScreen extends StatefulWidget {
// //   const MyReportsScreen({super.key});

// //   @override
// //   State<MyReportsScreen> createState() =>
// //       _MyReportsScreenState();
// // }

// // class _MyReportsScreenState extends State<MyReportsScreen> {
// //   late Future<List<DamageReport>> _reportsFuture;

// //   String _selectedFilter = 'All';

// //   final List<String> _filters = const [
// //     'All',
// //     'Pending',
// //     'Under Review',
// //     'Resolved',
// //   ];

// //   @override
// //   void initState() {
// //     super.initState();
// //     _loadReports();
// //   }

// //   // ==================================================
// //   // LOAD REPORTS
// //   // ==================================================

// //   void _loadReports() {
// //     _reportsFuture = ApiService.getMyReports();
// //   }

// //   Future<void> _refreshReports() async {
// //     setState(() {
// //       _loadReports();
// //     });

// //     await _reportsFuture;
// //   }

// //   // ==================================================
// //   // FILTER
// //   // ==================================================

// //   List<DamageReport> _filterReports(
// //     List<DamageReport> reports,
// //   ) {
// //     if (_selectedFilter == 'All') {
// //       return reports;
// //     }

// //     return reports
// //         .where(
// //           (report) =>
// //               report.status == _selectedFilter,
// //         )
// //         .toList();
// //   }

// //   // ==================================================
// //   // COLORS / ICONS
// //   // ==================================================

// //   Color _statusColor(String status) {
// //     switch (status.toLowerCase()) {
// //       case 'resolved':
// //         return AppTheme.success;

// //       case 'under review':
// //         return AppTheme.accent;

// //       case 'pending':
// //         return AppTheme.warning;

// //       default:
// //         return AppTheme.textSecondary;
// //     }
// //   }

// //   Color _priorityColor(String priority) {
// //     switch (priority.toLowerCase()) {
// //       case 'high':
// //         return AppTheme.danger;

// //       case 'medium':
// //         return AppTheme.warning;

// //       case 'low':
// //       case 'normal':
// //         return AppTheme.success;

// //       default:
// //         return AppTheme.textSecondary;
// //     }
// //   }

// //   Color _predictionColor(String prediction) {
// //     if (prediction
// //         .toLowerCase()
// //         .contains('no crack')) {
// //       return AppTheme.success;
// //     }

// //     return AppTheme.danger;
// //   }

// //   IconData _predictionIcon(String prediction) {
// //     if (prediction
// //         .toLowerCase()
// //         .contains('no crack')) {
// //       return Icons.verified_outlined;
// //     }

// //     return Icons.warning_amber_rounded;
// //   }

// //   String _confidenceText(double confidence) {
// //     if (confidence <= 1.0) {
// //       return '${(confidence * 100).toStringAsFixed(1)}%';
// //     }

// //     return '${confidence.toStringAsFixed(1)}%';
// //   }

// //   Future<void> _reportAgain(
// //   DamageReport report,
// // ) async {
// //   final bool? confirmed =
// //       await showDialog<bool>(
// //     context: context,
// //     builder: (dialogContext) {
// //       return AlertDialog(
// //         title: const Text(
// //           'Report Damage Again?',
// //         ),
// //         content: Text(
// //           'Confirm that the damage in Report #${report.id} '
// //           'is still present.\n\n'
// //           'This will increase the report frequency and '
// //           'recalculate its priority. No new report will '
// //           'be created.',
// //         ),
// //         actions: [
// //           TextButton(
// //             onPressed: () {
// //               Navigator.pop(
// //                 dialogContext,
// //                 false,
// //               );
// //             },
// //             child: const Text('Cancel'),
// //           ),
// //           ElevatedButton(
// //             onPressed: () {
// //               Navigator.pop(
// //                 dialogContext,
// //                 true,
// //               );
// //             },
// //             child: const Text('Confirm'),
// //           ),
// //         ],
// //       );
// //     },
// //   );

// //   if (confirmed != true) {
// //     return;
// //   }

// //   // Close current report details sheet.
// //   if (mounted) {
// //     Navigator.pop(context);
// //   }

// //   // Show loading dialog.
// //   showDialog(
// //     context: context,
// //     barrierDismissible: false,
// //     builder: (_) {
// //       return const PopScope(
// //         canPop: false,
// //         child: AlertDialog(
// //           content: Row(
// //             children: [
// //               SizedBox(
// //                 width: 24,
// //                 height: 24,
// //                 child:
// //                     CircularProgressIndicator(
// //                   strokeWidth: 2.5,
// //                 ),
// //               ),
// //               SizedBox(width: 18),
// //               Expanded(
// //                 child: Text(
// //                   'Updating report...',
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ),
// //       );
// //     },
// //   );

// //   try {
// //     await ApiService.reportAgain(
// //       report.id,
// //     );

// //     if (!mounted) {
// //       return;
// //     }

// //     // Close loading dialog.
// //     Navigator.pop(context);

// //     // Reload reports from backend.
// //     final updatedReports =
// //         await ApiService.getMyReports();

// //     if (!mounted) {
// //       return;
// //     }

// //     DamageReport? updatedReport;

// //     for (final item in updatedReports) {
// //       if (item.id == report.id) {
// //         updatedReport = item;
// //         break;
// //       }
// //     }

// //     setState(() {
// //       _reportsFuture =
// //           Future.value(updatedReports);
// //     });

// //     ScaffoldMessenger.of(context)
// //         .showSnackBar(
// //       const SnackBar(
// //         content: Text(
// //           'Report frequency updated successfully.',
// //         ),
// //       ),
// //     );

// //     // Reopen SAME report with fresh values.
// //     if (updatedReport != null) {
// //       _showReportDetails(
// //         updatedReport,
// //       );
// //     }
// //   } catch (e) {
// //     if (!mounted) {
// //       return;
// //     }

// //     // Close loading dialog.
// //     Navigator.pop(context);

// //     ScaffoldMessenger.of(context)
// //         .showSnackBar(
// //       SnackBar(
// //         content: Text(
// //           e.toString().replaceFirst(
// //                 'Exception: ',
// //                 '',
// //               ),
// //         ),
// //       ),
// //     );
// //   }
// // }

// //   // ==================================================
// //   // REPORT DETAILS
// //   // ==================================================

// //   void _showReportDetails(
// //     DamageReport report,
// //   ) {
// //     showModalBottomSheet(
// //       context: context,
// //       isScrollControlled: true,
// //       backgroundColor: Colors.transparent,
// //       builder: (context) {
// //         return DraggableScrollableSheet(
// //           initialChildSize: 0.78,
// //           minChildSize: 0.50,
// //           maxChildSize: 0.94,
// //           builder: (
// //             context,
// //             scrollController,
// //           ) {
// //             return Container(
// //               decoration: const BoxDecoration(
// //                 color: Colors.white,
// //                 borderRadius: BorderRadius.vertical(
// //                   top: Radius.circular(26),
// //                 ),
// //               ),
// //               child: ListView(
// //                 controller: scrollController,
// //                 padding: const EdgeInsets.fromLTRB(
// //                   20,
// //                   12,
// //                   20,
// //                   32,
// //                 ),
// //                 children: [
// //                   Center(
// //                     child: Container(
// //                       width: 44,
// //                       height: 5,
// //                       decoration: BoxDecoration(
// //                         color: AppTheme.border,
// //                         borderRadius:
// //                             BorderRadius.circular(20),
// //                       ),
// //                     ),
// //                   ),

// //                   const SizedBox(height: 20),

// //                   Row(
// //                     children: [
// //                       Container(
// //                         width: 52,
// //                         height: 52,
// //                         decoration: BoxDecoration(
// //                           color: _predictionColor(
// //                             report.prediction,
// //                           ).withValues(alpha: 0.09),
// //                           borderRadius:
// //                               BorderRadius.circular(15),
// //                         ),
// //                         child: Icon(
// //                           _predictionIcon(
// //                             report.prediction,
// //                           ),
// //                           color: _predictionColor(
// //                             report.prediction,
// //                           ),
// //                           size: 26,
// //                         ),
// //                       ),

// //                       const SizedBox(width: 14),

// //                       Expanded(
// //                         child: Column(
// //                           crossAxisAlignment:
// //                               CrossAxisAlignment.start,
// //                           children: [
// //                             const Text(
// //                               'Damage Report',
// //                               style: TextStyle(
// //                                 color:
// //                                     AppTheme.textPrimary,
// //                                 fontSize: 20,
// //                                 fontWeight:
// //                                     FontWeight.w800,
// //                               ),
// //                             ),
// //                             const SizedBox(height: 3),
// //                             Text(
// //                               'Report #${report.id}',
// //                               style: const TextStyle(
// //                                 color:
// //                                     AppTheme.textSecondary,
// //                                 fontSize: 12,
// //                               ),
// //                             ),
// //                           ],
// //                         ),
// //                       ),

// //                       IconButton(
// //                         onPressed: () {
// //                           Navigator.pop(context);
// //                         },
// //                         icon: const Icon(
// //                           Icons.close_rounded,
// //                         ),
// //                       ),
// //                     ],
// //                   ),

// //                   const SizedBox(height: 24),

// //                   _DetailsSection(
// //                     title: 'AI Assessment',
// //                     children: [
// //                       _DetailsRow(
// //                         label: 'Prediction',
// //                         value: report.prediction,
// //                       ),
// //                       _DetailsRow(
// //                         label: 'Confidence',
// //                         value: _confidenceText(
// //                           report.confidence,
// //                         ),
// //                       ),
// //                       _DetailsRow(
// //                         label: 'Priority',
// //                         value: report.priorityLevel,
// //                       ),
// //                       _DetailsRow(
// //                         label: 'Priority Score',
// //                         value: report.priorityScore
// //                             .toStringAsFixed(2),
// //                       ),
// //                     ],
// //                   ),

// //                   const SizedBox(height: 16),

// //                   _DetailsSection(
// //                     title: 'Report Status',
// //                     children: [
// //                       _DetailsRow(
// //                         label: 'Status',
// //                         value: report.status,
// //                       ),
// //                     ],
// //                   ),

// //                   const SizedBox(height: 16),

// //                   _DetailsSection(
// //                     title: 'Property',
// //                     children: [
// //                       _DetailsRow(
// //                         label: 'Address',
// //                         value: report.address.isEmpty
// //                             ? 'Not available'
// //                             : report.address,
// //                       ),
// //                       _DetailsRow(
// //                         label: 'Building Type',
// //                         value: report.buildingType,
// //                       ),
// //                       _DetailsRow(
// //                         label: 'Sensitivity',
// //                         value:
// //                             report.locationSensitivity,
// //                       ),
// //                     ],
// //                   ),

// //                   const SizedBox(height: 16),

// //                   _DetailsSection(
// //                     title: 'Damage Information',
// //                     children: [
// //                       _DetailsRow(
// //                         label: 'Observed Condition',
// //                         value:
// //                             report.observedCondition,
// //                       ),
// //                       _DetailsRow(
// //                         label: 'Report Frequency',
// //                         value: report.reportFrequency
// //                             .toString(),
// //                       ),
// //                     ],
// //                   ),

// //                   const SizedBox(height: 16),

// //                   _DetailsSection(
// //                     title: 'Location',
// //                     children: [
// //                       _DetailsRow(
// //                         label: 'Latitude',
// //                         value: report.latitude
// //                             .toStringAsFixed(6),
// //                       ),
// //                       _DetailsRow(
// //                         label: 'Longitude',
// //                         value: report.longitude
// //                             .toStringAsFixed(6),
// //                       ),
// //                     ],
// //                   ),

// //               if (report.createdAt != null &&
// //     report.createdAt!
// //         .trim()
// //         .isNotEmpty) ...[
// //   const SizedBox(height: 16),
// //   _DetailsSection(
// //     title: 'Submission',
// //     children: [
// //       _DetailsRow(
// //         label: 'Created At',
// //         value: report.createdAt!,
// //       ),
// //     ],
// //   ),
// // ],

// // // ==================================================
// // // REPORT SAME DAMAGE AGAIN
// // // ==================================================

// // const SizedBox(height: 20),

// // SizedBox(
// //   width: double.infinity,
// //   height: 54,
// //   child: ElevatedButton.icon(
// //     onPressed: () {
// //       _reportAgain(report);
// //     },
// //     icon: const Icon(
// //       Icons.repeat_rounded,
// //     ),
// //     label: const Text(
// //       'Report This Damage Again',
// //     ),
// //   ),
// // ),

// // const SizedBox(height: 12),



// //                   Container(
// //                     padding: const EdgeInsets.all(14),
// //                     decoration: BoxDecoration(
// //                       color: AppTheme.accent
// //                           .withValues(alpha: 0.06),
// //                       borderRadius:
// //                           BorderRadius.circular(14),
// //                     ),
// //                     child: const Row(
// //                       crossAxisAlignment:
// //                           CrossAxisAlignment.start,
// //                       children: [
// //                         Icon(
// //                           Icons.info_outline_rounded,
// //                           color: AppTheme.accent,
// //                           size: 20,
// //                         ),
// //                         SizedBox(width: 10),
// //                         Expanded(
// //                           child: Text(
// //                             'Report status is managed by the administrator. You can track updates from this screen.',
// //                             style: TextStyle(
// //                               color: AppTheme
// //                                   .textSecondary,
// //                               fontSize: 12,
// //                               height: 1.4,
// //                             ),
// //                           ),
// //                         ),
// //                       ],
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
// //   // UI
// //   // ==================================================

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: AppTheme.background,

// //       appBar: AppBar(
// //         title: const Text('My Reports'),
// //       ),

// //       body: FutureBuilder<List<DamageReport>>(
// //         future: _reportsFuture,
// //         builder: (
// //           context,
// //           snapshot,
// //         ) {
// //           // ============================================
// //           // LOADING
// //           // ============================================

// //           if (snapshot.connectionState ==
// //               ConnectionState.waiting) {
// //             return const Center(
// //               child: CircularProgressIndicator(),
// //             );
// //           }

// //           // ============================================
// //           // ERROR
// //           // ============================================

// //           if (snapshot.hasError) {
// //             return _ErrorState(
// //               message: snapshot.error
// //                   .toString()
// //                   .replaceFirst(
// //                     'Exception: ',
// //                     '',
// //                   ),
// //               onRetry: () {
// //                 setState(() {
// //                   _loadReports();
// //                 });
// //               },
// //             );
// //           }

// //           final reports =
// //               snapshot.data ?? <DamageReport>[];

// //           // ============================================
// //           // EMPTY
// //           // ============================================

// //           if (reports.isEmpty) {
// //             return RefreshIndicator(
// //               onRefresh: _refreshReports,
// //               child: ListView(
// //                 physics:
// //                     const AlwaysScrollableScrollPhysics(),
// //                 children: const [
// //                   SizedBox(height: 150),
// //                   _EmptyState(),
// //                 ],
// //               ),
// //             );
// //           }

// //           final filteredReports =
// //               _filterReports(reports);

// //           final pendingCount = reports
// //               .where(
// //                 (report) =>
// //                     report.status == 'Pending',
// //               )
// //               .length;

// //           final resolvedCount = reports
// //               .where(
// //                 (report) =>
// //                     report.status == 'Resolved',
// //               )
// //               .length;

// //           return RefreshIndicator(
// //             onRefresh: _refreshReports,
// //             child: ListView(
// //               physics:
// //                   const AlwaysScrollableScrollPhysics(),
// //               padding: const EdgeInsets.fromLTRB(
// //                 18,
// //                 18,
// //                 18,
// //                 32,
// //               ),
// //               children: [
// //                 // ======================================
// //                 // SUMMARY
// //                 // ======================================

// //                 _ReportsSummary(
// //                   total: reports.length,
// //                   pending: pendingCount,
// //                   resolved: resolvedCount,
// //                 ),

// //                 const SizedBox(height: 24),

// //                 const Text(
// //                   'Your Submissions',
// //                   style: TextStyle(
// //                     color: AppTheme.textPrimary,
// //                     fontSize: 17,
// //                     fontWeight: FontWeight.w800,
// //                   ),
// //                 ),

// //                 const SizedBox(height: 4),

// //                 const Text(
// //                   'Only reports submitted from your account are shown here.',
// //                   style: TextStyle(
// //                     color: AppTheme.textSecondary,
// //                     fontSize: 12,
// //                   ),
// //                 ),

// //                 const SizedBox(height: 16),

// //                 // ======================================
// //                 // FILTERS
// //                 // ======================================

// //                 SingleChildScrollView(
// //                   scrollDirection:
// //                       Axis.horizontal,
// //                   child: Row(
// //                     children: _filters.map(
// //                       (filter) {
// //                         final selected =
// //                             _selectedFilter ==
// //                                 filter;

// //                         return Padding(
// //                           padding:
// //                               const EdgeInsets.only(
// //                             right: 8,
// //                           ),
// //                           child: ChoiceChip(
// //                             label: Text(filter),
// //                             selected: selected,
// //                             onSelected: (_) {
// //                               setState(() {
// //                                 _selectedFilter =
// //                                     filter;
// //                               });
// //                             },
// //                           ),
// //                         );
// //                       },
// //                     ).toList(),
// //                   ),
// //                 ),

// //                 const SizedBox(height: 18),

// //                 if (filteredReports.isEmpty)
// //                   Container(
// //                     padding:
// //                         const EdgeInsets.all(24),
// //                     decoration: BoxDecoration(
// //                       color: Colors.white,
// //                       borderRadius:
// //                           BorderRadius.circular(18),
// //                       border: Border.all(
// //                         color: AppTheme.border,
// //                       ),
// //                     ),
// //                     child: const Column(
// //                       children: [
// //                         Icon(
// //                           Icons
// //                               .filter_alt_off_outlined,
// //                           size: 38,
// //                           color:
// //                               AppTheme.textSecondary,
// //                         ),
// //                         SizedBox(height: 10),
// //                         Text(
// //                           'No reports match this filter.',
// //                           textAlign:
// //                               TextAlign.center,
// //                           style: TextStyle(
// //                             color: AppTheme
// //                                 .textSecondary,
// //                           ),
// //                         ),
// //                       ],
// //                     ),
// //                   )
// //                 else
// //                   ...filteredReports.map(
// //                     (report) {
// //                       return Padding(
// //                         padding:
// //                             const EdgeInsets.only(
// //                           bottom: 12,
// //                         ),
// //                         child: _ReportCard(
// //                           report: report,
// //                           confidenceText:
// //                               _confidenceText,
// //                           statusColor:
// //                               _statusColor,
// //                           priorityColor:
// //                               _priorityColor,
// //                           predictionColor:
// //                               _predictionColor,
// //                           predictionIcon:
// //                               _predictionIcon,
// //                           onTap: () {
// //                             _showReportDetails(
// //                               report,
// //                             );
// //                           },
// //                         ),
// //                       );
// //                     },
// //                   ),
// //               ],
// //             ),
// //           );
// //         },
// //       ),
// //     );
// //   }
// // }

// // // ====================================================
// // // REPORT CARD
// // // ====================================================

// // class _ReportCard extends StatelessWidget {
// //   final DamageReport report;

// //   final String Function(double)
// //       confidenceText;

// //   final Color Function(String)
// //       statusColor;

// //   final Color Function(String)
// //       priorityColor;

// //   final Color Function(String)
// //       predictionColor;

// //   final IconData Function(String)
// //       predictionIcon;

// //   final VoidCallback onTap;

// //   const _ReportCard({
// //     required this.report,
// //     required this.confidenceText,
// //     required this.statusColor,
// //     required this.priorityColor,
// //     required this.predictionColor,
// //     required this.predictionIcon,
// //     required this.onTap,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     final String address =
// //         report.address.trim().isEmpty
// //             ? 'Address not available'
// //             : report.address;

// //     return Material(
// //       color: Colors.white,
// //       borderRadius:
// //           BorderRadius.circular(18),
// //       child: InkWell(
// //         onTap: onTap,
// //         borderRadius:
// //             BorderRadius.circular(18),
// //         child: Container(
// //           padding: const EdgeInsets.all(17),
// //           decoration: BoxDecoration(
// //             borderRadius:
// //                 BorderRadius.circular(18),
// //             border: Border.all(
// //               color: AppTheme.border,
// //             ),
// //           ),
// //           child: Column(
// //             crossAxisAlignment:
// //                 CrossAxisAlignment.start,
// //             children: [
// //               Row(
// //                 crossAxisAlignment:
// //                     CrossAxisAlignment.start,
// //                 children: [
// //                   Container(
// //                     width: 48,
// //                     height: 48,
// //                     decoration: BoxDecoration(
// //                       color: predictionColor(
// //                         report.prediction,
// //                       ).withValues(alpha: 0.09),
// //                       borderRadius:
// //                           BorderRadius.circular(14),
// //                     ),
// //                     child: Icon(
// //                       predictionIcon(
// //                         report.prediction,
// //                       ),
// //                       color: predictionColor(
// //                         report.prediction,
// //                       ),
// //                     ),
// //                   ),

// //                   const SizedBox(width: 13),

// //                   Expanded(
// //                     child: Column(
// //                       crossAxisAlignment:
// //                           CrossAxisAlignment.start,
// //                       children: [
// //                         Text(
// //                           report.prediction,
// //                           style: const TextStyle(
// //                             color:
// //                                 AppTheme.textPrimary,
// //                             fontSize: 15,
// //                             fontWeight:
// //                                 FontWeight.w800,
// //                           ),
// //                         ),

// //                         const SizedBox(height: 4),

// //                         Text(
// //                           'Report #${report.id} • '
// //                           '${confidenceText(report.confidence)}',
// //                           style: const TextStyle(
// //                             color: AppTheme
// //                                 .textSecondary,
// //                             fontSize: 11,
// //                           ),
// //                         ),
// //                       ],
// //                     ),
// //                   ),

// //                   const Icon(
// //                     Icons.chevron_right_rounded,
// //                     color:
// //                         AppTheme.textSecondary,
// //                   ),
// //                 ],
// //               ),

// //               const SizedBox(height: 15),

// //               Wrap(
// //                 spacing: 8,
// //                 runSpacing: 8,
// //                 children: [
// //                   _SmallBadge(
// //                     text: report.priorityLevel,
// //                     color: priorityColor(
// //                       report.priorityLevel,
// //                     ),
// //                   ),
// //                   _SmallBadge(
// //                     text: report.status,
// //                     color: statusColor(
// //                       report.status,
// //                     ),
// //                   ),
// //                 ],
// //               ),

// //               const SizedBox(height: 13),

// //               Row(
// //                 crossAxisAlignment:
// //                     CrossAxisAlignment.start,
// //                 children: [
// //                   const Icon(
// //                     Icons.location_on_outlined,
// //                     color:
// //                         AppTheme.textSecondary,
// //                     size: 17,
// //                   ),

// //                   const SizedBox(width: 6),

// //                   Expanded(
// //                     child: Text(
// //                       address,
// //                       maxLines: 2,
// //                       overflow:
// //                           TextOverflow.ellipsis,
// //                       style: const TextStyle(
// //                         color: AppTheme
// //                             .textSecondary,
// //                         fontSize: 12,
// //                         height: 1.35,
// //                       ),
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }

// // // ====================================================
// // // SMALL BADGE
// // // ====================================================

// // class _SmallBadge extends StatelessWidget {
// //   final String text;
// //   final Color color;

// //   const _SmallBadge({
// //     required this.text,
// //     required this.color,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       padding: const EdgeInsets.symmetric(
// //         horizontal: 10,
// //         vertical: 6,
// //       ),
// //       decoration: BoxDecoration(
// //         color: color.withValues(
// //           alpha: 0.09,
// //         ),
// //         borderRadius:
// //             BorderRadius.circular(30),
// //       ),
// //       child: Text(
// //         text,
// //         style: TextStyle(
// //           color: color,
// //           fontSize: 10,
// //           fontWeight: FontWeight.w800,
// //         ),
// //       ),
// //     );
// //   }
// // }

// // // ====================================================
// // // SUMMARY
// // // ====================================================

// // class _ReportsSummary extends StatelessWidget {
// //   final int total;
// //   final int pending;
// //   final int resolved;

// //   const _ReportsSummary({
// //     required this.total,
// //     required this.pending,
// //     required this.resolved,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       padding: const EdgeInsets.all(18),
// //       decoration: BoxDecoration(
// //         color: AppTheme.primary,
// //         borderRadius:
// //             BorderRadius.circular(20),
// //       ),
// //       child: Row(
// //         children: [
// //           Expanded(
// //             child: _SummaryItem(
// //               value: total.toString(),
// //               label: 'Total',
// //             ),
// //           ),
// //           Container(
// //             width: 1,
// //             height: 42,
// //             color: Colors.white
// //                 .withValues(alpha: 0.18),
// //           ),
// //           Expanded(
// //             child: _SummaryItem(
// //               value: pending.toString(),
// //               label: 'Pending',
// //             ),
// //           ),
// //           Container(
// //             width: 1,
// //             height: 42,
// //             color: Colors.white
// //                 .withValues(alpha: 0.18),
// //           ),
// //           Expanded(
// //             child: _SummaryItem(
// //               value: resolved.toString(),
// //               label: 'Resolved',
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // class _SummaryItem extends StatelessWidget {
// //   final String value;
// //   final String label;

// //   const _SummaryItem({
// //     required this.value,
// //     required this.label,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return Column(
// //       children: [
// //         Text(
// //           value,
// //           style: const TextStyle(
// //             color: Colors.white,
// //             fontSize: 23,
// //             fontWeight: FontWeight.w900,
// //           ),
// //         ),
// //         const SizedBox(height: 3),
// //         Text(
// //           label,
// //           style: const TextStyle(
// //             color: Colors.white70,
// //             fontSize: 11,
// //           ),
// //         ),
// //       ],
// //     );
// //   }
// // }

// // // ====================================================
// // // DETAILS
// // // ====================================================

// // class _DetailsSection extends StatelessWidget {
// //   final String title;
// //   final List<Widget> children;

// //   const _DetailsSection({
// //     required this.title,
// //     required this.children,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       padding: const EdgeInsets.all(16),
// //       decoration: BoxDecoration(
// //         color: AppTheme.background,
// //         borderRadius:
// //             BorderRadius.circular(16),
// //         border: Border.all(
// //           color: AppTheme.border,
// //         ),
// //       ),
// //       child: Column(
// //         crossAxisAlignment:
// //             CrossAxisAlignment.start,
// //         children: [
// //           Text(
// //             title,
// //             style: const TextStyle(
// //               color: AppTheme.textPrimary,
// //               fontSize: 14,
// //               fontWeight: FontWeight.w800,
// //             ),
// //           ),
// //           const SizedBox(height: 12),
// //           ...children,
// //         ],
// //       ),
// //     );
// //   }
// // }

// // class _DetailsRow extends StatelessWidget {
// //   final String label;
// //   final String value;

// //   const _DetailsRow({
// //     required this.label,
// //     required this.value,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return Padding(
// //       padding:
// //           const EdgeInsets.only(
// //         bottom: 10,
// //       ),
// //       child: Row(
// //         crossAxisAlignment:
// //             CrossAxisAlignment.start,
// //         children: [
// //           SizedBox(
// //             width: 125,
// //             child: Text(
// //               label,
// //               style: const TextStyle(
// //                 color: AppTheme
// //                     .textSecondary,
// //                 fontSize: 12,
// //               ),
// //             ),
// //           ),
// //           Expanded(
// //             child: Text(
// //               value,
// //               textAlign: TextAlign.right,
// //               style: const TextStyle(
// //                 color: AppTheme.textPrimary,
// //                 fontSize: 12,
// //                 fontWeight: FontWeight.w700,
// //               ),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // // ====================================================
// // // EMPTY STATE
// // // ====================================================

// // class _EmptyState extends StatelessWidget {
// //   const _EmptyState();

// //   @override
// //   Widget build(BuildContext context) {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(
// //         horizontal: 30,
// //       ),
// //       child: Column(
// //         children: [
// //           Container(
// //             width: 78,
// //             height: 78,
// //             decoration: BoxDecoration(
// //               color: AppTheme.accent
// //                   .withValues(alpha: 0.08),
// //               borderRadius:
// //                   BorderRadius.circular(24),
// //             ),
// //             child: const Icon(
// //               Icons.description_outlined,
// //               color: AppTheme.accent,
// //               size: 38,
// //             ),
// //           ),
// //           const SizedBox(height: 18),
// //           const Text(
// //             'No reports yet',
// //             style: TextStyle(
// //               color: AppTheme.textPrimary,
// //               fontSize: 18,
// //               fontWeight: FontWeight.w800,
// //             ),
// //           ),
// //           const SizedBox(height: 6),
// //           const Text(
// //             'Damage reports submitted from your account will appear here.',
// //             textAlign: TextAlign.center,
// //             style: TextStyle(
// //               color: AppTheme.textSecondary,
// //               fontSize: 12,
// //               height: 1.4,
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // // ====================================================
// // // ERROR STATE
// // // ====================================================

// // class _ErrorState extends StatelessWidget {
// //   final String message;
// //   final VoidCallback onRetry;

// //   const _ErrorState({
// //     required this.message,
// //     required this.onRetry,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return Center(
// //       child: SingleChildScrollView(
// //         padding: const EdgeInsets.all(28),
// //         child: Column(
// //           children: [
// //             const Icon(
// //               Icons.error_outline_rounded,
// //               color: AppTheme.danger,
// //               size: 48,
// //             ),
// //             const SizedBox(height: 14),
// //             const Text(
// //               'Unable to load reports',
// //               style: TextStyle(
// //                 color: AppTheme.textPrimary,
// //                 fontSize: 17,
// //                 fontWeight: FontWeight.w800,
// //               ),
// //             ),
// //             const SizedBox(height: 7),
// //             Text(
// //               message,
// //               textAlign: TextAlign.center,
// //               style: const TextStyle(
// //                 color: AppTheme.textSecondary,
// //                 fontSize: 12,
// //               ),
// //             ),
// //             const SizedBox(height: 18),
// //             ElevatedButton.icon(
// //               onPressed: onRetry,
// //               icon: const Icon(
// //                 Icons.refresh_rounded,
// //               ),
// //               label: const Text(
// //                 'Try Again',
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }





// import 'package:flutter/material.dart';

// import '../models/report.dart';
// import '../services/api_service.dart';
// import '../theme/app_theme.dart';

// class MyReportsScreen extends StatefulWidget {
//   const MyReportsScreen({super.key});

//   @override
//   State<MyReportsScreen> createState() =>
//       _MyReportsScreenState();
// }

// class _MyReportsScreenState extends State<MyReportsScreen> {
//   late Future<List<DamageReport>> _reportsFuture;

//   String _selectedFilter = 'All';

//   final List<String> _filters = const [
//     'All',
//     'Pending',
//     'Under Review',
//     'Resolved',
//   ];

//   @override
//   void initState() {
//     super.initState();
//     _loadReports();
//   }

//   // ==================================================
//   // LOAD REPORTS
//   // ==================================================

//   void _loadReports() {
//     _reportsFuture = ApiService.getMyReports();
//   }

//   Future<void> _refreshReports() async {
//     setState(() {
//       _loadReports();
//     });

//     await _reportsFuture;
//   }

//   // ==================================================
//   // FILTER
//   // ==================================================

//   List<DamageReport> _filterReports(
//     List<DamageReport> reports,
//   ) {
//     if (_selectedFilter == 'All') {
//       return reports;
//     }

//     return reports
//         .where(
//           (report) =>
//               report.status == _selectedFilter,
//         )
//         .toList();
//   }

//   // ==================================================
//   // COLORS / ICONS
//   // ==================================================

//   Color _statusColor(String status) {
//     switch (status.toLowerCase()) {
//       case 'resolved':
//         return AppTheme.success;

//       case 'under review':
//         return AppTheme.accent;

//       case 'pending':
//         return AppTheme.warning;

//       default:
//         return AppTheme.textSecondary;
//     }
//   }

//   Color _priorityColor(String priority) {
//     switch (priority.toLowerCase()) {
//       case 'high':
//         return AppTheme.danger;

//       case 'medium':
//         return AppTheme.warning;

//       case 'low':
//       case 'normal':
//         return AppTheme.success;

//       default:
//         return AppTheme.textSecondary;
//     }
//   }

//   Color _predictionColor(String prediction) {
//     if (prediction
//         .toLowerCase()
//         .contains('no crack')) {
//       return AppTheme.success;
//     }

//     return AppTheme.danger;
//   }

//   IconData _predictionIcon(String prediction) {
//     if (prediction
//         .toLowerCase()
//         .contains('no crack')) {
//       return Icons.verified_outlined;
//     }

//     return Icons.warning_amber_rounded;
//   }

//   String _confidenceText(double confidence) {
//     if (confidence <= 1.0) {
//       return '${(confidence * 100).toStringAsFixed(1)}%';
//     }

//     return '${confidence.toStringAsFixed(1)}%';
//   }

//   Future<void> _reportAgain(
//   DamageReport report,
// ) async {
//   final bool? confirmed =
//       await showDialog<bool>(
//     context: context,
//     builder: (dialogContext) {
//       return AlertDialog(
//         title: const Text(
//           'Report Damage Again?',
//         ),
//         content: Text(
//           'Confirm that the damage in Report #${report.id} '
//           'is still present.\n\n'
//           'This will increase the report frequency and '
//           'recalculate its priority. No new report will '
//           'be created.',
//         ),
//         actions: [
//           TextButton(
//             onPressed: () {
//               Navigator.pop(
//                 dialogContext,
//                 false,
//               );
//             },
//             child: const Text('Cancel'),
//           ),
//           ElevatedButton(
//             onPressed: () {
//               Navigator.pop(
//                 dialogContext,
//                 true,
//               );
//             },
//             child: const Text('Confirm'),
//           ),
//         ],
//       );
//     },
//   );

//   if (confirmed != true) {
//     return;
//   }

//   // Close current report details sheet.
//   if (mounted) {
//     Navigator.pop(context);
//   }

//   // Show loading dialog.
//   showDialog(
//     context: context,
//     barrierDismissible: false,
//     builder: (_) {
//       return const PopScope(
//         canPop: false,
//         child: AlertDialog(
//           content: Row(
//             children: [
//               SizedBox(
//                 width: 24,
//                 height: 24,
//                 child:
//                     CircularProgressIndicator(
//                   strokeWidth: 2.5,
//                 ),
//               ),
//               SizedBox(width: 18),
//               Expanded(
//                 child: Text(
//                   'Updating report...',
//                 ),
//               ),
//             ],
//           ),
//         ),
//       );
//     },
//   );

//   try {
//     await ApiService.reportAgain(
//       report.id,
//     );

//     if (!mounted) {
//       return;
//     }

//     // Close loading dialog.
//     Navigator.pop(context);

//     // Reload reports from backend.
//     final updatedReports =
//         await ApiService.getMyReports();

//     if (!mounted) {
//       return;
//     }

//     DamageReport? updatedReport;

//     for (final item in updatedReports) {
//       if (item.id == report.id) {
//         updatedReport = item;
//         break;
//       }
//     }

//     setState(() {
//       _reportsFuture =
//           Future.value(updatedReports);
//     });

//     ScaffoldMessenger.of(context)
//         .showSnackBar(
//       const SnackBar(
//         content: Text(
//           'Report frequency updated successfully.',
//         ),
//       ),
//     );

//     // Reopen SAME report with fresh values.
//     if (updatedReport != null) {
//       _showReportDetails(
//         updatedReport,
//       );
//     }
//   } catch (e) {
//     if (!mounted) {
//       return;
//     }

//     // Close loading dialog.
//     Navigator.pop(context);

//     ScaffoldMessenger.of(context)
//         .showSnackBar(
//       SnackBar(
//         content: Text(
//           e.toString().replaceFirst(
//                 'Exception: ',
//                 '',
//               ),
//         ),
//       ),
//     );
//   }
// }

//   // ==================================================
//   // REPORT DETAILS
//   // ==================================================

//   void _showReportDetails(
//     DamageReport report,
//   ) {
//     final timelineFuture =
//         ApiService.getReportTimeline(report.id);

//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       backgroundColor: Colors.transparent,
//       builder: (context) {
//         return DraggableScrollableSheet(
//           initialChildSize: 0.78,
//           minChildSize: 0.50,
//           maxChildSize: 0.94,
//           builder: (
//             context,
//             scrollController,
//           ) {
//             return Container(
//               decoration: const BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.vertical(
//                   top: Radius.circular(26),
//                 ),
//               ),
//               child: ListView(
//                 controller: scrollController,
//                 padding: const EdgeInsets.fromLTRB(
//                   20,
//                   12,
//                   20,
//                   32,
//                 ),
//                 children: [
//                   Center(
//                     child: Container(
//                       width: 44,
//                       height: 5,
//                       decoration: BoxDecoration(
//                         color: AppTheme.border,
//                         borderRadius:
//                             BorderRadius.circular(20),
//                       ),
//                     ),
//                   ),

//                   const SizedBox(height: 20),

//                   Row(
//                     children: [
//                       Container(
//                         width: 52,
//                         height: 52,
//                         decoration: BoxDecoration(
//                           color: _predictionColor(
//                             report.prediction,
//                           ).withValues(alpha: 0.09),
//                           borderRadius:
//                               BorderRadius.circular(15),
//                         ),
//                         child: Icon(
//                           _predictionIcon(
//                             report.prediction,
//                           ),
//                           color: _predictionColor(
//                             report.prediction,
//                           ),
//                           size: 26,
//                         ),
//                       ),

//                       const SizedBox(width: 14),

//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment:
//                               CrossAxisAlignment.start,
//                           children: [
//                             const Text(
//                               'Damage Report',
//                               style: TextStyle(
//                                 color:
//                                     AppTheme.textPrimary,
//                                 fontSize: 20,
//                                 fontWeight:
//                                     FontWeight.w800,
//                               ),
//                             ),
//                             const SizedBox(height: 3),
//                             Text(
//                               'Report #${report.id}',
//                               style: const TextStyle(
//                                 color:
//                                     AppTheme.textSecondary,
//                                 fontSize: 12,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),

//                       IconButton(
//                         onPressed: () {
//                           Navigator.pop(context);
//                         },
//                         icon: const Icon(
//                           Icons.close_rounded,
//                         ),
//                       ),
//                     ],
//                   ),

//                   const SizedBox(height: 24),

//                   _DetailsSection(
//                     title: 'AI Assessment',
//                     children: [
//                       _DetailsRow(
//                         label: 'Prediction',
//                         value: report.prediction,
//                       ),
//                       _DetailsRow(
//                         label: 'Confidence',
//                         value: _confidenceText(
//                           report.confidence,
//                         ),
//                       ),
//                       _DetailsRow(
//                         label: 'Priority',
//                         value: report.priorityLevel,
//                       ),
//                       _DetailsRow(
//                         label: 'Priority Score',
//                         value: report.priorityScore
//                             .toStringAsFixed(2),
//                       ),
//                     ],
//                   ),

//                   const SizedBox(height: 16),

//                   _ReportTimelineSection(
//                     timelineFuture: timelineFuture,
//                     fallbackStatus: report.status,
//                   ),

//                   const SizedBox(height: 16),

//                   _DetailsSection(
//                     title: 'Property',
//                     children: [
//                       _DetailsRow(
//                         label: 'Address',
//                         value: report.address.isEmpty
//                             ? 'Not available'
//                             : report.address,
//                       ),
//                       _DetailsRow(
//                         label: 'Building Type',
//                         value: report.buildingType,
//                       ),
//                       _DetailsRow(
//                         label: 'Sensitivity',
//                         value:
//                             report.locationSensitivity,
//                       ),
//                     ],
//                   ),

//                   const SizedBox(height: 16),

//                   _DetailsSection(
//                     title: 'Damage Information',
//                     children: [
//                       _DetailsRow(
//                         label: 'Observed Condition',
//                         value:
//                             report.observedCondition,
//                       ),
//                       _DetailsRow(
//                         label: 'Report Frequency',
//                         value: report.reportFrequency
//                             .toString(),
//                       ),
//                     ],
//                   ),

//                   const SizedBox(height: 16),

//                   _DetailsSection(
//                     title: 'Location',
//                     children: [
//                       _DetailsRow(
//                         label: 'Latitude',
//                         value: report.latitude
//                             .toStringAsFixed(6),
//                       ),
//                       _DetailsRow(
//                         label: 'Longitude',
//                         value: report.longitude
//                             .toStringAsFixed(6),
//                       ),
//                     ],
//                   ),

//               if (report.createdAt != null &&
//     report.createdAt!
//         .trim()
//         .isNotEmpty) ...[
//   const SizedBox(height: 16),
//   _DetailsSection(
//     title: 'Submission',
//     children: [
//       _DetailsRow(
//         label: 'Created At',
//         value: report.createdAt!,
//       ),
//     ],
//   ),
// ],

// // ==================================================
// // REPORT SAME DAMAGE AGAIN
// // ==================================================

// const SizedBox(height: 20),

// SizedBox(
//   width: double.infinity,
//   height: 54,
//   child: ElevatedButton.icon(
//     onPressed: () {
//       _reportAgain(report);
//     },
//     icon: const Icon(
//       Icons.repeat_rounded,
//     ),
//     label: const Text(
//       'Report This Damage Again',
//     ),
//   ),
// ),

// const SizedBox(height: 12),



//                   Container(
//                     padding: const EdgeInsets.all(14),
//                     decoration: BoxDecoration(
//                       color: AppTheme.accent
//                           .withValues(alpha: 0.06),
//                       borderRadius:
//                           BorderRadius.circular(14),
//                     ),
//                     child: const Row(
//                       crossAxisAlignment:
//                           CrossAxisAlignment.start,
//                       children: [
//                         Icon(
//                           Icons.info_outline_rounded,
//                           color: AppTheme.accent,
//                           size: 20,
//                         ),
//                         SizedBox(width: 10),
//                         Expanded(
//                           child: Text(
//                             'Report status is managed by the administrator. You can track updates from this screen.',
//                             style: TextStyle(
//                               color: AppTheme
//                                   .textSecondary,
//                               fontSize: 12,
//                               height: 1.4,
//                             ),
//                           ),
//                         ),
//                       ],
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
//   // UI
//   // ==================================================

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppTheme.background,

//       appBar: AppBar(
//         title: const Text('My Reports'),
//       ),

//       body: FutureBuilder<List<DamageReport>>(
//         future: _reportsFuture,
//         builder: (
//           context,
//           snapshot,
//         ) {
//           // ============================================
//           // LOADING
//           // ============================================

//           if (snapshot.connectionState ==
//               ConnectionState.waiting) {
//             return const Center(
//               child: CircularProgressIndicator(),
//             );
//           }

//           // ============================================
//           // ERROR
//           // ============================================

//           if (snapshot.hasError) {
//             return _ErrorState(
//               message: snapshot.error
//                   .toString()
//                   .replaceFirst(
//                     'Exception: ',
//                     '',
//                   ),
//               onRetry: () {
//                 setState(() {
//                   _loadReports();
//                 });
//               },
//             );
//           }

//           final reports =
//               snapshot.data ?? <DamageReport>[];

//           // ============================================
//           // EMPTY
//           // ============================================

//           if (reports.isEmpty) {
//             return RefreshIndicator(
//               onRefresh: _refreshReports,
//               child: ListView(
//                 physics:
//                     const AlwaysScrollableScrollPhysics(),
//                 children: const [
//                   SizedBox(height: 150),
//                   _EmptyState(),
//                 ],
//               ),
//             );
//           }

//           final filteredReports =
//               _filterReports(reports);

//           final pendingCount = reports
//               .where(
//                 (report) =>
//                     report.status == 'Pending',
//               )
//               .length;

//           final resolvedCount = reports
//               .where(
//                 (report) =>
//                     report.status == 'Resolved',
//               )
//               .length;

//           return RefreshIndicator(
//             onRefresh: _refreshReports,
//             child: ListView(
//               physics:
//                   const AlwaysScrollableScrollPhysics(),
//               padding: const EdgeInsets.fromLTRB(
//                 18,
//                 18,
//                 18,
//                 32,
//               ),
//               children: [
//                 // ======================================
//                 // SUMMARY
//                 // ======================================

//                 _ReportsSummary(
//                   total: reports.length,
//                   pending: pendingCount,
//                   resolved: resolvedCount,
//                 ),

//                 const SizedBox(height: 24),

//                 const Text(
//                   'Your Submissions',
//                   style: TextStyle(
//                     color: AppTheme.textPrimary,
//                     fontSize: 17,
//                     fontWeight: FontWeight.w800,
//                   ),
//                 ),

//                 const SizedBox(height: 4),

//                 const Text(
//                   'Only reports submitted from your account are shown here.',
//                   style: TextStyle(
//                     color: AppTheme.textSecondary,
//                     fontSize: 12,
//                   ),
//                 ),

//                 const SizedBox(height: 16),

//                 // ======================================
//                 // FILTERS
//                 // ======================================

//                 SingleChildScrollView(
//                   scrollDirection:
//                       Axis.horizontal,
//                   child: Row(
//                     children: _filters.map(
//                       (filter) {
//                         final selected =
//                             _selectedFilter ==
//                                 filter;

//                         return Padding(
//                           padding:
//                               const EdgeInsets.only(
//                             right: 8,
//                           ),
//                           child: ChoiceChip(
//                             label: Text(filter),
//                             selected: selected,
//                             onSelected: (_) {
//                               setState(() {
//                                 _selectedFilter =
//                                     filter;
//                               });
//                             },
//                           ),
//                         );
//                       },
//                     ).toList(),
//                   ),
//                 ),

//                 const SizedBox(height: 18),

//                 if (filteredReports.isEmpty)
//                   Container(
//                     padding:
//                         const EdgeInsets.all(24),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius:
//                           BorderRadius.circular(18),
//                       border: Border.all(
//                         color: AppTheme.border,
//                       ),
//                     ),
//                     child: const Column(
//                       children: [
//                         Icon(
//                           Icons
//                               .filter_alt_off_outlined,
//                           size: 38,
//                           color:
//                               AppTheme.textSecondary,
//                         ),
//                         SizedBox(height: 10),
//                         Text(
//                           'No reports match this filter.',
//                           textAlign:
//                               TextAlign.center,
//                           style: TextStyle(
//                             color: AppTheme
//                                 .textSecondary,
//                           ),
//                         ),
//                       ],
//                     ),
//                   )
//                 else
//                   ...filteredReports.map(
//                     (report) {
//                       return Padding(
//                         padding:
//                             const EdgeInsets.only(
//                           bottom: 12,
//                         ),
//                         child: _ReportCard(
//                           report: report,
//                           confidenceText:
//                               _confidenceText,
//                           statusColor:
//                               _statusColor,
//                           priorityColor:
//                               _priorityColor,
//                           predictionColor:
//                               _predictionColor,
//                           predictionIcon:
//                               _predictionIcon,
//                           onTap: () {
//                             _showReportDetails(
//                               report,
//                             );
//                           },
//                         ),
//                       );
//                     },
//                   ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

// // ====================================================
// // REPORT CARD
// // ====================================================

// class _ReportCard extends StatelessWidget {
//   final DamageReport report;

//   final String Function(double)
//       confidenceText;

//   final Color Function(String)
//       statusColor;

//   final Color Function(String)
//       priorityColor;

//   final Color Function(String)
//       predictionColor;

//   final IconData Function(String)
//       predictionIcon;

//   final VoidCallback onTap;

//   const _ReportCard({
//     required this.report,
//     required this.confidenceText,
//     required this.statusColor,
//     required this.priorityColor,
//     required this.predictionColor,
//     required this.predictionIcon,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final String address =
//         report.address.trim().isEmpty
//             ? 'Address not available'
//             : report.address;

//     return Material(
//       color: Colors.white,
//       borderRadius:
//           BorderRadius.circular(18),
//       child: InkWell(
//         onTap: onTap,
//         borderRadius:
//             BorderRadius.circular(18),
//         child: Container(
//           padding: const EdgeInsets.all(17),
//           decoration: BoxDecoration(
//             borderRadius:
//                 BorderRadius.circular(18),
//             border: Border.all(
//               color: AppTheme.border,
//             ),
//           ),
//           child: Column(
//             crossAxisAlignment:
//                 CrossAxisAlignment.start,
//             children: [
//               Row(
//                 crossAxisAlignment:
//                     CrossAxisAlignment.start,
//                 children: [
//                   Container(
//                     width: 48,
//                     height: 48,
//                     decoration: BoxDecoration(
//                       color: predictionColor(
//                         report.prediction,
//                       ).withValues(alpha: 0.09),
//                       borderRadius:
//                           BorderRadius.circular(14),
//                     ),
//                     child: Icon(
//                       predictionIcon(
//                         report.prediction,
//                       ),
//                       color: predictionColor(
//                         report.prediction,
//                       ),
//                     ),
//                   ),

//                   const SizedBox(width: 13),

//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment:
//                           CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           report.prediction,
//                           style: const TextStyle(
//                             color:
//                                 AppTheme.textPrimary,
//                             fontSize: 15,
//                             fontWeight:
//                                 FontWeight.w800,
//                           ),
//                         ),

//                         const SizedBox(height: 4),

//                         Text(
//                           'Report #${report.id} • '
//                           '${confidenceText(report.confidence)}',
//                           style: const TextStyle(
//                             color: AppTheme
//                                 .textSecondary,
//                             fontSize: 11,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),

//                   const Icon(
//                     Icons.chevron_right_rounded,
//                     color:
//                         AppTheme.textSecondary,
//                   ),
//                 ],
//               ),

//               const SizedBox(height: 15),

//               Wrap(
//                 spacing: 8,
//                 runSpacing: 8,
//                 children: [
//                   _SmallBadge(
//                     text: report.priorityLevel,
//                     color: priorityColor(
//                       report.priorityLevel,
//                     ),
//                   ),
//                   _SmallBadge(
//                     text: report.status,
//                     color: statusColor(
//                       report.status,
//                     ),
//                   ),
//                 ],
//               ),

//               const SizedBox(height: 13),

//               Row(
//                 crossAxisAlignment:
//                     CrossAxisAlignment.start,
//                 children: [
//                   const Icon(
//                     Icons.location_on_outlined,
//                     color:
//                         AppTheme.textSecondary,
//                     size: 17,
//                   ),

//                   const SizedBox(width: 6),

//                   Expanded(
//                     child: Text(
//                       address,
//                       maxLines: 2,
//                       overflow:
//                           TextOverflow.ellipsis,
//                       style: const TextStyle(
//                         color: AppTheme
//                             .textSecondary,
//                         fontSize: 12,
//                         height: 1.35,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// // ====================================================
// // SMALL BADGE
// // ====================================================

// class _SmallBadge extends StatelessWidget {
//   final String text;
//   final Color color;

//   const _SmallBadge({
//     required this.text,
//     required this.color,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(
//         horizontal: 10,
//         vertical: 6,
//       ),
//       decoration: BoxDecoration(
//         color: color.withValues(
//           alpha: 0.09,
//         ),
//         borderRadius:
//             BorderRadius.circular(30),
//       ),
//       child: Text(
//         text,
//         style: TextStyle(
//           color: color,
//           fontSize: 10,
//           fontWeight: FontWeight.w800,
//         ),
//       ),
//     );
//   }
// }

// // ====================================================
// // SUMMARY
// // ====================================================

// class _ReportsSummary extends StatelessWidget {
//   final int total;
//   final int pending;
//   final int resolved;

//   const _ReportsSummary({
//     required this.total,
//     required this.pending,
//     required this.resolved,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(18),
//       decoration: BoxDecoration(
//         color: AppTheme.primary,
//         borderRadius:
//             BorderRadius.circular(20),
//       ),
//       child: Row(
//         children: [
//           Expanded(
//             child: _SummaryItem(
//               value: total.toString(),
//               label: 'Total',
//             ),
//           ),
//           Container(
//             width: 1,
//             height: 42,
//             color: Colors.white
//                 .withValues(alpha: 0.18),
//           ),
//           Expanded(
//             child: _SummaryItem(
//               value: pending.toString(),
//               label: 'Pending',
//             ),
//           ),
//           Container(
//             width: 1,
//             height: 42,
//             color: Colors.white
//                 .withValues(alpha: 0.18),
//           ),
//           Expanded(
//             child: _SummaryItem(
//               value: resolved.toString(),
//               label: 'Resolved',
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _SummaryItem extends StatelessWidget {
//   final String value;
//   final String label;

//   const _SummaryItem({
//     required this.value,
//     required this.label,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Text(
//           value,
//           style: const TextStyle(
//             color: Colors.white,
//             fontSize: 23,
//             fontWeight: FontWeight.w900,
//           ),
//         ),
//         const SizedBox(height: 3),
//         Text(
//           label,
//           style: const TextStyle(
//             color: Colors.white70,
//             fontSize: 11,
//           ),
//         ),
//       ],
//     );
//   }
// }

// // ====================================================
// // DETAILS
// // ====================================================

// class _DetailsSection extends StatelessWidget {
//   final String title;
//   final List<Widget> children;

//   const _DetailsSection({
//     required this.title,
//     required this.children,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: AppTheme.background,
//         borderRadius:
//             BorderRadius.circular(16),
//         border: Border.all(
//           color: AppTheme.border,
//         ),
//       ),
//       child: Column(
//         crossAxisAlignment:
//             CrossAxisAlignment.start,
//         children: [
//           Text(
//             title,
//             style: const TextStyle(
//               color: AppTheme.textPrimary,
//               fontSize: 14,
//               fontWeight: FontWeight.w800,
//             ),
//           ),
//           const SizedBox(height: 12),
//           ...children,
//         ],
//       ),
//     );
//   }
// }

// class _DetailsRow extends StatelessWidget {
//   final String label;
//   final String value;

//   const _DetailsRow({
//     required this.label,
//     required this.value,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding:
//           const EdgeInsets.only(
//         bottom: 10,
//       ),
//       child: Row(
//         crossAxisAlignment:
//             CrossAxisAlignment.start,
//         children: [
//           SizedBox(
//             width: 125,
//             child: Text(
//               label,
//               style: const TextStyle(
//                 color: AppTheme
//                     .textSecondary,
//                 fontSize: 12,
//               ),
//             ),
//           ),
//           Expanded(
//             child: Text(
//               value,
//               textAlign: TextAlign.right,
//               style: const TextStyle(
//                 color: AppTheme.textPrimary,
//                 fontSize: 12,
//                 fontWeight: FontWeight.w700,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ====================================================
// // REPORT STATUS TIMELINE
// // ====================================================

// class _ReportTimelineSection extends StatelessWidget {
//   final Future<Map<String, dynamic>> timelineFuture;
//   final String fallbackStatus;

//   const _ReportTimelineSection({
//     required this.timelineFuture,
//     required this.fallbackStatus,
//   });

//   static const List<String> _backendStatuses = [
//     'Pending',
//     'Under Review',
//     'Resolved',
//   ];

//   static const List<String> _labels = [
//     'Submitted',
//     'Under Review',
//     'Resolved',
//   ];

//   int _statusIndex(String status) {
//     final normalized = status.trim().toLowerCase();
//     if (normalized == 'resolved') return 2;
//     if (normalized == 'under review') return 1;
//     return 0;
//   }

//   String? _dateForStatus(
//     List<Map<String, dynamic>> timeline,
//     String status,
//   ) {
//     for (final item in timeline) {
//       if ((item['status'] ?? '').toString().toLowerCase() ==
//           status.toLowerCase()) {
//         final raw = (item['changed_at'] ?? '').toString().trim();
//         if (raw.isNotEmpty) return _formatDate(raw);
//       }
//     }
//     return null;
//   }

//   String _formatDate(String raw) {
//     try {
//       final value = DateTime.parse(raw);
//       const months = [
//         'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
//         'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
//       ];
//       return '${months[value.month - 1]} ${value.day}, ${value.year}';
//     } catch (_) {
//       return raw;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return _DetailsSection(
//       title: 'Report Status',
//       children: [
//         FutureBuilder<Map<String, dynamic>>(
//           future: timelineFuture,
//           builder: (context, snapshot) {
//             if (snapshot.connectionState == ConnectionState.waiting) {
//               return const Padding(
//                 padding: EdgeInsets.symmetric(vertical: 12),
//                 child: Center(
//                   child: SizedBox(
//                     width: 24,
//                     height: 24,
//                     child: CircularProgressIndicator(strokeWidth: 2.5),
//                   ),
//                 ),
//               );
//             }

//             if (snapshot.hasError) {
//               return Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   _DetailsRow(
//                     label: 'Status',
//                     value: fallbackStatus,
//                   ),
//                   const SizedBox(height: 4),
//                   const Text(
//                     'Timeline could not be loaded. Pull down on My Reports and try again.',
//                     style: TextStyle(
//                       color: AppTheme.textSecondary,
//                       fontSize: 11,
//                       height: 1.4,
//                     ),
//                   ),
//                 ],
//               );
//             }

//             final data = snapshot.data ?? <String, dynamic>{};
//             final currentStatus =
//                 (data['current_status'] ?? fallbackStatus).toString();
//             final rawTimeline = data['timeline'];
//             final timeline = <Map<String, dynamic>>[];

//             if (rawTimeline is List) {
//               for (final item in rawTimeline) {
//                 if (item is Map) {
//                   timeline.add(Map<String, dynamic>.from(item));
//                 }
//               }
//             }

//             final currentIndex = _statusIndex(currentStatus);

//             return Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 for (int i = 0; i < _labels.length; i++)
//                   _TimelineStep(
//                     label: _labels[i],
//                     date: _dateForStatus(timeline, _backendStatuses[i]),
//                     completed: i <= currentIndex,
//                     isCurrent: i == currentIndex,
//                     showConnector: i < _labels.length - 1,
//                   ),
//                 const SizedBox(height: 4),
//                 Container(
//                   width: double.infinity,
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 12,
//                     vertical: 10,
//                   ),
//                   decoration: BoxDecoration(
//                     color: AppTheme.accent.withValues(alpha: 0.06),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Row(
//                     children: [
//                       const Text(
//                         'Current Status',
//                         style: TextStyle(
//                           color: AppTheme.textSecondary,
//                           fontSize: 12,
//                         ),
//                       ),
//                       const Spacer(),
//                       Text(
//                         currentStatus,
//                         style: const TextStyle(
//                           color: AppTheme.textPrimary,
//                           fontSize: 12,
//                           fontWeight: FontWeight.w800,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             );
//           },
//         ),
//       ],
//     );
//   }
// }

// class _TimelineStep extends StatelessWidget {
//   final String label;
//   final String? date;
//   final bool completed;
//   final bool isCurrent;
//   final bool showConnector;

//   const _TimelineStep({
//     required this.label,
//     required this.date,
//     required this.completed,
//     required this.isCurrent,
//     required this.showConnector,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final circleColor = completed
//         ? AppTheme.success
//         : AppTheme.border;

//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         SizedBox(
//           width: 30,
//           child: Column(
//             children: [
//               Container(
//                 width: 24,
//                 height: 24,
//                 decoration: BoxDecoration(
//                   color: completed ? circleColor : Colors.transparent,
//                   shape: BoxShape.circle,
//                   border: Border.all(
//                     color: circleColor,
//                     width: 2,
//                   ),
//                 ),
//                 child: completed
//                     ? const Icon(
//                         Icons.check_rounded,
//                         size: 15,
//                         color: Colors.white,
//                       )
//                     : null,
//               ),
//               if (showConnector)
//                 Container(
//                   width: 2,
//                   height: 34,
//                   color: completed
//                       ? AppTheme.success.withValues(alpha: 0.45)
//                       : AppTheme.border,
//                 ),
//             ],
//           ),
//         ),
//         const SizedBox(width: 10),
//         Expanded(
//           child: Padding(
//             padding: EdgeInsets.only(
//               top: 2,
//               bottom: showConnector ? 12 : 8,
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Row(
//                   children: [
//                     Expanded(
//                       child: Text(
//                         label,
//                         style: TextStyle(
//                           color: completed
//                               ? AppTheme.textPrimary
//                               : AppTheme.textSecondary,
//                           fontSize: 13,
//                           fontWeight: FontWeight.w800,
//                         ),
//                       ),
//                     ),
//                     if (isCurrent)
//                       Container(
//                         padding: const EdgeInsets.symmetric(
//                           horizontal: 8,
//                           vertical: 3,
//                         ),
//                         decoration: BoxDecoration(
//                           color: AppTheme.accent.withValues(alpha: 0.10),
//                           borderRadius: BorderRadius.circular(20),
//                         ),
//                         child: const Text(
//                           'Current',
//                           style: TextStyle(
//                             color: AppTheme.accent,
//                             fontSize: 9,
//                             fontWeight: FontWeight.w800,
//                           ),
//                         ),
//                       ),
//                   ],
//                 ),
//                 const SizedBox(height: 3),
//                 Text(
//                   date ?? (completed ? 'Completed' : 'Waiting'),
//                   style: const TextStyle(
//                     color: AppTheme.textSecondary,
//                     fontSize: 10,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }

// // ====================================================
// // EMPTY STATE
// // ====================================================

// class _EmptyState extends StatelessWidget {
//   const _EmptyState();

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(
//         horizontal: 30,
//       ),
//       child: Column(
//         children: [
//           Container(
//             width: 78,
//             height: 78,
//             decoration: BoxDecoration(
//               color: AppTheme.accent
//                   .withValues(alpha: 0.08),
//               borderRadius:
//                   BorderRadius.circular(24),
//             ),
//             child: const Icon(
//               Icons.description_outlined,
//               color: AppTheme.accent,
//               size: 38,
//             ),
//           ),
//           const SizedBox(height: 18),
//           const Text(
//             'No reports yet',
//             style: TextStyle(
//               color: AppTheme.textPrimary,
//               fontSize: 18,
//               fontWeight: FontWeight.w800,
//             ),
//           ),
//           const SizedBox(height: 6),
//           const Text(
//             'Damage reports submitted from your account will appear here.',
//             textAlign: TextAlign.center,
//             style: TextStyle(
//               color: AppTheme.textSecondary,
//               fontSize: 12,
//               height: 1.4,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ====================================================
// // ERROR STATE
// // ====================================================

// class _ErrorState extends StatelessWidget {
//   final String message;
//   final VoidCallback onRetry;

//   const _ErrorState({
//     required this.message,
//     required this.onRetry,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: SingleChildScrollView(
//         padding: const EdgeInsets.all(28),
//         child: Column(
//           children: [
//             const Icon(
//               Icons.error_outline_rounded,
//               color: AppTheme.danger,
//               size: 48,
//             ),
//             const SizedBox(height: 14),
//             const Text(
//               'Unable to load reports',
//               style: TextStyle(
//                 color: AppTheme.textPrimary,
//                 fontSize: 17,
//                 fontWeight: FontWeight.w800,
//               ),
//             ),
//             const SizedBox(height: 7),
//             Text(
//               message,
//               textAlign: TextAlign.center,
//               style: const TextStyle(
//                 color: AppTheme.textSecondary,
//                 fontSize: 12,
//               ),
//             ),
//             const SizedBox(height: 18),
//             ElevatedButton.icon(
//               onPressed: onRetry,
//               icon: const Icon(
//                 Icons.refresh_rounded,
//               ),
//               label: const Text(
//                 'Try Again',
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

import '../models/report.dart';
import '../services/api_service.dart';
import '../theme/app_theme.dart';


const Color _navy = Color(0xFF0B2545);
const Color _deepNavy = Color(0xFF071E3D);
const Color _blue = Color(0xFF155E8A);
const Color _teal = Color(0xFF0EA5A4);
const Color _pageBg = Color(0xFFF4F7FB);
const Color _muted = Color(0xFF64748B);
const Color _softBorder = Color(0xFFE2E8F0);

class MyReportsScreen extends StatefulWidget {
  const MyReportsScreen({super.key});

  @override
  State<MyReportsScreen> createState() =>
      _MyReportsScreenState();
}

class _MyReportsScreenState extends State<MyReportsScreen> {
  late Future<List<DamageReport>> _reportsFuture;

  String _selectedFilter = 'All';

  final List<String> _filters = const [
    'All',
    'Pending',
    'Under Review',
    'Resolved',
  ];

  @override
  void initState() {
    super.initState();
    _loadReports();
  }

  // ==================================================
  // LOAD REPORTS
  // ==================================================

  void _loadReports() {
    _reportsFuture = ApiService.getMyReports();
  }

  Future<void> _refreshReports() async {
    setState(() {
      _loadReports();
    });

    await _reportsFuture;
  }

  // ==================================================
  // FILTER
  // ==================================================

  List<DamageReport> _filterReports(
    List<DamageReport> reports,
  ) {
    if (_selectedFilter == 'All') {
      return reports;
    }

    return reports
        .where(
          (report) =>
              report.status == _selectedFilter,
        )
        .toList();
  }

  // ==================================================
  // COLORS / ICONS
  // ==================================================

  Color _statusColor(String status) {
    switch (status.toLowerCase()) {
      case 'resolved':
        return AppTheme.success;

      case 'under review':
        return AppTheme.accent;

      case 'pending':
        return AppTheme.warning;

      default:
        return AppTheme.textSecondary;
    }
  }

  Color _priorityColor(String priority) {
    switch (priority.toLowerCase()) {
      case 'high':
        return AppTheme.danger;

      case 'medium':
        return AppTheme.warning;

      case 'low':
      case 'normal':
        return AppTheme.success;

      default:
        return AppTheme.textSecondary;
    }
  }

  Color _predictionColor(String prediction) {
    if (prediction
        .toLowerCase()
        .contains('no crack')) {
      return AppTheme.success;
    }

    return AppTheme.danger;
  }

  IconData _predictionIcon(String prediction) {
    if (prediction
        .toLowerCase()
        .contains('no crack')) {
      return Icons.verified_outlined;
    }

    return Icons.warning_amber_rounded;
  }

  String _confidenceText(double confidence) {
    if (confidence <= 1.0) {
      return '${(confidence * 100).toStringAsFixed(1)}%';
    }

    return '${confidence.toStringAsFixed(1)}%';
  }

  Future<void> _reportAgain(
  DamageReport report,
) async {
  final bool? confirmed =
      await showDialog<bool>(
    context: context,
    builder: (dialogContext) {
      return AlertDialog(
        title: const Text(
          'Report Damage Again?',
        ),
        content: Text(
          'Confirm that the damage in Report #${report.id} '
          'is still present.\n\n'
          'This will increase the report frequency and '
          'recalculate its priority. No new report will '
          'be created.',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(
                dialogContext,
                false,
              );
            },
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(
                dialogContext,
                true,
              );
            },
            child: const Text('Confirm'),
          ),
        ],
      );
    },
  );

  if (confirmed != true) {
    return;
  }

  // Close current report details sheet.
  if (mounted) {
    Navigator.pop(context);
  }

  // Show loading dialog.
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (_) {
      return const PopScope(
        canPop: false,
        child: AlertDialog(
          content: Row(
            children: [
              SizedBox(
                width: 24,
                height: 24,
                child:
                    CircularProgressIndicator(
                  strokeWidth: 2.5,
                ),
              ),
              SizedBox(width: 18),
              Expanded(
                child: Text(
                  'Updating report...',
                ),
              ),
            ],
          ),
        ),
      );
    },
  );

  try {
    await ApiService.reportAgain(
      report.id,
    );

    if (!mounted) {
      return;
    }

    // Close loading dialog.
    Navigator.pop(context);

    // Reload reports from backend.
    final updatedReports =
        await ApiService.getMyReports();

    if (!mounted) {
      return;
    }

    DamageReport? updatedReport;

    for (final item in updatedReports) {
      if (item.id == report.id) {
        updatedReport = item;
        break;
      }
    }

    setState(() {
      _reportsFuture =
          Future.value(updatedReports);
    });

    ScaffoldMessenger.of(context)
        .showSnackBar(
      const SnackBar(
        content: Text(
          'Report frequency updated successfully.',
        ),
      ),
    );

    // Reopen SAME report with fresh values.
    if (updatedReport != null) {
      _showReportDetails(
        updatedReport,
      );
    }
  } catch (e) {
    if (!mounted) {
      return;
    }

    // Close loading dialog.
    Navigator.pop(context);

    ScaffoldMessenger.of(context)
        .showSnackBar(
      SnackBar(
        content: Text(
          e.toString().replaceFirst(
                'Exception: ',
                '',
              ),
        ),
      ),
    );
  }
}

  // ==================================================
  // REPORT DETAILS
  // ==================================================

  void _showReportDetails(
    DamageReport report,
  ) {
    final timelineFuture =
        ApiService.getReportTimeline(report.id);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.78,
          minChildSize: 0.50,
          maxChildSize: 0.94,
          builder: (
            context,
            scrollController,
          ) {
            return Container(
              decoration: const BoxDecoration(
                color: _pageBg,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(30),
                ),
              ),
              child: ListView(
                controller: scrollController,
                padding: const EdgeInsets.fromLTRB(
                  20,
                  12,
                  20,
                  32,
                ),
                children: [
                  Center(
                    child: Container(
                      width: 44,
                      height: 5,
                      decoration: BoxDecoration(
                        color: AppTheme.border,
                        borderRadius:
                            BorderRadius.circular(20),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  Row(
                    children: [
                      Container(
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                          color: _predictionColor(
                            report.prediction,
                          ).withValues(alpha: 0.09),
                          borderRadius:
                              BorderRadius.circular(15),
                        ),
                        child: Icon(
                          _predictionIcon(
                            report.prediction,
                          ),
                          color: _predictionColor(
                            report.prediction,
                          ),
                          size: 26,
                        ),
                      ),

                      const SizedBox(width: 14),

                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Damage Report',
                              style: TextStyle(
                                color:
                                    AppTheme.textPrimary,
                                fontSize: 20,
                                fontWeight:
                                    FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              'Report #${report.id}',
                              style: const TextStyle(
                                color:
                                    AppTheme.textSecondary,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),

                      IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: const Icon(
                          Icons.close_rounded,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  _DetailsSection(
                    title: 'AI Assessment',
                    children: [
                      _DetailsRow(
                        label: 'Prediction',
                        value: report.prediction,
                      ),
                      _DetailsRow(
                        label: 'Confidence',
                        value: _confidenceText(
                          report.confidence,
                        ),
                      ),
                      _DetailsRow(
                        label: 'Priority',
                        value: report.priorityLevel,
                      ),
                      _DetailsRow(
                        label: 'Priority Score',
                        value: report.priorityScore
                            .toStringAsFixed(2),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  _ReportTimelineSection(
                    timelineFuture: timelineFuture,
                    fallbackStatus: report.status,
                  ),

                  const SizedBox(height: 16),

                  _DetailsSection(
                    title: 'Property',
                    children: [
                      _DetailsRow(
                        label: 'Address',
                        value: report.address.isEmpty
                            ? 'Not available'
                            : report.address,
                      ),
                      _DetailsRow(
                        label: 'Building Type',
                        value: report.buildingType,
                      ),
                      _DetailsRow(
                        label: 'Sensitivity',
                        value:
                            report.locationSensitivity,
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  _DetailsSection(
                    title: 'Damage Information',
                    children: [
                      _DetailsRow(
                        label: 'Observed Condition',
                        value:
                            report.observedCondition,
                      ),
                      _DetailsRow(
                        label: 'Report Frequency',
                        value: report.reportFrequency
                            .toString(),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  _DetailsSection(
                    title: 'Location',
                    children: [
                      _DetailsRow(
                        label: 'Latitude',
                        value: report.latitude
                            .toStringAsFixed(6),
                      ),
                      _DetailsRow(
                        label: 'Longitude',
                        value: report.longitude
                            .toStringAsFixed(6),
                      ),
                    ],
                  ),

              if (report.createdAt != null &&
    report.createdAt!
        .trim()
        .isNotEmpty) ...[
  const SizedBox(height: 16),
  _DetailsSection(
    title: 'Submission',
    children: [
      _DetailsRow(
        label: 'Created At',
        value: report.createdAt!,
      ),
    ],
  ),
],

// ==================================================
// REPORT SAME DAMAGE AGAIN
// ==================================================

const SizedBox(height: 20),

SizedBox(
  width: double.infinity,
  height: 54,
  child: ElevatedButton.icon(
    onPressed: () {
      _reportAgain(report);
    },
    icon: const Icon(
      Icons.repeat_rounded,
    ),
    label: const Text(
      'Report This Damage Again',
    ),
  ),
),

const SizedBox(height: 12),



                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppTheme.accent
                          .withValues(alpha: 0.06),
                      borderRadius:
                          BorderRadius.circular(14),
                    ),
                    child: const Row(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.info_outline_rounded,
                          color: AppTheme.accent,
                          size: 20,
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Report status is managed by the administrator. You can track updates from this screen.',
                            style: TextStyle(
                              color: AppTheme
                                  .textSecondary,
                              fontSize: 12,
                              height: 1.4,
                            ),
                          ),
                        ),
                      ],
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
  // UI
  // ==================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _pageBg,
      appBar: AppBar(
        elevation: 0,
        foregroundColor: Colors.white,
        backgroundColor: _deepNavy,
        titleSpacing: 0,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'My Reports',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w900,
                letterSpacing: -0.3,
              ),
            ),
            SizedBox(height: 2),
            Text(
              'Track damage assessments & progress',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 10.5,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [_deepNavy, _blue, _teal],
            ),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: IconButton(
              tooltip: 'Refresh reports',
              onPressed: () => _refreshReports(),
              icon: const Icon(Icons.refresh_rounded),
            ),
          ),
        ],
      ),

      body: FutureBuilder<List<DamageReport>>(
        future: _reportsFuture,
        builder: (
          context,
          snapshot,
        ) {
          // ============================================
          // LOADING
          // ============================================

          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          // ============================================
          // ERROR
          // ============================================

          if (snapshot.hasError) {
            return _ErrorState(
              message: snapshot.error
                  .toString()
                  .replaceFirst(
                    'Exception: ',
                    '',
                  ),
              onRetry: () {
                setState(() {
                  _loadReports();
                });
              },
            );
          }

          final reports =
              snapshot.data ?? <DamageReport>[];

          // ============================================
          // EMPTY
          // ============================================

          if (reports.isEmpty) {
            return RefreshIndicator(
              onRefresh: _refreshReports,
              child: ListView(
                physics:
                    const AlwaysScrollableScrollPhysics(),
                children: const [
                  SizedBox(height: 150),
                  _EmptyState(),
                ],
              ),
            );
          }

          final filteredReports =
              _filterReports(reports);

          final pendingCount = reports
              .where(
                (report) =>
                    report.status == 'Pending',
              )
              .length;

          final resolvedCount = reports
              .where(
                (report) =>
                    report.status == 'Resolved',
              )
              .length;

          return RefreshIndicator(
            onRefresh: _refreshReports,
            child: ListView(
              physics:
                  const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(
                16,
                18,
                16,
                34,
              ),
              children: [
                // ======================================
                // SUMMARY
                // ======================================

                _ReportsSummary(
                  total: reports.length,
                  pending: pendingCount,
                  resolved: resolvedCount,
                ),

                const SizedBox(height: 24),

                const Text(
                  'Report Activity',
                  style: TextStyle(
                    color: AppTheme.textPrimary,
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                  ),
                ),

                const SizedBox(height: 4),

                const Text(
                  'Review your assessments, priority levels and resolution progress.',
                  style: TextStyle(
                    color: AppTheme.textSecondary,
                    fontSize: 12,
                  ),
                ),

                const SizedBox(height: 16),

                // ======================================
                // FILTERS
                // ======================================

                SingleChildScrollView(
                  scrollDirection:
                      Axis.horizontal,
                  child: Row(
                    children: _filters.map(
                      (filter) {
                        final selected =
                            _selectedFilter ==
                                filter;

                        return Padding(
                          padding:
                              const EdgeInsets.only(
                            right: 8,
                          ),
                          child: ChoiceChip(
                            label: Text(filter),
                            selected: selected,
                            showCheckmark: false,
                            backgroundColor: Colors.white,
                            selectedColor: _navy,
                            side: BorderSide(
                              color: selected ? _navy : _softBorder,
                            ),
                            labelStyle: TextStyle(
                              color: selected ? Colors.white : _muted,
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 7,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                            onSelected: (_) {
                              setState(() {
                                _selectedFilter =
                                    filter;
                              });
                            },
                          ),
                        );
                      },
                    ).toList(),
                  ),
                ),

                const SizedBox(height: 18),

                if (filteredReports.isEmpty)
                  Container(
                    padding:
                        const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                          BorderRadius.circular(18),
                      border: Border.all(
                        color: AppTheme.border,
                      ),
                    ),
                    child: const Column(
                      children: [
                        Icon(
                          Icons
                              .filter_alt_off_outlined,
                          size: 38,
                          color:
                              AppTheme.textSecondary,
                        ),
                        SizedBox(height: 10),
                        Text(
                          'No reports match this filter.',
                          textAlign:
                              TextAlign.center,
                          style: TextStyle(
                            color: AppTheme
                                .textSecondary,
                          ),
                        ),
                      ],
                    ),
                  )
                else
                  ...filteredReports.map(
                    (report) {
                      return Padding(
                        padding:
                            const EdgeInsets.only(
                          bottom: 12,
                        ),
                        child: _ReportCard(
                          report: report,
                          confidenceText:
                              _confidenceText,
                          statusColor:
                              _statusColor,
                          priorityColor:
                              _priorityColor,
                          predictionColor:
                              _predictionColor,
                          predictionIcon:
                              _predictionIcon,
                          onTap: () {
                            _showReportDetails(
                              report,
                            );
                          },
                        ),
                      );
                    },
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// ====================================================
// REPORT CARD
// ====================================================

class _ReportCard extends StatelessWidget {
  final DamageReport report;

  final String Function(double)
      confidenceText;

  final Color Function(String)
      statusColor;

  final Color Function(String)
      priorityColor;

  final Color Function(String)
      predictionColor;

  final IconData Function(String)
      predictionIcon;

  final VoidCallback onTap;

  const _ReportCard({
    required this.report,
    required this.confidenceText,
    required this.statusColor,
    required this.priorityColor,
    required this.predictionColor,
    required this.predictionIcon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final String address =
        report.address.trim().isEmpty
            ? 'Address not available'
            : report.address;

    return Material(
      color: Colors.transparent,
      borderRadius:
          BorderRadius.circular(22),
      child: InkWell(
        onTap: onTap,
        borderRadius:
            BorderRadius.circular(22),
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: _softBorder),
            boxShadow: [
              BoxShadow(
                color: _navy.withValues(alpha: 0.06),
                blurRadius: 18,
                offset: const Offset(0, 8),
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
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: predictionColor(
                        report.prediction,
                      ).withValues(alpha: 0.09),
                      borderRadius:
                          BorderRadius.circular(14),
                    ),
                    child: Icon(
                      predictionIcon(
                        report.prediction,
                      ),
                      color: predictionColor(
                        report.prediction,
                      ),
                    ),
                  ),

                  const SizedBox(width: 13),

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        Text(
                          report.prediction,
                          style: const TextStyle(
                            color:
                                AppTheme.textPrimary,
                            fontSize: 15,
                            fontWeight:
                                FontWeight.w800,
                          ),
                        ),

                        const SizedBox(height: 4),

                        Text(
                          'Report #${report.id} • '
                          '${confidenceText(report.confidence)}',
                          style: const TextStyle(
                            color: AppTheme
                                .textSecondary,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const Icon(
                    Icons.chevron_right_rounded,
                    color:
                        AppTheme.textSecondary,
                  ),
                ],
              ),

              const SizedBox(height: 15),

              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _SmallBadge(
                    text: report.priorityLevel,
                    color: priorityColor(
                      report.priorityLevel,
                    ),
                  ),
                  _SmallBadge(
                    text: report.status,
                    color: statusColor(
                      report.status,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 13),

              Row(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.location_on_outlined,
                    color:
                        AppTheme.textSecondary,
                    size: 17,
                  ),

                  const SizedBox(width: 6),

                  Expanded(
                    child: Text(
                      address,
                      maxLines: 2,
                      overflow:
                          TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppTheme
                            .textSecondary,
                        fontSize: 12,
                        height: 1.35,
                      ),
                    ),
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

// ====================================================
// SMALL BADGE
// ====================================================

class _SmallBadge extends StatelessWidget {
  final String text;
  final Color color;

  const _SmallBadge({
    required this.text,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: color.withValues(
          alpha: 0.09,
        ),
        borderRadius:
            BorderRadius.circular(30),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

// ====================================================
// SUMMARY
// ====================================================

class _ReportsSummary extends StatelessWidget {
  final int total;
  final int pending;
  final int resolved;

  const _ReportsSummary({
    required this.total,
    required this.pending,
    required this.resolved,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [_deepNavy, _blue, _teal],
        ),
        boxShadow: [
          BoxShadow(
            color: _navy.withValues(alpha: 0.18),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: _SummaryItem(
              value: total.toString(),
              label: 'Total',
            ),
          ),
          Container(
            width: 1,
            height: 42,
            color: Colors.white
                .withValues(alpha: 0.18),
          ),
          Expanded(
            child: _SummaryItem(
              value: pending.toString(),
              label: 'Pending',
            ),
          ),
          Container(
            width: 1,
            height: 42,
            color: Colors.white
                .withValues(alpha: 0.18),
          ),
          Expanded(
            child: _SummaryItem(
              value: resolved.toString(),
              label: 'Resolved',
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryItem extends StatelessWidget {
  final String value;
  final String label;

  const _SummaryItem({
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 23,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 11,
          ),
        ),
      ],
    );
  }
}

// ====================================================
// DETAILS
// ====================================================

class _DetailsSection extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _DetailsSection({
    required this.title,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _softBorder),
        boxShadow: [
          BoxShadow(
            color: _navy.withValues(alpha: 0.04),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: AppTheme.textPrimary,
              fontSize: 14,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 12),
          ...children,
        ],
      ),
    );
  }
}

class _DetailsRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailsRow({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          const EdgeInsets.only(
        bottom: 10,
      ),
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 125,
            child: Text(
              label,
              style: const TextStyle(
                color: AppTheme
                    .textSecondary,
                fontSize: 12,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(
                color: AppTheme.textPrimary,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ====================================================
// REPORT STATUS TIMELINE
// ====================================================

class _ReportTimelineSection extends StatelessWidget {
  final Future<Map<String, dynamic>> timelineFuture;
  final String fallbackStatus;

  const _ReportTimelineSection({
    required this.timelineFuture,
    required this.fallbackStatus,
  });

  static const List<String> _backendStatuses = [
    'Pending',
    'Under Review',
    'Resolved',
  ];

  static const List<String> _labels = [
    'Submitted',
    'Under Review',
    'Resolved',
  ];

  int _statusIndex(String status) {
    final normalized = status.trim().toLowerCase();
    if (normalized == 'resolved') return 2;
    if (normalized == 'under review') return 1;
    return 0;
  }

  String? _dateForStatus(
    List<Map<String, dynamic>> timeline,
    String status,
  ) {
    for (final item in timeline) {
      if ((item['status'] ?? '').toString().toLowerCase() ==
          status.toLowerCase()) {
        final raw = (item['changed_at'] ?? '').toString().trim();
        if (raw.isNotEmpty) return _formatDate(raw);
      }
    }
    return null;
  }

  String _formatDate(String raw) {
    try {
      final value = DateTime.parse(raw);
      const months = [
        'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
        'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
      ];
      return '${months[value.month - 1]} ${value.day}, ${value.year}';
    } catch (_) {
      return raw;
    }
  }

  @override
  Widget build(BuildContext context) {
    return _DetailsSection(
      title: 'Report Status',
      children: [
        FutureBuilder<Map<String, dynamic>>(
          future: timelineFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Center(
                  child: SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(strokeWidth: 2.5),
                  ),
                ),
              );
            }

            if (snapshot.hasError) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _DetailsRow(
                    label: 'Status',
                    value: fallbackStatus,
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Timeline could not be loaded. Pull down on My Reports and try again.',
                    style: TextStyle(
                      color: AppTheme.textSecondary,
                      fontSize: 11,
                      height: 1.4,
                    ),
                  ),
                ],
              );
            }

            final data = snapshot.data ?? <String, dynamic>{};
            final currentStatus =
                (data['current_status'] ?? fallbackStatus).toString();
            final rawTimeline = data['timeline'];
            final timeline = <Map<String, dynamic>>[];

            if (rawTimeline is List) {
              for (final item in rawTimeline) {
                if (item is Map) {
                  timeline.add(Map<String, dynamic>.from(item));
                }
              }
            }

            final currentIndex = _statusIndex(currentStatus);

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (int i = 0; i < _labels.length; i++)
                  _TimelineStep(
                    label: _labels[i],
                    date: _dateForStatus(timeline, _backendStatuses[i]),
                    completed: i <= currentIndex,
                    isCurrent: i == currentIndex,
                    showConnector: i < _labels.length - 1,
                  ),
                const SizedBox(height: 4),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.accent.withValues(alpha: 0.06),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Text(
                        'Current Status',
                        style: TextStyle(
                          color: AppTheme.textSecondary,
                          fontSize: 12,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        currentStatus,
                        style: const TextStyle(
                          color: AppTheme.textPrimary,
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _TimelineStep extends StatelessWidget {
  final String label;
  final String? date;
  final bool completed;
  final bool isCurrent;
  final bool showConnector;

  const _TimelineStep({
    required this.label,
    required this.date,
    required this.completed,
    required this.isCurrent,
    required this.showConnector,
  });

  @override
  Widget build(BuildContext context) {
    final circleColor = completed
        ? AppTheme.success
        : AppTheme.border;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 30,
          child: Column(
            children: [
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: completed ? circleColor : Colors.transparent,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: circleColor,
                    width: 2,
                  ),
                ),
                child: completed
                    ? const Icon(
                        Icons.check_rounded,
                        size: 15,
                        color: Colors.white,
                      )
                    : null,
              ),
              if (showConnector)
                Container(
                  width: 2,
                  height: 34,
                  color: completed
                      ? AppTheme.success.withValues(alpha: 0.45)
                      : AppTheme.border,
                ),
            ],
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Padding(
            padding: EdgeInsets.only(
              top: 2,
              bottom: showConnector ? 12 : 8,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        label,
                        style: TextStyle(
                          color: completed
                              ? AppTheme.textPrimary
                              : AppTheme.textSecondary,
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    if (isCurrent)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.accent.withValues(alpha: 0.10),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'Current',
                          style: TextStyle(
                            color: AppTheme.accent,
                            fontSize: 9,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 3),
                Text(
                  date ?? (completed ? 'Completed' : 'Waiting'),
                  style: const TextStyle(
                    color: AppTheme.textSecondary,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ====================================================
// EMPTY STATE
// ====================================================

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 30,
      ),
      child: Column(
        children: [
          Container(
            width: 78,
            height: 78,
            decoration: BoxDecoration(
              color: AppTheme.accent
                  .withValues(alpha: 0.08),
              borderRadius:
                  BorderRadius.circular(24),
            ),
            child: const Icon(
              Icons.description_outlined,
              color: AppTheme.accent,
              size: 38,
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'No reports yet',
            style: TextStyle(
              color: AppTheme.textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Damage reports submitted from your account will appear here.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppTheme.textSecondary,
              fontSize: 12,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}

// ====================================================
// ERROR STATE
// ====================================================

class _ErrorState extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorState({
    required this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(28),
        child: Column(
          children: [
            const Icon(
              Icons.error_outline_rounded,
              color: AppTheme.danger,
              size: 48,
            ),
            const SizedBox(height: 14),
            const Text(
              'Unable to load reports',
              style: TextStyle(
                color: AppTheme.textPrimary,
                fontSize: 17,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 7),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppTheme.textSecondary,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 18),
            ElevatedButton.icon(
              onPressed: onRetry,
              icon: const Icon(
                Icons.refresh_rounded,
              ),
              label: const Text(
                'Try Again',
              ),
            ),
          ],
        ),
      ),
    );
  }
}