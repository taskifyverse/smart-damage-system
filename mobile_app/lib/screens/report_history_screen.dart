


// // // import 'package:flutter/material.dart';

// // // import '../models/report.dart';
// // // import '../services/api_service.dart';
// // // import '../theme/app_theme.dart';

// // // class ReportHistoryScreen extends StatefulWidget {
// // //   const ReportHistoryScreen({super.key});

// // //   @override
// // //   State<ReportHistoryScreen> createState() =>
// // //       _ReportHistoryScreenState();
// // // }

// // // class _ReportHistoryScreenState extends State<ReportHistoryScreen> {
// // //   late Future<List<DamageReport>> _reportsFuture;

// // //   String _selectedFilter = 'All';

// // //   final List<String> _filters = const [
// // //     'All',
// // //     'Pending',
// // //     'Under Review',
// // //     'Resolved',
// // //   ];

// // //   @override
// // //   void initState() {
// // //     super.initState();
// // //     _loadReports();
// // //   }

// // //   // ==================================================
// // //   // LOAD REPORTS
// // //   // ==================================================

// // //   void _loadReports() {
// // //     _reportsFuture = ApiService.getReports();
// // //   }

// // //   // ==================================================
// // //   // REFRESH REPORTS
// // //   // ==================================================

// // //   Future<void> _refreshReports() async {
// // //     setState(() {
// // //       _loadReports();
// // //     });

// // //     await _reportsFuture;
// // //   }

// // //   // ==================================================
// // //   // UPDATE STATUS
// // //   // ==================================================

// // //   Future<void> _showStatusSheet(
// // //     DamageReport report,
// // //   ) async {
// // //     String selectedStatus = report.status;

// // //     final String? result =
// // //         await showModalBottomSheet<String>(
// // //       context: context,
// // //       isScrollControlled: true,
// // //       backgroundColor: Colors.transparent,
// // //       builder: (sheetContext) {
// // //         return StatefulBuilder(
// // //           builder: (
// // //             context,
// // //             setSheetState,
// // //           ) {
// // //             return Container(
// // //               padding: EdgeInsets.fromLTRB(
// // //                 20,
// // //                 12,
// // //                 20,
// // //                 20 +
// // //                     MediaQuery.of(context)
// // //                         .padding
// // //                         .bottom,
// // //               ),
// // //               decoration: const BoxDecoration(
// // //                 color: Colors.white,
// // //                 borderRadius: BorderRadius.vertical(
// // //                   top: Radius.circular(26),
// // //                 ),
// // //               ),
// // //               child: Column(
// // //                 mainAxisSize: MainAxisSize.min,
// // //                 crossAxisAlignment:
// // //                     CrossAxisAlignment.start,
// // //                 children: [
// // //                   // Drag handle
// // //                   Center(
// // //                     child: Container(
// // //                       width: 42,
// // //                       height: 4,
// // //                       decoration: BoxDecoration(
// // //                         color: AppTheme.border,
// // //                         borderRadius:
// // //                             BorderRadius.circular(20),
// // //                       ),
// // //                     ),
// // //                   ),

// // //                   const SizedBox(height: 22),

// // //                   Row(
// // //                     children: [
// // //                       Container(
// // //                         width: 46,
// // //                         height: 46,
// // //                         decoration: BoxDecoration(
// // //                           color: AppTheme.primary
// // //                               .withValues(
// // //                             alpha: 0.08,
// // //                           ),
// // //                           borderRadius:
// // //                               BorderRadius.circular(13),
// // //                         ),
// // //                         child: const Icon(
// // //                           Icons
// // //                               .published_with_changes_outlined,
// // //                           color: AppTheme.primary,
// // //                         ),
// // //                       ),

// // //                       const SizedBox(width: 13),

// // //                       Expanded(
// // //                         child: Column(
// // //                           crossAxisAlignment:
// // //                               CrossAxisAlignment.start,
// // //                           children: [
// // //                             Text(
// // //                               'Update Report #${report.id}',
// // //                               style: const TextStyle(
// // //                                 color:
// // //                                     AppTheme.textPrimary,
// // //                                 fontSize: 18,
// // //                                 fontWeight:
// // //                                     FontWeight.w800,
// // //                               ),
// // //                             ),
// // //                             const SizedBox(height: 3),
// // //                             const Text(
// // //                               'Select the current workflow status.',
// // //                               style: TextStyle(
// // //                                 color:
// // //                                     AppTheme.textSecondary,
// // //                                 fontSize: 12,
// // //                               ),
// // //                             ),
// // //                           ],
// // //                         ),
// // //                       ),
// // //                     ],
// // //                   ),

// // //                   const SizedBox(height: 24),

// // //                   _StatusOption(
// // //                     title: 'Pending',
// // //                     subtitle:
// // //                         'Report has been submitted and is awaiting review.',
// // //                     icon: Icons.schedule_rounded,
// // //                     color: AppTheme.warning,
// // //                     selected:
// // //                         selectedStatus == 'Pending',
// // //                     onTap: () {
// // //                       setSheetState(() {
// // //                         selectedStatus = 'Pending';
// // //                       });
// // //                     },
// // //                   ),

// // //                   const SizedBox(height: 10),

// // //                   _StatusOption(
// // //                     title: 'Under Review',
// // //                     subtitle:
// // //                         'Report is currently being reviewed.',
// // //                     icon:
// // //                         Icons.manage_search_rounded,
// // //                     color: AppTheme.accent,
// // //                     selected: selectedStatus ==
// // //                         'Under Review',
// // //                     onTap: () {
// // //                       setSheetState(() {
// // //                         selectedStatus =
// // //                             'Under Review';
// // //                       });
// // //                     },
// // //                   ),

// // //                   const SizedBox(height: 10),

// // //                   _StatusOption(
// // //                     title: 'Resolved',
// // //                     subtitle:
// // //                         'The report workflow has been completed.',
// // //                     icon:
// // //                         Icons.check_circle_outline_rounded,
// // //                     color: AppTheme.success,
// // //                     selected:
// // //                         selectedStatus == 'Resolved',
// // //                     onTap: () {
// // //                       setSheetState(() {
// // //                         selectedStatus = 'Resolved';
// // //                       });
// // //                     },
// // //                   ),

// // //                   const SizedBox(height: 24),

// // //                   SizedBox(
// // //                     width: double.infinity,
// // //                     height: 52,
// // //                     child: ElevatedButton(
// // //                       onPressed: () {
// // //                         Navigator.pop(
// // //                           sheetContext,
// // //                           selectedStatus,
// // //                         );
// // //                       },
// // //                       child: const Text(
// // //                         'Save Status',
// // //                       ),
// // //                     ),
// // //                   ),

// // //                   const SizedBox(height: 8),

// // //                   SizedBox(
// // //                     width: double.infinity,
// // //                     child: TextButton(
// // //                       onPressed: () {
// // //                         Navigator.pop(
// // //                           sheetContext,
// // //                         );
// // //                       },
// // //                       child: const Text(
// // //                         'Cancel',
// // //                       ),
// // //                     ),
// // //                   ),
// // //                 ],
// // //               ),
// // //             );
// // //           },
// // //         );
// // //       },
// // //     );

// // //     if (result == null ||
// // //         result == report.status) {
// // //       return;
// // //     }

// // //     try {
// // //       await ApiService.updateReportStatus(
// // //         report.id,
// // //         result,
// // //       );

// // //       if (!mounted) return;

// // //       setState(() {
// // //         _loadReports();
// // //       });

// // //       ScaffoldMessenger.of(context).showSnackBar(
// // //         SnackBar(
// // //           content: Text(
// // //             'Report #${report.id} status updated to $result.',
// // //           ),
// // //         ),
// // //       );
// // //     } catch (e) {
// // //       if (!mounted) return;

// // //       ScaffoldMessenger.of(context).showSnackBar(
// // //         SnackBar(
// // //           content: Text(
// // //             'Failed to update status: $e',
// // //           ),
// // //         ),
// // //       );
// // //     }
// // //   }

// // //   // ==================================================
// // //   // FILTER REPORTS
// // //   // ==================================================

// // //   List<DamageReport> _filterReports(
// // //     List<DamageReport> reports,
// // //   ) {
// // //     if (_selectedFilter == 'All') {
// // //       return reports;
// // //     }

// // //     return reports
// // //         .where(
// // //           (report) =>
// // //               report.status == _selectedFilter,
// // //         )
// // //         .toList();
// // //   }

// // //   // ==================================================
// // //   // MAIN UI
// // //   // ==================================================

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Scaffold(
// // //       appBar: AppBar(
// // //         title: const Text(
// // //           'Reports',
// // //         ),
// // //         actions: [
// // //           IconButton(
// // //             tooltip: 'Refresh',
// // //             onPressed: () {
// // //               setState(() {
// // //                 _loadReports();
// // //               });
// // //             },
// // //             icon: const Icon(
// // //               Icons.refresh_rounded,
// // //             ),
// // //           ),
// // //           const SizedBox(width: 6),
// // //         ],
// // //       ),

// // //       body: FutureBuilder<List<DamageReport>>(
// // //         future: _reportsFuture,
// // //         builder: (context, snapshot) {
// // //           // ============================================
// // //           // LOADING
// // //           // ============================================

// // //           if (snapshot.connectionState ==
// // //               ConnectionState.waiting) {
// // //             return const _LoadingState();
// // //           }

// // //           // ============================================
// // //           // ERROR
// // //           // ============================================

// // //           if (snapshot.hasError) {
// // //             return _ErrorState(
// // //               error: snapshot.error.toString(),
// // //               onRetry: () {
// // //                 setState(() {
// // //                   _loadReports();
// // //                 });
// // //               },
// // //             );
// // //           }

// // //           final List<DamageReport> reports =
// // //               snapshot.data ?? [];

// // //           // ============================================
// // //           // EMPTY DATABASE
// // //           // ============================================

// // //           if (reports.isEmpty) {
// // //             return RefreshIndicator(
// // //               onRefresh: _refreshReports,
// // //               child: ListView(
// // //                 physics:
// // //                     const AlwaysScrollableScrollPhysics(),
// // //                 padding: const EdgeInsets.all(20),
// // //                 children: [
// // //                   SizedBox(
// // //                     height:
// // //                         MediaQuery.of(context).size.height *
// // //                             0.16,
// // //                   ),
// // //                   const _EmptyState(),
// // //                 ],
// // //               ),
// // //             );
// // //           }

// // //           final filteredReports =
// // //               _filterReports(reports);

// // //           // ============================================
// // //           // REPORT HISTORY
// // //           // ============================================

// // //           return RefreshIndicator(
// // //             onRefresh: _refreshReports,
// // //             child: ListView(
// // //               physics:
// // //                   const AlwaysScrollableScrollPhysics(),
// // //               padding:
// // //                   const EdgeInsets.fromLTRB(
// // //                 20,
// // //                 8,
// // //                 20,
// // //                 30,
// // //               ),
// // //               children: [
// // //                 // ======================================
// // //                 // HEADER
// // //                 // ======================================

// // //                 const Text(
// // //                   'Damage Reports',
// // //                   style: TextStyle(
// // //                     color: AppTheme.textPrimary,
// // //                     fontSize: 26,
// // //                     fontWeight: FontWeight.w900,
// // //                   ),
// // //                 ),

// // //                 const SizedBox(height: 6),

// // //                 Text(
// // //                   '${reports.length} ${reports.length == 1 ? 'report' : 'reports'} recorded in the system.',
// // //                   style: const TextStyle(
// // //                     color: AppTheme.textSecondary,
// // //                     fontSize: 13,
// // //                   ),
// // //                 ),

// // //                 const SizedBox(height: 22),

// // //                 // ======================================
// // //                 // SUMMARY
// // //                 // ======================================

// // //                 Row(
// // //                   children: [
// // //                     Expanded(
// // //                       child: _SummaryCard(
// // //                         label: 'Total',
// // //                         value: reports.length
// // //                             .toString(),
// // //                         icon:
// // //                             Icons.description_outlined,
// // //                         color: AppTheme.primary,
// // //                       ),
// // //                     ),

// // //                     const SizedBox(width: 10),

// // //                     Expanded(
// // //                       child: _SummaryCard(
// // //                         label: 'Pending',
// // //                         value: reports
// // //                             .where(
// // //                               (report) =>
// // //                                   report.status ==
// // //                                   'Pending',
// // //                             )
// // //                             .length
// // //                             .toString(),
// // //                         icon: Icons.schedule_rounded,
// // //                         color: AppTheme.warning,
// // //                       ),
// // //                     ),

// // //                     const SizedBox(width: 10),

// // //                     Expanded(
// // //                       child: _SummaryCard(
// // //                         label: 'Resolved',
// // //                         value: reports
// // //                             .where(
// // //                               (report) =>
// // //                                   report.status ==
// // //                                   'Resolved',
// // //                             )
// // //                             .length
// // //                             .toString(),
// // //                         icon: Icons
// // //                             .check_circle_outline_rounded,
// // //                         color: AppTheme.success,
// // //                       ),
// // //                     ),
// // //                   ],
// // //                 ),

// // //                 const SizedBox(height: 24),

// // //                 // ======================================
// // //                 // FILTERS
// // //                 // ======================================

// // //                 const Text(
// // //                   'Filter by status',
// // //                   style: TextStyle(
// // //                     color: AppTheme.textPrimary,
// // //                     fontSize: 14,
// // //                     fontWeight: FontWeight.w800,
// // //                   ),
// // //                 ),

// // //                 const SizedBox(height: 12),

// // //                 SizedBox(
// // //                   height: 38,
// // //                   child: ListView.separated(
// // //                     scrollDirection:
// // //                         Axis.horizontal,
// // //                     itemCount: _filters.length,
// // //                     separatorBuilder:
// // //                         (context, index) =>
// // //                             const SizedBox(
// // //                       width: 8,
// // //                     ),
// // //                     itemBuilder:
// // //                         (context, index) {
// // //                       final filter =
// // //                           _filters[index];

// // //                       final selected =
// // //                           _selectedFilter ==
// // //                               filter;

// // //                       return ChoiceChip(
// // //                         label: Text(
// // //                           filter,
// // //                         ),
// // //                         selected: selected,
// // //                         onSelected: (_) {
// // //                           setState(() {
// // //                             _selectedFilter =
// // //                                 filter;
// // //                           });
// // //                         },
// // //                         showCheckmark: false,
// // //                         backgroundColor:
// // //                             Colors.white,
// // //                         selectedColor:
// // //                             AppTheme.primary,
// // //                         side: BorderSide(
// // //                           color: selected
// // //                               ? AppTheme.primary
// // //                               : AppTheme.border,
// // //                         ),
// // //                         labelStyle: TextStyle(
// // //                           color: selected
// // //                               ? Colors.white
// // //                               : AppTheme
// // //                                   .textSecondary,
// // //                           fontSize: 12,
// // //                           fontWeight:
// // //                               FontWeight.w700,
// // //                         ),
// // //                         shape:
// // //                             RoundedRectangleBorder(
// // //                           borderRadius:
// // //                               BorderRadius.circular(
// // //                             20,
// // //                           ),
// // //                         ),
// // //                       );
// // //                     },
// // //                   ),
// // //                 ),

// // //                 const SizedBox(height: 22),

// // //                 // ======================================
// // //                 // RESULTS
// // //                 // ======================================

// // //                 if (filteredReports.isEmpty)
// // //                   const _NoFilterResults()
// // //                 else
// // //                   ...filteredReports.map(
// // //                     (report) => Padding(
// // //                       padding:
// // //                           const EdgeInsets.only(
// // //                         bottom: 14,
// // //                       ),
// // //                       child: _ReportCard(
// // //                         report: report,
// // //                         onUpdateStatus: () {
// // //                           _showStatusSheet(
// // //                             report,
// // //                           );
// // //                         },
// // //                       ),
// // //                     ),
// // //                   ),
// // //               ],
// // //             ),
// // //           );
// // //         },
// // //       ),
// // //     );
// // //   }
// // // }

// // // // ====================================================
// // // // REPORT CARD
// // // // ====================================================

// // // class _ReportCard extends StatelessWidget {
// // //   final DamageReport report;
// // //   final VoidCallback onUpdateStatus;

// // //   const _ReportCard({
// // //     required this.report,
// // //     required this.onUpdateStatus,
// // //   });

// // //   Color _priorityColor() {
// // //     switch (report.priorityLevel
// // //         .toLowerCase()) {
// // //       case 'high':
// // //         return AppTheme.danger;

// // //       case 'medium':
// // //         return AppTheme.warning;

// // //       case 'low':
// // //         return const Color(
// // //           0xFFE3A008,
// // //         );

// // //       case 'normal':
// // //         return AppTheme.success;

// // //       default:
// // //         return AppTheme.textSecondary;
// // //     }
// // //   }

// // //   Color _statusColor() {
// // //     switch (report.status.toLowerCase()) {
// // //       case 'pending':
// // //         return AppTheme.warning;

// // //       case 'under review':
// // //         return AppTheme.accent;

// // //       case 'resolved':
// // //         return AppTheme.success;

// // //       default:
// // //         return AppTheme.textSecondary;
// // //     }
// // //   }

// // //   IconData _statusIcon() {
// // //     switch (report.status.toLowerCase()) {
// // //       case 'pending':
// // //         return Icons.schedule_rounded;

// // //       case 'under review':
// // //         return Icons.manage_search_rounded;

// // //       case 'resolved':
// // //         return Icons
// // //             .check_circle_outline_rounded;

// // //       default:
// // //         return Icons.info_outline_rounded;
// // //     }
// // //   }

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     final priorityColor =
// // //         _priorityColor();

// // //     final statusColor =
// // //         _statusColor();

// // //     final bool isCrack =
// // //         report.prediction.toLowerCase() ==
// // //             'crack';

// // //     return Container(
// // //       decoration: BoxDecoration(
// // //         color: Colors.white,
// // //         borderRadius:
// // //             BorderRadius.circular(
// // //           20,
// // //         ),
// // //         border: Border.all(
// // //           color: AppTheme.border,
// // //         ),
// // //         boxShadow: [
// // //           BoxShadow(
// // //             color: Colors.black.withValues(
// // //               alpha: 0.025,
// // //             ),
// // //             blurRadius: 18,
// // //             offset: const Offset(
// // //               0,
// // //               5,
// // //             ),
// // //           ),
// // //         ],
// // //       ),
// // //       child: Column(
// // //         children: [
// // //           // ============================================
// // //           // TOP
// // //           // ============================================

// // //           Padding(
// // //             padding:
// // //                 const EdgeInsets.fromLTRB(
// // //               17,
// // //               17,
// // //               17,
// // //               14,
// // //             ),
// // //             child: Column(
// // //               children: [
// // //                 Row(
// // //                   children: [
// // //                     Container(
// // //                       width: 43,
// // //                       height: 43,
// // //                       decoration: BoxDecoration(
// // //                         color: isCrack
// // //                             ? AppTheme.danger
// // //                                 .withValues(
// // //                                 alpha: 0.08,
// // //                               )
// // //                             : AppTheme.success
// // //                                 .withValues(
// // //                                 alpha: 0.08,
// // //                               ),
// // //                         borderRadius:
// // //                             BorderRadius.circular(
// // //                           12,
// // //                         ),
// // //                       ),
// // //                       child: Icon(
// // //                         isCrack
// // //                             ? Icons
// // //                                 .warning_amber_rounded
// // //                             : Icons
// // //                                 .verified_outlined,
// // //                         color: isCrack
// // //                             ? AppTheme.danger
// // //                             : AppTheme.success,
// // //                         size: 22,
// // //                       ),
// // //                     ),

// // //                     const SizedBox(width: 12),

// // //                     Expanded(
// // //                       child: Column(
// // //                         crossAxisAlignment:
// // //                             CrossAxisAlignment
// // //                                 .start,
// // //                         children: [
// // //                           Text(
// // //                             'Report #${report.id}',
// // //                             style:
// // //                                 const TextStyle(
// // //                               color: AppTheme
// // //                                   .textPrimary,
// // //                               fontSize: 16,
// // //                               fontWeight:
// // //                                   FontWeight.w800,
// // //                             ),
// // //                           ),

// // //                           const SizedBox(
// // //                             height: 3,
// // //                           ),

// // //                           Text(
// // //                             report.prediction,
// // //                             style: TextStyle(
// // //                               color: isCrack
// // //                                   ? AppTheme.danger
// // //                                   : AppTheme.success,
// // //                               fontSize: 12,
// // //                               fontWeight:
// // //                                   FontWeight.w700,
// // //                             ),
// // //                           ),
// // //                         ],
// // //                       ),
// // //                     ),

// // //                     _SmallBadge(
// // //                       text: report.status,
// // //                       color: statusColor,
// // //                       icon: _statusIcon(),
// // //                     ),
// // //                   ],
// // //                 ),

// // //                 const SizedBox(height: 17),

// // //                 // ======================================
// // //                 // DAMAGE EVIDENCE + DESCRIPTION
// // //                 // ======================================

// // //                 _DamageEvidenceImage(
// // //                   imagePath: report.imagePath,
// // //                 ),

// // //                 const SizedBox(height: 17),

// // //                 const Align(
// // //                   alignment: Alignment.centerLeft,
// // //                   child: Text(
// // //                     'Damage Description',
// // //                     style: TextStyle(
// // //                       color: AppTheme.textPrimary,
// // //                       fontSize: 13,
// // //                       fontWeight: FontWeight.w800,
// // //                     ),
// // //                   ),
// // //                 ),

// // //                 const SizedBox(height: 7),

// // //                 Container(
// // //                   width: double.infinity,
// // //                   padding: const EdgeInsets.all(12),
// // //                   decoration: BoxDecoration(
// // //                     color: AppTheme.background,
// // //                     borderRadius: BorderRadius.circular(12),
// // //                     border: Border.all(
// // //                       color: AppTheme.border,
// // //                     ),
// // //                   ),
// // //                   child: Text(
// // //                     report.description == null ||
// // //                             report.description!.trim().isEmpty
// // //                         ? 'No description provided.'
// // //                         : report.description!,
// // //                     style: const TextStyle(
// // //                       color: AppTheme.textSecondary,
// // //                       fontSize: 13,
// // //                       height: 1.45,
// // //                     ),
// // //                   ),
// // //                 ),

// // //                 const SizedBox(height: 17),

// // //                 // ======================================
// // //                 // AI + PRIORITY
// // //                 // ======================================

// // //                 Row(
// // //                   children: [
// // //                     Expanded(
// // //                       child: _MetricBox(
// // //                         label: 'Confidence',
// // //                         value:
// // //                             '${(report.confidence * 100).toStringAsFixed(1)}%',
// // //                         icon:
// // //                             Icons.psychology_alt_outlined,
// // //                       ),
// // //                     ),

// // //                     const SizedBox(width: 9),

// // //                     Expanded(
// // //                       child: _MetricBox(
// // //                         label: 'Priority',
// // //                         value:
// // //                             report.priorityLevel,
// // //                         icon: Icons
// // //                             .priority_high_rounded,
// // //                         valueColor:
// // //                             priorityColor,
// // //                       ),
// // //                     ),

// // //                     const SizedBox(width: 9),

// // //                     Expanded(
// // //                       child: _MetricBox(
// // //                         label: 'Score',
// // //                         value: report
// // //                             .priorityScore
// // //                             .toStringAsFixed(
// // //                           2,
// // //                         ),
// // //                         icon:
// // //                             Icons.speed_rounded,
// // //                         valueColor:
// // //                             priorityColor,
// // //                       ),
// // //                     ),
// // //                   ],
// // //                 ),

// // //                 const SizedBox(height: 17),

// // //                 // ======================================
// // //                 // CONTEXT
// // //                 // ======================================

// // //                 _InformationRow(
// // //                   icon:
// // //                       Icons.apartment_outlined,
// // //                   text:
// // //                       '${report.buildingType} • ${report.observedCondition}',
// // //                 ),

// // //                 const SizedBox(height: 9),

// // //                 _InformationRow(
// // //                   icon:
// // //                       Icons.shield_outlined,
// // //                   text:
// // //                       '${report.locationSensitivity} sensitivity • Frequency ${report.reportFrequency}',
// // //                 ),

// // //                 const SizedBox(height: 9),

// // //                 _InformationRow(
// // //                   icon:
// // //                       Icons.location_on_outlined,
// // //                   text: report.address,
// // //                 ),

// // //                 const SizedBox(height: 9),

// // //                 _InformationRow(
// // //                   icon:
// // //                       Icons.my_location_rounded,
// // //                   text:
// // //                       '${report.latitude.toStringAsFixed(6)}, ${report.longitude.toStringAsFixed(6)}',
// // //                 ),

// // //                 if (report.createdAt !=
// // //                     null) ...[
// // //                   const SizedBox(height: 9),

// // //                   _InformationRow(
// // //                     icon:
// // //                         Icons.access_time_rounded,
// // //                     text: report.createdAt!,
// // //                   ),
// // //                 ],
// // //               ],
// // //             ),
// // //           ),

// // //           // ============================================
// // //           // BOTTOM ACTION
// // //           // ============================================

// // //           Container(
// // //             width: double.infinity,
// // //             padding:
// // //                 const EdgeInsets.fromLTRB(
// // //               14,
// // //               11,
// // //               14,
// // //               12,
// // //             ),
// // //             decoration: const BoxDecoration(
// // //               color: AppTheme.background,
// // //               borderRadius:
// // //                   BorderRadius.vertical(
// // //                 bottom: Radius.circular(
// // //                   19,
// // //                 ),
// // //               ),
// // //             ),
// // //             child: OutlinedButton.icon(
// // //               onPressed: onUpdateStatus,
// // //               icon: const Icon(
// // //                 Icons.edit_outlined,
// // //                 size: 18,
// // //               ),
// // //               label: const Text(
// // //                 'Update Status',
// // //               ),
// // //             ),
// // //           ),
// // //         ],
// // //       ),
// // //     );
// // //   }
// // // }

// // // // ====================================================
// // // // DAMAGE EVIDENCE IMAGE
// // // // ====================================================

// // // class _DamageEvidenceImage extends StatelessWidget {
// // //   final String? imagePath;

// // //   const _DamageEvidenceImage({
// // //     required this.imagePath,
// // //   });

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     final imageUrl =
// // //         ApiService.getDamageImageUrl(imagePath);

// // //     if (imageUrl == null) {
// // //       return _placeholder(
// // //         Icons.image_not_supported_outlined,
// // //         'No damage image available',
// // //       );
// // //     }

// // //     return ClipRRect(
// // //       borderRadius: BorderRadius.circular(14),
// // //       child: Image.network(
// // //         imageUrl,
// // //         width: double.infinity,
// // //         height: 210,
// // //         fit: BoxFit.cover,
// // //         loadingBuilder: (
// // //           context,
// // //           child,
// // //           loadingProgress,
// // //         ) {
// // //           if (loadingProgress == null) {
// // //             return child;
// // //           }
// // //           return Container(
// // //             height: 210,
// // //             alignment: Alignment.center,
// // //             color: AppTheme.background,
// // //             child:
// // //                 const CircularProgressIndicator(),
// // //           );
// // //         },
// // //         errorBuilder: (
// // //           context,
// // //           error,
// // //           stackTrace,
// // //         ) {
// // //           return _placeholder(
// // //             Icons.broken_image_outlined,
// // //             'Unable to load damage image',
// // //           );
// // //         },
// // //       ),
// // //     );
// // //   }

// // //   Widget _placeholder(
// // //     IconData icon,
// // //     String text,
// // //   ) {
// // //     return Container(
// // //       width: double.infinity,
// // //       height: 170,
// // //       alignment: Alignment.center,
// // //       decoration: BoxDecoration(
// // //         color: AppTheme.background,
// // //         borderRadius: BorderRadius.circular(14),
// // //         border: Border.all(
// // //           color: AppTheme.border,
// // //         ),
// // //       ),
// // //       child: Column(
// // //         mainAxisSize: MainAxisSize.min,
// // //         children: [
// // //           Icon(
// // //             icon,
// // //             color: AppTheme.textSecondary,
// // //             size: 36,
// // //           ),
// // //           const SizedBox(height: 8),
// // //           Text(
// // //             text,
// // //             style: const TextStyle(
// // //               color: AppTheme.textSecondary,
// // //               fontSize: 13,
// // //               fontWeight: FontWeight.w600,
// // //             ),
// // //           ),
// // //         ],
// // //       ),
// // //     );
// // //   }
// // // }

// // // // ====================================================
// // // // METRIC BOX
// // // // ====================================================

// // // class _MetricBox extends StatelessWidget {
// // //   final String label;
// // //   final String value;
// // //   final IconData icon;
// // //   final Color? valueColor;

// // //   const _MetricBox({
// // //     required this.label,
// // //     required this.value,
// // //     required this.icon,
// // //     this.valueColor,
// // //   });

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Container(
// // //       padding:
// // //           const EdgeInsets.symmetric(
// // //         horizontal: 9,
// // //         vertical: 11,
// // //       ),
// // //       decoration: BoxDecoration(
// // //         color: AppTheme.background,
// // //         borderRadius:
// // //             BorderRadius.circular(
// // //           12,
// // //         ),
// // //       ),
// // //       child: Column(
// // //         children: [
// // //           Icon(
// // //             icon,
// // //             color: AppTheme.textSecondary,
// // //             size: 17,
// // //           ),

// // //           const SizedBox(height: 6),

// // //           Text(
// // //             value,
// // //             maxLines: 1,
// // //             overflow:
// // //                 TextOverflow.ellipsis,
// // //             style: TextStyle(
// // //               color: valueColor ??
// // //                   AppTheme.textPrimary,
// // //               fontSize: 13,
// // //               fontWeight:
// // //                   FontWeight.w800,
// // //             ),
// // //           ),

// // //           const SizedBox(height: 2),

// // //           Text(
// // //             label,
// // //             style: const TextStyle(
// // //               color:
// // //                   AppTheme.textSecondary,
// // //               fontSize: 9.5,
// // //             ),
// // //           ),
// // //         ],
// // //       ),
// // //     );
// // //   }
// // // }

// // // // ====================================================
// // // // INFORMATION ROW
// // // // ====================================================

// // // class _InformationRow
// // //     extends StatelessWidget {
// // //   final IconData icon;
// // //   final String text;

// // //   const _InformationRow({
// // //     required this.icon,
// // //     required this.text,
// // //   });

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Row(
// // //       crossAxisAlignment:
// // //           CrossAxisAlignment.start,
// // //       children: [
// // //         Icon(
// // //           icon,
// // //           size: 17,
// // //           color:
// // //               AppTheme.textSecondary,
// // //         ),

// // //         const SizedBox(width: 8),

// // //         Expanded(
// // //           child: Text(
// // //             text,
// // //             style: const TextStyle(
// // //               color:
// // //                   AppTheme.textSecondary,
// // //               fontSize: 12,
// // //               height: 1.35,
// // //             ),
// // //           ),
// // //         ),
// // //       ],
// // //     );
// // //   }
// // // }

// // // // ====================================================
// // // // SMALL BADGE
// // // // ====================================================

// // // class _SmallBadge extends StatelessWidget {
// // //   final String text;
// // //   final Color color;
// // //   final IconData icon;

// // //   const _SmallBadge({
// // //     required this.text,
// // //     required this.color,
// // //     required this.icon,
// // //   });

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Container(
// // //       padding:
// // //           const EdgeInsets.symmetric(
// // //         horizontal: 9,
// // //         vertical: 6,
// // //       ),
// // //       decoration: BoxDecoration(
// // //         color: color.withValues(
// // //           alpha: 0.08,
// // //         ),
// // //         borderRadius:
// // //             BorderRadius.circular(
// // //           20,
// // //         ),
// // //         border: Border.all(
// // //           color: color.withValues(
// // //             alpha: 0.15,
// // //           ),
// // //         ),
// // //       ),
// // //       child: Row(
// // //         mainAxisSize:
// // //             MainAxisSize.min,
// // //         children: [
// // //           Icon(
// // //             icon,
// // //             color: color,
// // //             size: 13,
// // //           ),

// // //           const SizedBox(width: 4),

// // //           Text(
// // //             text,
// // //             style: TextStyle(
// // //               color: color,
// // //               fontSize: 10,
// // //               fontWeight:
// // //                   FontWeight.w800,
// // //             ),
// // //           ),
// // //         ],
// // //       ),
// // //     );
// // //   }
// // // }

// // // // ====================================================
// // // // STATUS OPTION
// // // // ====================================================

// // // class _StatusOption
// // //     extends StatelessWidget {
// // //   final String title;
// // //   final String subtitle;
// // //   final IconData icon;
// // //   final Color color;
// // //   final bool selected;
// // //   final VoidCallback onTap;

// // //   const _StatusOption({
// // //     required this.title,
// // //     required this.subtitle,
// // //     required this.icon,
// // //     required this.color,
// // //     required this.selected,
// // //     required this.onTap,
// // //   });

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Material(
// // //       color: Colors.transparent,
// // //       child: InkWell(
// // //         onTap: onTap,
// // //         borderRadius:
// // //             BorderRadius.circular(
// // //           15,
// // //         ),
// // //         child: Ink(
// // //           padding:
// // //               const EdgeInsets.all(
// // //             14,
// // //           ),
// // //           decoration: BoxDecoration(
// // //             color: selected
// // //                 ? color.withValues(
// // //                     alpha: 0.07,
// // //                   )
// // //                 : Colors.white,
// // //             borderRadius:
// // //                 BorderRadius.circular(
// // //               15,
// // //             ),
// // //             border: Border.all(
// // //               color: selected
// // //                   ? color.withValues(
// // //                       alpha: 0.35,
// // //                     )
// // //                   : AppTheme.border,
// // //               width: selected
// // //                   ? 1.4
// // //                   : 1,
// // //             ),
// // //           ),
// // //           child: Row(
// // //             children: [
// // //               Container(
// // //                 width: 42,
// // //                 height: 42,
// // //                 decoration:
// // //                     BoxDecoration(
// // //                   color: color
// // //                       .withValues(
// // //                     alpha: 0.10,
// // //                   ),
// // //                   borderRadius:
// // //                       BorderRadius.circular(
// // //                     12,
// // //                   ),
// // //                 ),
// // //                 child: Icon(
// // //                   icon,
// // //                   color: color,
// // //                   size: 21,
// // //                 ),
// // //               ),

// // //               const SizedBox(width: 12),

// // //               Expanded(
// // //                 child: Column(
// // //                   crossAxisAlignment:
// // //                       CrossAxisAlignment
// // //                           .start,
// // //                   children: [
// // //                     Text(
// // //                       title,
// // //                       style: TextStyle(
// // //                         color: selected
// // //                             ? color
// // //                             : AppTheme
// // //                                 .textPrimary,
// // //                         fontSize: 14,
// // //                         fontWeight:
// // //                             FontWeight.w800,
// // //                       ),
// // //                     ),

// // //                     const SizedBox(
// // //                       height: 3,
// // //                     ),

// // //                     Text(
// // //                       subtitle,
// // //                       style:
// // //                           const TextStyle(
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

// // //               Icon(
// // //                 selected
// // //                     ? Icons
// // //                         .radio_button_checked_rounded
// // //                     : Icons
// // //                         .radio_button_off_rounded,
// // //                 color: selected
// // //                     ? color
// // //                     : AppTheme.border,
// // //                 size: 21,
// // //               ),
// // //             ],
// // //           ),
// // //         ),
// // //       ),
// // //     );
// // //   }
// // // }

// // // // ====================================================
// // // // SUMMARY CARD
// // // // ====================================================

// // // class _SummaryCard
// // //     extends StatelessWidget {
// // //   final String label;
// // //   final String value;
// // //   final IconData icon;
// // //   final Color color;

// // //   const _SummaryCard({
// // //     required this.label,
// // //     required this.value,
// // //     required this.icon,
// // //     required this.color,
// // //   });

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Container(
// // //       padding:
// // //           const EdgeInsets.symmetric(
// // //         vertical: 14,
// // //         horizontal: 8,
// // //       ),
// // //       decoration: BoxDecoration(
// // //         color: Colors.white,
// // //         borderRadius:
// // //             BorderRadius.circular(
// // //           15,
// // //         ),
// // //         border: Border.all(
// // //           color: AppTheme.border,
// // //         ),
// // //       ),
// // //       child: Column(
// // //         children: [
// // //           Container(
// // //             width: 34,
// // //             height: 34,
// // //             decoration:
// // //                 BoxDecoration(
// // //               color: color.withValues(
// // //                 alpha: 0.08,
// // //               ),
// // //               borderRadius:
// // //                   BorderRadius.circular(
// // //                 10,
// // //               ),
// // //             ),
// // //             child: Icon(
// // //               icon,
// // //               color: color,
// // //               size: 18,
// // //             ),
// // //           ),

// // //           const SizedBox(height: 8),

// // //           Text(
// // //             value,
// // //             style: const TextStyle(
// // //               color:
// // //                   AppTheme.textPrimary,
// // //               fontSize: 20,
// // //               fontWeight:
// // //                   FontWeight.w900,
// // //             ),
// // //           ),

// // //           const SizedBox(height: 2),

// // //           Text(
// // //             label,
// // //             style: const TextStyle(
// // //               color:
// // //                   AppTheme.textSecondary,
// // //               fontSize: 10,
// // //             ),
// // //           ),
// // //         ],
// // //       ),
// // //     );
// // //   }
// // // }

// // // // ====================================================
// // // // LOADING STATE
// // // // ====================================================

// // // class _LoadingState
// // //     extends StatelessWidget {
// // //   const _LoadingState();

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return const Center(
// // //       child: Column(
// // //         mainAxisSize:
// // //             MainAxisSize.min,
// // //         children: [
// // //           CircularProgressIndicator(),
// // //           SizedBox(height: 14),
// // //           Text(
// // //             'Loading reports...',
// // //             style: TextStyle(
// // //               color:
// // //                   AppTheme.textSecondary,
// // //             ),
// // //           ),
// // //         ],
// // //       ),
// // //     );
// // //   }
// // // }

// // // // ====================================================
// // // // ERROR STATE
// // // // ====================================================

// // // class _ErrorState
// // //     extends StatelessWidget {
// // //   final String error;
// // //   final VoidCallback onRetry;

// // //   const _ErrorState({
// // //     required this.error,
// // //     required this.onRetry,
// // //   });

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Center(
// // //       child: SingleChildScrollView(
// // //         padding:
// // //             const EdgeInsets.all(
// // //           28,
// // //         ),
// // //         child: Column(
// // //           children: [
// // //             Container(
// // //               width: 76,
// // //               height: 76,
// // //               decoration:
// // //                   BoxDecoration(
// // //                 color: AppTheme.danger
// // //                     .withValues(
// // //                   alpha: 0.08,
// // //                 ),
// // //                 shape: BoxShape.circle,
// // //               ),
// // //               child: const Icon(
// // //                 Icons
// // //                     .cloud_off_outlined,
// // //                 color:
// // //                     AppTheme.danger,
// // //                 size: 36,
// // //               ),
// // //             ),

// // //             const SizedBox(height: 20),

// // //             const Text(
// // //               'Unable to load reports',
// // //               textAlign:
// // //                   TextAlign.center,
// // //               style: TextStyle(
// // //                 color:
// // //                     AppTheme.textPrimary,
// // //                 fontSize: 20,
// // //                 fontWeight:
// // //                     FontWeight.w800,
// // //               ),
// // //             ),

// // //             const SizedBox(height: 8),

// // //             const Text(
// // //               'Check that the backend is running and try again.',
// // //               textAlign:
// // //                   TextAlign.center,
// // //               style: TextStyle(
// // //                 color: AppTheme
// // //                     .textSecondary,
// // //                 fontSize: 13,
// // //               ),
// // //             ),

// // //             const SizedBox(height: 10),

// // //             Text(
// // //               error,
// // //               textAlign:
// // //                   TextAlign.center,
// // //               maxLines: 4,
// // //               overflow:
// // //                   TextOverflow.ellipsis,
// // //               style: const TextStyle(
// // //                 color: AppTheme
// // //                     .textSecondary,
// // //                 fontSize: 10,
// // //               ),
// // //             ),

// // //             const SizedBox(height: 22),

// // //             SizedBox(
// // //               width: 180,
// // //               child: ElevatedButton.icon(
// // //                 onPressed: onRetry,
// // //                 icon: const Icon(
// // //                   Icons.refresh_rounded,
// // //                 ),
// // //                 label: const Text(
// // //                   'Try Again',
// // //                 ),
// // //               ),
// // //             ),
// // //           ],
// // //         ),
// // //       ),
// // //     );
// // //   }
// // // }

// // // // ====================================================
// // // // EMPTY STATE
// // // // ====================================================

// // // class _EmptyState
// // //     extends StatelessWidget {
// // //   const _EmptyState();

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return const Column(
// // //       children: [
// // //         Icon(
// // //           Icons
// // //               .description_outlined,
// // //           color:
// // //               AppTheme.textSecondary,
// // //           size: 58,
// // //         ),

// // //         SizedBox(height: 18),

// // //         Text(
// // //           'No reports yet',
// // //           style: TextStyle(
// // //             color:
// // //                 AppTheme.textPrimary,
// // //             fontSize: 19,
// // //             fontWeight:
// // //                 FontWeight.w800,
// // //           ),
// // //         ),

// // //         SizedBox(height: 7),

// // //         Text(
// // //           'Submitted damage reports will appear here.',
// // //           textAlign:
// // //               TextAlign.center,
// // //           style: TextStyle(
// // //             color: AppTheme
// // //                 .textSecondary,
// // //             fontSize: 13,
// // //           ),
// // //         ),
// // //       ],
// // //     );
// // //   }
// // // }

// // // // ====================================================
// // // // FILTER EMPTY STATE
// // // // ====================================================

// // // class _NoFilterResults
// // //     extends StatelessWidget {
// // //   const _NoFilterResults();

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Container(
// // //       padding:
// // //           const EdgeInsets.symmetric(
// // //         vertical: 38,
// // //         horizontal: 20,
// // //       ),
// // //       decoration: BoxDecoration(
// // //         color: Colors.white,
// // //         borderRadius:
// // //             BorderRadius.circular(
// // //           18,
// // //         ),
// // //         border: Border.all(
// // //           color: AppTheme.border,
// // //         ),
// // //       ),
// // //       child: const Column(
// // //         children: [
// // //           Icon(
// // //             Icons
// // //                 .filter_alt_off_outlined,
// // //             color:
// // //                 AppTheme.textSecondary,
// // //             size: 36,
// // //           ),
// // //           SizedBox(height: 12),
// // //           Text(
// // //             'No reports found',
// // //             style: TextStyle(
// // //               color:
// // //                   AppTheme.textPrimary,
// // //               fontWeight:
// // //                   FontWeight.w800,
// // //             ),
// // //           ),
// // //           SizedBox(height: 5),
// // //           Text(
// // //             'There are no reports with this status.',
// // //             textAlign:
// // //                 TextAlign.center,
// // //             style: TextStyle(
// // //               color: AppTheme
// // //                   .textSecondary,
// // //               fontSize: 12,
// // //             ),
// // //           ),
// // //         ],
// // //       ),
// // //     );
// // //   }
// // // }


// // import 'package:flutter/material.dart';

// // import '../models/report.dart';
// // import '../services/api_service.dart';
// // import '../theme/app_theme.dart';

// // class ReportHistoryScreen extends StatefulWidget {
// //   const ReportHistoryScreen({super.key});

// //   @override
// //   State<ReportHistoryScreen> createState() =>
// //       _ReportHistoryScreenState();
// // }

// // class _ReportHistoryScreenState extends State<ReportHistoryScreen> {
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
// //     _reportsFuture = ApiService.getReports();
// //   }

// //   // ==================================================
// //   // REFRESH REPORTS
// //   // ==================================================

// //   Future<void> _refreshReports() async {
// //     setState(() {
// //       _loadReports();
// //     });

// //     await _reportsFuture;
// //   }

// //   // ==================================================
// //   // UPDATE STATUS
// //   // ==================================================

// //   Future<void> _showStatusSheet(
// //     DamageReport report,
// //   ) async {
// //     final String currentStatus =
// //         report.status.trim().isEmpty
// //             ? 'Pending'
// //             : report.status.trim();

// //     String? nextStatus;

// //     if (currentStatus == 'Pending') {
// //       nextStatus = 'Under Review';
// //     } else if (currentStatus ==
// //         'Under Review') {
// //       nextStatus = 'Resolved';
// //     }

// //     if (nextStatus == null) {
// //       ScaffoldMessenger.of(context)
// //           .showSnackBar(
// //         SnackBar(
// //           content: Text(
// //             'Report #${report.id} is already Resolved.',
// //           ),
// //         ),
// //       );
// //       return;
// //     }

// //     final bool? confirmed =
// //         await showModalBottomSheet<bool>(
// //       context: context,
// //       backgroundColor: Colors.transparent,
// //       builder: (sheetContext) {
// //         return Container(
// //           padding: const EdgeInsets.fromLTRB(
// //             24,
// //             22,
// //             24,
// //             28,
// //           ),
// //           decoration: const BoxDecoration(
// //             color: Colors.white,
// //             borderRadius:
// //                 BorderRadius.vertical(
// //               top: Radius.circular(24),
// //             ),
// //           ),
// //           child: SafeArea(
// //             top: false,
// //             child: Column(
// //               mainAxisSize: MainAxisSize.min,
// //               crossAxisAlignment:
// //                   CrossAxisAlignment.start,
// //               children: [
// //                 Text(
// //                   'Update Report #${report.id}',
// //                   style: const TextStyle(
// //                     fontSize: 20,
// //                     fontWeight:
// //                         FontWeight.w800,
// //                   ),
// //                 ),
// //                 const SizedBox(height: 10),
// //                 Text(
// //                   '$currentStatus  →  $nextStatus',
// //                   style: const TextStyle(
// //                     fontSize: 16,
// //                     fontWeight:
// //                         FontWeight.w700,
// //                   ),
// //                 ),
// //                 const SizedBox(height: 8),
// //                 Text(
// //                   nextStatus == 'Resolved'
// //                       ? 'Mark this report as resolved after the damage has been reviewed and handled.'
// //                       : 'Move this report to Under Review so the admin can begin assessment.',
// //                   style: TextStyle(
// //                     color:
// //                         Colors.grey.shade600,
// //                     height: 1.45,
// //                   ),
// //                 ),
// //                 const SizedBox(height: 22),
// //                 Row(
// //                   children: [
// //                     Expanded(
// //                       child: OutlinedButton(
// //                         onPressed: () =>
// //                             Navigator.pop(
// //                           sheetContext,
// //                           false,
// //                         ),
// //                         child: const Text(
// //                           'Cancel',
// //                         ),
// //                       ),
// //                     ),
// //                     const SizedBox(width: 12),
// //                     Expanded(
// //                       child: ElevatedButton(
// //                         onPressed: () =>
// //                             Navigator.pop(
// //                           sheetContext,
// //                           true,
// //                         ),
// //                         child: Text(
// //                           'Move to $nextStatus',
// //                         ),
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               ],
// //             ),
// //           ),
// //         );
// //       },
// //     );

// //     if (confirmed != true) return;

// //     try {
// //       await ApiService.updateReportStatus(
// //         report.id,
// //         nextStatus,
// //       );

// //       if (!mounted) return;

// //       setState(() {
// //         _loadReports();
// //       });

// //       ScaffoldMessenger.of(context)
// //           .showSnackBar(
// //         SnackBar(
// //           content: Text(
// //             'Report #${report.id} moved to $nextStatus.',
// //           ),
// //         ),
// //       );
// //     } catch (e) {
// //       if (!mounted) return;

// //       ScaffoldMessenger.of(context)
// //           .showSnackBar(
// //         SnackBar(
// //           content: Text(
// //             'Failed to update status: $e',
// //           ),
// //         ),
// //       );
// //     }
// //   }

// //   // ==================================================
// //   // FILTER REPORTS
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
// //   // MAIN UI
// //   // ==================================================

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: const Text(
// //           'Reports',
// //         ),
// //         actions: [
// //           IconButton(
// //             tooltip: 'Refresh',
// //             onPressed: () {
// //               setState(() {
// //                 _loadReports();
// //               });
// //             },
// //             icon: const Icon(
// //               Icons.refresh_rounded,
// //             ),
// //           ),
// //           const SizedBox(width: 6),
// //         ],
// //       ),

// //       body: FutureBuilder<List<DamageReport>>(
// //         future: _reportsFuture,
// //         builder: (context, snapshot) {
// //           // ============================================
// //           // LOADING
// //           // ============================================

// //           if (snapshot.connectionState ==
// //               ConnectionState.waiting) {
// //             return const _LoadingState();
// //           }

// //           // ============================================
// //           // ERROR
// //           // ============================================

// //           if (snapshot.hasError) {
// //             return _ErrorState(
// //               error: snapshot.error.toString(),
// //               onRetry: () {
// //                 setState(() {
// //                   _loadReports();
// //                 });
// //               },
// //             );
// //           }

// //           final List<DamageReport> reports =
// //               snapshot.data ?? [];

// //           // ============================================
// //           // EMPTY DATABASE
// //           // ============================================

// //           if (reports.isEmpty) {
// //             return RefreshIndicator(
// //               onRefresh: _refreshReports,
// //               child: ListView(
// //                 physics:
// //                     const AlwaysScrollableScrollPhysics(),
// //                 padding: const EdgeInsets.all(20),
// //                 children: [
// //                   SizedBox(
// //                     height:
// //                         MediaQuery.of(context).size.height *
// //                             0.16,
// //                   ),
// //                   const _EmptyState(),
// //                 ],
// //               ),
// //             );
// //           }

// //           final filteredReports =
// //               _filterReports(reports);

// //           // ============================================
// //           // REPORT HISTORY
// //           // ============================================

// //           return RefreshIndicator(
// //             onRefresh: _refreshReports,
// //             child: ListView(
// //               physics:
// //                   const AlwaysScrollableScrollPhysics(),
// //               padding:
// //                   const EdgeInsets.fromLTRB(
// //                 20,
// //                 8,
// //                 20,
// //                 30,
// //               ),
// //               children: [
// //                 // ======================================
// //                 // HEADER
// //                 // ======================================

// //                 const Text(
// //                   'Damage Reports',
// //                   style: TextStyle(
// //                     color: AppTheme.textPrimary,
// //                     fontSize: 26,
// //                     fontWeight: FontWeight.w900,
// //                   ),
// //                 ),

// //                 const SizedBox(height: 6),

// //                 Text(
// //                   '${reports.length} ${reports.length == 1 ? 'report' : 'reports'} recorded in the system.',
// //                   style: const TextStyle(
// //                     color: AppTheme.textSecondary,
// //                     fontSize: 13,
// //                   ),
// //                 ),

// //                 const SizedBox(height: 22),

// //                 // ======================================
// //                 // SUMMARY
// //                 // ======================================

// //                 Row(
// //                   children: [
// //                     Expanded(
// //                       child: _SummaryCard(
// //                         label: 'Total',
// //                         value: reports.length
// //                             .toString(),
// //                         icon:
// //                             Icons.description_outlined,
// //                         color: AppTheme.primary,
// //                       ),
// //                     ),

// //                     const SizedBox(width: 10),

// //                     Expanded(
// //                       child: _SummaryCard(
// //                         label: 'Pending',
// //                         value: reports
// //                             .where(
// //                               (report) =>
// //                                   report.status ==
// //                                   'Pending',
// //                             )
// //                             .length
// //                             .toString(),
// //                         icon: Icons.schedule_rounded,
// //                         color: AppTheme.warning,
// //                       ),
// //                     ),

// //                     const SizedBox(width: 10),

// //                     Expanded(
// //                       child: _SummaryCard(
// //                         label: 'Resolved',
// //                         value: reports
// //                             .where(
// //                               (report) =>
// //                                   report.status ==
// //                                   'Resolved',
// //                             )
// //                             .length
// //                             .toString(),
// //                         icon: Icons
// //                             .check_circle_outline_rounded,
// //                         color: AppTheme.success,
// //                       ),
// //                     ),
// //                   ],
// //                 ),

// //                 const SizedBox(height: 24),

// //                 // ======================================
// //                 // FILTERS
// //                 // ======================================

// //                 const Text(
// //                   'Filter by status',
// //                   style: TextStyle(
// //                     color: AppTheme.textPrimary,
// //                     fontSize: 14,
// //                     fontWeight: FontWeight.w800,
// //                   ),
// //                 ),

// //                 const SizedBox(height: 12),

// //                 SizedBox(
// //                   height: 38,
// //                   child: ListView.separated(
// //                     scrollDirection:
// //                         Axis.horizontal,
// //                     itemCount: _filters.length,
// //                     separatorBuilder:
// //                         (context, index) =>
// //                             const SizedBox(
// //                       width: 8,
// //                     ),
// //                     itemBuilder:
// //                         (context, index) {
// //                       final filter =
// //                           _filters[index];

// //                       final selected =
// //                           _selectedFilter ==
// //                               filter;

// //                       return ChoiceChip(
// //                         label: Text(
// //                           filter,
// //                         ),
// //                         selected: selected,
// //                         onSelected: (_) {
// //                           setState(() {
// //                             _selectedFilter =
// //                                 filter;
// //                           });
// //                         },
// //                         showCheckmark: false,
// //                         backgroundColor:
// //                             Colors.white,
// //                         selectedColor:
// //                             AppTheme.primary,
// //                         side: BorderSide(
// //                           color: selected
// //                               ? AppTheme.primary
// //                               : AppTheme.border,
// //                         ),
// //                         labelStyle: TextStyle(
// //                           color: selected
// //                               ? Colors.white
// //                               : AppTheme
// //                                   .textSecondary,
// //                           fontSize: 12,
// //                           fontWeight:
// //                               FontWeight.w700,
// //                         ),
// //                         shape:
// //                             RoundedRectangleBorder(
// //                           borderRadius:
// //                               BorderRadius.circular(
// //                             20,
// //                           ),
// //                         ),
// //                       );
// //                     },
// //                   ),
// //                 ),

// //                 const SizedBox(height: 22),

// //                 // ======================================
// //                 // RESULTS
// //                 // ======================================

// //                 if (filteredReports.isEmpty)
// //                   const _NoFilterResults()
// //                 else
// //                   ...filteredReports.map(
// //                     (report) => Padding(
// //                       padding:
// //                           const EdgeInsets.only(
// //                         bottom: 14,
// //                       ),
// //                       child: _ReportCard(
// //                         report: report,
// //                         onUpdateStatus: () {
// //                           _showStatusSheet(
// //                             report,
// //                           );
// //                         },
// //                       ),
// //                     ),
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
// //   final VoidCallback onUpdateStatus;

// //   const _ReportCard({
// //     required this.report,
// //     required this.onUpdateStatus,
// //   });

// //   Color _priorityColor() {
// //     switch (report.priorityLevel
// //         .toLowerCase()) {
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

// //   Color _statusColor() {
// //     switch (report.status.toLowerCase()) {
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

// //   IconData _statusIcon() {
// //     switch (report.status.toLowerCase()) {
// //       case 'pending':
// //         return Icons.schedule_rounded;

// //       case 'under review':
// //         return Icons.manage_search_rounded;

// //       case 'resolved':
// //         return Icons
// //             .check_circle_outline_rounded;

// //       default:
// //         return Icons.info_outline_rounded;
// //     }
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     final priorityColor =
// //         _priorityColor();

// //     final statusColor =
// //         _statusColor();

// //     final bool isCrack =
// //         report.prediction.toLowerCase() ==
// //             'crack';

// //     return Container(
// //       decoration: BoxDecoration(
// //         color: Colors.white,
// //         borderRadius:
// //             BorderRadius.circular(
// //           20,
// //         ),
// //         border: Border.all(
// //           color: AppTheme.border,
// //         ),
// //         boxShadow: [
// //           BoxShadow(
// //             color: Colors.black.withValues(
// //               alpha: 0.025,
// //             ),
// //             blurRadius: 18,
// //             offset: const Offset(
// //               0,
// //               5,
// //             ),
// //           ),
// //         ],
// //       ),
// //       child: Column(
// //         children: [
// //           // ============================================
// //           // TOP
// //           // ============================================

// //           Padding(
// //             padding:
// //                 const EdgeInsets.fromLTRB(
// //               17,
// //               17,
// //               17,
// //               14,
// //             ),
// //             child: Column(
// //               children: [
// //                 Row(
// //                   children: [
// //                     Container(
// //                       width: 43,
// //                       height: 43,
// //                       decoration: BoxDecoration(
// //                         color: isCrack
// //                             ? AppTheme.danger
// //                                 .withValues(
// //                                 alpha: 0.08,
// //                               )
// //                             : AppTheme.success
// //                                 .withValues(
// //                                 alpha: 0.08,
// //                               ),
// //                         borderRadius:
// //                             BorderRadius.circular(
// //                           12,
// //                         ),
// //                       ),
// //                       child: Icon(
// //                         isCrack
// //                             ? Icons
// //                                 .warning_amber_rounded
// //                             : Icons
// //                                 .verified_outlined,
// //                         color: isCrack
// //                             ? AppTheme.danger
// //                             : AppTheme.success,
// //                         size: 22,
// //                       ),
// //                     ),

// //                     const SizedBox(width: 12),

// //                     Expanded(
// //                       child: Column(
// //                         crossAxisAlignment:
// //                             CrossAxisAlignment
// //                                 .start,
// //                         children: [
// //                           Text(
// //                             'Report #${report.id}',
// //                             style:
// //                                 const TextStyle(
// //                               color: AppTheme
// //                                   .textPrimary,
// //                               fontSize: 16,
// //                               fontWeight:
// //                                   FontWeight.w800,
// //                             ),
// //                           ),

// //                           const SizedBox(
// //                             height: 3,
// //                           ),

// //                           Text(
// //                             report.prediction,
// //                             style: TextStyle(
// //                               color: isCrack
// //                                   ? AppTheme.danger
// //                                   : AppTheme.success,
// //                               fontSize: 12,
// //                               fontWeight:
// //                                   FontWeight.w700,
// //                             ),
// //                           ),
// //                         ],
// //                       ),
// //                     ),

// //                     _SmallBadge(
// //                       text: report.status,
// //                       color: statusColor,
// //                       icon: _statusIcon(),
// //                     ),
// //                   ],
// //                 ),

// //                 const SizedBox(height: 17),

// //                 // ======================================
// //                 // DAMAGE EVIDENCE + DESCRIPTION
// //                 // ======================================

// //                 _DamageEvidenceImage(
// //                   imagePath: report.imagePath,
// //                 ),

// //                 const SizedBox(height: 17),

// //                 const Align(
// //                   alignment: Alignment.centerLeft,
// //                   child: Text(
// //                     'Damage Description',
// //                     style: TextStyle(
// //                       color: AppTheme.textPrimary,
// //                       fontSize: 13,
// //                       fontWeight: FontWeight.w800,
// //                     ),
// //                   ),
// //                 ),

// //                 const SizedBox(height: 7),

// //                 Container(
// //                   width: double.infinity,
// //                   padding: const EdgeInsets.all(12),
// //                   decoration: BoxDecoration(
// //                     color: AppTheme.background,
// //                     borderRadius: BorderRadius.circular(12),
// //                     border: Border.all(
// //                       color: AppTheme.border,
// //                     ),
// //                   ),
// //                   child: Text(
// //                     report.description == null ||
// //                             report.description!.trim().isEmpty
// //                         ? 'No description provided.'
// //                         : report.description!,
// //                     style: const TextStyle(
// //                       color: AppTheme.textSecondary,
// //                       fontSize: 13,
// //                       height: 1.45,
// //                     ),
// //                   ),
// //                 ),

// //                 const SizedBox(height: 17),

// //                 // ======================================
// //                 // AI + PRIORITY
// //                 // ======================================

// //                 Row(
// //                   children: [
// //                     Expanded(
// //                       child: _MetricBox(
// //                         label: 'Confidence',
// //                         value:
// //                             '${(report.confidence * 100).toStringAsFixed(1)}%',
// //                         icon:
// //                             Icons.psychology_alt_outlined,
// //                       ),
// //                     ),

// //                     const SizedBox(width: 9),

// //                     Expanded(
// //                       child: _MetricBox(
// //                         label: 'Priority',
// //                         value:
// //                             report.priorityLevel,
// //                         icon: Icons
// //                             .priority_high_rounded,
// //                         valueColor:
// //                             priorityColor,
// //                       ),
// //                     ),

// //                     const SizedBox(width: 9),

// //                     Expanded(
// //                       child: _MetricBox(
// //                         label: 'Score',
// //                         value: report
// //                             .priorityScore
// //                             .toStringAsFixed(
// //                           2,
// //                         ),
// //                         icon:
// //                             Icons.speed_rounded,
// //                         valueColor:
// //                             priorityColor,
// //                       ),
// //                     ),
// //                   ],
// //                 ),

// //                 const SizedBox(height: 17),

// //                 // ======================================
// //                 // CONTEXT
// //                 // ======================================

// //                 _InformationRow(
// //                   icon:
// //                       Icons.apartment_outlined,
// //                   text:
// //                       '${report.buildingType} • ${report.observedCondition}',
// //                 ),

// //                 const SizedBox(height: 9),

// //                 _InformationRow(
// //                   icon:
// //                       Icons.shield_outlined,
// //                   text:
// //                       '${report.locationSensitivity} sensitivity • Frequency ${report.reportFrequency}',
// //                 ),

// //                 const SizedBox(height: 9),

// //                 _InformationRow(
// //                   icon:
// //                       Icons.location_on_outlined,
// //                   text: report.address,
// //                 ),

// //                 const SizedBox(height: 9),

// //                 _InformationRow(
// //                   icon:
// //                       Icons.my_location_rounded,
// //                   text:
// //                       '${report.latitude.toStringAsFixed(6)}, ${report.longitude.toStringAsFixed(6)}',
// //                 ),

// //                 if (report.createdAt !=
// //                     null) ...[
// //                   const SizedBox(height: 9),

// //                   _InformationRow(
// //                     icon:
// //                         Icons.access_time_rounded,
// //                     text: report.createdAt!,
// //                   ),
// //                 ],
// //               ],
// //             ),
// //           ),

// //           // ============================================
// //           // BOTTOM ACTION
// //           // ============================================

// //           Container(
// //             width: double.infinity,
// //             padding:
// //                 const EdgeInsets.fromLTRB(
// //               14,
// //               11,
// //               14,
// //               12,
// //             ),
// //             decoration: const BoxDecoration(
// //               color: AppTheme.background,
// //               borderRadius:
// //                   BorderRadius.vertical(
// //                 bottom: Radius.circular(
// //                   19,
// //                 ),
// //               ),
// //             ),
// //             child: OutlinedButton.icon(
// //               onPressed: onUpdateStatus,
// //               icon: const Icon(
// //                 Icons.edit_outlined,
// //                 size: 18,
// //               ),
// //               label: const Text(
// //                 'Update Status',
// //               ),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // // ====================================================
// // // DAMAGE EVIDENCE IMAGE
// // // ====================================================

// // class _DamageEvidenceImage extends StatelessWidget {
// //   final String? imagePath;

// //   const _DamageEvidenceImage({
// //     required this.imagePath,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     final imageUrl =
// //         ApiService.getDamageImageUrl(imagePath);

// //     if (imageUrl == null) {
// //       return _placeholder(
// //         Icons.image_not_supported_outlined,
// //         'No damage image available',
// //       );
// //     }

// //     return ClipRRect(
// //       borderRadius: BorderRadius.circular(14),
// //       child: Image.network(
// //         imageUrl,
// //         width: double.infinity,
// //         height: 210,
// //         fit: BoxFit.cover,
// //         loadingBuilder: (
// //           context,
// //           child,
// //           loadingProgress,
// //         ) {
// //           if (loadingProgress == null) {
// //             return child;
// //           }
// //           return Container(
// //             height: 210,
// //             alignment: Alignment.center,
// //             color: AppTheme.background,
// //             child:
// //                 const CircularProgressIndicator(),
// //           );
// //         },
// //         errorBuilder: (
// //           context,
// //           error,
// //           stackTrace,
// //         ) {
// //           return _placeholder(
// //             Icons.broken_image_outlined,
// //             'Unable to load damage image',
// //           );
// //         },
// //       ),
// //     );
// //   }

// //   Widget _placeholder(
// //     IconData icon,
// //     String text,
// //   ) {
// //     return Container(
// //       width: double.infinity,
// //       height: 170,
// //       alignment: Alignment.center,
// //       decoration: BoxDecoration(
// //         color: AppTheme.background,
// //         borderRadius: BorderRadius.circular(14),
// //         border: Border.all(
// //           color: AppTheme.border,
// //         ),
// //       ),
// //       child: Column(
// //         mainAxisSize: MainAxisSize.min,
// //         children: [
// //           Icon(
// //             icon,
// //             color: AppTheme.textSecondary,
// //             size: 36,
// //           ),
// //           const SizedBox(height: 8),
// //           Text(
// //             text,
// //             style: const TextStyle(
// //               color: AppTheme.textSecondary,
// //               fontSize: 13,
// //               fontWeight: FontWeight.w600,
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // // ====================================================
// // // METRIC BOX
// // // ====================================================

// // class _MetricBox extends StatelessWidget {
// //   final String label;
// //   final String value;
// //   final IconData icon;
// //   final Color? valueColor;

// //   const _MetricBox({
// //     required this.label,
// //     required this.value,
// //     required this.icon,
// //     this.valueColor,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       padding:
// //           const EdgeInsets.symmetric(
// //         horizontal: 9,
// //         vertical: 11,
// //       ),
// //       decoration: BoxDecoration(
// //         color: AppTheme.background,
// //         borderRadius:
// //             BorderRadius.circular(
// //           12,
// //         ),
// //       ),
// //       child: Column(
// //         children: [
// //           Icon(
// //             icon,
// //             color: AppTheme.textSecondary,
// //             size: 17,
// //           ),

// //           const SizedBox(height: 6),

// //           Text(
// //             value,
// //             maxLines: 1,
// //             overflow:
// //                 TextOverflow.ellipsis,
// //             style: TextStyle(
// //               color: valueColor ??
// //                   AppTheme.textPrimary,
// //               fontSize: 13,
// //               fontWeight:
// //                   FontWeight.w800,
// //             ),
// //           ),

// //           const SizedBox(height: 2),

// //           Text(
// //             label,
// //             style: const TextStyle(
// //               color:
// //                   AppTheme.textSecondary,
// //               fontSize: 9.5,
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // // ====================================================
// // // INFORMATION ROW
// // // ====================================================

// // class _InformationRow
// //     extends StatelessWidget {
// //   final IconData icon;
// //   final String text;

// //   const _InformationRow({
// //     required this.icon,
// //     required this.text,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return Row(
// //       crossAxisAlignment:
// //           CrossAxisAlignment.start,
// //       children: [
// //         Icon(
// //           icon,
// //           size: 17,
// //           color:
// //               AppTheme.textSecondary,
// //         ),

// //         const SizedBox(width: 8),

// //         Expanded(
// //           child: Text(
// //             text,
// //             style: const TextStyle(
// //               color:
// //                   AppTheme.textSecondary,
// //               fontSize: 12,
// //               height: 1.35,
// //             ),
// //           ),
// //         ),
// //       ],
// //     );
// //   }
// // }

// // // ====================================================
// // // SMALL BADGE
// // // ====================================================

// // class _SmallBadge extends StatelessWidget {
// //   final String text;
// //   final Color color;
// //   final IconData icon;

// //   const _SmallBadge({
// //     required this.text,
// //     required this.color,
// //     required this.icon,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       padding:
// //           const EdgeInsets.symmetric(
// //         horizontal: 9,
// //         vertical: 6,
// //       ),
// //       decoration: BoxDecoration(
// //         color: color.withValues(
// //           alpha: 0.08,
// //         ),
// //         borderRadius:
// //             BorderRadius.circular(
// //           20,
// //         ),
// //         border: Border.all(
// //           color: color.withValues(
// //             alpha: 0.15,
// //           ),
// //         ),
// //       ),
// //       child: Row(
// //         mainAxisSize:
// //             MainAxisSize.min,
// //         children: [
// //           Icon(
// //             icon,
// //             color: color,
// //             size: 13,
// //           ),

// //           const SizedBox(width: 4),

// //           Text(
// //             text,
// //             style: TextStyle(
// //               color: color,
// //               fontSize: 10,
// //               fontWeight:
// //                   FontWeight.w800,
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // // ====================================================
// // // STATUS OPTION
// // // ====================================================

// // class _StatusOption
// //     extends StatelessWidget {
// //   final String title;
// //   final String subtitle;
// //   final IconData icon;
// //   final Color color;
// //   final bool selected;
// //   final VoidCallback onTap;

// //   const _StatusOption({
// //     required this.title,
// //     required this.subtitle,
// //     required this.icon,
// //     required this.color,
// //     required this.selected,
// //     required this.onTap,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return Material(
// //       color: Colors.transparent,
// //       child: InkWell(
// //         onTap: onTap,
// //         borderRadius:
// //             BorderRadius.circular(
// //           15,
// //         ),
// //         child: Ink(
// //           padding:
// //               const EdgeInsets.all(
// //             14,
// //           ),
// //           decoration: BoxDecoration(
// //             color: selected
// //                 ? color.withValues(
// //                     alpha: 0.07,
// //                   )
// //                 : Colors.white,
// //             borderRadius:
// //                 BorderRadius.circular(
// //               15,
// //             ),
// //             border: Border.all(
// //               color: selected
// //                   ? color.withValues(
// //                       alpha: 0.35,
// //                     )
// //                   : AppTheme.border,
// //               width: selected
// //                   ? 1.4
// //                   : 1,
// //             ),
// //           ),
// //           child: Row(
// //             children: [
// //               Container(
// //                 width: 42,
// //                 height: 42,
// //                 decoration:
// //                     BoxDecoration(
// //                   color: color
// //                       .withValues(
// //                     alpha: 0.10,
// //                   ),
// //                   borderRadius:
// //                       BorderRadius.circular(
// //                     12,
// //                   ),
// //                 ),
// //                 child: Icon(
// //                   icon,
// //                   color: color,
// //                   size: 21,
// //                 ),
// //               ),

// //               const SizedBox(width: 12),

// //               Expanded(
// //                 child: Column(
// //                   crossAxisAlignment:
// //                       CrossAxisAlignment
// //                           .start,
// //                   children: [
// //                     Text(
// //                       title,
// //                       style: TextStyle(
// //                         color: selected
// //                             ? color
// //                             : AppTheme
// //                                 .textPrimary,
// //                         fontSize: 14,
// //                         fontWeight:
// //                             FontWeight.w800,
// //                       ),
// //                     ),

// //                     const SizedBox(
// //                       height: 3,
// //                     ),

// //                     Text(
// //                       subtitle,
// //                       style:
// //                           const TextStyle(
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

// //               Icon(
// //                 selected
// //                     ? Icons
// //                         .radio_button_checked_rounded
// //                     : Icons
// //                         .radio_button_off_rounded,
// //                 color: selected
// //                     ? color
// //                     : AppTheme.border,
// //                 size: 21,
// //               ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }

// // // ====================================================
// // // SUMMARY CARD
// // // ====================================================

// // class _SummaryCard
// //     extends StatelessWidget {
// //   final String label;
// //   final String value;
// //   final IconData icon;
// //   final Color color;

// //   const _SummaryCard({
// //     required this.label,
// //     required this.value,
// //     required this.icon,
// //     required this.color,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       padding:
// //           const EdgeInsets.symmetric(
// //         vertical: 14,
// //         horizontal: 8,
// //       ),
// //       decoration: BoxDecoration(
// //         color: Colors.white,
// //         borderRadius:
// //             BorderRadius.circular(
// //           15,
// //         ),
// //         border: Border.all(
// //           color: AppTheme.border,
// //         ),
// //       ),
// //       child: Column(
// //         children: [
// //           Container(
// //             width: 34,
// //             height: 34,
// //             decoration:
// //                 BoxDecoration(
// //               color: color.withValues(
// //                 alpha: 0.08,
// //               ),
// //               borderRadius:
// //                   BorderRadius.circular(
// //                 10,
// //               ),
// //             ),
// //             child: Icon(
// //               icon,
// //               color: color,
// //               size: 18,
// //             ),
// //           ),

// //           const SizedBox(height: 8),

// //           Text(
// //             value,
// //             style: const TextStyle(
// //               color:
// //                   AppTheme.textPrimary,
// //               fontSize: 20,
// //               fontWeight:
// //                   FontWeight.w900,
// //             ),
// //           ),

// //           const SizedBox(height: 2),

// //           Text(
// //             label,
// //             style: const TextStyle(
// //               color:
// //                   AppTheme.textSecondary,
// //               fontSize: 10,
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // // ====================================================
// // // LOADING STATE
// // // ====================================================

// // class _LoadingState
// //     extends StatelessWidget {
// //   const _LoadingState();

// //   @override
// //   Widget build(BuildContext context) {
// //     return const Center(
// //       child: Column(
// //         mainAxisSize:
// //             MainAxisSize.min,
// //         children: [
// //           CircularProgressIndicator(),
// //           SizedBox(height: 14),
// //           Text(
// //             'Loading reports...',
// //             style: TextStyle(
// //               color:
// //                   AppTheme.textSecondary,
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

// // class _ErrorState
// //     extends StatelessWidget {
// //   final String error;
// //   final VoidCallback onRetry;

// //   const _ErrorState({
// //     required this.error,
// //     required this.onRetry,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return Center(
// //       child: SingleChildScrollView(
// //         padding:
// //             const EdgeInsets.all(
// //           28,
// //         ),
// //         child: Column(
// //           children: [
// //             Container(
// //               width: 76,
// //               height: 76,
// //               decoration:
// //                   BoxDecoration(
// //                 color: AppTheme.danger
// //                     .withValues(
// //                   alpha: 0.08,
// //                 ),
// //                 shape: BoxShape.circle,
// //               ),
// //               child: const Icon(
// //                 Icons
// //                     .cloud_off_outlined,
// //                 color:
// //                     AppTheme.danger,
// //                 size: 36,
// //               ),
// //             ),

// //             const SizedBox(height: 20),

// //             const Text(
// //               'Unable to load reports',
// //               textAlign:
// //                   TextAlign.center,
// //               style: TextStyle(
// //                 color:
// //                     AppTheme.textPrimary,
// //                 fontSize: 20,
// //                 fontWeight:
// //                     FontWeight.w800,
// //               ),
// //             ),

// //             const SizedBox(height: 8),

// //             const Text(
// //               'Check that the backend is running and try again.',
// //               textAlign:
// //                   TextAlign.center,
// //               style: TextStyle(
// //                 color: AppTheme
// //                     .textSecondary,
// //                 fontSize: 13,
// //               ),
// //             ),

// //             const SizedBox(height: 10),

// //             Text(
// //               error,
// //               textAlign:
// //                   TextAlign.center,
// //               maxLines: 4,
// //               overflow:
// //                   TextOverflow.ellipsis,
// //               style: const TextStyle(
// //                 color: AppTheme
// //                     .textSecondary,
// //                 fontSize: 10,
// //               ),
// //             ),

// //             const SizedBox(height: 22),

// //             SizedBox(
// //               width: 180,
// //               child: ElevatedButton.icon(
// //                 onPressed: onRetry,
// //                 icon: const Icon(
// //                   Icons.refresh_rounded,
// //                 ),
// //                 label: const Text(
// //                   'Try Again',
// //                 ),
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }

// // // ====================================================
// // // EMPTY STATE
// // // ====================================================

// // class _EmptyState
// //     extends StatelessWidget {
// //   const _EmptyState();

// //   @override
// //   Widget build(BuildContext context) {
// //     return const Column(
// //       children: [
// //         Icon(
// //           Icons
// //               .description_outlined,
// //           color:
// //               AppTheme.textSecondary,
// //           size: 58,
// //         ),

// //         SizedBox(height: 18),

// //         Text(
// //           'No reports yet',
// //           style: TextStyle(
// //             color:
// //                 AppTheme.textPrimary,
// //             fontSize: 19,
// //             fontWeight:
// //                 FontWeight.w800,
// //           ),
// //         ),

// //         SizedBox(height: 7),

// //         Text(
// //           'Submitted damage reports will appear here.',
// //           textAlign:
// //               TextAlign.center,
// //           style: TextStyle(
// //             color: AppTheme
// //                 .textSecondary,
// //             fontSize: 13,
// //           ),
// //         ),
// //       ],
// //     );
// //   }
// // }

// // // ====================================================
// // // FILTER EMPTY STATE
// // // ====================================================

// // class _NoFilterResults
// //     extends StatelessWidget {
// //   const _NoFilterResults();

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       padding:
// //           const EdgeInsets.symmetric(
// //         vertical: 38,
// //         horizontal: 20,
// //       ),
// //       decoration: BoxDecoration(
// //         color: Colors.white,
// //         borderRadius:
// //             BorderRadius.circular(
// //           18,
// //         ),
// //         border: Border.all(
// //           color: AppTheme.border,
// //         ),
// //       ),
// //       child: const Column(
// //         children: [
// //           Icon(
// //             Icons
// //                 .filter_alt_off_outlined,
// //             color:
// //                 AppTheme.textSecondary,
// //             size: 36,
// //           ),
// //           SizedBox(height: 12),
// //           Text(
// //             'No reports found',
// //             style: TextStyle(
// //               color:
// //                   AppTheme.textPrimary,
// //               fontWeight:
// //                   FontWeight.w800,
// //             ),
// //           ),
// //           SizedBox(height: 5),
// //           Text(
// //             'There are no reports with this status.',
// //             textAlign:
// //                 TextAlign.center,
// //             style: TextStyle(
// //               color: AppTheme
// //                   .textSecondary,
// //               fontSize: 12,
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// import 'package:flutter/material.dart';

// import '../models/report.dart';
// import '../services/api_service.dart';


// class _Ui {
//   static const Color navy = Color(0xFF071E3D);
//   static const Color navyLight = Color(0xFF124E78);
//   static const Color teal = Color(0xFF0B8C8F);
//   static const Color accent = Color(0xFF0EA5A4);
//   static const Color dark = Color(0xFF0F172A);
//   static const Color muted = Color(0xFF64748B);
//   static const Color background = Color(0xFFF4F7FB);
//   static const Color border = Color(0xFFE2E8F0);
//   static const Color danger = Color(0xFFDC2626);
//   static const Color warning = Color(0xFFF59E0B);
//   static const Color success = Color(0xFF16A34A);
// }

// class ReportHistoryScreen extends StatefulWidget {
//   const ReportHistoryScreen({super.key});

//   @override
//   State<ReportHistoryScreen> createState() =>
//       _ReportHistoryScreenState();
// }

// class _ReportHistoryScreenState extends State<ReportHistoryScreen> {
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
//     _reportsFuture = ApiService.getReports();
//   }

//   // ==================================================
//   // REFRESH REPORTS
//   // ==================================================

//   Future<void> _refreshReports() async {
//     setState(() {
//       _loadReports();
//     });

//     await _reportsFuture;
//   }

//   // ==================================================
//   // UPDATE STATUS
//   // ==================================================

//   Future<void> _showStatusSheet(
//     DamageReport report,
//   ) async {
//     final String currentStatus =
//         report.status.trim().isEmpty
//             ? 'Pending'
//             : report.status.trim();

//     String? nextStatus;

//     if (currentStatus == 'Pending') {
//       nextStatus = 'Under Review';
//     } else if (currentStatus ==
//         'Under Review') {
//       nextStatus = 'Resolved';
//     }

//     if (nextStatus == null) {
//       ScaffoldMessenger.of(context)
//           .showSnackBar(
//         SnackBar(
//           content: Text(
//             'Report #${report.id} is already Resolved.',
//           ),
//         ),
//       );
//       return;
//     }

//     final bool? confirmed =
//         await showModalBottomSheet<bool>(
//       context: context,
//       backgroundColor: Colors.transparent,
//       builder: (sheetContext) {
//         return Container(
//           padding: const EdgeInsets.fromLTRB(
//             24,
//             22,
//             24,
//             28,
//           ),
//           decoration: const BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.vertical(
//               top: Radius.circular(28),
//             ),
//           ),
//           child: SafeArea(
//             top: false,
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               crossAxisAlignment:
//                   CrossAxisAlignment.start,
//               children: [
//                 Center(
//                   child: Container(
//                     width: 44,
//                     height: 4,
//                     decoration: BoxDecoration(
//                       color: _Ui.border,
//                       borderRadius: BorderRadius.circular(20),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 20),
//                 Container(
//                   width: 48,
//                   height: 48,
//                   decoration: BoxDecoration(
//                     gradient: const LinearGradient(
//                       colors: [_Ui.navyLight, _Ui.teal],
//                     ),
//                     borderRadius: BorderRadius.circular(14),
//                   ),
//                   child: const Icon(
//                     Icons.published_with_changes_rounded,
//                     color: Colors.white,
//                   ),
//                 ),
//                 const SizedBox(height: 14),
//                 Text(
//                   'Update Report #${report.id}',
//                   style: const TextStyle(
//                     fontSize: 20,
//                     fontWeight:
//                         FontWeight.w800,
//                   ),
//                 ),
//                 const SizedBox(height: 10),
//                 Text(
//                   '$currentStatus  →  $nextStatus',
//                   style: const TextStyle(
//                     fontSize: 16,
//                     fontWeight:
//                         FontWeight.w700,
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 Text(
//                   nextStatus == 'Resolved'
//                       ? 'Mark this report as resolved after the damage has been reviewed and handled.'
//                       : 'Move this report to Under Review so the admin can begin assessment.',
//                   style: TextStyle(
//                     color:
//                         Colors.grey.shade600,
//                     height: 1.45,
//                   ),
//                 ),
//                 const SizedBox(height: 22),
//                 Row(
//                   children: [
//                     Expanded(
//                       child: OutlinedButton(
//                         onPressed: () =>
//                             Navigator.pop(
//                           sheetContext,
//                           false,
//                         ),
//                         child: const Text(
//                           'Cancel',
//                         ),
//                       ),
//                     ),
//                     const SizedBox(width: 12),
//                     Expanded(
//                       child: ElevatedButton(
//                         onPressed: () =>
//                             Navigator.pop(
//                           sheetContext,
//                           true,
//                         ),
//                         child: Text(
//                           'Move to $nextStatus',
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );

//     if (confirmed != true) return;

//     try {
//       await ApiService.updateReportStatus(
//         report.id,
//         nextStatus,
//       );

//       if (!mounted) return;

//       setState(() {
//         _loadReports();
//       });

//       ScaffoldMessenger.of(context)
//           .showSnackBar(
//         SnackBar(
//           content: Text(
//             'Report #${report.id} moved to $nextStatus.',
//           ),
//         ),
//       );
//     } catch (e) {
//       if (!mounted) return;

//       ScaffoldMessenger.of(context)
//           .showSnackBar(
//         SnackBar(
//           content: Text(
//             'Failed to update status: $e',
//           ),
//         ),
//       );
//     }
//   }

//   // ==================================================
//   // FILTER REPORTS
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
//   // MAIN UI
//   // ==================================================

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: _Ui.background,
//       appBar: AppBar(
//         elevation: 0,
//         scrolledUnderElevation: 0,
//         backgroundColor: _Ui.background,
//         foregroundColor: _Ui.navy,
//         titleSpacing: 4,
//         title: const Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               'REPORT CENTER',
//               style: TextStyle(
//                 color: _Ui.navy,
//                 fontSize: 16,
//                 fontWeight: FontWeight.w900,
//                 letterSpacing: 0.7,
//               ),
//             ),
//             SizedBox(height: 1),
//             Text(
//               'Structural damage workflow',
//               style: TextStyle(
//                 color: _Ui.muted,
//                 fontSize: 10.5,
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//           ],
//         ),
//         actions: [
//           Padding(
//             padding: const EdgeInsets.only(right: 8),
//             child: Container(
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(12),
//                 border: Border.all(color: _Ui.border),
//               ),
//               child: IconButton(
//                 tooltip: 'Refresh',
//                 color: _Ui.navy,
//                 onPressed: () {
//                   setState(() {
//                     _loadReports();
//                   });
//                 },
//                 icon: const Icon(Icons.refresh_rounded),
//               ),
//             ),
//           ),
//           const SizedBox(width: 6),
//         ],
//       ),

//       body: FutureBuilder<List<DamageReport>>(
//         future: _reportsFuture,
//         builder: (context, snapshot) {
//           // ============================================
//           // LOADING
//           // ============================================

//           if (snapshot.connectionState ==
//               ConnectionState.waiting) {
//             return const _LoadingState();
//           }

//           // ============================================
//           // ERROR
//           // ============================================

//           if (snapshot.hasError) {
//             return _ErrorState(
//               error: snapshot.error.toString(),
//               onRetry: () {
//                 setState(() {
//                   _loadReports();
//                 });
//               },
//             );
//           }

//           final List<DamageReport> reports =
//               snapshot.data ?? [];

//           // ============================================
//           // EMPTY DATABASE
//           // ============================================

//           if (reports.isEmpty) {
//             return RefreshIndicator(
//               onRefresh: _refreshReports,
//               child: ListView(
//                 physics:
//                     const AlwaysScrollableScrollPhysics(),
//                 padding: const EdgeInsets.all(20),
//                 children: [
//                   SizedBox(
//                     height:
//                         MediaQuery.of(context).size.height *
//                             0.16,
//                   ),
//                   const _EmptyState(),
//                 ],
//               ),
//             );
//           }

//           final filteredReports =
//               _filterReports(reports);

//           // ============================================
//           // REPORT HISTORY
//           // ============================================

//           return RefreshIndicator(
//             onRefresh: _refreshReports,
//             child: ListView(
//               physics:
//                   const AlwaysScrollableScrollPhysics(),
//               padding:
//                   const EdgeInsets.fromLTRB(
//                 20,
//                 8,
//                 20,
//                 30,
//               ),
//               children: [
//                 // ======================================
//                 // HEADER
//                 // ======================================

//                 Container(
//                   width: double.infinity,
//                   padding: const EdgeInsets.all(22),
//                   decoration: BoxDecoration(
//                     gradient: const LinearGradient(
//                       begin: Alignment.topLeft,
//                       end: Alignment.bottomRight,
//                       colors: [_Ui.navy, _Ui.navyLight, _Ui.teal],
//                     ),
//                     borderRadius: BorderRadius.circular(24),
//                     boxShadow: [
//                       BoxShadow(
//                         color: _Ui.navy.withValues(alpha: 0.16),
//                         blurRadius: 28,
//                         offset: const Offset(0, 12),
//                       ),
//                     ],
//                   ),
//                   child: Stack(
//                     children: [
//                       Positioned(
//                         right: -20,
//                         top: -30,
//                         child: Container(
//                           width: 110,
//                           height: 110,
//                           decoration: BoxDecoration(
//                             shape: BoxShape.circle,
//                             color: Colors.white.withValues(alpha: 0.06),
//                           ),
//                         ),
//                       ),
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Container(
//                             padding: const EdgeInsets.symmetric(
//                               horizontal: 10,
//                               vertical: 6,
//                             ),
//                             decoration: BoxDecoration(
//                               color: Colors.white.withValues(alpha: 0.12),
//                               borderRadius: BorderRadius.circular(20),
//                               border: Border.all(
//                                 color: Colors.white.withValues(alpha: 0.15),
//                               ),
//                             ),
//                             child: const Row(
//                               mainAxisSize: MainAxisSize.min,
//                               children: [
//                                 Icon(
//                                   Icons.admin_panel_settings_outlined,
//                                   color: Colors.white,
//                                   size: 14,
//                                 ),
//                                 SizedBox(width: 6),
//                                 Text(
//                                   'ADMIN WORKFLOW',
//                                   style: TextStyle(
//                                     color: Colors.white,
//                                     fontSize: 10,
//                                     fontWeight: FontWeight.w800,
//                                     letterSpacing: 0.7,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                           const SizedBox(height: 16),
//                           const Text(
//                             'Damage Reports',
//                             style: TextStyle(
//                               color: Colors.white,
//                               fontSize: 27,
//                               fontWeight: FontWeight.w900,
//                             ),
//                           ),
//                           const SizedBox(height: 6),
//                           Text(
//                             '${reports.length} ${reports.length == 1 ? 'report' : 'reports'} recorded • Review, prioritize and track progress.',
//                             style: TextStyle(
//                               color: Colors.white.withValues(alpha: 0.78),
//                               fontSize: 12.5,
//                               height: 1.45,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),

//                 const SizedBox(height: 20),

//                 // ======================================
//                 // SUMMARY
//                 // ======================================

//                 Row(
//                   children: [
//                     Expanded(
//                       child: _SummaryCard(
//                         label: 'Total',
//                         value: reports.length
//                             .toString(),
//                         icon:
//                             Icons.description_outlined,
//                         color: _Ui.navy,
//                       ),
//                     ),

//                     const SizedBox(width: 10),

//                     Expanded(
//                       child: _SummaryCard(
//                         label: 'Pending',
//                         value: reports
//                             .where(
//                               (report) =>
//                                   report.status ==
//                                   'Pending',
//                             )
//                             .length
//                             .toString(),
//                         icon: Icons.schedule_rounded,
//                         color: _Ui.warning,
//                       ),
//                     ),

//                     const SizedBox(width: 10),

//                     Expanded(
//                       child: _SummaryCard(
//                         label: 'Resolved',
//                         value: reports
//                             .where(
//                               (report) =>
//                                   report.status ==
//                                   'Resolved',
//                             )
//                             .length
//                             .toString(),
//                         icon: Icons
//                             .check_circle_outline_rounded,
//                         color: _Ui.success,
//                       ),
//                     ),
//                   ],
//                 ),

//                 const SizedBox(height: 24),

//                 // ======================================
//                 // FILTERS
//                 // ======================================

//                 const Text(
//                   'Filter by status',
//                   style: TextStyle(
//                     color: _Ui.dark,
//                     fontSize: 14,
//                     fontWeight: FontWeight.w800,
//                   ),
//                 ),

//                 const SizedBox(height: 12),

//                 SizedBox(
//                   height: 38,
//                   child: ListView.separated(
//                     scrollDirection:
//                         Axis.horizontal,
//                     itemCount: _filters.length,
//                     separatorBuilder:
//                         (context, index) =>
//                             const SizedBox(
//                       width: 8,
//                     ),
//                     itemBuilder:
//                         (context, index) {
//                       final filter =
//                           _filters[index];

//                       final selected =
//                           _selectedFilter ==
//                               filter;

//                       return ChoiceChip(
//                         label: Text(
//                           filter,
//                         ),
//                         selected: selected,
//                         onSelected: (_) {
//                           setState(() {
//                             _selectedFilter =
//                                 filter;
//                           });
//                         },
//                         showCheckmark: false,
//                         backgroundColor:
//                             Colors.white,
//                         selectedColor:
//                             _Ui.navy,
//                         side: BorderSide(
//                           color: selected
//                               ? _Ui.navy
//                               : _Ui.border,
//                         ),
//                         labelStyle: TextStyle(
//                           color: selected
//                               ? Colors.white
//                               : AppTheme
//                                   .textSecondary,
//                           fontSize: 12,
//                           fontWeight:
//                               FontWeight.w700,
//                         ),
//                         shape:
//                             RoundedRectangleBorder(
//                           borderRadius:
//                               BorderRadius.circular(
//                             20,
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//                 ),

//                 const SizedBox(height: 22),

//                 // ======================================
//                 // RESULTS
//                 // ======================================

//                 if (filteredReports.isEmpty)
//                   const _NoFilterResults()
//                 else
//                   ...filteredReports.map(
//                     (report) => Padding(
//                       padding:
//                           const EdgeInsets.only(
//                         bottom: 14,
//                       ),
//                       child: _ReportCard(
//                         report: report,
//                         onUpdateStatus: () {
//                           _showStatusSheet(
//                             report,
//                           );
//                         },
//                       ),
//                     ),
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
//   final VoidCallback onUpdateStatus;

//   const _ReportCard({
//     required this.report,
//     required this.onUpdateStatus,
//   });

//   Color _priorityColor() {
//     switch (report.priorityLevel
//         .toLowerCase()) {
//       case 'high':
//         return _Ui.danger;

//       case 'medium':
//         return _Ui.warning;

//       case 'low':
//         return const Color(
//           0xFFE3A008,
//         );

//       case 'normal':
//         return _Ui.success;

//       default:
//         return _Ui.muted;
//     }
//   }

//   Color _statusColor() {
//     switch (report.status.toLowerCase()) {
//       case 'pending':
//         return _Ui.warning;

//       case 'under review':
//         return _Ui.teal;

//       case 'resolved':
//         return _Ui.success;

//       default:
//         return _Ui.muted;
//     }
//   }

//   IconData _statusIcon() {
//     switch (report.status.toLowerCase()) {
//       case 'pending':
//         return Icons.schedule_rounded;

//       case 'under review':
//         return Icons.manage_search_rounded;

//       case 'resolved':
//         return Icons
//             .check_circle_outline_rounded;

//       default:
//         return Icons.info_outline_rounded;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final priorityColor =
//         _priorityColor();

//     final statusColor =
//         _statusColor();

//     final bool isCrack =
//         report.prediction.toLowerCase() ==
//             'crack';

//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius:
//             BorderRadius.circular(
//           20,
//         ),
//         border: Border.all(
//           color: _Ui.border,
//         ),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withValues(
//               alpha: 0.025,
//             ),
//             blurRadius: 18,
//             offset: const Offset(
//               0,
//               5,
//             ),
//           ),
//         ],
//       ),
//       child: Column(
//         children: [
//           // ============================================
//           // TOP
//           // ============================================

//           Padding(
//             padding:
//                 const EdgeInsets.fromLTRB(
//               17,
//               17,
//               17,
//               14,
//             ),
//             child: Column(
//               children: [
//                 Row(
//                   children: [
//                     Container(
//                       width: 43,
//                       height: 43,
//                       decoration: BoxDecoration(
//                         color: isCrack
//                             ? _Ui.danger
//                                 .withValues(
//                                 alpha: 0.08,
//                               )
//                             : _Ui.success
//                                 .withValues(
//                                 alpha: 0.08,
//                               ),
//                         borderRadius:
//                             BorderRadius.circular(
//                           12,
//                         ),
//                       ),
//                       child: Icon(
//                         isCrack
//                             ? Icons
//                                 .warning_amber_rounded
//                             : Icons
//                                 .verified_outlined,
//                         color: isCrack
//                             ? _Ui.danger
//                             : _Ui.success,
//                         size: 22,
//                       ),
//                     ),

//                     const SizedBox(width: 12),

//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment:
//                             CrossAxisAlignment
//                                 .start,
//                         children: [
//                           Text(
//                             'Report #${report.id}',
//                             style:
//                                 const TextStyle(
//                               color: AppTheme
//                                   .textPrimary,
//                               fontSize: 16,
//                               fontWeight:
//                                   FontWeight.w800,
//                             ),
//                           ),

//                           const SizedBox(
//                             height: 3,
//                           ),

//                           Text(
//                             report.prediction,
//                             style: TextStyle(
//                               color: isCrack
//                                   ? _Ui.danger
//                                   : _Ui.success,
//                               fontSize: 12,
//                               fontWeight:
//                                   FontWeight.w700,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),

//                     _SmallBadge(
//                       text: report.status,
//                       color: statusColor,
//                       icon: _statusIcon(),
//                     ),
//                   ],
//                 ),

//                 const SizedBox(height: 17),

//                 // ======================================
//                 // DAMAGE EVIDENCE + DESCRIPTION
//                 // ======================================

//                 _DamageEvidenceImage(
//                   imagePath: report.imagePath,
//                 ),

//                 const SizedBox(height: 17),

//                 const Align(
//                   alignment: Alignment.centerLeft,
//                   child: Text(
//                     'Damage Description',
//                     style: TextStyle(
//                       color: _Ui.dark,
//                       fontSize: 13,
//                       fontWeight: FontWeight.w800,
//                     ),
//                   ),
//                 ),

//                 const SizedBox(height: 7),

//                 Container(
//                   width: double.infinity,
//                   padding: const EdgeInsets.all(12),
//                   decoration: BoxDecoration(
//                     color: _Ui.background,
//                     borderRadius: BorderRadius.circular(12),
//                     border: Border.all(
//                       color: _Ui.border,
//                     ),
//                   ),
//                   child: Text(
//                     report.description == null ||
//                             report.description!.trim().isEmpty
//                         ? 'No description provided.'
//                         : report.description!,
//                     style: const TextStyle(
//                       color: _Ui.muted,
//                       fontSize: 13,
//                       height: 1.45,
//                     ),
//                   ),
//                 ),

//                 const SizedBox(height: 17),

//                 // ======================================
//                 // AI + PRIORITY
//                 // ======================================

//                 Row(
//                   children: [
//                     Expanded(
//                       child: _MetricBox(
//                         label: 'Confidence',
//                         value:
//                             '${(report.confidence * 100).toStringAsFixed(1)}%',
//                         icon:
//                             Icons.psychology_alt_outlined,
//                       ),
//                     ),

//                     const SizedBox(width: 9),

//                     Expanded(
//                       child: _MetricBox(
//                         label: 'Priority',
//                         value:
//                             report.priorityLevel,
//                         icon: Icons
//                             .priority_high_rounded,
//                         valueColor:
//                             priorityColor,
//                       ),
//                     ),

//                     const SizedBox(width: 9),

//                     Expanded(
//                       child: _MetricBox(
//                         label: 'Score',
//                         value: report
//                             .priorityScore
//                             .toStringAsFixed(
//                           2,
//                         ),
//                         icon:
//                             Icons.speed_rounded,
//                         valueColor:
//                             priorityColor,
//                       ),
//                     ),
//                   ],
//                 ),

//                 const SizedBox(height: 17),

//                 // ======================================
//                 // CONTEXT
//                 // ======================================

//                 _InformationRow(
//                   icon:
//                       Icons.apartment_outlined,
//                   text:
//                       '${report.buildingType} • ${report.observedCondition}',
//                 ),

//                 const SizedBox(height: 9),

//                 _InformationRow(
//                   icon:
//                       Icons.shield_outlined,
//                   text:
//                       '${report.locationSensitivity} sensitivity • Frequency ${report.reportFrequency}',
//                 ),

//                 const SizedBox(height: 9),

//                 _InformationRow(
//                   icon:
//                       Icons.location_on_outlined,
//                   text: report.address,
//                 ),

//                 const SizedBox(height: 9),

//                 _InformationRow(
//                   icon:
//                       Icons.my_location_rounded,
//                   text:
//                       '${report.latitude.toStringAsFixed(6)}, ${report.longitude.toStringAsFixed(6)}',
//                 ),

//                 if (report.createdAt !=
//                     null) ...[
//                   const SizedBox(height: 9),

//                   _InformationRow(
//                     icon:
//                         Icons.access_time_rounded,
//                     text: report.createdAt!,
//                   ),
//                 ],
//               ],
//             ),
//           ),

//           // ============================================
//           // BOTTOM ACTION
//           // ============================================

//           Container(
//             width: double.infinity,
//             padding:
//                 const EdgeInsets.fromLTRB(
//               14,
//               11,
//               14,
//               12,
//             ),
//             decoration: const BoxDecoration(
//               color: _Ui.background,
//               borderRadius:
//                   BorderRadius.vertical(
//                 bottom: Radius.circular(
//                   19,
//                 ),
//               ),
//             ),
//             child: SizedBox(
//               height: 46,
//               child: OutlinedButton.icon(
//                 onPressed: onUpdateStatus,
//                 style: OutlinedButton.styleFrom(
//                   foregroundColor: _Ui.navy,
//                   side: const BorderSide(color: _Ui.navy),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(13),
//                   ),
//                 ),
//                 icon: const Icon(
//                   Icons.published_with_changes_rounded,
//                   size: 18,
//                 ),
//                 label: const Text(
//                   'Advance Workflow Status',
//                   style: TextStyle(fontWeight: FontWeight.w800),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ====================================================
// // DAMAGE EVIDENCE IMAGE
// // ====================================================

// class _DamageEvidenceImage extends StatelessWidget {
//   final String? imagePath;

//   const _DamageEvidenceImage({
//     required this.imagePath,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final imageUrl =
//         ApiService.getDamageImageUrl(imagePath);

//     if (imageUrl == null) {
//       return _placeholder(
//         Icons.image_not_supported_outlined,
//         'No damage image available',
//       );
//     }

//     return ClipRRect(
//       borderRadius: BorderRadius.circular(14),
//       child: Image.network(
//         imageUrl,
//         width: double.infinity,
//         height: 210,
//         fit: BoxFit.cover,
//         loadingBuilder: (
//           context,
//           child,
//           loadingProgress,
//         ) {
//           if (loadingProgress == null) {
//             return child;
//           }
//           return Container(
//             height: 210,
//             alignment: Alignment.center,
//             color: _Ui.background,
//             child:
//                 const CircularProgressIndicator(),
//           );
//         },
//         errorBuilder: (
//           context,
//           error,
//           stackTrace,
//         ) {
//           return _placeholder(
//             Icons.broken_image_outlined,
//             'Unable to load damage image',
//           );
//         },
//       ),
//     );
//   }

//   Widget _placeholder(
//     IconData icon,
//     String text,
//   ) {
//     return Container(
//       width: double.infinity,
//       height: 170,
//       alignment: Alignment.center,
//       decoration: BoxDecoration(
//         color: _Ui.background,
//         borderRadius: BorderRadius.circular(14),
//         border: Border.all(color: _Ui.border),
//         boxShadow: [
//           BoxShadow(
//             color: _Ui.navy.withValues(alpha: 0.045),
//             blurRadius: 18,
//             offset: const Offset(0, 7),
//           ),
//         ],
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(
//             icon,
//             color: _Ui.muted,
//             size: 36,
//           ),
//           const SizedBox(height: 8),
//           Text(
//             text,
//             style: const TextStyle(
//               color: _Ui.muted,
//               fontSize: 13,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ====================================================
// // METRIC BOX
// // ====================================================

// class _MetricBox extends StatelessWidget {
//   final String label;
//   final String value;
//   final IconData icon;
//   final Color? valueColor;

//   const _MetricBox({
//     required this.label,
//     required this.value,
//     required this.icon,
//     this.valueColor,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding:
//           const EdgeInsets.symmetric(
//         horizontal: 9,
//         vertical: 11,
//       ),
//       decoration: BoxDecoration(
//         color: _Ui.background,
//         borderRadius:
//             BorderRadius.circular(
//           12,
//         ),
//       ),
//       child: Column(
//         children: [
//           Icon(
//             icon,
//             color: _Ui.muted,
//             size: 17,
//           ),

//           const SizedBox(height: 6),

//           Text(
//             value,
//             maxLines: 1,
//             overflow:
//                 TextOverflow.ellipsis,
//             style: TextStyle(
//               color: valueColor ??
//                   _Ui.dark,
//               fontSize: 13,
//               fontWeight:
//                   FontWeight.w800,
//             ),
//           ),

//           const SizedBox(height: 2),

//           Text(
//             label,
//             style: const TextStyle(
//               color:
//                   _Ui.muted,
//               fontSize: 9.5,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ====================================================
// // INFORMATION ROW
// // ====================================================

// class _InformationRow
//     extends StatelessWidget {
//   final IconData icon;
//   final String text;

//   const _InformationRow({
//     required this.icon,
//     required this.text,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       crossAxisAlignment:
//           CrossAxisAlignment.start,
//       children: [
//         Icon(
//           icon,
//           size: 17,
//           color:
//               _Ui.muted,
//         ),

//         const SizedBox(width: 8),

//         Expanded(
//           child: Text(
//             text,
//             style: const TextStyle(
//               color:
//                   _Ui.muted,
//               fontSize: 12,
//               height: 1.35,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }

// // ====================================================
// // SMALL BADGE
// // ====================================================

// class _SmallBadge extends StatelessWidget {
//   final String text;
//   final Color color;
//   final IconData icon;

//   const _SmallBadge({
//     required this.text,
//     required this.color,
//     required this.icon,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding:
//           const EdgeInsets.symmetric(
//         horizontal: 9,
//         vertical: 6,
//       ),
//       decoration: BoxDecoration(
//         color: color.withValues(
//           alpha: 0.08,
//         ),
//         borderRadius:
//             BorderRadius.circular(
//           20,
//         ),
//         border: Border.all(
//           color: color.withValues(
//             alpha: 0.15,
//           ),
//         ),
//       ),
//       child: Row(
//         mainAxisSize:
//             MainAxisSize.min,
//         children: [
//           Icon(
//             icon,
//             color: color,
//             size: 13,
//           ),

//           const SizedBox(width: 4),

//           Text(
//             text,
//             style: TextStyle(
//               color: color,
//               fontSize: 10,
//               fontWeight:
//                   FontWeight.w800,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ====================================================
// // STATUS OPTION
// // ====================================================

// class _StatusOption
//     extends StatelessWidget {
//   final String title;
//   final String subtitle;
//   final IconData icon;
//   final Color color;
//   final bool selected;
//   final VoidCallback onTap;

//   const _StatusOption({
//     required this.title,
//     required this.subtitle,
//     required this.icon,
//     required this.color,
//     required this.selected,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Material(
//       color: Colors.transparent,
//       child: InkWell(
//         onTap: onTap,
//         borderRadius:
//             BorderRadius.circular(
//           15,
//         ),
//         child: Ink(
//           padding:
//               const EdgeInsets.all(
//             14,
//           ),
//           decoration: BoxDecoration(
//             color: selected
//                 ? color.withValues(
//                     alpha: 0.07,
//                   )
//                 : Colors.white,
//             borderRadius:
//                 BorderRadius.circular(
//               15,
//             ),
//             border: Border.all(
//               color: selected
//                   ? color.withValues(
//                       alpha: 0.35,
//                     )
//                   : _Ui.border,
//               width: selected
//                   ? 1.4
//                   : 1,
//             ),
//           ),
//           child: Row(
//             children: [
//               Container(
//                 width: 42,
//                 height: 42,
//                 decoration:
//                     BoxDecoration(
//                   color: color
//                       .withValues(
//                     alpha: 0.10,
//                   ),
//                   borderRadius:
//                       BorderRadius.circular(
//                     12,
//                   ),
//                 ),
//                 child: Icon(
//                   icon,
//                   color: color,
//                   size: 21,
//                 ),
//               ),

//               const SizedBox(width: 12),

//               Expanded(
//                 child: Column(
//                   crossAxisAlignment:
//                       CrossAxisAlignment
//                           .start,
//                   children: [
//                     Text(
//                       title,
//                       style: TextStyle(
//                         color: selected
//                             ? color
//                             : AppTheme
//                                 .textPrimary,
//                         fontSize: 14,
//                         fontWeight:
//                             FontWeight.w800,
//                       ),
//                     ),

//                     const SizedBox(
//                       height: 3,
//                     ),

//                     Text(
//                       subtitle,
//                       style:
//                           const TextStyle(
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

//               Icon(
//                 selected
//                     ? Icons
//                         .radio_button_checked_rounded
//                     : Icons
//                         .radio_button_off_rounded,
//                 color: selected
//                     ? color
//                     : _Ui.border,
//                 size: 21,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// // ====================================================
// // SUMMARY CARD
// // ====================================================

// class _SummaryCard
//     extends StatelessWidget {
//   final String label;
//   final String value;
//   final IconData icon;
//   final Color color;

//   const _SummaryCard({
//     required this.label,
//     required this.value,
//     required this.icon,
//     required this.color,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding:
//           const EdgeInsets.symmetric(
//         vertical: 14,
//         horizontal: 8,
//       ),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius:
//             BorderRadius.circular(
//           15,
//         ),
//         border: Border.all(
//           color: _Ui.border,
//         ),
//       ),
//       child: Column(
//         children: [
//           Container(
//             width: 34,
//             height: 34,
//             decoration:
//                 BoxDecoration(
//               color: color.withValues(
//                 alpha: 0.08,
//               ),
//               borderRadius:
//                   BorderRadius.circular(
//                 10,
//               ),
//             ),
//             child: Icon(
//               icon,
//               color: color,
//               size: 18,
//             ),
//           ),

//           const SizedBox(height: 8),

//           Text(
//             value,
//             style: const TextStyle(
//               color:
//                   _Ui.dark,
//               fontSize: 20,
//               fontWeight:
//                   FontWeight.w900,
//             ),
//           ),

//           const SizedBox(height: 2),

//           Text(
//             label,
//             style: const TextStyle(
//               color:
//                   _Ui.muted,
//               fontSize: 10,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ====================================================
// // LOADING STATE
// // ====================================================

// class _LoadingState
//     extends StatelessWidget {
//   const _LoadingState();

//   @override
//   Widget build(BuildContext context) {
//     return const Center(
//       child: Column(
//         mainAxisSize:
//             MainAxisSize.min,
//         children: [
//           CircularProgressIndicator(),
//           SizedBox(height: 14),
//           Text(
//             'Loading reports...',
//             style: TextStyle(
//               color:
//                   _Ui.muted,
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

// class _ErrorState
//     extends StatelessWidget {
//   final String error;
//   final VoidCallback onRetry;

//   const _ErrorState({
//     required this.error,
//     required this.onRetry,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: SingleChildScrollView(
//         padding:
//             const EdgeInsets.all(
//           28,
//         ),
//         child: Column(
//           children: [
//             Container(
//               width: 76,
//               height: 76,
//               decoration:
//                   BoxDecoration(
//                 color: _Ui.danger
//                     .withValues(
//                   alpha: 0.08,
//                 ),
//                 shape: BoxShape.circle,
//               ),
//               child: const Icon(
//                 Icons
//                     .cloud_off_outlined,
//                 color:
//                     _Ui.danger,
//                 size: 36,
//               ),
//             ),

//             const SizedBox(height: 20),

//             const Text(
//               'Unable to load reports',
//               textAlign:
//                   TextAlign.center,
//               style: TextStyle(
//                 color:
//                     _Ui.dark,
//                 fontSize: 20,
//                 fontWeight:
//                     FontWeight.w800,
//               ),
//             ),

//             const SizedBox(height: 8),

//             const Text(
//               'Check that the backend is running and try again.',
//               textAlign:
//                   TextAlign.center,
//               style: TextStyle(
//                 color: AppTheme
//                     .textSecondary,
//                 fontSize: 13,
//               ),
//             ),

//             const SizedBox(height: 10),

//             Text(
//               error,
//               textAlign:
//                   TextAlign.center,
//               maxLines: 4,
//               overflow:
//                   TextOverflow.ellipsis,
//               style: const TextStyle(
//                 color: AppTheme
//                     .textSecondary,
//                 fontSize: 10,
//               ),
//             ),

//             const SizedBox(height: 22),

//             SizedBox(
//               width: 180,
//               child: ElevatedButton.icon(
//                 onPressed: onRetry,
//                 icon: const Icon(
//                   Icons.refresh_rounded,
//                 ),
//                 label: const Text(
//                   'Try Again',
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ====================================================
// // EMPTY STATE
// // ====================================================

// class _EmptyState
//     extends StatelessWidget {
//   const _EmptyState();

//   @override
//   Widget build(BuildContext context) {
//     return const Column(
//       children: [
//         Icon(
//           Icons
//               .description_outlined,
//           color:
//               _Ui.muted,
//           size: 58,
//         ),

//         SizedBox(height: 18),

//         Text(
//           'No reports yet',
//           style: TextStyle(
//             color:
//                 _Ui.dark,
//             fontSize: 19,
//             fontWeight:
//                 FontWeight.w800,
//           ),
//         ),

//         SizedBox(height: 7),

//         Text(
//           'Submitted damage reports will appear here.',
//           textAlign:
//               TextAlign.center,
//           style: TextStyle(
//             color: AppTheme
//                 .textSecondary,
//             fontSize: 13,
//           ),
//         ),
//       ],
//     );
//   }
// }

// // ====================================================
// // FILTER EMPTY STATE
// // ====================================================

// class _NoFilterResults
//     extends StatelessWidget {
//   const _NoFilterResults();

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding:
//           const EdgeInsets.symmetric(
//         vertical: 38,
//         horizontal: 20,
//       ),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius:
//             BorderRadius.circular(
//           18,
//         ),
//         border: Border.all(
//           color: _Ui.border,
//         ),
//       ),
//       child: const Column(
//         children: [
//           Icon(
//             Icons
//                 .filter_alt_off_outlined,
//             color:
//                 _Ui.muted,
//             size: 36,
//           ),
//           SizedBox(height: 12),
//           Text(
//             'No reports found',
//             style: TextStyle(
//               color:
//                   _Ui.dark,
//               fontWeight:
//                   FontWeight.w800,
//             ),
//           ),
//           SizedBox(height: 5),
//           Text(
//             'There are no reports with this status.',
//             textAlign:
//                 TextAlign.center,
//             style: TextStyle(
//               color: AppTheme
//                   .textSecondary,
//               fontSize: 12,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';

import '../models/report.dart';
import '../services/api_service.dart';


class _Ui {
  static const Color navy = Color(0xFF071E3D);
  static const Color navyLight = Color(0xFF124E78);
  static const Color teal = Color(0xFF0B8C8F);
  static const Color accent = Color(0xFF0EA5A4);
  static const Color dark = Color(0xFF0F172A);
  static const Color muted = Color(0xFF64748B);
  static const Color background = Color(0xFFF4F7FB);
  static const Color border = Color(0xFFE2E8F0);
  static const Color danger = Color(0xFFDC2626);
  static const Color warning = Color(0xFFF59E0B);
  static const Color success = Color(0xFF16A34A);
}

class ReportHistoryScreen extends StatefulWidget {
  const ReportHistoryScreen({super.key});

  @override
  State<ReportHistoryScreen> createState() =>
      _ReportHistoryScreenState();
}

class _ReportHistoryScreenState extends State<ReportHistoryScreen> {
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
    _reportsFuture = ApiService.getReports();
  }

  // ==================================================
  // REFRESH REPORTS
  // ==================================================

  Future<void> _refreshReports() async {
    setState(() {
      _loadReports();
    });

    await _reportsFuture;
  }

  // ==================================================
  // UPDATE STATUS
  // ==================================================

  Future<void> _showStatusSheet(
    DamageReport report,
  ) async {
    final String currentStatus =
        report.status.trim().isEmpty
            ? 'Pending'
            : report.status.trim();

    String? nextStatus;

    if (currentStatus == 'Pending') {
      nextStatus = 'Under Review';
    } else if (currentStatus ==
        'Under Review') {
      nextStatus = 'Resolved';
    }

    if (nextStatus == null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(
            'Report #${report.id} is already Resolved.',
          ),
        ),
      );
      return;
    }

    final bool? confirmed =
        await showModalBottomSheet<bool>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return Container(
          padding: const EdgeInsets.fromLTRB(
            24,
            22,
            24,
            28,
          ),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(28),
            ),
          ),
          child: SafeArea(
            top: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 44,
                    height: 4,
                    decoration: BoxDecoration(
                      color: _Ui.border,
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [_Ui.navyLight, _Ui.teal],
                    ),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(
                    Icons.published_with_changes_rounded,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  'Update Report #${report.id}',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight:
                        FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  '$currentStatus  →  $nextStatus',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight:
                        FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  nextStatus == 'Resolved'
                      ? 'Mark this report as resolved after the damage has been reviewed and handled.'
                      : 'Move this report to Under Review so the admin can begin assessment.',
                  style: TextStyle(
                    color:
                        Colors.grey.shade600,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 22),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () =>
                            Navigator.pop(
                          sheetContext,
                          false,
                        ),
                        child: const Text(
                          'Cancel',
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () =>
                            Navigator.pop(
                          sheetContext,
                          true,
                        ),
                        child: Text(
                          'Move to $nextStatus',
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );

    if (confirmed != true) return;

    try {
      await ApiService.updateReportStatus(
        report.id,
        nextStatus,
      );

      if (!mounted) return;

      setState(() {
        _loadReports();
      });

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(
            'Report #${report.id} moved to $nextStatus.',
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(
            'Failed to update status: $e',
          ),
        ),
      );
    }
  }

  // ==================================================
  // FILTER REPORTS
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
  // MAIN UI
  // ==================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _Ui.background,
      appBar: AppBar(
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: _Ui.background,
        foregroundColor: _Ui.navy,
        titleSpacing: 4,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'REPORT CENTER',
              style: TextStyle(
                color: _Ui.navy,
                fontSize: 16,
                fontWeight: FontWeight.w900,
                letterSpacing: 0.7,
              ),
            ),
            SizedBox(height: 1),
            Text(
              'Structural damage workflow',
              style: TextStyle(
                color: _Ui.muted,
                fontSize: 10.5,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: _Ui.border),
              ),
              child: IconButton(
                tooltip: 'Refresh',
                color: _Ui.navy,
                onPressed: () {
                  setState(() {
                    _loadReports();
                  });
                },
                icon: const Icon(Icons.refresh_rounded),
              ),
            ),
          ),
          const SizedBox(width: 6),
        ],
      ),

      body: FutureBuilder<List<DamageReport>>(
        future: _reportsFuture,
        builder: (context, snapshot) {
          // ============================================
          // LOADING
          // ============================================

          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const _LoadingState();
          }

          // ============================================
          // ERROR
          // ============================================

          if (snapshot.hasError) {
            return _ErrorState(
              error: snapshot.error.toString(),
              onRetry: () {
                setState(() {
                  _loadReports();
                });
              },
            );
          }

          final List<DamageReport> reports =
              snapshot.data ?? [];

          // ============================================
          // EMPTY DATABASE
          // ============================================

          if (reports.isEmpty) {
            return RefreshIndicator(
              onRefresh: _refreshReports,
              child: ListView(
                physics:
                    const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(20),
                children: [
                  SizedBox(
                    height:
                        MediaQuery.of(context).size.height *
                            0.16,
                  ),
                  const _EmptyState(),
                ],
              ),
            );
          }

          final filteredReports =
              _filterReports(reports);

          // ============================================
          // REPORT HISTORY
          // ============================================

          return RefreshIndicator(
            onRefresh: _refreshReports,
            child: ListView(
              physics:
                  const AlwaysScrollableScrollPhysics(),
              padding:
                  const EdgeInsets.fromLTRB(
                20,
                8,
                20,
                30,
              ),
              children: [
                // ======================================
                // HEADER
                // ======================================

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [_Ui.navy, _Ui.navyLight, _Ui.teal],
                    ),
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: _Ui.navy.withValues(alpha: 0.16),
                        blurRadius: 28,
                        offset: const Offset(0, 12),
                      ),
                    ],
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        right: -20,
                        top: -30,
                        child: Container(
                          width: 110,
                          height: 110,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withValues(alpha: 0.06),
                          ),
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.15),
                              ),
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.admin_panel_settings_outlined,
                                  color: Colors.white,
                                  size: 14,
                                ),
                                SizedBox(width: 6),
                                Text(
                                  'ADMIN WORKFLOW',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 0.7,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'Damage Reports',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 27,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '${reports.length} ${reports.length == 1 ? 'report' : 'reports'} recorded • Review, prioritize and track progress.',
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.78),
                              fontSize: 12.5,
                              height: 1.45,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // ======================================
                // SUMMARY
                // ======================================

                Row(
                  children: [
                    Expanded(
                      child: _SummaryCard(
                        label: 'Total',
                        value: reports.length
                            .toString(),
                        icon:
                            Icons.description_outlined,
                        color: _Ui.navy,
                      ),
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child: _SummaryCard(
                        label: 'Pending',
                        value: reports
                            .where(
                              (report) =>
                                  report.status ==
                                  'Pending',
                            )
                            .length
                            .toString(),
                        icon: Icons.schedule_rounded,
                        color: _Ui.warning,
                      ),
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child: _SummaryCard(
                        label: 'Resolved',
                        value: reports
                            .where(
                              (report) =>
                                  report.status ==
                                  'Resolved',
                            )
                            .length
                            .toString(),
                        icon: Icons
                            .check_circle_outline_rounded,
                        color: _Ui.success,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // ======================================
                // FILTERS
                // ======================================

                const Text(
                  'Filter by status',
                  style: TextStyle(
                    color: _Ui.dark,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),

                const SizedBox(height: 12),

                SizedBox(
                  height: 38,
                  child: ListView.separated(
                    scrollDirection:
                        Axis.horizontal,
                    itemCount: _filters.length,
                    separatorBuilder:
                        (context, index) =>
                            const SizedBox(
                      width: 8,
                    ),
                    itemBuilder:
                        (context, index) {
                      final filter =
                          _filters[index];

                      final selected =
                          _selectedFilter ==
                              filter;

                      return ChoiceChip(
                        label: Text(
                          filter,
                        ),
                        selected: selected,
                        onSelected: (_) {
                          setState(() {
                            _selectedFilter =
                                filter;
                          });
                        },
                        showCheckmark: false,
                        backgroundColor:
                            Colors.white,
                        selectedColor:
                            _Ui.navy,
                        side: BorderSide(
                          color: selected
                              ? _Ui.navy
                              : _Ui.border,
                        ),
                        labelStyle: TextStyle(
                          color: selected
                              ? Colors.white
                              : _Ui.muted,
                          fontSize: 12,
                          fontWeight:
                              FontWeight.w700,
                        ),
                        shape:
                            RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(
                            20,
                          ),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 22),

                // ======================================
                // RESULTS
                // ======================================

                if (filteredReports.isEmpty)
                  const _NoFilterResults()
                else
                  ...filteredReports.map(
                    (report) => Padding(
                      padding:
                          const EdgeInsets.only(
                        bottom: 14,
                      ),
                      child: _ReportCard(
                        report: report,
                        onUpdateStatus: () {
                          _showStatusSheet(
                            report,
                          );
                        },
                      ),
                    ),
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
  final VoidCallback onUpdateStatus;

  const _ReportCard({
    required this.report,
    required this.onUpdateStatus,
  });

  Color _priorityColor() {
    switch (report.priorityLevel
        .toLowerCase()) {
      case 'high':
        return _Ui.danger;

      case 'medium':
        return _Ui.warning;

      case 'low':
        return const Color(
          0xFFE3A008,
        );

      case 'normal':
        return _Ui.success;

      default:
        return _Ui.muted;
    }
  }

  Color _statusColor() {
    switch (report.status.toLowerCase()) {
      case 'pending':
        return _Ui.warning;

      case 'under review':
        return _Ui.teal;

      case 'resolved':
        return _Ui.success;

      default:
        return _Ui.muted;
    }
  }

  IconData _statusIcon() {
    switch (report.status.toLowerCase()) {
      case 'pending':
        return Icons.schedule_rounded;

      case 'under review':
        return Icons.manage_search_rounded;

      case 'resolved':
        return Icons
            .check_circle_outline_rounded;

      default:
        return Icons.info_outline_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final priorityColor =
        _priorityColor();

    final statusColor =
        _statusColor();

    final bool isCrack =
        report.prediction.toLowerCase() ==
            'crack';

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(
          20,
        ),
        border: Border.all(
          color: _Ui.border,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(
              alpha: 0.025,
            ),
            blurRadius: 18,
            offset: const Offset(
              0,
              5,
            ),
          ),
        ],
      ),
      child: Column(
        children: [
          // ============================================
          // TOP
          // ============================================

          Padding(
            padding:
                const EdgeInsets.fromLTRB(
              17,
              17,
              17,
              14,
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      width: 43,
                      height: 43,
                      decoration: BoxDecoration(
                        color: isCrack
                            ? _Ui.danger
                                .withValues(
                                alpha: 0.08,
                              )
                            : _Ui.success
                                .withValues(
                                alpha: 0.08,
                              ),
                        borderRadius:
                            BorderRadius.circular(
                          12,
                        ),
                      ),
                      child: Icon(
                        isCrack
                            ? Icons
                                .warning_amber_rounded
                            : Icons
                                .verified_outlined,
                        color: isCrack
                            ? _Ui.danger
                            : _Ui.success,
                        size: 22,
                      ),
                    ),

                    const SizedBox(width: 12),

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
                              color: _Ui.dark,
                              fontSize: 16,
                              fontWeight:
                                  FontWeight.w800,
                            ),
                          ),

                          const SizedBox(
                            height: 3,
                          ),

                          Text(
                            report.prediction,
                            style: TextStyle(
                              color: isCrack
                                  ? _Ui.danger
                                  : _Ui.success,
                              fontSize: 12,
                              fontWeight:
                                  FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),

                    _SmallBadge(
                      text: report.status,
                      color: statusColor,
                      icon: _statusIcon(),
                    ),
                  ],
                ),

                const SizedBox(height: 17),

                // ======================================
                // DAMAGE EVIDENCE + DESCRIPTION
                // ======================================

                _DamageEvidenceImage(
                  imagePath: report.imagePath,
                ),

                const SizedBox(height: 17),

                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Damage Description',
                    style: TextStyle(
                      color: _Ui.dark,
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),

                const SizedBox(height: 7),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: _Ui.background,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: _Ui.border,
                    ),
                  ),
                  child: Text(
                    report.description == null ||
                            report.description!.trim().isEmpty
                        ? 'No description provided.'
                        : report.description!,
                    style: const TextStyle(
                      color: _Ui.muted,
                      fontSize: 13,
                      height: 1.45,
                    ),
                  ),
                ),

                const SizedBox(height: 17),

                // ======================================
                // AI + PRIORITY
                // ======================================

                Row(
                  children: [
                    Expanded(
                      child: _MetricBox(
                        label: 'Confidence',
                        value:
                            '${(report.confidence * 100).toStringAsFixed(1)}%',
                        icon:
                            Icons.psychology_alt_outlined,
                      ),
                    ),

                    const SizedBox(width: 9),

                    Expanded(
                      child: _MetricBox(
                        label: 'Priority',
                        value:
                            report.priorityLevel,
                        icon: Icons
                            .priority_high_rounded,
                        valueColor:
                            priorityColor,
                      ),
                    ),

                    const SizedBox(width: 9),

                    Expanded(
                      child: _MetricBox(
                        label: 'Score',
                        value: report
                            .priorityScore
                            .toStringAsFixed(
                          2,
                        ),
                        icon:
                            Icons.speed_rounded,
                        valueColor:
                            priorityColor,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 17),

                // ======================================
                // CONTEXT
                // ======================================

                _InformationRow(
                  icon:
                      Icons.apartment_outlined,
                  text:
                      '${report.buildingType} • ${report.observedCondition}',
                ),

                const SizedBox(height: 9),

                _InformationRow(
                  icon:
                      Icons.shield_outlined,
                  text:
                      '${report.locationSensitivity} sensitivity • Frequency ${report.reportFrequency}',
                ),

                const SizedBox(height: 9),

                _InformationRow(
                  icon:
                      Icons.location_on_outlined,
                  text: report.address,
                ),

                const SizedBox(height: 9),

                _InformationRow(
                  icon:
                      Icons.my_location_rounded,
                  text:
                      '${report.latitude.toStringAsFixed(6)}, ${report.longitude.toStringAsFixed(6)}',
                ),

                if (report.createdAt !=
                    null) ...[
                  const SizedBox(height: 9),

                  _InformationRow(
                    icon:
                        Icons.access_time_rounded,
                    text: report.createdAt!,
                  ),
                ],
              ],
            ),
          ),

          // ============================================
          // BOTTOM ACTION
          // ============================================

          Container(
            width: double.infinity,
            padding:
                const EdgeInsets.fromLTRB(
              14,
              11,
              14,
              12,
            ),
            decoration: const BoxDecoration(
              color: _Ui.background,
              borderRadius:
                  BorderRadius.vertical(
                bottom: Radius.circular(
                  19,
                ),
              ),
            ),
            child: SizedBox(
              height: 46,
              child: OutlinedButton.icon(
                onPressed: onUpdateStatus,
                style: OutlinedButton.styleFrom(
                  foregroundColor: _Ui.navy,
                  side: const BorderSide(color: _Ui.navy),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(13),
                  ),
                ),
                icon: const Icon(
                  Icons.published_with_changes_rounded,
                  size: 18,
                ),
                label: const Text(
                  'Advance Workflow Status',
                  style: TextStyle(fontWeight: FontWeight.w800),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ====================================================
// DAMAGE EVIDENCE IMAGE
// ====================================================

class _DamageEvidenceImage extends StatelessWidget {
  final String? imagePath;

  const _DamageEvidenceImage({
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    final imageUrl =
        ApiService.getDamageImageUrl(imagePath);

    if (imageUrl == null) {
      return _placeholder(
        Icons.image_not_supported_outlined,
        'No damage image available',
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: Image.network(
        imageUrl,
        width: double.infinity,
        height: 210,
        fit: BoxFit.cover,
        loadingBuilder: (
          context,
          child,
          loadingProgress,
        ) {
          if (loadingProgress == null) {
            return child;
          }
          return Container(
            height: 210,
            alignment: Alignment.center,
            color: _Ui.background,
            child:
                const CircularProgressIndicator(),
          );
        },
        errorBuilder: (
          context,
          error,
          stackTrace,
        ) {
          return _placeholder(
            Icons.broken_image_outlined,
            'Unable to load damage image',
          );
        },
      ),
    );
  }

  Widget _placeholder(
    IconData icon,
    String text,
  ) {
    return Container(
      width: double.infinity,
      height: 170,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: _Ui.background,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _Ui.border),
        boxShadow: [
          BoxShadow(
            color: _Ui.navy.withValues(alpha: 0.045),
            blurRadius: 18,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: _Ui.muted,
            size: 36,
          ),
          const SizedBox(height: 8),
          Text(
            text,
            style: const TextStyle(
              color: _Ui.muted,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

// ====================================================
// METRIC BOX
// ====================================================

class _MetricBox extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color? valueColor;

  const _MetricBox({
    required this.label,
    required this.value,
    required this.icon,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:
          const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 11,
      ),
      decoration: BoxDecoration(
        color: _Ui.background,
        borderRadius:
            BorderRadius.circular(
          12,
        ),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            color: _Ui.muted,
            size: 17,
          ),

          const SizedBox(height: 6),

          Text(
            value,
            maxLines: 1,
            overflow:
                TextOverflow.ellipsis,
            style: TextStyle(
              color: valueColor ??
                  _Ui.dark,
              fontSize: 13,
              fontWeight:
                  FontWeight.w800,
            ),
          ),

          const SizedBox(height: 2),

          Text(
            label,
            style: const TextStyle(
              color:
                  _Ui.muted,
              fontSize: 9.5,
            ),
          ),
        ],
      ),
    );
  }
}

// ====================================================
// INFORMATION ROW
// ====================================================

class _InformationRow
    extends StatelessWidget {
  final IconData icon;
  final String text;

  const _InformationRow({
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          size: 17,
          color:
              _Ui.muted,
        ),

        const SizedBox(width: 8),

        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              color:
                  _Ui.muted,
              fontSize: 12,
              height: 1.35,
            ),
          ),
        ),
      ],
    );
  }
}

// ====================================================
// SMALL BADGE
// ====================================================

class _SmallBadge extends StatelessWidget {
  final String text;
  final Color color;
  final IconData icon;

  const _SmallBadge({
    required this.text,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:
          const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: color.withValues(
          alpha: 0.08,
        ),
        borderRadius:
            BorderRadius.circular(
          20,
        ),
        border: Border.all(
          color: color.withValues(
            alpha: 0.15,
          ),
        ),
      ),
      child: Row(
        mainAxisSize:
            MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: color,
            size: 13,
          ),

          const SizedBox(width: 4),

          Text(
            text,
            style: TextStyle(
              color: color,
              fontSize: 10,
              fontWeight:
                  FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

// ====================================================
// SUMMARY CARD
// ====================================================

class _SummaryCard
    extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _SummaryCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:
          const EdgeInsets.symmetric(
        vertical: 14,
        horizontal: 8,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(
          15,
        ),
        border: Border.all(
          color: _Ui.border,
        ),
      ),
      child: Column(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration:
                BoxDecoration(
              color: color.withValues(
                alpha: 0.08,
              ),
              borderRadius:
                  BorderRadius.circular(
                10,
              ),
            ),
            child: Icon(
              icon,
              color: color,
              size: 18,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            value,
            style: const TextStyle(
              color:
                  _Ui.dark,
              fontSize: 20,
              fontWeight:
                  FontWeight.w900,
            ),
          ),

          const SizedBox(height: 2),

          Text(
            label,
            style: const TextStyle(
              color:
                  _Ui.muted,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }
}

// ====================================================
// LOADING STATE
// ====================================================

class _LoadingState
    extends StatelessWidget {
  const _LoadingState();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize:
            MainAxisSize.min,
        children: [
          CircularProgressIndicator(),
          SizedBox(height: 14),
          Text(
            'Loading reports...',
            style: TextStyle(
              color:
                  _Ui.muted,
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

class _ErrorState
    extends StatelessWidget {
  final String error;
  final VoidCallback onRetry;

  const _ErrorState({
    required this.error,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding:
            const EdgeInsets.all(
          28,
        ),
        child: Column(
          children: [
            Container(
              width: 76,
              height: 76,
              decoration:
                  BoxDecoration(
                color: _Ui.danger
                    .withValues(
                  alpha: 0.08,
                ),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons
                    .cloud_off_outlined,
                color:
                    _Ui.danger,
                size: 36,
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              'Unable to load reports',
              textAlign:
                  TextAlign.center,
              style: TextStyle(
                color:
                    _Ui.dark,
                fontSize: 20,
                fontWeight:
                    FontWeight.w800,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Check that the backend is running and try again.',
              textAlign:
                  TextAlign.center,
              style: TextStyle(
                color: _Ui.muted,
                fontSize: 13,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              error,
              textAlign:
                  TextAlign.center,
              maxLines: 4,
              overflow:
                  TextOverflow.ellipsis,
              style: const TextStyle(
                color: _Ui.muted,
                fontSize: 10,
              ),
            ),

            const SizedBox(height: 22),

            SizedBox(
              width: 180,
              child: ElevatedButton.icon(
                onPressed: onRetry,
                icon: const Icon(
                  Icons.refresh_rounded,
                ),
                label: const Text(
                  'Try Again',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ====================================================
// EMPTY STATE
// ====================================================

class _EmptyState
    extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Icon(
          Icons
              .description_outlined,
          color:
              _Ui.muted,
          size: 58,
        ),

        SizedBox(height: 18),

        Text(
          'No reports yet',
          style: TextStyle(
            color:
                _Ui.dark,
            fontSize: 19,
            fontWeight:
                FontWeight.w800,
          ),
        ),

        SizedBox(height: 7),

        Text(
          'Submitted damage reports will appear here.',
          textAlign:
              TextAlign.center,
          style: TextStyle(
            color: _Ui.muted,
            fontSize: 13,
          ),
        ),
      ],
    );
  }
}

// ====================================================
// FILTER EMPTY STATE
// ====================================================

class _NoFilterResults
    extends StatelessWidget {
  const _NoFilterResults();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:
          const EdgeInsets.symmetric(
        vertical: 38,
        horizontal: 20,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(
          18,
        ),
        border: Border.all(
          color: _Ui.border,
        ),
      ),
      child: const Column(
        children: [
          Icon(
            Icons
                .filter_alt_off_outlined,
            color:
                _Ui.muted,
            size: 36,
          ),
          SizedBox(height: 12),
          Text(
            'No reports found',
            style: TextStyle(
              color:
                  _Ui.dark,
              fontWeight:
                  FontWeight.w800,
            ),
          ),
          SizedBox(height: 5),
          Text(
            'There are no reports with this status.',
            textAlign:
                TextAlign.center,
            style: TextStyle(
              color: _Ui.muted,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}