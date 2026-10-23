// // // import 'package:flutter/material.dart';

// // // import '../models/report.dart';
// // // import '../services/api_service.dart';


// // // class StatusScreen extends StatefulWidget {
// // //   final Map<String, dynamic> reportData;

// // //   const StatusScreen({
// // //     super.key,
// // //     required this.reportData,
// // //   });

// // //   @override
// // //   State<StatusScreen> createState() => _StatusScreenState();
// // // }


// // // class _StatusScreenState extends State<StatusScreen> {

// // //   late Future<List<DamageReport>> _reportsFuture;


// // //   @override
// // //   void initState() {
// // //     super.initState();

// // //     _loadReports();
// // //   }


// // //   void _loadReports() {
// // //     _reportsFuture = ApiService.getReports();
// // //   }


// // //   Future<void> _refreshReports() async {

// // //     setState(() {
// // //       _loadReports();
// // //     });

// // //     await _reportsFuture;
// // //   }


// // //   @override
// // //   Widget build(BuildContext context) {

// // //     return Scaffold(

// // //       appBar: AppBar(
// // //         title: const Text('Report History'),
// // //       ),

// // //       body: FutureBuilder<List<DamageReport>>(

// // //         future: _reportsFuture,

// // //         builder: (context, snapshot) {

// // //           // Loading
// // //           if (snapshot.connectionState ==
// // //               ConnectionState.waiting) {

// // //             return const Center(
// // //               child: CircularProgressIndicator(),
// // //             );
// // //           }


// // //           // Error
// // //           if (snapshot.hasError) {

// // //             return Center(
// // //               child: Padding(
// // //                 padding: const EdgeInsets.all(24),

// // //                 child: Column(
// // //                   mainAxisAlignment:
// // //                       MainAxisAlignment.center,

// // //                   children: [

// // //                     const Icon(
// // //                       Icons.error_outline,
// // //                       size: 60,
// // //                     ),

// // //                     const SizedBox(height: 16),

// // //                     const Text(
// // //                       'Unable to load reports',
// // //                       style: TextStyle(
// // //                         fontSize: 20,
// // //                         fontWeight: FontWeight.bold,
// // //                       ),
// // //                     ),

// // //                     const SizedBox(height: 10),

// // //                     Text(
// // //                       snapshot.error.toString(),
// // //                       textAlign: TextAlign.center,
// // //                     ),

// // //                     const SizedBox(height: 20),

// // //                     ElevatedButton(
// // //                       onPressed: () {

// // //                         setState(() {
// // //                           _loadReports();
// // //                         });

// // //                       },

// // //                       child: const Text('Try Again'),
// // //                     ),
// // //                   ],
// // //                 ),
// // //               ),
// // //             );
// // //           }


// // //           final reports =
// // //               snapshot.data ?? [];


// // //           // Empty database
// // //           if (reports.isEmpty) {

// // //             return const Center(
// // //               child: Text(
// // //                 'No reports submitted yet.',
// // //                 style: TextStyle(fontSize: 18),
// // //               ),
// // //             );
// // //           }


// // //           // Reports
// // //           return RefreshIndicator(

// // //             onRefresh: _refreshReports,

// // //             child: ListView.builder(

// // //               padding:
// // //                   const EdgeInsets.all(16),

// // //               itemCount: reports.length,

// // //               itemBuilder: (context, index) {

// // //                 final report =
// // //                     reports[index];

// // //                 return Card(

// // //                   margin:
// // //                       const EdgeInsets.only(
// // //                     bottom: 16,
// // //                   ),

// // //                   child: Padding(

// // //                     padding:
// // //                         const EdgeInsets.all(16),

// // //                     child: Column(

// // //                       crossAxisAlignment:
// // //                           CrossAxisAlignment.start,

// // //                       children: [

// // //                         Row(
// // //                           mainAxisAlignment:
// // //                               MainAxisAlignment
// // //                                   .spaceBetween,

// // //                           children: [

// // //                             Text(
// // //                               'Report #${report.id}',
// // //                               style:
// // //                                   const TextStyle(
// // //                                 fontSize: 18,
// // //                                 fontWeight:
// // //                                     FontWeight.bold,
// // //                               ),
// // //                             ),

// // //                             Text(
// // //                               report.priorityLevel,
// // //                               style:
// // //                                   const TextStyle(
// // //                                 fontWeight:
// // //                                     FontWeight.bold,
// // //                               ),
// // //                             ),
// // //                           ],
// // //                         ),

// // //                         const Divider(),

// // //                         _reportRow(
// // //                           'Prediction',
// // //                           report.prediction,
// // //                         ),

// // //                         _reportRow(
// // //                           'Confidence',
// // //                           '${(report.confidence * 100).toStringAsFixed(2)}%',
// // //                         ),

// // //                         _reportRow(
// // //                           'Priority Score',
// // //                           report.priorityScore
// // //                               .toStringAsFixed(2),
// // //                         ),

// // //                         _reportRow(
// // //                           'Building',
// // //                           report.buildingType,
// // //                         ),

// // //                         _reportRow(
// // //                           'Condition',
// // //                           report.observedCondition,
// // //                         ),

// // //                         _reportRow(
// // //                           'Frequency',
// // //                           report.reportFrequency
// // //                               .toString(),
// // //                         ),

// // //                         const SizedBox(height: 8),

// // //                         Text(
// // //                           report.address,
// // //                           style:
// // //                               const TextStyle(
// // //                             fontSize: 14,
// // //                           ),
// // //                         ),
// // //                       ],
// // //                     ),
// // //                   ),
// // //                 );
// // //               },
// // //             ),
// // //           );
// // //         },
// // //       ),
// // //     );
// // //   }


// // //   Widget _reportRow(
// // //     String title,
// // //     String value,
// // //   ) {

// // //     return Padding(

// // //       padding:
// // //           const EdgeInsets.symmetric(
// // //         vertical: 5,
// // //       ),

// // //       child: Row(

// // //         mainAxisAlignment:
// // //             MainAxisAlignment.spaceBetween,

// // //         children: [

// // //           Text(
// // //             title,
// // //             style: const TextStyle(
// // //               fontWeight: FontWeight.w600,
// // //             ),
// // //           ),

// // //           const SizedBox(width: 20),

// // //           Flexible(
// // //             child: Text(
// // //               value,
// // //               textAlign: TextAlign.right,
// // //             ),
// // //           ),
// // //         ],
// // //       ),
// // //     );
// // //   }
// // // }


// // import 'package:flutter/material.dart';

// // import '../theme/app_theme.dart';
// // import '../services/api_service.dart';
// // class StatusScreen extends StatefulWidget {
// //   final Map<String, dynamic> reportData;

// //   const StatusScreen({
// //     super.key,
// //     required this.reportData,
// //   });

// //   @override
// //   State<StatusScreen> createState() =>
// //       _StatusScreenState();
// // }

// // class _StatusScreenState
// //     extends State<StatusScreen> {
// //   late Map<String, dynamic> reportData;

// //   bool _isReportingAgain = false;

// //   @override
// //   void initState() {
// //     super.initState();

// //     reportData =
// //         Map<String, dynamic>.from(
// //       widget.reportData,
// //     );
// //   }

// //   // ==================================================
// //   // SAFE DATA HELPERS
// //   // ==================================================

// //   String _stringValue(
// //     String key, {
// //     String fallback = 'Not available',
// //   }) {
// //     final value = reportData[key];

// //     if (value == null) {
// //       return fallback;
// //     }

// //     final text = value.toString().trim();

// //     if (text.isEmpty) {
// //       return fallback;
// //     }

// //     return text;
// //   }

// //   double _doubleValue(
// //     String key, {
// //     double fallback = 0.0,
// //   }) {
// //     final value = reportData[key];

// //     if (value is num) {
// //       return value.toDouble();
// //     }

// //     return double.tryParse(
// //           value?.toString() ?? '',
// //         ) ??
// //         fallback;
// //   }

// //   int _intValue(
// //     String key, {
// //     int fallback = 0,
// //   }) {
// //     final value = reportData[key];

// //     if (value is int) {
// //       return value;
// //     }

// //     if (value is num) {
// //       return value.toInt();
// //     }

// //     return int.tryParse(
// //           value?.toString() ?? '',
// //         ) ??
// //         fallback;
// //   }

// //   // ==================================================
// //   // PRIORITY COLOR
// //   // ==================================================

// //   Color _priorityColor(
// //     String priority,
// //   ) {
// //     switch (priority.toLowerCase()) {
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
// //   // PREDICTION COLOR
// //   // ==================================================

// //   Color _predictionColor(
// //     String prediction,
// //   ) {
// //     if (prediction.toLowerCase() ==
// //         'crack') {
// //       return AppTheme.danger;
// //     }

// //     if (prediction
// //         .toLowerCase()
// //         .contains('no crack')) {
// //       return AppTheme.success;
// //     }

// //     return AppTheme.primary;
// //   }

// //   // ==================================================
// //   // UI
// //   // ==================================================
// // Future<void> _reportAgain() async {
// //   if (_isReportingAgain) {
// //     return;
// //   }

// //   final int reportId = _intValue(
// //     'id',
// //     fallback: 0,
// //   );

// //   if (reportId <= 0) {
// //     ScaffoldMessenger.of(context)
// //         .showSnackBar(
// //       const SnackBar(
// //         content: Text(
// //           'Unable to identify this report.',
// //         ),
// //       ),
// //     );

// //     return;
// //   }

// //   final bool? confirmed =
// //       await showDialog<bool>(
// //     context: context,
// //     builder: (dialogContext) {
// //       return AlertDialog(
// //         title: const Text(
// //           'Report Damage Again?',
// //         ),
// //         content: const Text(
// //           'Confirm that this same damage is still present. '
// //           'This will increase its report frequency and '
// //           'recalculate its priority. A new report will not '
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
// //             child: const Text(
// //               'Cancel',
// //             ),
// //           ),
// //           ElevatedButton(
// //             onPressed: () {
// //               Navigator.pop(
// //                 dialogContext,
// //                 true,
// //               );
// //             },
// //             child: const Text(
// //               'Confirm',
// //             ),
// //           ),
// //         ],
// //       );
// //     },
// //   );

// //   if (confirmed != true) {
// //     return;
// //   }

// //   setState(() {
// //     _isReportingAgain = true;
// //   });

// //   try {
// //     final updatedReport =
// //         await ApiService.reportAgain(
// //       reportId,
// //     );

// //     if (!mounted) {
// //       return;
// //     }

// //     setState(() {
// //       reportData =
// //           Map<String, dynamic>.from(
// //         updatedReport,
// //       );

// //       _isReportingAgain = false;
// //     });

// //     final int updatedFrequency =
// //         _intValue(
// //       'report_frequency',
// //       fallback: 1,
// //     );

// //     ScaffoldMessenger.of(context)
// //         .showSnackBar(
// //       SnackBar(
// //         content: Text(
// //           updatedFrequency >= 3
// //               ? 'Damage confirmed again. Frequency is now Frequent.'
// //               : 'Damage reported again successfully. Frequency updated to $updatedFrequency.',
// //         ),
// //       ),
// //     );
// //   } catch (e) {
// //     if (!mounted) {
// //       return;
// //     }

// //     setState(() {
// //       _isReportingAgain = false;
// //     });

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
// //   @override
// //   Widget build(BuildContext context) {
// //     final String prediction =
// //         _stringValue(
// //       'prediction',
// //       fallback: 'Unknown',
// //     );

// //     final double confidence =
// //         _doubleValue(
// //       'confidence',
// //     );

// //     final String priorityLevel =
// //         _stringValue(
// //       'priority_level',
// //       fallback: 'Normal',
// //     );

// //     final double priorityScore =
// //         _doubleValue(
// //       'priority_score',
// //     );

// //     final String buildingType =
// //         _stringValue(
// //       'building_type',
// //     );

// //     final String observedCondition =
// //         _stringValue(
// //       'observed_condition',
// //     );

// //     final String locationSensitivity =
// //         _stringValue(
// //       'location_sensitivity',
// //     );

// //     final int reportFrequency =
// //         _intValue(
// //       'report_frequency',
// //       fallback: 1,
// //     );

// //     final String address =
// //         _stringValue(
// //       'address',
// //     );

// //     final double latitude =
// //         _doubleValue(
// //       'latitude',
// //     );

// //     final double longitude =
// //         _doubleValue(
// //       'longitude',
// //     );

// //     final Color predictionColor =
// //         _predictionColor(
// //       prediction,
// //     );

// //     final Color priorityColor =
// //         _priorityColor(
// //       priorityLevel,
// //     );

// //     final bool isCrack =
// //         prediction.toLowerCase() ==
// //             'crack';

// //     return Scaffold(
// //       appBar: AppBar(
// //         leading: IconButton(
// //           onPressed: () {
// //             Navigator.pop(context);
// //           },
// //           icon: const Icon(
// //             Icons.arrow_back_rounded,
// //           ),
// //         ),
// //         title: const Text(
// //           'Analysis Result',
// //         ),
// //       ),

// //       body: SafeArea(
// //         top: false,
// //         child: SingleChildScrollView(
// //           padding:
// //               const EdgeInsets.fromLTRB(
// //             20,
// //             8,
// //             20,
// //             32,
// //           ),

// //           child: Column(
// //             crossAxisAlignment:
// //                 CrossAxisAlignment.stretch,

// //             children: [
// //               // ========================================
// //               // COMPLETION LABEL
// //               // ========================================

// //               Row(
// //                 mainAxisAlignment:
// //                     MainAxisAlignment.center,
// //                 children: [
// //                   Container(
// //                     padding:
// //                         const EdgeInsets.symmetric(
// //                       horizontal: 13,
// //                       vertical: 7,
// //                     ),
// //                     decoration:
// //                         BoxDecoration(
// //                       color: AppTheme.success
// //                           .withValues(
// //                         alpha: 0.08,
// //                       ),
// //                       borderRadius:
// //                           BorderRadius.circular(
// //                         30,
// //                       ),
// //                       border: Border.all(
// //                         color: AppTheme.success
// //                             .withValues(
// //                           alpha: 0.18,
// //                         ),
// //                       ),
// //                     ),
// //                     child: const Row(
// //                       mainAxisSize:
// //                           MainAxisSize.min,
// //                       children: [
// //                         Icon(
// //                           Icons
// //                               .check_circle_rounded,
// //                           color:
// //                               AppTheme.success,
// //                           size: 16,
// //                         ),
// //                         SizedBox(
// //                           width: 6,
// //                         ),
// //                         Text(
// //                           'AI ANALYSIS COMPLETE',
// //                           style: TextStyle(
// //                             color:
// //                                 AppTheme.success,
// //                             fontSize: 11,
// //                             fontWeight:
// //                                 FontWeight.w800,
// //                             letterSpacing: 0.5,
// //                           ),
// //                         ),
// //                       ],
// //                     ),
// //                   ),
// //                 ],
// //               ),

// //               const SizedBox(
// //                 height: 18,
// //               ),

// //               // ========================================
// //               // MAIN AI RESULT
// //               // ========================================

// //               Container(
// //                 padding:
// //                     const EdgeInsets.fromLTRB(
// //                   22,
// //                   26,
// //                   22,
// //                   24,
// //                 ),
// //                 decoration:
// //                     BoxDecoration(
// //                   color: Colors.white,
// //                   borderRadius:
// //                       BorderRadius.circular(
// //                     24,
// //                   ),
// //                   border: Border.all(
// //                     color: predictionColor
// //                         .withValues(
// //                       alpha: 0.18,
// //                     ),
// //                   ),
// //                   boxShadow: [
// //                     BoxShadow(
// //                       color: predictionColor
// //                           .withValues(
// //                         alpha: 0.08,
// //                       ),
// //                       blurRadius: 30,
// //                       offset:
// //                           const Offset(
// //                         0,
// //                         10,
// //                       ),
// //                     ),
// //                   ],
// //                 ),

// //                 child: Column(
// //                   children: [
// //                     Container(
// //                       width: 82,
// //                       height: 82,
// //                       decoration:
// //                           BoxDecoration(
// //                         color: predictionColor
// //                             .withValues(
// //                           alpha: 0.09,
// //                         ),
// //                         shape:
// //                             BoxShape.circle,
// //                       ),
// //                       child: Icon(
// //                         isCrack
// //                             ? Icons
// //                                 .warning_amber_rounded
// //                             : Icons
// //                                 .verified_rounded,
// //                         color:
// //                             predictionColor,
// //                         size: 42,
// //                       ),
// //                     ),

// //                     const SizedBox(
// //                       height: 18,
// //                     ),

// //                     Text(
// //                       prediction.toUpperCase(),
// //                       textAlign:
// //                           TextAlign.center,
// //                       style: TextStyle(
// //                         color:
// //                             predictionColor,
// //                         fontSize: 29,
// //                         fontWeight:
// //                             FontWeight.w900,
// //                         letterSpacing: 0.4,
// //                       ),
// //                     ),

// //                     const SizedBox(
// //                       height: 7,
// //                     ),

// //                     const Text(
// //                       'AI Detection Result',
// //                       style: TextStyle(
// //                         color: AppTheme
// //                             .textSecondary,
// //                         fontSize: 13,
// //                         fontWeight:
// //                             FontWeight.w600,
// //                       ),
// //                     ),

// //                     const SizedBox(
// //                       height: 22,
// //                     ),

// //                     Container(
// //                       width: double.infinity,
// //                       padding:
// //                           const EdgeInsets.all(
// //                         16,
// //                       ),
// //                       decoration:
// //                           BoxDecoration(
// //                         color: AppTheme.background,
// //                         borderRadius:
// //                             BorderRadius.circular(
// //                           15,
// //                         ),
// //                       ),
// //                       child: Column(
// //                         children: [
// //                           Row(
// //                             mainAxisAlignment:
// //                                 MainAxisAlignment
// //                                     .spaceBetween,
// //                             children: [
// //                               const Text(
// //                                 'Model confidence',
// //                                 style: TextStyle(
// //                                   color: AppTheme
// //                                       .textSecondary,
// //                                   fontSize: 12,
// //                                   fontWeight:
// //                                       FontWeight.w600,
// //                                 ),
// //                               ),
// //                               Text(
// //                                 '${(confidence * 100).toStringAsFixed(2)}%',
// //                                 style: TextStyle(
// //                                   color:
// //                                       predictionColor,
// //                                   fontSize: 15,
// //                                   fontWeight:
// //                                       FontWeight.w800,
// //                                 ),
// //                               ),
// //                             ],
// //                           ),

// //                           const SizedBox(
// //                             height: 10,
// //                           ),

// //                           ClipRRect(
// //                             borderRadius:
// //                                 BorderRadius.circular(
// //                               20,
// //                             ),
// //                             child:
// //                                 LinearProgressIndicator(
// //                               value: confidence
// //                                   .clamp(
// //                                 0.0,
// //                                 1.0,
// //                               ),
// //                               minHeight: 8,
// //                               backgroundColor:
// //                                   AppTheme.border,
// //                               valueColor:
// //                                   AlwaysStoppedAnimation<
// //                                       Color>(
// //                                 predictionColor,
// //                               ),
// //                             ),
// //                           ),
// //                         ],
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               ),

// //               const SizedBox(
// //                 height: 22,
// //               ),

// //               // ========================================
// //               // PRIORITY RESULT
// //               // ========================================

// //               Container(
// //                 padding:
// //                     const EdgeInsets.all(
// //                   20,
// //                 ),
// //                 decoration:
// //                     BoxDecoration(
// //                   color: priorityColor
// //                       .withValues(
// //                     alpha: 0.07,
// //                   ),
// //                   borderRadius:
// //                       BorderRadius.circular(
// //                     20,
// //                   ),
// //                   border: Border.all(
// //                     color: priorityColor
// //                         .withValues(
// //                       alpha: 0.18,
// //                     ),
// //                   ),
// //                 ),

// //                 child: Row(
// //                   children: [
// //                     Container(
// //                       width: 52,
// //                       height: 52,
// //                       decoration:
// //                           BoxDecoration(
// //                         color: priorityColor
// //                             .withValues(
// //                           alpha: 0.12,
// //                         ),
// //                         borderRadius:
// //                             BorderRadius.circular(
// //                           15,
// //                         ),
// //                       ),
// //                       child: Icon(
// //                         priorityLevel
// //                                     .toLowerCase() ==
// //                                 'normal'
// //                             ? Icons
// //                                 .check_circle_outline_rounded
// //                             : Icons
// //                                 .priority_high_rounded,
// //                         color:
// //                             priorityColor,
// //                         size: 27,
// //                       ),
// //                     ),

// //                     const SizedBox(
// //                       width: 15,
// //                     ),

// //                     Expanded(
// //                       child: Column(
// //                         crossAxisAlignment:
// //                             CrossAxisAlignment.start,
// //                         children: [
// //                           const Text(
// //                             'Report Priority',
// //                             style: TextStyle(
// //                               color: AppTheme
// //                                   .textSecondary,
// //                               fontSize: 12,
// //                               fontWeight:
// //                                   FontWeight.w600,
// //                             ),
// //                           ),

// //                           const SizedBox(
// //                             height: 4,
// //                           ),

// //                           Text(
// //                             priorityLevel
// //                                 .toUpperCase(),
// //                             style: TextStyle(
// //                               color:
// //                                   priorityColor,
// //                               fontSize: 20,
// //                               fontWeight:
// //                                   FontWeight.w900,
// //                             ),
// //                           ),
// //                         ],
// //                       ),
// //                     ),

// //                     Column(
// //                       crossAxisAlignment:
// //                           CrossAxisAlignment.end,
// //                       children: [
// //                         const Text(
// //                           'Score',
// //                           style: TextStyle(
// //                             color: AppTheme
// //                                 .textSecondary,
// //                             fontSize: 11,
// //                           ),
// //                         ),

// //                         const SizedBox(
// //                           height: 3,
// //                         ),

// //                         Text(
// //                           priorityScore
// //                               .toStringAsFixed(
// //                             2,
// //                           ),
// //                           style: TextStyle(
// //                             color:
// //                                 priorityColor,
// //                             fontSize: 22,
// //                             fontWeight:
// //                                 FontWeight.w900,
// //                           ),
// //                         ),
// //                       ],
// //                     ),
// //                   ],
// //                 ),
// //               ),

// //               const SizedBox(
// //                 height: 28,
// //               ),

// //               // ========================================
// //               // ASSESSMENT DETAILS
// //               // ========================================

// //               const _SectionHeading(
// //                 icon:
// //                     Icons.fact_check_outlined,
// //                 title: 'Assessment Details',
// //                 subtitle:
// //                     'Context used for priority calculation.',
// //               ),

// //               const SizedBox(
// //                 height: 14,
// //               ),

// //               _ResultCard(
// //                 children: [
// //                   _DetailRow(
// //                     icon:
// //                         Icons.apartment_outlined,
// //                     label:
// //                         'Building Type',
// //                     value:
// //                         buildingType,
// //                   ),

// //                   const _CardDivider(),

// //                   _DetailRow(
// //                     icon: Icons
// //                         .warning_amber_rounded,
// //                     label:
// //                         'Observed Condition',
// //                     value:
// //                         observedCondition,
// //                   ),

// //                   const _CardDivider(),

// //                   _DetailRow(
// //                     icon:
// //                         Icons.shield_outlined,
// //                     label:
// //                         'Location Sensitivity',
// //                     value:
// //                         locationSensitivity,
// //                   ),

// //                   const _CardDivider(),

// //                   _DetailRow(
// //                     icon: Icons
// //                         .repeat_rounded,
// //                     label:
// //                         'Report Frequency',
// //                     value:
// //                         reportFrequency
// //                             .toString(),
// //                   ),
// //                 ],
// //               ),

// //               const SizedBox(
// //                 height: 28,
// //               ),

// //               // ========================================
// //               // LOCATION
// //               // ========================================

// //               const _SectionHeading(
// //                 icon:
// //                     Icons.location_on_outlined,
// //                 title: 'Report Location',
// //                 subtitle:
// //                     'Location attached to this assessment.',
// //               ),

// //               const SizedBox(
// //                 height: 14,
// //               ),

// //               Container(
// //                 padding:
// //                     const EdgeInsets.all(
// //                   18,
// //                 ),
// //                 decoration:
// //                     BoxDecoration(
// //                   color: Colors.white,
// //                   borderRadius:
// //                       BorderRadius.circular(
// //                     18,
// //                   ),
// //                   border: Border.all(
// //                     color:
// //                         AppTheme.border,
// //                   ),
// //                 ),

// //                 child: Column(
// //                   crossAxisAlignment:
// //                       CrossAxisAlignment.start,
// //                   children: [
// //                     Row(
// //                       crossAxisAlignment:
// //                           CrossAxisAlignment.start,
// //                       children: [
// //                         Container(
// //                           width: 42,
// //                           height: 42,
// //                           decoration:
// //                               BoxDecoration(
// //                             color: AppTheme.accent
// //                                 .withValues(
// //                               alpha: 0.09,
// //                             ),
// //                             borderRadius:
// //                                 BorderRadius.circular(
// //                               12,
// //                             ),
// //                           ),
// //                           child: const Icon(
// //                             Icons
// //                                 .place_outlined,
// //                             color:
// //                                 AppTheme.accent,
// //                             size: 22,
// //                           ),
// //                         ),

// //                         const SizedBox(
// //                           width: 12,
// //                         ),

// //                         Expanded(
// //                           child: Column(
// //                             crossAxisAlignment:
// //                                 CrossAxisAlignment
// //                                     .start,
// //                             children: [
// //                               const Text(
// //                                 'Address',
// //                                 style: TextStyle(
// //                                   color: AppTheme
// //                                       .textSecondary,
// //                                   fontSize: 11,
// //                                   fontWeight:
// //                                       FontWeight.w600,
// //                                 ),
// //                               ),

// //                               const SizedBox(
// //                                 height: 4,
// //                               ),

// //                               Text(
// //                                 address,
// //                                 style:
// //                                     const TextStyle(
// //                                   color: AppTheme
// //                                       .textPrimary,
// //                                   fontSize: 14,
// //                                   fontWeight:
// //                                       FontWeight.w700,
// //                                   height: 1.4,
// //                                 ),
// //                               ),
// //                             ],
// //                           ),
// //                         ),
// //                       ],
// //                     ),

// //                     const SizedBox(
// //                       height: 16,
// //                     ),

// //                     const Divider(
// //                       height: 1,
// //                     ),

// //                     const SizedBox(
// //                       height: 15,
// //                     ),

// //                     Row(
// //                       children: [
// //                         Expanded(
// //                           child:
// //                               _CoordinateBox(
// //                             label:
// //                                 'Latitude',
// //                             value: latitude
// //                                 .toStringAsFixed(
// //                               6,
// //                             ),
// //                           ),
// //                         ),

// //                         const SizedBox(
// //                           width: 10,
// //                         ),

// //                         Expanded(
// //                           child:
// //                               _CoordinateBox(
// //                             label:
// //                                 'Longitude',
// //                             value: longitude
// //                                 .toStringAsFixed(
// //                               6,
// //                             ),
// //                           ),
// //                         ),
// //                       ],
// //                     ),
// //                   ],
// //                 ),
// //               ),

// //               const SizedBox(
// //                 height: 24,
// //               ),

// //               // ========================================
// //               // INTERPRETATION NOTE
// //               // ========================================

// //               Container(
// //                 padding:
// //                     const EdgeInsets.all(
// //                   16,
// //                 ),
// //                 decoration:
// //                     BoxDecoration(
// //                   color: AppTheme.primary
// //                       .withValues(
// //                     alpha: 0.05,
// //                   ),
// //                   borderRadius:
// //                       BorderRadius.circular(
// //                     16,
// //                   ),
// //                   border: Border.all(
// //                     color: AppTheme.primary
// //                         .withValues(
// //                       alpha: 0.10,
// //                     ),
// //                   ),
// //                 ),

// //                 child: const Row(
// //                   crossAxisAlignment:
// //                       CrossAxisAlignment.start,
// //                   children: [
// //                     Icon(
// //                       Icons
// //                           .info_outline_rounded,
// //                       color:
// //                           AppTheme.primary,
// //                       size: 20,
// //                     ),

// //                     SizedBox(
// //                       width: 11,
// //                     ),

// //                     Expanded(
// //                       child: Text(
// //                         'The AI model performs crack detection only. Observed condition and contextual factors are used separately by the rule-based priority system.',
// //                         style: TextStyle(
// //                           color: AppTheme
// //                               .textSecondary,
// //                           fontSize: 12,
// //                           height: 1.45,
// //                         ),
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               ),

// //               const SizedBox(
// //                 height: 22,
// //               ),



// //               // ========================================
// // // REPORT SAME DAMAGE AGAIN
// // // ========================================

// // SizedBox(
// //   height: 54,
// //   child: ElevatedButton.icon(
// //     onPressed:
// //         _isReportingAgain
// //             ? null
// //             : _reportAgain,
// //     icon: _isReportingAgain
// //         ? const SizedBox(
// //             width: 20,
// //             height: 20,
// //             child:
// //                 CircularProgressIndicator(
// //               strokeWidth: 2,
// //               color: Colors.white,
// //             ),
// //           )
// //         : const Icon(
// //             Icons.repeat_rounded,
// //           ),
// //     label: Text(
// //       _isReportingAgain
// //           ? 'Updating...'
// //           : 'Report This Damage Again',
// //     ),
// //   ),
// // ),

// // const SizedBox(
// //   height: 12,
// // ),

// //               // ========================================
// //               // VIEW REPORTS
// //               // ========================================

// // SizedBox(
// //   height: 54,
// //   child: ElevatedButton.icon(
// //     onPressed: () {
// //       Navigator.pushNamed(
// //         context,
// //         '/my-reports',
// //       );
// //     },
// //     icon: const Icon(
// //       Icons.description_outlined,
// //     ),
// //     label: const Text(
// //       'View My Reports',
// //     ),
// //   ),
// // ),

// //               const SizedBox(
// //                 height: 12,
// //               ),

// //               // ========================================
// //               // HOME
// //               // ========================================

// //               SizedBox(
// //   height: 52,
// //   child: OutlinedButton.icon(
// //     onPressed: () {
// //       Navigator
// //           .pushNamedAndRemoveUntil(
// //         context,
// //         '/user-home',
// //         (route) => false,
// //       );
// //     },
// //     icon: const Icon(
// //       Icons.home_outlined,
// //     ),
// //     label: const Text(
// //       'Return to Dashboard',
// //     ),
// //   ),
// // ),

// //               const SizedBox(
// //                 height: 14,
// //               ),

// //               const Text(
// //                 'AI-assisted results support monitoring and should not be treated as a substitute for professional structural inspection.',
// //                 textAlign:
// //                     TextAlign.center,
// //                 style: TextStyle(
// //                   color:
// //                       AppTheme.textSecondary,
// //                   fontSize: 10.5,
// //                   height: 1.4,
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
// // // SECTION HEADING
// // // ====================================================

// // class _SectionHeading
// //     extends StatelessWidget {
// //   final IconData icon;
// //   final String title;
// //   final String subtitle;

// //   const _SectionHeading({
// //     required this.icon,
// //     required this.title,
// //     required this.subtitle,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return Row(
// //       crossAxisAlignment:
// //           CrossAxisAlignment.start,
// //       children: [
// //         Container(
// //           width: 38,
// //           height: 38,
// //           decoration:
// //               BoxDecoration(
// //             color: AppTheme.primary
// //                 .withValues(
// //               alpha: 0.07,
// //             ),
// //             borderRadius:
// //                 BorderRadius.circular(
// //               11,
// //             ),
// //           ),
// //           child: Icon(
// //             icon,
// //             color:
// //                 AppTheme.primary,
// //             size: 20,
// //           ),
// //         ),

// //         const SizedBox(
// //           width: 11,
// //         ),

// //         Expanded(
// //           child: Column(
// //             crossAxisAlignment:
// //                 CrossAxisAlignment.start,
// //             children: [
// //               Text(
// //                 title,
// //                 style:
// //                     const TextStyle(
// //                   color:
// //                       AppTheme.textPrimary,
// //                   fontSize: 16,
// //                   fontWeight:
// //                       FontWeight.w800,
// //                 ),
// //               ),

// //               const SizedBox(
// //                 height: 2,
// //               ),

// //               Text(
// //                 subtitle,
// //                 style:
// //                     const TextStyle(
// //                   color: AppTheme
// //                       .textSecondary,
// //                   fontSize: 12,
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ),
// //       ],
// //     );
// //   }
// // }

// // // ====================================================
// // // RESULT CARD
// // // ====================================================

// // class _ResultCard
// //     extends StatelessWidget {
// //   final List<Widget> children;

// //   const _ResultCard({
// //     required this.children,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       padding: const EdgeInsets.symmetric(
// //         horizontal: 17,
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
// //       child: Column(
// //         children: children,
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
// //   Widget build(BuildContext context) {
// //     return Padding(
// //       padding:
// //           const EdgeInsets.symmetric(
// //         vertical: 15,
// //       ),
// //       child: Row(
// //         children: [
// //           Container(
// //             width: 38,
// //             height: 38,
// //             decoration:
// //                 BoxDecoration(
// //               color: AppTheme.background,
// //               borderRadius:
// //                   BorderRadius.circular(
// //                 10,
// //               ),
// //             ),
// //             child: Icon(
// //               icon,
// //               color:
// //                   AppTheme.primary,
// //               size: 19,
// //             ),
// //           ),

// //           const SizedBox(
// //             width: 12,
// //           ),

// //           Expanded(
// //             child: Text(
// //               label,
// //               style:
// //                   const TextStyle(
// //                 color: AppTheme
// //                     .textSecondary,
// //                 fontSize: 13,
// //               ),
// //             ),
// //           ),

// //           const SizedBox(
// //             width: 12,
// //           ),

// //           Flexible(
// //             child: Text(
// //               value,
// //               textAlign:
// //                   TextAlign.right,
// //               style:
// //                   const TextStyle(
// //                 color:
// //                     AppTheme.textPrimary,
// //                 fontSize: 13,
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
// // // CARD DIVIDER
// // // ====================================================

// // class _CardDivider
// //     extends StatelessWidget {
// //   const _CardDivider();

// //   @override
// //   Widget build(BuildContext context) {
// //     return const Divider(
// //       height: 1,
// //     );
// //   }
// // }

// // // ====================================================
// // // COORDINATE BOX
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
// //   Widget build(BuildContext context) {
// //     return Container(
// //       padding:
// //           const EdgeInsets.symmetric(
// //         horizontal: 12,
// //         vertical: 11,
// //       ),
// //       decoration: BoxDecoration(
// //         color: AppTheme.background,
// //         borderRadius:
// //             BorderRadius.circular(
// //           11,
// //         ),
// //       ),
// //       child: Column(
// //         crossAxisAlignment:
// //             CrossAxisAlignment.start,
// //         children: [
// //           Text(
// //             label,
// //             style:
// //                 const TextStyle(
// //               color: AppTheme
// //                   .textSecondary,
// //               fontSize: 10,
// //               fontWeight:
// //                   FontWeight.w600,
// //             ),
// //           ),

// //           const SizedBox(
// //             height: 4,
// //           ),

// //           Text(
// //             value,
// //             style:
// //                 const TextStyle(
// //               color:
// //                   AppTheme.textPrimary,
// //               fontSize: 12,
// //               fontWeight:
// //                   FontWeight.w700,
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }


// import 'package:flutter/material.dart';

// import '../theme/app_theme.dart';
// import '../services/api_service.dart';
// class StatusScreen extends StatefulWidget {
//   final Map<String, dynamic> reportData;

//   const StatusScreen({
//     super.key,
//     required this.reportData,
//   });

//   @override
//   State<StatusScreen> createState() =>
//       _StatusScreenState();
// }

// class _StatusScreenState
//     extends State<StatusScreen> {
//   late Map<String, dynamic> reportData;

//   bool _isReportingAgain = false;
//   bool _isTimelineLoading = true;
//   String? _timelineError;
//   String _currentStatus = 'Pending';
//   List<Map<String, dynamic>> _timeline = [];

//   @override
//   void initState() {
//     super.initState();

//     reportData =
//         Map<String, dynamic>.from(
//       widget.reportData,
//     );

//     _loadTimeline();
//   }

//   // ==================================================
//   // SAFE DATA HELPERS
//   // ==================================================

//   String _stringValue(
//     String key, {
//     String fallback = 'Not available',
//   }) {
//     final value = reportData[key];

//     if (value == null) {
//       return fallback;
//     }

//     final text = value.toString().trim();

//     if (text.isEmpty) {
//       return fallback;
//     }

//     return text;
//   }

//   double _doubleValue(
//     String key, {
//     double fallback = 0.0,
//   }) {
//     final value = reportData[key];

//     if (value is num) {
//       return value.toDouble();
//     }

//     return double.tryParse(
//           value?.toString() ?? '',
//         ) ??
//         fallback;
//   }

//   int _intValue(
//     String key, {
//     int fallback = 0,
//   }) {
//     final value = reportData[key];

//     if (value is int) {
//       return value;
//     }

//     if (value is num) {
//       return value.toInt();
//     }

//     return int.tryParse(
//           value?.toString() ?? '',
//         ) ??
//         fallback;
//   }

//   Future<void> _loadTimeline() async {
//     final reportId = _intValue('id', fallback: 0);

//     if (reportId <= 0) {
//       if (!mounted) return;
//       setState(() {
//         _isTimelineLoading = false;
//         _timelineError = 'Unable to identify this report.';
//       });
//       return;
//     }

//     if (mounted) {
//       setState(() {
//         _isTimelineLoading = true;
//         _timelineError = null;
//       });
//     }

//     try {
//       final data = await ApiService.getReportTimeline(reportId);
//       final rawTimeline = data['timeline'];
//       final items = <Map<String, dynamic>>[];

//       if (rawTimeline is List) {
//         for (final item in rawTimeline) {
//           if (item is Map) {
//             items.add(Map<String, dynamic>.from(item));
//           }
//         }
//       }

//       if (!mounted) return;
//       setState(() {
//         _currentStatus = data['current_status']?.toString() ?? 'Pending';
//         _timeline = items;
//         _isTimelineLoading = false;
//       });
//     } catch (e) {
//       if (!mounted) return;
//       setState(() {
//         _isTimelineLoading = false;
//         _timelineError = e.toString().replaceFirst('Exception: ', '');
//       });
//     }
//   }

//   bool _timelineHasStatus(String status) {
//     return _timeline.any(
//       (item) => item['status']?.toString().toLowerCase() == status.toLowerCase(),
//     );
//   }

//   String? _timelineDateFor(String status) {
//     for (final item in _timeline) {
//       if (item['status']?.toString().toLowerCase() == status.toLowerCase()) {
//         final raw = item['changed_at']?.toString();
//         if (raw == null || raw.trim().isEmpty) return null;
//         final parsed = DateTime.tryParse(raw);
//         if (parsed == null) return raw;
//         const months = [
//           'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
//           'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
//         ];
//         final local = parsed.toLocal();
//         final hour = local.hour % 12 == 0 ? 12 : local.hour % 12;
//         final minute = local.minute.toString().padLeft(2, '0');
//         final period = local.hour >= 12 ? 'PM' : 'AM';
//         return '${months[local.month - 1]} ${local.day}, ${local.year} • $hour:$minute $period';
//       }
//     }
//     return null;
//   }

//   Widget _buildStatusTimeline() {
//     if (_isTimelineLoading) {
//       return Container(
//         padding: const EdgeInsets.all(22),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(18),
//           border: Border.all(color: AppTheme.border),
//         ),
//         child: const Center(child: CircularProgressIndicator()),
//       );
//     }

//     if (_timelineError != null) {
//       return Container(
//         padding: const EdgeInsets.all(18),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(18),
//           border: Border.all(color: AppTheme.border),
//         ),
//         child: Column(
//           children: [
//             const Icon(Icons.error_outline_rounded, color: AppTheme.warning),
//             const SizedBox(height: 8),
//             Text(
//               _timelineError!,
//               textAlign: TextAlign.center,
//               style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12),
//             ),
//             const SizedBox(height: 10),
//             TextButton.icon(
//               onPressed: _loadTimeline,
//               icon: const Icon(Icons.refresh_rounded),
//               label: const Text('Retry'),
//             ),
//           ],
//         ),
//       );
//     }

//     final submitted = _timelineHasStatus('Pending');
//     final underReview = _timelineHasStatus('Under Review');
//     final resolved = _timelineHasStatus('Resolved');

//     return Container(
//       padding: const EdgeInsets.all(18),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(18),
//         border: Border.all(color: AppTheme.border),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Container(
//             width: double.infinity,
//             padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
//             decoration: BoxDecoration(
//               color: AppTheme.primary.withValues(alpha: 0.06),
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: Row(
//               children: [
//                 const Icon(Icons.track_changes_rounded, color: AppTheme.primary, size: 20),
//                 const SizedBox(width: 9),
//                 const Text(
//                   'Current Status',
//                   style: TextStyle(color: AppTheme.textSecondary, fontSize: 12),
//                 ),
//                 const Spacer(),
//                 Flexible(
//                   child: Text(
//                     _currentStatus,
//                     textAlign: TextAlign.right,
//                     style: const TextStyle(
//                       color: AppTheme.primary,
//                       fontSize: 13,
//                       fontWeight: FontWeight.w800,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(height: 18),
//           _StatusTimelineStep(
//             title: 'Submitted',
//             subtitle: _timelineDateFor('Pending'),
//             completed: submitted,
//             active: _currentStatus == 'Pending',
//             showConnector: true,
//           ),
//           _StatusTimelineStep(
//             title: 'Under Review',
//             subtitle: _timelineDateFor('Under Review'),
//             completed: underReview,
//             active: _currentStatus == 'Under Review',
//             showConnector: true,
//           ),
//           _StatusTimelineStep(
//             title: 'Resolved',
//             subtitle: _timelineDateFor('Resolved'),
//             completed: resolved,
//             active: _currentStatus == 'Resolved',
//             showConnector: false,
//           ),
//         ],
//       ),
//     );
//   }

//   // ==================================================
//   // PRIORITY COLOR
//   // ==================================================

//   Color _priorityColor(
//     String priority,
//   ) {
//     switch (priority.toLowerCase()) {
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
//   // PREDICTION COLOR
//   // ==================================================

//   Color _predictionColor(
//     String prediction,
//   ) {
//     if (prediction.toLowerCase() ==
//         'crack') {
//       return AppTheme.danger;
//     }

//     if (prediction
//         .toLowerCase()
//         .contains('no crack')) {
//       return AppTheme.success;
//     }

//     return AppTheme.primary;
//   }

//   // ==================================================
//   // UI
//   // ==================================================
// Future<void> _reportAgain() async {
//   if (_isReportingAgain) {
//     return;
//   }

//   final int reportId = _intValue(
//     'id',
//     fallback: 0,
//   );

//   if (reportId <= 0) {
//     ScaffoldMessenger.of(context)
//         .showSnackBar(
//       const SnackBar(
//         content: Text(
//           'Unable to identify this report.',
//         ),
//       ),
//     );

//     return;
//   }

//   final bool? confirmed =
//       await showDialog<bool>(
//     context: context,
//     builder: (dialogContext) {
//       return AlertDialog(
//         title: const Text(
//           'Report Damage Again?',
//         ),
//         content: const Text(
//           'Confirm that this same damage is still present. '
//           'This will increase its report frequency and '
//           'recalculate its priority. A new report will not '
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
//             child: const Text(
//               'Cancel',
//             ),
//           ),
//           ElevatedButton(
//             onPressed: () {
//               Navigator.pop(
//                 dialogContext,
//                 true,
//               );
//             },
//             child: const Text(
//               'Confirm',
//             ),
//           ),
//         ],
//       );
//     },
//   );

//   if (confirmed != true) {
//     return;
//   }

//   setState(() {
//     _isReportingAgain = true;
//   });

//   try {
//     final updatedReport =
//         await ApiService.reportAgain(
//       reportId,
//     );

//     if (!mounted) {
//       return;
//     }

//     setState(() {
//       reportData =
//           Map<String, dynamic>.from(
//         updatedReport,
//       );

//       _isReportingAgain = false;
//     });

//     final int updatedFrequency =
//         _intValue(
//       'report_frequency',
//       fallback: 1,
//     );

//     ScaffoldMessenger.of(context)
//         .showSnackBar(
//       SnackBar(
//         content: Text(
//           updatedFrequency >= 3
//               ? 'Damage confirmed again. Frequency is now Frequent.'
//               : 'Damage reported again successfully. Frequency updated to $updatedFrequency.',
//         ),
//       ),
//     );
//   } catch (e) {
//     if (!mounted) {
//       return;
//     }

//     setState(() {
//       _isReportingAgain = false;
//     });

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
//   @override
//   Widget build(BuildContext context) {
//     final String prediction =
//         _stringValue(
//       'prediction',
//       fallback: 'Unknown',
//     );

//     final double confidence =
//         _doubleValue(
//       'confidence',
//     );

//     final String priorityLevel =
//         _stringValue(
//       'priority_level',
//       fallback: 'Normal',
//     );

//     final double priorityScore =
//         _doubleValue(
//       'priority_score',
//     );

//     final String buildingType =
//         _stringValue(
//       'building_type',
//     );

//     final String observedCondition =
//         _stringValue(
//       'observed_condition',
//     );

//     final String locationSensitivity =
//         _stringValue(
//       'location_sensitivity',
//     );

//     final int reportFrequency =
//         _intValue(
//       'report_frequency',
//       fallback: 1,
//     );

//     final String address =
//         _stringValue(
//       'address',
//     );

//     final double latitude =
//         _doubleValue(
//       'latitude',
//     );

//     final double longitude =
//         _doubleValue(
//       'longitude',
//     );

//     final Color predictionColor =
//         _predictionColor(
//       prediction,
//     );

//     final Color priorityColor =
//         _priorityColor(
//       priorityLevel,
//     );

//     final bool isCrack =
//         prediction.toLowerCase() ==
//             'crack';

//     return Scaffold(
//       appBar: AppBar(
//         leading: IconButton(
//           onPressed: () {
//             Navigator.pop(context);
//           },
//           icon: const Icon(
//             Icons.arrow_back_rounded,
//           ),
//         ),
//         title: const Text(
//           'Analysis Result',
//         ),
//       ),

//       body: SafeArea(
//         top: false,
//         child: SingleChildScrollView(
//           padding:
//               const EdgeInsets.fromLTRB(
//             20,
//             8,
//             20,
//             32,
//           ),

//           child: Column(
//             crossAxisAlignment:
//                 CrossAxisAlignment.stretch,

//             children: [
//               // ========================================
//               // COMPLETION LABEL
//               // ========================================

//               Row(
//                 mainAxisAlignment:
//                     MainAxisAlignment.center,
//                 children: [
//                   Container(
//                     padding:
//                         const EdgeInsets.symmetric(
//                       horizontal: 13,
//                       vertical: 7,
//                     ),
//                     decoration:
//                         BoxDecoration(
//                       color: AppTheme.success
//                           .withValues(
//                         alpha: 0.08,
//                       ),
//                       borderRadius:
//                           BorderRadius.circular(
//                         30,
//                       ),
//                       border: Border.all(
//                         color: AppTheme.success
//                             .withValues(
//                           alpha: 0.18,
//                         ),
//                       ),
//                     ),
//                     child: const Row(
//                       mainAxisSize:
//                           MainAxisSize.min,
//                       children: [
//                         Icon(
//                           Icons
//                               .check_circle_rounded,
//                           color:
//                               AppTheme.success,
//                           size: 16,
//                         ),
//                         SizedBox(
//                           width: 6,
//                         ),
//                         Text(
//                           'AI ANALYSIS COMPLETE',
//                           style: TextStyle(
//                             color:
//                                 AppTheme.success,
//                             fontSize: 11,
//                             fontWeight:
//                                 FontWeight.w800,
//                             letterSpacing: 0.5,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),

//               const SizedBox(
//                 height: 18,
//               ),

//               // ========================================
//               // MAIN AI RESULT
//               // ========================================

//               Container(
//                 padding:
//                     const EdgeInsets.fromLTRB(
//                   22,
//                   26,
//                   22,
//                   24,
//                 ),
//                 decoration:
//                     BoxDecoration(
//                   color: Colors.white,
//                   borderRadius:
//                       BorderRadius.circular(
//                     24,
//                   ),
//                   border: Border.all(
//                     color: predictionColor
//                         .withValues(
//                       alpha: 0.18,
//                     ),
//                   ),
//                   boxShadow: [
//                     BoxShadow(
//                       color: predictionColor
//                           .withValues(
//                         alpha: 0.08,
//                       ),
//                       blurRadius: 30,
//                       offset:
//                           const Offset(
//                         0,
//                         10,
//                       ),
//                     ),
//                   ],
//                 ),

//                 child: Column(
//                   children: [
//                     Container(
//                       width: 82,
//                       height: 82,
//                       decoration:
//                           BoxDecoration(
//                         color: predictionColor
//                             .withValues(
//                           alpha: 0.09,
//                         ),
//                         shape:
//                             BoxShape.circle,
//                       ),
//                       child: Icon(
//                         isCrack
//                             ? Icons
//                                 .warning_amber_rounded
//                             : Icons
//                                 .verified_rounded,
//                         color:
//                             predictionColor,
//                         size: 42,
//                       ),
//                     ),

//                     const SizedBox(
//                       height: 18,
//                     ),

//                     Text(
//                       prediction.toUpperCase(),
//                       textAlign:
//                           TextAlign.center,
//                       style: TextStyle(
//                         color:
//                             predictionColor,
//                         fontSize: 29,
//                         fontWeight:
//                             FontWeight.w900,
//                         letterSpacing: 0.4,
//                       ),
//                     ),

//                     const SizedBox(
//                       height: 7,
//                     ),

//                     const Text(
//                       'AI Detection Result',
//                       style: TextStyle(
//                         color: AppTheme
//                             .textSecondary,
//                         fontSize: 13,
//                         fontWeight:
//                             FontWeight.w600,
//                       ),
//                     ),

//                     const SizedBox(
//                       height: 22,
//                     ),

//                     Container(
//                       width: double.infinity,
//                       padding:
//                           const EdgeInsets.all(
//                         16,
//                       ),
//                       decoration:
//                           BoxDecoration(
//                         color: AppTheme.background,
//                         borderRadius:
//                             BorderRadius.circular(
//                           15,
//                         ),
//                       ),
//                       child: Column(
//                         children: [
//                           Row(
//                             mainAxisAlignment:
//                                 MainAxisAlignment
//                                     .spaceBetween,
//                             children: [
//                               const Text(
//                                 'Model confidence',
//                                 style: TextStyle(
//                                   color: AppTheme
//                                       .textSecondary,
//                                   fontSize: 12,
//                                   fontWeight:
//                                       FontWeight.w600,
//                                 ),
//                               ),
//                               Text(
//                                 '${(confidence * 100).toStringAsFixed(2)}%',
//                                 style: TextStyle(
//                                   color:
//                                       predictionColor,
//                                   fontSize: 15,
//                                   fontWeight:
//                                       FontWeight.w800,
//                                 ),
//                               ),
//                             ],
//                           ),

//                           const SizedBox(
//                             height: 10,
//                           ),

//                           ClipRRect(
//                             borderRadius:
//                                 BorderRadius.circular(
//                               20,
//                             ),
//                             child:
//                                 LinearProgressIndicator(
//                               value: confidence
//                                   .clamp(
//                                 0.0,
//                                 1.0,
//                               ),
//                               minHeight: 8,
//                               backgroundColor:
//                                   AppTheme.border,
//                               valueColor:
//                                   AlwaysStoppedAnimation<
//                                       Color>(
//                                 predictionColor,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//               const SizedBox(
//                 height: 22,
//               ),

//               // ========================================
//               // PRIORITY RESULT
//               // ========================================

//               Container(
//                 padding:
//                     const EdgeInsets.all(
//                   20,
//                 ),
//                 decoration:
//                     BoxDecoration(
//                   color: priorityColor
//                       .withValues(
//                     alpha: 0.07,
//                   ),
//                   borderRadius:
//                       BorderRadius.circular(
//                     20,
//                   ),
//                   border: Border.all(
//                     color: priorityColor
//                         .withValues(
//                       alpha: 0.18,
//                     ),
//                   ),
//                 ),

//                 child: Row(
//                   children: [
//                     Container(
//                       width: 52,
//                       height: 52,
//                       decoration:
//                           BoxDecoration(
//                         color: priorityColor
//                             .withValues(
//                           alpha: 0.12,
//                         ),
//                         borderRadius:
//                             BorderRadius.circular(
//                           15,
//                         ),
//                       ),
//                       child: Icon(
//                         priorityLevel
//                                     .toLowerCase() ==
//                                 'normal'
//                             ? Icons
//                                 .check_circle_outline_rounded
//                             : Icons
//                                 .priority_high_rounded,
//                         color:
//                             priorityColor,
//                         size: 27,
//                       ),
//                     ),

//                     const SizedBox(
//                       width: 15,
//                     ),

//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment:
//                             CrossAxisAlignment.start,
//                         children: [
//                           const Text(
//                             'Report Priority',
//                             style: TextStyle(
//                               color: AppTheme
//                                   .textSecondary,
//                               fontSize: 12,
//                               fontWeight:
//                                   FontWeight.w600,
//                             ),
//                           ),

//                           const SizedBox(
//                             height: 4,
//                           ),

//                           Text(
//                             priorityLevel
//                                 .toUpperCase(),
//                             style: TextStyle(
//                               color:
//                                   priorityColor,
//                               fontSize: 20,
//                               fontWeight:
//                                   FontWeight.w900,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),

//                     Column(
//                       crossAxisAlignment:
//                           CrossAxisAlignment.end,
//                       children: [
//                         const Text(
//                           'Score',
//                           style: TextStyle(
//                             color: AppTheme
//                                 .textSecondary,
//                             fontSize: 11,
//                           ),
//                         ),

//                         const SizedBox(
//                           height: 3,
//                         ),

//                         Text(
//                           priorityScore
//                               .toStringAsFixed(
//                             2,
//                           ),
//                           style: TextStyle(
//                             color:
//                                 priorityColor,
//                             fontSize: 22,
//                             fontWeight:
//                                 FontWeight.w900,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),

//               const SizedBox(
//                 height: 28,
//               ),

//               const _SectionHeading(
//                 icon: Icons.timeline_rounded,
//                 title: 'Report Status',
//                 subtitle: 'Track the progress of this report.',
//               ),

//               const SizedBox(height: 14),

//               _buildStatusTimeline(),

//               const SizedBox(height: 28),

//               // ========================================
//               // ASSESSMENT DETAILS
//               // ========================================

//               const _SectionHeading(
//                 icon:
//                     Icons.fact_check_outlined,
//                 title: 'Assessment Details',
//                 subtitle:
//                     'Context used for priority calculation.',
//               ),

//               const SizedBox(
//                 height: 14,
//               ),

//               _ResultCard(
//                 children: [
//                   _DetailRow(
//                     icon:
//                         Icons.apartment_outlined,
//                     label:
//                         'Building Type',
//                     value:
//                         buildingType,
//                   ),

//                   const _CardDivider(),

//                   _DetailRow(
//                     icon: Icons
//                         .warning_amber_rounded,
//                     label:
//                         'Observed Condition',
//                     value:
//                         observedCondition,
//                   ),

//                   const _CardDivider(),

//                   _DetailRow(
//                     icon:
//                         Icons.shield_outlined,
//                     label:
//                         'Location Sensitivity',
//                     value:
//                         locationSensitivity,
//                   ),

//                   const _CardDivider(),

//                   _DetailRow(
//                     icon: Icons
//                         .repeat_rounded,
//                     label:
//                         'Report Frequency',
//                     value:
//                         reportFrequency
//                             .toString(),
//                   ),
//                 ],
//               ),

//               const SizedBox(
//                 height: 28,
//               ),

//               // ========================================
//               // LOCATION
//               // ========================================

//               const _SectionHeading(
//                 icon:
//                     Icons.location_on_outlined,
//                 title: 'Report Location',
//                 subtitle:
//                     'Location attached to this assessment.',
//               ),

//               const SizedBox(
//                 height: 14,
//               ),

//               Container(
//                 padding:
//                     const EdgeInsets.all(
//                   18,
//                 ),
//                 decoration:
//                     BoxDecoration(
//                   color: Colors.white,
//                   borderRadius:
//                       BorderRadius.circular(
//                     18,
//                   ),
//                   border: Border.all(
//                     color:
//                         AppTheme.border,
//                   ),
//                 ),

//                 child: Column(
//                   crossAxisAlignment:
//                       CrossAxisAlignment.start,
//                   children: [
//                     Row(
//                       crossAxisAlignment:
//                           CrossAxisAlignment.start,
//                       children: [
//                         Container(
//                           width: 42,
//                           height: 42,
//                           decoration:
//                               BoxDecoration(
//                             color: AppTheme.accent
//                                 .withValues(
//                               alpha: 0.09,
//                             ),
//                             borderRadius:
//                                 BorderRadius.circular(
//                               12,
//                             ),
//                           ),
//                           child: const Icon(
//                             Icons
//                                 .place_outlined,
//                             color:
//                                 AppTheme.accent,
//                             size: 22,
//                           ),
//                         ),

//                         const SizedBox(
//                           width: 12,
//                         ),

//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment:
//                                 CrossAxisAlignment
//                                     .start,
//                             children: [
//                               const Text(
//                                 'Address',
//                                 style: TextStyle(
//                                   color: AppTheme
//                                       .textSecondary,
//                                   fontSize: 11,
//                                   fontWeight:
//                                       FontWeight.w600,
//                                 ),
//                               ),

//                               const SizedBox(
//                                 height: 4,
//                               ),

//                               Text(
//                                 address,
//                                 style:
//                                     const TextStyle(
//                                   color: AppTheme
//                                       .textPrimary,
//                                   fontSize: 14,
//                                   fontWeight:
//                                       FontWeight.w700,
//                                   height: 1.4,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),

//                     const SizedBox(
//                       height: 16,
//                     ),

//                     const Divider(
//                       height: 1,
//                     ),

//                     const SizedBox(
//                       height: 15,
//                     ),

//                     Row(
//                       children: [
//                         Expanded(
//                           child:
//                               _CoordinateBox(
//                             label:
//                                 'Latitude',
//                             value: latitude
//                                 .toStringAsFixed(
//                               6,
//                             ),
//                           ),
//                         ),

//                         const SizedBox(
//                           width: 10,
//                         ),

//                         Expanded(
//                           child:
//                               _CoordinateBox(
//                             label:
//                                 'Longitude',
//                             value: longitude
//                                 .toStringAsFixed(
//                               6,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),

//               const SizedBox(
//                 height: 24,
//               ),

//               // ========================================
//               // INTERPRETATION NOTE
//               // ========================================

//               Container(
//                 padding:
//                     const EdgeInsets.all(
//                   16,
//                 ),
//                 decoration:
//                     BoxDecoration(
//                   color: AppTheme.primary
//                       .withValues(
//                     alpha: 0.05,
//                   ),
//                   borderRadius:
//                       BorderRadius.circular(
//                     16,
//                   ),
//                   border: Border.all(
//                     color: AppTheme.primary
//                         .withValues(
//                       alpha: 0.10,
//                     ),
//                   ),
//                 ),

//                 child: const Row(
//                   crossAxisAlignment:
//                       CrossAxisAlignment.start,
//                   children: [
//                     Icon(
//                       Icons
//                           .info_outline_rounded,
//                       color:
//                           AppTheme.primary,
//                       size: 20,
//                     ),

//                     SizedBox(
//                       width: 11,
//                     ),

//                     Expanded(
//                       child: Text(
//                         'The AI model performs crack detection only. Observed condition and contextual factors are used separately by the rule-based priority system.',
//                         style: TextStyle(
//                           color: AppTheme
//                               .textSecondary,
//                           fontSize: 12,
//                           height: 1.45,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//               const SizedBox(
//                 height: 22,
//               ),



//               // ========================================
// // REPORT SAME DAMAGE AGAIN
// // ========================================

// SizedBox(
//   height: 54,
//   child: ElevatedButton.icon(
//     onPressed:
//         _isReportingAgain
//             ? null
//             : _reportAgain,
//     icon: _isReportingAgain
//         ? const SizedBox(
//             width: 20,
//             height: 20,
//             child:
//                 CircularProgressIndicator(
//               strokeWidth: 2,
//               color: Colors.white,
//             ),
//           )
//         : const Icon(
//             Icons.repeat_rounded,
//           ),
//     label: Text(
//       _isReportingAgain
//           ? 'Updating...'
//           : 'Report This Damage Again',
//     ),
//   ),
// ),

// const SizedBox(
//   height: 12,
// ),

//               // ========================================
//               // VIEW REPORTS
//               // ========================================

// SizedBox(
//   height: 54,
//   child: ElevatedButton.icon(
//     onPressed: () {
//       Navigator.pushNamed(
//         context,
//         '/my-reports',
//       );
//     },
//     icon: const Icon(
//       Icons.description_outlined,
//     ),
//     label: const Text(
//       'View My Reports',
//     ),
//   ),
// ),

//               const SizedBox(
//                 height: 12,
//               ),

//               // ========================================
//               // HOME
//               // ========================================

//               SizedBox(
//   height: 52,
//   child: OutlinedButton.icon(
//     onPressed: () {
//       Navigator
//           .pushNamedAndRemoveUntil(
//         context,
//         '/user-home',
//         (route) => false,
//       );
//     },
//     icon: const Icon(
//       Icons.home_outlined,
//     ),
//     label: const Text(
//       'Return to Dashboard',
//     ),
//   ),
// ),

//               const SizedBox(
//                 height: 14,
//               ),

//               const Text(
//                 'AI-assisted results support monitoring and should not be treated as a substitute for professional structural inspection.',
//                 textAlign:
//                     TextAlign.center,
//                 style: TextStyle(
//                   color:
//                       AppTheme.textSecondary,
//                   fontSize: 10.5,
//                   height: 1.4,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// class _StatusTimelineStep extends StatelessWidget {
//   final String title;
//   final String? subtitle;
//   final bool completed;
//   final bool active;
//   final bool showConnector;

//   const _StatusTimelineStep({
//     required this.title,
//     required this.subtitle,
//     required this.completed,
//     required this.active,
//     required this.showConnector,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final color = completed || active ? AppTheme.success : AppTheme.border;

//     return IntrinsicHeight(
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.stretch,
//         children: [
//           SizedBox(
//             width: 34,
//             child: Column(
//               children: [
//                 Container(
//                   width: 26,
//                   height: 26,
//                   decoration: BoxDecoration(
//                     color: completed
//                         ? AppTheme.success
//                         : active
//                             ? AppTheme.success.withValues(alpha: 0.12)
//                             : Colors.white,
//                     shape: BoxShape.circle,
//                     border: Border.all(color: color, width: 2),
//                   ),
//                   child: completed
//                       ? const Icon(Icons.check_rounded, color: Colors.white, size: 16)
//                       : active
//                           ? const Center(
//                               child: SizedBox(
//                                 width: 8,
//                                 height: 8,
//                                 child: DecoratedBox(
//                                   decoration: BoxDecoration(
//                                     color: AppTheme.success,
//                                     shape: BoxShape.circle,
//                                   ),
//                                 ),
//                               ),
//                             )
//                           : null,
//                 ),
//                 if (showConnector)
//                   Expanded(
//                     child: Container(
//                       width: 2,
//                       margin: const EdgeInsets.symmetric(vertical: 4),
//                       color: completed ? AppTheme.success : AppTheme.border,
//                     ),
//                   ),
//               ],
//             ),
//           ),
//           const SizedBox(width: 10),
//           Expanded(
//             child: Padding(
//               padding: EdgeInsets.only(bottom: showConnector ? 22 : 2),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     title,
//                     style: TextStyle(
//                       color: completed || active
//                           ? AppTheme.textPrimary
//                           : AppTheme.textSecondary,
//                       fontSize: 14,
//                       fontWeight: FontWeight.w800,
//                     ),
//                   ),
//                   const SizedBox(height: 3),
//                   Text(
//                     subtitle ?? (completed ? 'Completed' : 'Waiting'),
//                     style: const TextStyle(
//                       color: AppTheme.textSecondary,
//                       fontSize: 11,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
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
//                   color:
//                       AppTheme.textPrimary,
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
// // RESULT CARD
// // ====================================================

// class _ResultCard
//     extends StatelessWidget {
//   final List<Widget> children;

//   const _ResultCard({
//     required this.children,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(
//         horizontal: 17,
//       ),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius:
//             BorderRadius.circular(
//           18,
//         ),
//         border: Border.all(
//           color: AppTheme.border,
//         ),
//       ),
//       child: Column(
//         children: children,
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
//   Widget build(BuildContext context) {
//     return Padding(
//       padding:
//           const EdgeInsets.symmetric(
//         vertical: 15,
//       ),
//       child: Row(
//         children: [
//           Container(
//             width: 38,
//             height: 38,
//             decoration:
//                 BoxDecoration(
//               color: AppTheme.background,
//               borderRadius:
//                   BorderRadius.circular(
//                 10,
//               ),
//             ),
//             child: Icon(
//               icon,
//               color:
//                   AppTheme.primary,
//               size: 19,
//             ),
//           ),

//           const SizedBox(
//             width: 12,
//           ),

//           Expanded(
//             child: Text(
//               label,
//               style:
//                   const TextStyle(
//                 color: AppTheme
//                     .textSecondary,
//                 fontSize: 13,
//               ),
//             ),
//           ),

//           const SizedBox(
//             width: 12,
//           ),

//           Flexible(
//             child: Text(
//               value,
//               textAlign:
//                   TextAlign.right,
//               style:
//                   const TextStyle(
//                 color:
//                     AppTheme.textPrimary,
//                 fontSize: 13,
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
// // CARD DIVIDER
// // ====================================================

// class _CardDivider
//     extends StatelessWidget {
//   const _CardDivider();

//   @override
//   Widget build(BuildContext context) {
//     return const Divider(
//       height: 1,
//     );
//   }
// }

// // ====================================================
// // COORDINATE BOX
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
//   Widget build(BuildContext context) {
//     return Container(
//       padding:
//           const EdgeInsets.symmetric(
//         horizontal: 12,
//         vertical: 11,
//       ),
//       decoration: BoxDecoration(
//         color: AppTheme.background,
//         borderRadius:
//             BorderRadius.circular(
//           11,
//         ),
//       ),
//       child: Column(
//         crossAxisAlignment:
//             CrossAxisAlignment.start,
//         children: [
//           Text(
//             label,
//             style:
//                 const TextStyle(
//               color: AppTheme
//                   .textSecondary,
//               fontSize: 10,
//               fontWeight:
//                   FontWeight.w600,
//             ),
//           ),

//           const SizedBox(
//             height: 4,
//           ),

//           Text(
//             value,
//             style:
//                 const TextStyle(
//               color:
//                   AppTheme.textPrimary,
//               fontSize: 12,
//               fontWeight:
//                   FontWeight.w700,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../services/api_service.dart';

const Color _navy = Color(0xFF0B2545);
const Color _deepNavy = Color(0xFF071E3D);
const Color _blue = Color(0xFF155E8A);
const Color _teal = Color(0xFF0EA5A4);
const Color _pageBg = Color(0xFFF4F7FB);
const Color _softBorder = Color(0xFFE2E8F0);
class StatusScreen extends StatefulWidget {
  final Map<String, dynamic> reportData;

  const StatusScreen({
    super.key,
    required this.reportData,
  });

  @override
  State<StatusScreen> createState() =>
      _StatusScreenState();
}

class _StatusScreenState
    extends State<StatusScreen> {
  late Map<String, dynamic> reportData;

  bool _isReportingAgain = false;
  bool _isTimelineLoading = true;
  String? _timelineError;
  String _currentStatus = 'Pending';
  List<Map<String, dynamic>> _timeline = [];

  @override
  void initState() {
    super.initState();

    reportData =
        Map<String, dynamic>.from(
      widget.reportData,
    );

    _loadTimeline();
  }

  // ==================================================
  // SAFE DATA HELPERS
  // ==================================================

  String _stringValue(
    String key, {
    String fallback = 'Not available',
  }) {
    final value = reportData[key];

    if (value == null) {
      return fallback;
    }

    final text = value.toString().trim();

    if (text.isEmpty) {
      return fallback;
    }

    return text;
  }

  double _doubleValue(
    String key, {
    double fallback = 0.0,
  }) {
    final value = reportData[key];

    if (value is num) {
      return value.toDouble();
    }

    return double.tryParse(
          value?.toString() ?? '',
        ) ??
        fallback;
  }

  int _intValue(
    String key, {
    int fallback = 0,
  }) {
    final value = reportData[key];

    if (value is int) {
      return value;
    }

    if (value is num) {
      return value.toInt();
    }

    return int.tryParse(
          value?.toString() ?? '',
        ) ??
        fallback;
  }

  Future<void> _loadTimeline() async {
    final reportId = _intValue('id', fallback: 0);

    if (reportId <= 0) {
      if (!mounted) return;
      setState(() {
        _isTimelineLoading = false;
        _timelineError = 'Unable to identify this report.';
      });
      return;
    }

    if (mounted) {
      setState(() {
        _isTimelineLoading = true;
        _timelineError = null;
      });
    }

    try {
      final data = await ApiService.getReportTimeline(reportId);
      final rawTimeline = data['timeline'];
      final items = <Map<String, dynamic>>[];

      if (rawTimeline is List) {
        for (final item in rawTimeline) {
          if (item is Map) {
            items.add(Map<String, dynamic>.from(item));
          }
        }
      }

      if (!mounted) return;
      setState(() {
        _currentStatus = data['current_status']?.toString() ?? 'Pending';
        _timeline = items;
        _isTimelineLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isTimelineLoading = false;
        _timelineError = e.toString().replaceFirst('Exception: ', '');
      });
    }
  }

  bool _timelineHasStatus(String status) {
    return _timeline.any(
      (item) => item['status']?.toString().toLowerCase() == status.toLowerCase(),
    );
  }

  String? _timelineDateFor(String status) {
    for (final item in _timeline) {
      if (item['status']?.toString().toLowerCase() == status.toLowerCase()) {
        final raw = item['changed_at']?.toString();
        if (raw == null || raw.trim().isEmpty) return null;
        final parsed = DateTime.tryParse(raw);
        if (parsed == null) return raw;
        const months = [
          'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
          'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
        ];
        final local = parsed.toLocal();
        final hour = local.hour % 12 == 0 ? 12 : local.hour % 12;
        final minute = local.minute.toString().padLeft(2, '0');
        final period = local.hour >= 12 ? 'PM' : 'AM';
        return '${months[local.month - 1]} ${local.day}, ${local.year} • $hour:$minute $period';
      }
    }
    return null;
  }

  Widget _buildStatusTimeline() {
    if (_isTimelineLoading) {
      return Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: _softBorder),
        ),
        child: const Center(child: CircularProgressIndicator()),
      );
    }

    if (_timelineError != null) {
      return Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: _softBorder),
        ),
        child: Column(
          children: [
            const Icon(Icons.error_outline_rounded, color: AppTheme.warning),
            const SizedBox(height: 8),
            Text(
              _timelineError!,
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12),
            ),
            const SizedBox(height: 10),
            TextButton.icon(
              onPressed: _loadTimeline,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    final submitted = _timelineHasStatus('Pending');
    final underReview = _timelineHasStatus('Under Review');
    final resolved = _timelineHasStatus('Resolved');

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _softBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: AppTheme.primary.withValues(alpha: 0.06),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Icon(Icons.track_changes_rounded, color: AppTheme.primary, size: 20),
                const SizedBox(width: 9),
                const Text(
                  'Current Status',
                  style: TextStyle(color: AppTheme.textSecondary, fontSize: 12),
                ),
                const Spacer(),
                Flexible(
                  child: Text(
                    _currentStatus,
                    textAlign: TextAlign.right,
                    style: const TextStyle(
                      color: AppTheme.primary,
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          _StatusTimelineStep(
            title: 'Submitted',
            subtitle: _timelineDateFor('Pending'),
            completed: submitted,
            active: _currentStatus == 'Pending',
            showConnector: true,
          ),
          _StatusTimelineStep(
            title: 'Under Review',
            subtitle: _timelineDateFor('Under Review'),
            completed: underReview,
            active: _currentStatus == 'Under Review',
            showConnector: true,
          ),
          _StatusTimelineStep(
            title: 'Resolved',
            subtitle: _timelineDateFor('Resolved'),
            completed: resolved,
            active: _currentStatus == 'Resolved',
            showConnector: false,
          ),
        ],
      ),
    );
  }

  // ==================================================
  // PRIORITY COLOR
  // ==================================================

  Color _priorityColor(
    String priority,
  ) {
    switch (priority.toLowerCase()) {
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
  // PREDICTION COLOR
  // ==================================================

  Color _predictionColor(
    String prediction,
  ) {
    if (prediction.toLowerCase() ==
        'crack') {
      return AppTheme.danger;
    }

    if (prediction
        .toLowerCase()
        .contains('no crack')) {
      return AppTheme.success;
    }

    return AppTheme.primary;
  }

  // ==================================================
  // UI
  // ==================================================
Future<void> _reportAgain() async {
  if (_isReportingAgain) {
    return;
  }

  final int reportId = _intValue(
    'id',
    fallback: 0,
  );

  if (reportId <= 0) {
    ScaffoldMessenger.of(context)
        .showSnackBar(
      const SnackBar(
        content: Text(
          'Unable to identify this report.',
        ),
      ),
    );

    return;
  }

  final bool? confirmed =
      await showDialog<bool>(
    context: context,
    builder: (dialogContext) {
      return AlertDialog(
        title: const Text(
          'Report Damage Again?',
        ),
        content: const Text(
          'Confirm that this same damage is still present. '
          'This will increase its report frequency and '
          'recalculate its priority. A new report will not '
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
            child: const Text(
              'Cancel',
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(
                dialogContext,
                true,
              );
            },
            child: const Text(
              'Confirm',
            ),
          ),
        ],
      );
    },
  );

  if (confirmed != true) {
    return;
  }

  setState(() {
    _isReportingAgain = true;
  });

  try {
    final updatedReport =
        await ApiService.reportAgain(
      reportId,
    );

    if (!mounted) {
      return;
    }

    setState(() {
      reportData =
          Map<String, dynamic>.from(
        updatedReport,
      );

      _isReportingAgain = false;
    });

    final int updatedFrequency =
        _intValue(
      'report_frequency',
      fallback: 1,
    );

    ScaffoldMessenger.of(context)
        .showSnackBar(
      SnackBar(
        content: Text(
          updatedFrequency >= 3
              ? 'Damage confirmed again. Frequency is now Frequent.'
              : 'Damage reported again successfully. Frequency updated to $updatedFrequency.',
        ),
      ),
    );
  } catch (e) {
    if (!mounted) {
      return;
    }

    setState(() {
      _isReportingAgain = false;
    });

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
  @override
  Widget build(BuildContext context) {
    final String prediction =
        _stringValue(
      'prediction',
      fallback: 'Unknown',
    );

    final double confidence =
        _doubleValue(
      'confidence',
    );

    final String priorityLevel =
        _stringValue(
      'priority_level',
      fallback: 'Normal',
    );

    final double priorityScore =
        _doubleValue(
      'priority_score',
    );

    final String buildingType =
        _stringValue(
      'building_type',
    );

    final String observedCondition =
        _stringValue(
      'observed_condition',
    );

    final String locationSensitivity =
        _stringValue(
      'location_sensitivity',
    );

    final int reportFrequency =
        _intValue(
      'report_frequency',
      fallback: 1,
    );

    final String address =
        _stringValue(
      'address',
    );

    final double latitude =
        _doubleValue(
      'latitude',
    );

    final double longitude =
        _doubleValue(
      'longitude',
    );

    final Color predictionColor =
        _predictionColor(
      prediction,
    );

    final Color priorityColor =
        _priorityColor(
      priorityLevel,
    );

    final bool isCrack =
        prediction.toLowerCase() ==
            'crack';

    return Scaffold(
      backgroundColor: _pageBg,
      appBar: AppBar(
        elevation: 0,
        foregroundColor: Colors.white,
        backgroundColor: Colors.transparent,
        flexibleSpace: const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [_deepNavy, _blue, _teal],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
          ),
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(
            Icons.arrow_back_rounded,
          ),
        ),
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Analysis Result', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
            Text('AI assessment & report progress', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w500, color: Color(0xFFD7EEF1))),
          ],
        ),
      ),

      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding:
              const EdgeInsets.fromLTRB(16, 20, 16, 34),

          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.stretch,

            children: [
              // ========================================
              // COMPLETION LABEL
              // ========================================

              Row(
                mainAxisAlignment:
                    MainAxisAlignment.center,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(
                      horizontal: 13,
                      vertical: 7,
                    ),
                    decoration:
                        BoxDecoration(
                      color: AppTheme.success
                          .withValues(
                        alpha: 0.08,
                      ),
                      borderRadius:
                          BorderRadius.circular(
                        30,
                      ),
                      border: Border.all(
                        color: AppTheme.success
                            .withValues(
                          alpha: 0.18,
                        ),
                      ),
                    ),
                    child: const Row(
                      mainAxisSize:
                          MainAxisSize.min,
                      children: [
                        Icon(
                          Icons
                              .check_circle_rounded,
                          color:
                              AppTheme.success,
                          size: 16,
                        ),
                        SizedBox(
                          width: 6,
                        ),
                        Text(
                          'AI ANALYSIS COMPLETE',
                          style: TextStyle(
                            color:
                                AppTheme.success,
                            fontSize: 11,
                            fontWeight:
                                FontWeight.w800,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(
                height: 18,
              ),

              // ========================================
              // MAIN AI RESULT
              // ========================================

              Container(
                padding:
                    const EdgeInsets.fromLTRB(
                  22,
                  26,
                  22,
                  24,
                ),
                decoration:
                    BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                      BorderRadius.circular(26),
                  border: Border.all(
                    color: predictionColor
                        .withValues(
                      alpha: 0.18,
                    ),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: predictionColor
                          .withValues(
                        alpha: 0.08,
                      ),
                      blurRadius: 30,
                      offset:
                          const Offset(
                        0,
                        10,
                      ),
                    ),
                  ],
                ),

                child: Column(
                  children: [
                    Container(
                      width: 82,
                      height: 82,
                      decoration:
                          BoxDecoration(
                        color: predictionColor
                            .withValues(
                          alpha: 0.09,
                        ),
                        shape:
                            BoxShape.circle,
                      ),
                      child: Icon(
                        isCrack
                            ? Icons
                                .warning_amber_rounded
                            : Icons
                                .verified_rounded,
                        color:
                            predictionColor,
                        size: 42,
                      ),
                    ),

                    const SizedBox(
                      height: 18,
                    ),

                    Text(
                      prediction.toUpperCase(),
                      textAlign:
                          TextAlign.center,
                      style: TextStyle(
                        color:
                            predictionColor,
                        fontSize: 29,
                        fontWeight:
                            FontWeight.w900,
                        letterSpacing: 0.4,
                      ),
                    ),

                    const SizedBox(
                      height: 7,
                    ),

                    const Text(
                      'AI Detection Result',
                      style: TextStyle(
                        color: AppTheme
                            .textSecondary,
                        fontSize: 13,
                        fontWeight:
                            FontWeight.w600,
                      ),
                    ),

                    const SizedBox(
                      height: 22,
                    ),

                    Container(
                      width: double.infinity,
                      padding:
                          const EdgeInsets.all(
                        16,
                      ),
                      decoration:
                          BoxDecoration(
                        color: AppTheme.background,
                        borderRadius:
                            BorderRadius.circular(
                          15,
                        ),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment:
                                MainAxisAlignment
                                    .spaceBetween,
                            children: [
                              const Text(
                                'Model confidence',
                                style: TextStyle(
                                  color: AppTheme
                                      .textSecondary,
                                  fontSize: 12,
                                  fontWeight:
                                      FontWeight.w600,
                                ),
                              ),
                              Text(
                                '${(confidence * 100).toStringAsFixed(2)}%',
                                style: TextStyle(
                                  color:
                                      predictionColor,
                                  fontSize: 15,
                                  fontWeight:
                                      FontWeight.w800,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(
                            height: 10,
                          ),

                          ClipRRect(
                            borderRadius:
                                BorderRadius.circular(
                              20,
                            ),
                            child:
                                LinearProgressIndicator(
                              value: confidence
                                  .clamp(
                                0.0,
                                1.0,
                              ),
                              minHeight: 8,
                              backgroundColor:
                                  AppTheme.border,
                              valueColor:
                                  AlwaysStoppedAnimation<
                                      Color>(
                                predictionColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(
                height: 22,
              ),

              // ========================================
              // PRIORITY RESULT
              // ========================================

              Container(
                padding:
                    const EdgeInsets.all(
                  20,
                ),
                decoration:
                    BoxDecoration(
                  color: priorityColor
                      .withValues(
                    alpha: 0.07,
                  ),
                  borderRadius:
                      BorderRadius.circular(
                    20,
                  ),
                  border: Border.all(
                    color: priorityColor
                        .withValues(
                      alpha: 0.18,
                    ),
                  ),
                ),

                child: Row(
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      decoration:
                          BoxDecoration(
                        color: priorityColor
                            .withValues(
                          alpha: 0.12,
                        ),
                        borderRadius:
                            BorderRadius.circular(
                          15,
                        ),
                      ),
                      child: Icon(
                        priorityLevel
                                    .toLowerCase() ==
                                'normal'
                            ? Icons
                                .check_circle_outline_rounded
                            : Icons
                                .priority_high_rounded,
                        color:
                            priorityColor,
                        size: 27,
                      ),
                    ),

                    const SizedBox(
                      width: 15,
                    ),

                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Report Priority',
                            style: TextStyle(
                              color: AppTheme
                                  .textSecondary,
                              fontSize: 12,
                              fontWeight:
                                  FontWeight.w600,
                            ),
                          ),

                          const SizedBox(
                            height: 4,
                          ),

                          Text(
                            priorityLevel
                                .toUpperCase(),
                            style: TextStyle(
                              color:
                                  priorityColor,
                              fontSize: 20,
                              fontWeight:
                                  FontWeight.w900,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.end,
                      children: [
                        const Text(
                          'Score',
                          style: TextStyle(
                            color: AppTheme
                                .textSecondary,
                            fontSize: 11,
                          ),
                        ),

                        const SizedBox(
                          height: 3,
                        ),

                        Text(
                          priorityScore
                              .toStringAsFixed(
                            2,
                          ),
                          style: TextStyle(
                            color:
                                priorityColor,
                            fontSize: 22,
                            fontWeight:
                                FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(
                height: 28,
              ),

              const _SectionHeading(
                icon: Icons.timeline_rounded,
                title: 'Report Status',
                subtitle: 'Track the progress of this report.',
              ),

              const SizedBox(height: 14),

              _buildStatusTimeline(),

              const SizedBox(height: 28),

              // ========================================
              // ASSESSMENT DETAILS
              // ========================================

              const _SectionHeading(
                icon:
                    Icons.fact_check_outlined,
                title: 'Assessment Details',
                subtitle:
                    'Context used for priority calculation.',
              ),

              const SizedBox(
                height: 14,
              ),

              _ResultCard(
                children: [
                  _DetailRow(
                    icon:
                        Icons.apartment_outlined,
                    label:
                        'Building Type',
                    value:
                        buildingType,
                  ),

                  const _CardDivider(),

                  _DetailRow(
                    icon: Icons
                        .warning_amber_rounded,
                    label:
                        'Observed Condition',
                    value:
                        observedCondition,
                  ),

                  const _CardDivider(),

                  _DetailRow(
                    icon:
                        Icons.shield_outlined,
                    label:
                        'Location Sensitivity',
                    value:
                        locationSensitivity,
                  ),

                  const _CardDivider(),

                  _DetailRow(
                    icon: Icons
                        .repeat_rounded,
                    label:
                        'Report Frequency',
                    value:
                        reportFrequency
                            .toString(),
                  ),
                ],
              ),

              const SizedBox(
                height: 28,
              ),

              // ========================================
              // LOCATION
              // ========================================

              const _SectionHeading(
                icon:
                    Icons.location_on_outlined,
                title: 'Report Location',
                subtitle:
                    'Location attached to this assessment.',
              ),

              const SizedBox(
                height: 14,
              ),

              Container(
                padding:
                    const EdgeInsets.all(
                  18,
                ),
                decoration:
                    BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                      BorderRadius.circular(
                    18,
                  ),
                  border: Border.all(
                    color:
                        AppTheme.border,
                  ),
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
                          width: 42,
                          height: 42,
                          decoration:
                              BoxDecoration(
                            color: AppTheme.accent
                                .withValues(
                              alpha: 0.09,
                            ),
                            borderRadius:
                                BorderRadius.circular(
                              12,
                            ),
                          ),
                          child: const Icon(
                            Icons
                                .place_outlined,
                            color:
                                AppTheme.accent,
                            size: 22,
                          ),
                        ),

                        const SizedBox(
                          width: 12,
                        ),

                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment
                                    .start,
                            children: [
                              const Text(
                                'Address',
                                style: TextStyle(
                                  color: AppTheme
                                      .textSecondary,
                                  fontSize: 11,
                                  fontWeight:
                                      FontWeight.w600,
                                ),
                              ),

                              const SizedBox(
                                height: 4,
                              ),

                              Text(
                                address,
                                style:
                                    const TextStyle(
                                  color: AppTheme
                                      .textPrimary,
                                  fontSize: 14,
                                  fontWeight:
                                      FontWeight.w700,
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(
                      height: 16,
                    ),

                    const Divider(
                      height: 1,
                    ),

                    const SizedBox(
                      height: 15,
                    ),

                    Row(
                      children: [
                        Expanded(
                          child:
                              _CoordinateBox(
                            label:
                                'Latitude',
                            value: latitude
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
                            value: longitude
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
                height: 24,
              ),

              // ========================================
              // INTERPRETATION NOTE
              // ========================================

              Container(
                padding:
                    const EdgeInsets.all(
                  16,
                ),
                decoration:
                    BoxDecoration(
                  color: AppTheme.primary
                      .withValues(
                    alpha: 0.05,
                  ),
                  borderRadius:
                      BorderRadius.circular(
                    16,
                  ),
                  border: Border.all(
                    color: AppTheme.primary
                        .withValues(
                      alpha: 0.10,
                    ),
                  ),
                ),

                child: const Row(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons
                          .info_outline_rounded,
                      color:
                          AppTheme.primary,
                      size: 20,
                    ),

                    SizedBox(
                      width: 11,
                    ),

                    Expanded(
                      child: Text(
                        'The AI model performs crack detection only. Observed condition and contextual factors are used separately by the rule-based priority system.',
                        style: TextStyle(
                          color: AppTheme
                              .textSecondary,
                          fontSize: 12,
                          height: 1.45,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(
                height: 22,
              ),



              // ========================================
// REPORT SAME DAMAGE AGAIN
// ========================================

SizedBox(
  height: 54,
  child: ElevatedButton.icon(
    style: ElevatedButton.styleFrom(
      backgroundColor: _navy,
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 0,
    ),
    onPressed:
        _isReportingAgain
            ? null
            : _reportAgain,
    icon: _isReportingAgain
        ? const SizedBox(
            width: 20,
            height: 20,
            child:
                CircularProgressIndicator(
              strokeWidth: 2,
              color: Colors.white,
            ),
          )
        : const Icon(
            Icons.repeat_rounded,
          ),
    label: Text(
      _isReportingAgain
          ? 'Updating...'
          : 'Report This Damage Again',
    ),
  ),
),

const SizedBox(
  height: 12,
),

              // ========================================
              // VIEW REPORTS
              // ========================================

SizedBox(
  height: 54,
  child: ElevatedButton.icon(
    style: ElevatedButton.styleFrom(
      backgroundColor: _teal,
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 0,
    ),
    onPressed: () {
      Navigator.pushNamed(
        context,
        '/my-reports',
      );
    },
    icon: const Icon(
      Icons.description_outlined,
    ),
    label: const Text(
      'View My Reports',
    ),
  ),
),

              const SizedBox(
                height: 12,
              ),

              // ========================================
              // HOME
              // ========================================

              SizedBox(
  height: 52,
  child: OutlinedButton.icon(
    style: OutlinedButton.styleFrom(
      foregroundColor: _navy,
      side: const BorderSide(color: _softBorder),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      backgroundColor: Colors.white,
    ),
    onPressed: () {
      Navigator
          .pushNamedAndRemoveUntil(
        context,
        '/user-home',
        (route) => false,
      );
    },
    icon: const Icon(
      Icons.home_outlined,
    ),
    label: const Text(
      'Return to Dashboard',
    ),
  ),
),

              const SizedBox(
                height: 14,
              ),

              const Text(
                'AI-assisted results support monitoring and should not be treated as a substitute for professional structural inspection.',
                textAlign:
                    TextAlign.center,
                style: TextStyle(
                  color:
                      AppTheme.textSecondary,
                  fontSize: 10.5,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatusTimelineStep extends StatelessWidget {
  final String title;
  final String? subtitle;
  final bool completed;
  final bool active;
  final bool showConnector;

  const _StatusTimelineStep({
    required this.title,
    required this.subtitle,
    required this.completed,
    required this.active,
    required this.showConnector,
  });

  @override
  Widget build(BuildContext context) {
    final color = completed || active ? AppTheme.success : AppTheme.border;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 34,
            child: Column(
              children: [
                Container(
                  width: 26,
                  height: 26,
                  decoration: BoxDecoration(
                    color: completed
                        ? AppTheme.success
                        : active
                            ? AppTheme.success.withValues(alpha: 0.12)
                            : Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(color: color, width: 2),
                  ),
                  child: completed
                      ? const Icon(Icons.check_rounded, color: Colors.white, size: 16)
                      : active
                          ? const Center(
                              child: SizedBox(
                                width: 8,
                                height: 8,
                                child: DecoratedBox(
                                  decoration: BoxDecoration(
                                    color: AppTheme.success,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                            )
                          : null,
                ),
                if (showConnector)
                  Expanded(
                    child: Container(
                      width: 2,
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      color: completed ? AppTheme.success : AppTheme.border,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: showConnector ? 22 : 2),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: completed || active
                          ? AppTheme.textPrimary
                          : AppTheme.textSecondary,
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    subtitle ?? (completed ? 'Completed' : 'Waiting'),
                    style: const TextStyle(
                      color: AppTheme.textSecondary,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ====================================================
// SECTION HEADING
// ====================================================

class _SectionHeading
    extends StatelessWidget {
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
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        Container(
          width: 38,
          height: 38,
          decoration:
              BoxDecoration(
            color: AppTheme.primary
                .withValues(
              alpha: 0.07,
            ),
            borderRadius:
                BorderRadius.circular(
              11,
            ),
          ),
          child: Icon(
            icon,
            color:
                AppTheme.primary,
            size: 20,
          ),
        ),

        const SizedBox(
          width: 11,
        ),

        Expanded(
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style:
                    const TextStyle(
                  color:
                      AppTheme.textPrimary,
                  fontSize: 16,
                  fontWeight:
                      FontWeight.w800,
                ),
              ),

              const SizedBox(
                height: 2,
              ),

              Text(
                subtitle,
                style:
                    const TextStyle(
                  color: AppTheme
                      .textSecondary,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ====================================================
// RESULT CARD
// ====================================================

class _ResultCard
    extends StatelessWidget {
  final List<Widget> children;

  const _ResultCard({
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 17,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(
          18,
        ),
        border: Border.all(
          color: AppTheme.border,
        ),
      ),
      child: Column(
        children: children,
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
  Widget build(BuildContext context) {
    return Padding(
      padding:
          const EdgeInsets.symmetric(
        vertical: 15,
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration:
                BoxDecoration(
              color: AppTheme.background,
              borderRadius:
                  BorderRadius.circular(
                10,
              ),
            ),
            child: Icon(
              icon,
              color:
                  AppTheme.primary,
              size: 19,
            ),
          ),

          const SizedBox(
            width: 12,
          ),

          Expanded(
            child: Text(
              label,
              style:
                  const TextStyle(
                color: AppTheme
                    .textSecondary,
                fontSize: 13,
              ),
            ),
          ),

          const SizedBox(
            width: 12,
          ),

          Flexible(
            child: Text(
              value,
              textAlign:
                  TextAlign.right,
              style:
                  const TextStyle(
                color:
                    AppTheme.textPrimary,
                fontSize: 13,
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
// CARD DIVIDER
// ====================================================

class _CardDivider
    extends StatelessWidget {
  const _CardDivider();

  @override
  Widget build(BuildContext context) {
    return const Divider(
      height: 1,
    );
  }
}

// ====================================================
// COORDINATE BOX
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
  Widget build(BuildContext context) {
    return Container(
      padding:
          const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 11,
      ),
      decoration: BoxDecoration(
        color: AppTheme.background,
        borderRadius:
            BorderRadius.circular(
          11,
        ),
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style:
                const TextStyle(
              color: AppTheme
                  .textSecondary,
              fontSize: 10,
              fontWeight:
                  FontWeight.w600,
            ),
          ),

          const SizedBox(
            height: 4,
          ),

          Text(
            value,
            style:
                const TextStyle(
              color:
                  AppTheme.textPrimary,
              fontSize: 12,
              fontWeight:
                  FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
