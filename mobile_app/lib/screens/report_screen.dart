// // // import 'dart:io';

// // // import 'package:flutter/material.dart';
// // // import 'package:geolocator/geolocator.dart';
// // // import 'package:image_picker/image_picker.dart';
// // // import 'package:permission_handler/permission_handler.dart';

// // // import '../services/api_service.dart';
// // // import '../services/session_service.dart';
// // // import '../theme/app_theme.dart';
// // // import 'status_screen.dart';

// // // class _ImageSourceBadge extends StatelessWidget {
// // //   final IconData icon;
// // //   final String label;

// // //   const _ImageSourceBadge({
// // //     required this.icon,
// // //     required this.label,
// // //   });

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Container(
// // //       padding: const EdgeInsets.symmetric(
// // //         horizontal: 14,
// // //         vertical: 10,
// // //       ),
// // //       decoration: BoxDecoration(
// // //         color: AppTheme.primary,
// // //         borderRadius: BorderRadius.circular(10),
// // //       ),
// // //       child: Row(
// // //         mainAxisSize: MainAxisSize.min,
// // //         children: [
// // //           Icon(
// // //             icon,
// // //             color: Colors.white,
// // //             size: 18,
// // //           ),
// // //           const SizedBox(width: 7),
// // //           Text(
// // //             label,
// // //             style: const TextStyle(
// // //               color: Colors.white,
// // //               fontSize: 13,
// // //               fontWeight: FontWeight.w700,
// // //             ),
// // //           ),
// // //         ],
// // //       ),
// // //     );
// // //   }
// // // }

// // // class ReportScreen extends StatefulWidget {
// // //   const ReportScreen({super.key});

// // //   @override
// // //   State<ReportScreen> createState() => _ReportScreenState();
// // // }

// // // class _ReportScreenState extends State<ReportScreen> {
// // //   File? _image;

// // //   double? _latitude;
// // //   double? _longitude;

// // //   bool _isSubmitting = false;
// // //   bool _isFetchingLocation = false;
// // //   bool _isLoadingSavedProperty = false;

// // //   // null = user has not selected a reporting mode yet
// // //   bool? _useSavedProperty;

// // //   String? selectedBuildingType;
// // //   String? selectedLocationSensitivity;
// // //   String? selectedObservedCondition;

// // //   final TextEditingController flatController =
// // //       TextEditingController();

// // //   final TextEditingController addressController =
// // //       TextEditingController();

// // //   final TextEditingController descriptionController =
// // //       TextEditingController();

// // //   // ==================================================
// // //   // MESSAGE
// // //   // ==================================================

// // //   void _showMessage(String message) {
// // //     if (!mounted) return;

// // //     ScaffoldMessenger.of(context).showSnackBar(
// // //       SnackBar(
// // //         content: Text(message),
// // //       ),
// // //     );
// // //   }

// // //   // ==================================================
// // //   // REPORTING MODE
// // //   // ==================================================

// // //   Future<void> _selectSavedProperty() async {
// // //     if (_isSubmitting || _isLoadingSavedProperty) {
// // //       return;
// // //     }

// // //     setState(() {
// // //       _isLoadingSavedProperty = true;
// // //     });

// // //     try {
// // //       final results = await Future.wait<String?>([
// // //         SessionService.getFlatNumber(),
// // //         SessionService.getAddress(),
// // //         SessionService.getBuildingType(),
// // //         SessionService.getLocationSensitivity(),
// // //       ]);

// // //       final flatNumber = results[0]?.trim() ?? '';
// // //       final address = results[1]?.trim() ?? '';
// // //       final buildingType = results[2]?.trim() ?? '';
// // //       final sensitivity = results[3]?.trim() ?? '';

// // //       if (flatNumber.isEmpty ||
// // //           address.isEmpty ||
// // //           buildingType.isEmpty ||
// // //           sensitivity.isEmpty) {
// // //         _showMessage(
// // //           'Saved property information is incomplete. Please use Report Another Location.',
// // //         );
// // //         return;
// // //       }

// // //       const validBuildingTypes = {
// // //         'Residential',
// // //         'Commercial',
// // //         'Public Infrastructure',
// // //       };

// // //       const validSensitivityValues = {
// // //         'Low',
// // //         'Moderate',
// // //         'High',
// // //       };

// // //       if (!validBuildingTypes.contains(buildingType) ||
// // //           !validSensitivityValues.contains(sensitivity)) {
// // //         _showMessage(
// // //           'Saved property information is invalid. Please use Report Another Location.',
// // //         );
// // //         return;
// // //       }

// // //       if (!mounted) return;

// // //       setState(() {
// // //         _useSavedProperty = true;

// // //         flatController.text = flatNumber;
// // //         addressController.text = address;

// // //         selectedBuildingType = buildingType;
// // //         selectedLocationSensitivity = sensitivity;
// // //       });
// // //     } catch (e) {
// // //       _showMessage(
// // //         'Unable to load saved property information: $e',
// // //       );
// // //     } finally {
// // //       if (mounted) {
// // //         setState(() {
// // //           _isLoadingSavedProperty = false;
// // //         });
// // //       }
// // //     }
// // //   }

// // //   void _selectAnotherLocation() {
// // //     if (_isSubmitting || _isLoadingSavedProperty) {
// // //       return;
// // //     }

// // //     setState(() {
// // //       _useSavedProperty = false;

// // //       flatController.clear();
// // //       addressController.clear();

// // //       selectedBuildingType = null;
// // //       selectedLocationSensitivity = null;
// // //     });
// // //   }

// // //   // ==================================================
// // //   // VALIDATION
// // //   // ==================================================

// // //   bool _validateReport() {
// // //     if (_useSavedProperty == null) {
// // //       _showMessage(
// // //         'Please choose Use Saved Property or Report Another Location.',
// // //       );
// // //       return false;
// // //     }

// // //     if (flatController.text.trim().isEmpty) {
// // //       _showMessage(
// // //         'Please enter Flat / House Number.',
// // //       );
// // //       return false;
// // //     }

// // //     if (addressController.text.trim().isEmpty) {
// // //       _showMessage(
// // //         'Please enter Street / Area Address.',
// // //       );
// // //       return false;
// // //     }

// // //     if (_image == null) {
// // //       _showMessage(
// // //         'Please add a damage image using the camera or gallery.',
// // //       );
// // //       return false;
// // //     }

// // //     if (_latitude == null || _longitude == null) {
// // //       _showMessage(
// // //         'Location is not available. Please enable GPS and try again.',
// // //       );
// // //       return false;
// // //     }

// // //     if (selectedBuildingType == null) {
// // //       _showMessage(
// // //         'Please select building type.',
// // //       );
// // //       return false;
// // //     }

// // //     if (selectedLocationSensitivity == null) {
// // //       _showMessage(
// // //         'Please select location sensitivity.',
// // //       );
// // //       return false;
// // //     }

// // //     if (selectedObservedCondition == null) {
// // //       _showMessage(
// // //         'Please select observed crack condition.',
// // //       );
// // //       return false;
// // //     }

// // //     if (descriptionController.text.trim().length > 500) {
// // //       _showMessage(
// // //         'Damage description must be 500 characters or fewer.',
// // //       );
// // //       return false;
// // //     }

// // //     return true;
// // //   }

// // //   // ==================================================
// // //   // DAMAGE IMAGE: CAMERA + GALLERY
// // //   // ==================================================

// // //   Future<void> _pickImage(
// // //     ImageSource source,
// // //   ) async {
// // //     if (_isSubmitting) return;

// // //     try {
// // //       if (source == ImageSource.camera) {
// // //         final cameraStatus =
// // //             await Permission.camera.request();

// // //         if (!cameraStatus.isGranted) {
// // //           if (!mounted) return;

// // //           if (cameraStatus.isPermanentlyDenied) {
// // //             _showMessage(
// // //               'Camera permission is permanently denied. '
// // //               'Please enable it from app settings.',
// // //             );
// // //           } else {
// // //             _showMessage(
// // //               'Camera permission is required to take a photo.',
// // //             );
// // //           }

// // //           return;
// // //         }
// // //       }

// // //       final picker = ImagePicker();

// // //       final pickedFile = await picker.pickImage(
// // //         source: source,
// // //         imageQuality: 90,
// // //       );

// // //       if (pickedFile == null) {
// // //         return;
// // //       }

// // //       final selectedFile = File(
// // //         pickedFile.path,
// // //       );

// // //       if (!await selectedFile.exists()) {
// // //         if (!mounted) return;

// // //         _showMessage(
// // //           'Unable to access the selected image.',
// // //         );
// // //         return;
// // //       }

// // //       if (!mounted) return;

// // //       setState(() {
// // //         _image = selectedFile;
// // //       });
// // //     } catch (e) {
// // //       if (!mounted) return;

// // //       _showMessage(
// // //         source == ImageSource.camera
// // //             ? 'Unable to capture image: $e'
// // //             : 'Unable to select image from gallery: $e',
// // //       );
// // //     }
// // //   }

// // //   Future<void> _showImageSourceOptions() async {
// // //     if (_isSubmitting || !mounted) return;

// // //     await showModalBottomSheet<void>(
// // //       context: context,
// // //       backgroundColor: Colors.white,
// // //       shape: const RoundedRectangleBorder(
// // //         borderRadius: BorderRadius.vertical(
// // //           top: Radius.circular(24),
// // //         ),
// // //       ),
// // //       builder: (sheetContext) {
// // //         return SafeArea(
// // //           child: Padding(
// // //             padding: const EdgeInsets.fromLTRB(
// // //               20,
// // //               20,
// // //               20,
// // //               16,
// // //             ),
// // //             child: Column(
// // //               mainAxisSize: MainAxisSize.min,
// // //               crossAxisAlignment:
// // //                   CrossAxisAlignment.start,
// // //               children: [
// // //                 const Text(
// // //                   'Add Damage Photo',
// // //                   style: TextStyle(
// // //                     color: AppTheme.textPrimary,
// // //                     fontSize: 20,
// // //                     fontWeight: FontWeight.w800,
// // //                   ),
// // //                 ),
// // //                 const SizedBox(height: 6),
// // //                 const Text(
// // //                   'Take a new photo or choose an existing '
// // //                   'damage photo from your gallery.',
// // //                   style: TextStyle(
// // //                     color: AppTheme.textSecondary,
// // //                     fontSize: 13,
// // //                     height: 1.4,
// // //                   ),
// // //                 ),
// // //                 const SizedBox(height: 16),
// // //                 ListTile(
// // //                   contentPadding: EdgeInsets.zero,
// // //                   leading: const CircleAvatar(
// // //                     backgroundColor:
// // //                         const Color(0xFFE8F1FF),
// // //                     child: Icon(
// // //                       Icons.camera_alt_rounded,
// // //                       color: AppTheme.primary,
// // //                     ),
// // //                   ),
// // //                   title: const Text(
// // //                     'Take Photo',
// // //                     style: TextStyle(
// // //                       fontWeight: FontWeight.w700,
// // //                     ),
// // //                   ),
// // //                   subtitle: const Text(
// // //                     'Capture damage using your camera',
// // //                   ),
// // //                   onTap: () {
// // //                     Navigator.pop(sheetContext);
// // //                     _pickImage(
// // //                       ImageSource.camera,
// // //                     );
// // //                   },
// // //                 ),
// // //                 ListTile(
// // //                   contentPadding: EdgeInsets.zero,
// // //                   leading: const CircleAvatar(
// // //                     backgroundColor:
// // //                         const Color(0xFFE8F1FF),
// // //                     child: Icon(
// // //                       Icons.photo_library_rounded,
// // //                       color: AppTheme.primary,
// // //                     ),
// // //                   ),
// // //                   title: const Text(
// // //                     'Choose from Gallery',
// // //                     style: TextStyle(
// // //                       fontWeight: FontWeight.w700,
// // //                     ),
// // //                   ),
// // //                   subtitle: const Text(
// // //                     'Select an existing damage photo',
// // //                   ),
// // //                   onTap: () {
// // //                     Navigator.pop(sheetContext);
// // //                     _pickImage(
// // //                       ImageSource.gallery,
// // //                     );
// // //                   },
// // //                 ),
// // //               ],
// // //             ),
// // //           ),
// // //         );
// // //       },
// // //     );
// // //   }

// // //   // ==================================================
// // //   // GPS
// // //   // ==================================================

// // //   Future<void> _getLocation() async {
// // //     if (_isFetchingLocation) return;

// // //     if (mounted) {
// // //       setState(() {
// // //         _isFetchingLocation = true;
// // //       });
// // //     }

// // //     try {
// // //       final bool serviceEnabled =
// // //           await Geolocator.isLocationServiceEnabled();

// // //       if (!serviceEnabled) {
// // //         _showMessage(
// // //           'Location services are disabled. Please enable GPS and try again.',
// // //         );
// // //         return;
// // //       }

// // //       final locationStatus =
// // //           await Permission.location.request();

// // //       if (!locationStatus.isGranted) {
// // //         if (!mounted) return;

// // //         if (locationStatus.isPermanentlyDenied) {
// // //           _showMessage(
// // //             'Location permission is permanently denied. Please enable it from app settings.',
// // //           );
// // //         } else {
// // //           _showMessage(
// // //             'Location permission is required.',
// // //           );
// // //         }

// // //         return;
// // //       }

// // //       final position =
// // //           await Geolocator.getCurrentPosition(
// // //         desiredAccuracy: LocationAccuracy.high,
// // //       );

// // //       if (!mounted) return;

// // //       setState(() {
// // //         _latitude = position.latitude;
// // //         _longitude = position.longitude;
// // //       });
// // //     } catch (e) {
// // //       if (!mounted) return;

// // //       _showMessage(
// // //         'Unable to get location: $e',
// // //       );
// // //     } finally {
// // //       if (mounted) {
// // //         setState(() {
// // //           _isFetchingLocation = false;
// // //         });
// // //       }
// // //     }
// // //   }

// // //   // ==================================================
// // //   // SUBMIT REPORT
// // //   // ==================================================

// // //   Future<void> _submitReport() async {
// // //     if (!_validateReport()) return;
// // //     if (_isSubmitting) return;

// // //     setState(() {
// // //       _isSubmitting = true;
// // //     });

// // //     try {
// // //       final String fullAddress = [
// // //         flatController.text.trim(),
// // //         addressController.text.trim(),
// // //       ].where((value) => value.isNotEmpty).join(', ');

// // //       final Map<String, dynamic> data =
// // //           await ApiService.submitReport(
// // //         imagePath: _image!.path,
// // //         address: fullAddress,
// // //         latitude: _latitude!,
// // //         longitude: _longitude!,
// // //         buildingType: selectedBuildingType!,
// // //         locationSensitivity: selectedLocationSensitivity!,
// // //         observedCondition: selectedObservedCondition!,
// // //         description: descriptionController.text.trim(),
// // //       );

// // //       debugPrint('REPORT RESPONSE: $data');

// // //       if (!mounted) return;

// // //       if (data['duplicate_detected'] == true) {
// // //         await _showDuplicateResult(data);
// // //         return;
// // //       }

// // //       final dynamic reportValue = data['report'];

// // //       if (reportValue is! Map) {
// // //         throw Exception(
// // //           'The server did not return the created report.',
// // //         );
// // //       }

// // //       final Map<String, dynamic> reportData =
// // //           Map<String, dynamic>.from(reportValue);

// // //       if (!mounted) return;

// // //       Navigator.push(
// // //         context,
// // //         MaterialPageRoute(
// // //           builder: (context) => StatusScreen(
// // //             reportData: reportData,
// // //           ),
// // //         ),
// // //       );
// // //     } catch (e) {
// // //       if (!mounted) return;

// // //       _showMessage(
// // //         'Unable to submit report.\n\n'
// // //         '${e.toString().replaceFirst('Exception: ', '')}',
// // //       );
// // //     } finally {
// // //       if (mounted) {
// // //         setState(() {
// // //           _isSubmitting = false;
// // //         });
// // //       }
// // //     }
// // //   }

// // //   Future<void> _showDuplicateResult(
// // //     Map<String, dynamic> data,
// // //   ) async {
// // //     if (!mounted) return;

// // //     final String message =
// // //         data['message']?.toString() ??
// // //             'Similar damage has already been reported.';

// // //     final bool canViewExistingReport =
// // //         data['can_view_existing_report'] == true;

// // //     Map<String, dynamic>? existingReport;
// // //     final dynamic reportValue = data['report'];

// // //     if (canViewExistingReport && reportValue is Map) {
// // //       existingReport =
// // //           Map<String, dynamic>.from(reportValue);
// // //     }

// // //     final bool? viewExisting =
// // //         await showDialog<bool>(
// // //       context: context,
// // //       barrierDismissible: false,
// // //       builder: (dialogContext) {
// // //         return AlertDialog(
// // //           icon: const Icon(
// // //             Icons.content_copy_rounded,
// // //             size: 34,
// // //             color: AppTheme.primary,
// // //           ),
// // //           title: const Text(
// // //             'Similar Damage Already Reported',
// // //           ),
// // //           content: Text(
// // //             canViewExistingReport
// // //                 ? '$message\n\n'
// // //                     'No duplicate report was created. '
// // //                     'The existing report frequency and '
// // //                     'priority have been updated.'
// // //                 : '$message\n\n'
// // //                     'No duplicate report was created. '
// // //                     'The matching report belongs to '
// // //                     'another user, so its private details '
// // //                     'are not shown.',
// // //           ),
// // //           actions: [
// // //             TextButton(
// // //               onPressed: () {
// // //                 Navigator.of(dialogContext).pop(false);
// // //               },
// // //               child: const Text('Back to Dashboard'),
// // //             ),
// // //             if (existingReport != null)
// // //               ElevatedButton(
// // //                 onPressed: () {
// // //                   Navigator.of(dialogContext).pop(true);
// // //                 },
// // //                 child: const Text(
// // //                   'View Existing Report',
// // //                 ),
// // //               ),
// // //           ],
// // //         );
// // //       },
// // //     );

// // //     if (!mounted) return;

// // //     if (viewExisting == true &&
// // //         existingReport != null) {
// // //       Navigator.push(
// // //         context,
// // //         MaterialPageRoute(
// // //           builder: (context) => StatusScreen(
// // //             reportData: existingReport!,
// // //           ),
// // //         ),
// // //       );
// // //       return;
// // //     }

// // //     Navigator.pushNamedAndRemoveUntil(
// // //       context,
// // //       '/user-home',
// // //       (route) => false,
// // //     );
// // //   }

// // //   // ==================================================
// // //   // INIT
// // //   // ==================================================

// // //   @override
// // //   void initState() {
// // //     super.initState();

// // //     // Always obtain fresh GPS for the report.
// // //     _getLocation();
// // //   }

// // //   // ==================================================
// // //   // DISPOSE
// // //   // ==================================================

// // //   @override
// // //   void dispose() {
// // //     flatController.dispose();
// // //     addressController.dispose();
// // //     descriptionController.dispose();

// // //     super.dispose();
// // //   }

// // //   // ==================================================
// // //   // UI
// // //   // ==================================================

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     final propertyLocked =
// // //         _useSavedProperty == true;

// // //     return Scaffold(
// // //       appBar: AppBar(
// // //         leading: IconButton(
// // //           onPressed: _isSubmitting
// // //               ? null
// // //               : () {
// // //                   Navigator.pop(context);
// // //                 },
// // //           icon: const Icon(
// // //             Icons.arrow_back_rounded,
// // //           ),
// // //         ),
// // //         title: const Text(
// // //           'Report Damage',
// // //         ),
// // //       ),

// // //       body: SafeArea(
// // //         top: false,
// // //         child: SingleChildScrollView(
// // //           padding: const EdgeInsets.fromLTRB(
// // //             20,
// // //             8,
// // //             20,
// // //             32,
// // //           ),
// // //           child: Column(
// // //             crossAxisAlignment:
// // //                 CrossAxisAlignment.start,
// // //             children: [
// // //               // ========================================
// // //               // PAGE INTRO
// // //               // ========================================

// // //               Container(
// // //                 width: double.infinity,
// // //                 padding: const EdgeInsets.all(
// // //                   18,
// // //                 ),
// // //                 decoration: BoxDecoration(
// // //                   color: AppTheme.primary
// // //                       .withValues(
// // //                     alpha: 0.06,
// // //                   ),
// // //                   borderRadius:
// // //                       BorderRadius.circular(
// // //                     18,
// // //                   ),
// // //                   border: Border.all(
// // //                     color: AppTheme.primary
// // //                         .withValues(
// // //                       alpha: 0.10,
// // //                     ),
// // //                   ),
// // //                 ),
// // //                 child: const Row(
// // //                   crossAxisAlignment:
// // //                       CrossAxisAlignment.start,
// // //                   children: [
// // //                     _HeaderIcon(),

// // //                     SizedBox(
// // //                       width: 14,
// // //                     ),

// // //                     Expanded(
// // //                       child: Column(
// // //                         crossAxisAlignment:
// // //                             CrossAxisAlignment.start,
// // //                         children: [
// // //                           Text(
// // //                             'New Damage Report',
// // //                             style: TextStyle(
// // //                               color:
// // //                                   AppTheme.textPrimary,
// // //                               fontSize: 18,
// // //                               fontWeight:
// // //                                   FontWeight.w800,
// // //                             ),
// // //                           ),
// // //                           SizedBox(
// // //                             height: 5,
// // //                           ),
// // //                           Text(
// // //                             'Provide the location, damage details and a clear photograph for AI-assisted assessment.',
// // //                             style: TextStyle(
// // //                               color: AppTheme
// // //                                   .textSecondary,
// // //                               fontSize: 13,
// // //                               height: 1.45,
// // //                             ),
// // //                           ),
// // //                         ],
// // //                       ),
// // //                     ),
// // //                   ],
// // //                 ),
// // //               ),

// // //               const SizedBox(
// // //                 height: 28,
// // //               ),

// // //               // ========================================
// // //               // REPORT LOCATION MODE
// // //               // ========================================

// // //               const _SectionHeading(
// // //                 icon: Icons.home_work_outlined,
// // //                 title: 'Report Location',
// // //                 subtitle:
// // //                     'Choose which property you are reporting.',
// // //               ),

// // //               const SizedBox(
// // //                 height: 14,
// // //               ),

// // //               _LocationModeCard(
// // //                 icon: Icons.home_outlined,
// // //                 title: 'Use Saved Property',
// // //                 description:
// // //                     'Use the property information saved with your account.',
// // //                 selected:
// // //                     _useSavedProperty == true,
// // //                 loading:
// // //                     _isLoadingSavedProperty,
// // //                 enabled:
// // //                     !_isSubmitting,
// // //                 onTap:
// // //                     _selectSavedProperty,
// // //               ),

// // //               const SizedBox(
// // //                 height: 10,
// // //               ),

// // //               _LocationModeCard(
// // //                 icon: Icons.add_location_alt_outlined,
// // //                 title:
// // //                     'Report Another Location',
// // //                 description:
// // //                     'Enter details for a different property or location.',
// // //                 selected:
// // //                     _useSavedProperty == false,
// // //                 loading: false,
// // //                 enabled:
// // //                     !_isSubmitting &&
// // //                         !_isLoadingSavedProperty,
// // //                 onTap:
// // //                     _selectAnotherLocation,
// // //               ),

// // //               if (_useSavedProperty == null) ...[
// // //                 const SizedBox(
// // //                   height: 12,
// // //                 ),
// // //                 Container(
// // //                   width: double.infinity,
// // //                   padding:
// // //                       const EdgeInsets.all(
// // //                     13,
// // //                   ),
// // //                   decoration: BoxDecoration(
// // //                     color: AppTheme.accent
// // //                         .withValues(
// // //                       alpha: 0.06,
// // //                     ),
// // //                     borderRadius:
// // //                         BorderRadius.circular(
// // //                       12,
// // //                     ),
// // //                   ),
// // //                   child: const Row(
// // //                     crossAxisAlignment:
// // //                         CrossAxisAlignment.start,
// // //                     children: [
// // //                       Icon(
// // //                         Icons.info_outline_rounded,
// // //                         size: 18,
// // //                         color: AppTheme.accent,
// // //                       ),
// // //                       SizedBox(
// // //                         width: 9,
// // //                       ),
// // //                       Expanded(
// // //                         child: Text(
// // //                           'Select a reporting option to continue with the property details.',
// // //                           style: TextStyle(
// // //                             color: AppTheme
// // //                                 .textSecondary,
// // //                             fontSize: 12,
// // //                             height: 1.4,
// // //                           ),
// // //                         ),
// // //                       ),
// // //                     ],
// // //                   ),
// // //                 ),
// // //               ],

// // //               // ========================================
// // //               // PROPERTY FORM
// // //               // ========================================

// // //               if (_useSavedProperty != null) ...[
// // //                 const SizedBox(
// // //                   height: 28,
// // //                 ),

// // //                 _SectionHeading(
// // //                   icon:
// // //                       Icons.location_on_outlined,
// // //                   title: propertyLocked
// // //                       ? 'Saved Property'
// // //                       : 'Location',
// // //                   subtitle: propertyLocked
// // //                       ? 'Property details loaded from your account.'
// // //                       : 'Enter the property where the damage was observed.',
// // //                 ),

// // //                 const SizedBox(
// // //                   height: 14,
// // //                 ),

// // //                 _SectionCard(
// // //                   child: Column(
// // //                     children: [
// // //                       if (propertyLocked) ...[
// // //                         Container(
// // //                           width:
// // //                               double.infinity,
// // //                           padding:
// // //                               const EdgeInsets.all(
// // //                             13,
// // //                           ),
// // //                           decoration:
// // //                               BoxDecoration(
// // //                             color: AppTheme.success
// // //                                 .withValues(
// // //                               alpha: 0.07,
// // //                             ),
// // //                             borderRadius:
// // //                                 BorderRadius
// // //                                     .circular(
// // //                               12,
// // //                             ),
// // //                           ),
// // //                           child: const Row(
// // //                             children: [
// // //                               Icon(
// // //                                 Icons
// // //                                     .check_circle_outline_rounded,
// // //                                 color: AppTheme
// // //                                     .success,
// // //                                 size: 19,
// // //                               ),
// // //                               SizedBox(
// // //                                 width: 9,
// // //                               ),
// // //                               Expanded(
// // //                                 child: Text(
// // //                                   'Using your saved property information.',
// // //                                   style:
// // //                                       TextStyle(
// // //                                     color: AppTheme
// // //                                         .textSecondary,
// // //                                     fontSize: 12,
// // //                                   ),
// // //                                 ),
// // //                               ),
// // //                             ],
// // //                           ),
// // //                         ),

// // //                         const SizedBox(
// // //                           height: 14,
// // //                         ),
// // //                       ],

// // //                       TextField(
// // //                         controller:
// // //                             flatController,
// // //                         enabled:
// // //                             !_isSubmitting &&
// // //                                 !propertyLocked,
// // //                         textInputAction:
// // //                             TextInputAction.next,
// // //                         decoration:
// // //                             InputDecoration(
// // //                           labelText:
// // //                               'Flat / House Number',
// // //                           hintText:
// // //                               'e.g. House 24',
// // //                           prefixIcon:
// // //                               const Icon(
// // //                             Icons.home_outlined,
// // //                           ),
// // //                           suffixIcon:
// // //                               propertyLocked
// // //                                   ? const Icon(
// // //                                       Icons
// // //                                           .lock_outline_rounded,
// // //                                       size: 18,
// // //                                     )
// // //                                   : null,
// // //                         ),
// // //                       ),

// // //                       const SizedBox(
// // //                         height: 14,
// // //                       ),

// // //                       TextField(
// // //                         controller:
// // //                             addressController,
// // //                         enabled:
// // //                             !_isSubmitting &&
// // //                                 !propertyLocked,
// // //                         textInputAction:
// // //                             TextInputAction.done,
// // //                         maxLines: 2,
// // //                         minLines: 1,
// // //                         decoration:
// // //                             InputDecoration(
// // //                           labelText:
// // //                               'Street / Area Address',
// // //                           hintText:
// // //                               'Enter street and area',
// // //                           prefixIcon:
// // //                               const Icon(
// // //                             Icons
// // //                                 .signpost_outlined,
// // //                           ),
// // //                           suffixIcon:
// // //                               propertyLocked
// // //                                   ? const Icon(
// // //                                       Icons
// // //                                           .lock_outline_rounded,
// // //                                       size: 18,
// // //                                     )
// // //                                   : null,
// // //                         ),
// // //                       ),

// // //                       const SizedBox(
// // //                         height: 16,
// // //                       ),

// // //                       _buildLocationCard(),
// // //                     ],
// // //                   ),
// // //                 ),

// // //                 const SizedBox(
// // //                   height: 28,
// // //                 ),

// // //                 // ======================================
// // //                 // PROPERTY DETAILS
// // //                 // ======================================

// // //                 const _SectionHeading(
// // //                   icon:
// // //                       Icons.apartment_outlined,
// // //                   title: 'Property Details',
// // //                   subtitle:
// // //                       'Structure information used for priority assessment.',
// // //                 ),

// // //                 const SizedBox(
// // //                   height: 14,
// // //                 ),

// // //                 _SectionCard(
// // //                   child: DropdownButtonFormField<
// // //                       String>(
// // //                     key: ValueKey(
// // //                       'building-${selectedBuildingType ?? 'none'}-${_useSavedProperty ?? 'none'}',
// // //                     ),
// // //                     initialValue:
// // //                         selectedBuildingType,
// // //                     isExpanded: true,
// // //                     decoration:
// // //                         InputDecoration(
// // //                       labelText:
// // //                           'Building Type',
// // //                       prefixIcon:
// // //                           const Icon(
// // //                         Icons
// // //                             .business_outlined,
// // //                       ),
// // //                       suffixIcon:
// // //                           propertyLocked
// // //                               ? const Icon(
// // //                                   Icons
// // //                                       .lock_outline_rounded,
// // //                                   size: 18,
// // //                                 )
// // //                               : null,
// // //                     ),
// // //                     items: const [
// // //                       DropdownMenuItem<String>(
// // //                         value:
// // //                             'Residential',
// // //                         child: Text(
// // //                           'Residential',
// // //                         ),
// // //                       ),
// // //                       DropdownMenuItem<String>(
// // //                         value:
// // //                             'Commercial',
// // //                         child: Text(
// // //                           'Commercial',
// // //                         ),
// // //                       ),
// // //                       DropdownMenuItem<String>(
// // //                         value:
// // //                             'Public Infrastructure',
// // //                         child: Text(
// // //                           'Public Infrastructure',
// // //                         ),
// // //                       ),
// // //                     ],
// // //                     onChanged:
// // //                         _isSubmitting ||
// // //                                 propertyLocked
// // //                             ? null
// // //                             : (value) {
// // //                                 setState(
// // //                                   () {
// // //                                     selectedBuildingType =
// // //                                         value;
// // //                                   },
// // //                                 );
// // //                               },
// // //                   ),
// // //                 ),

// // //                 const SizedBox(
// // //                   height: 28,
// // //                 ),
// // //               ],

// // //               // ========================================
// // //               // ASSESSMENT
// // //               // ========================================

// // //               const _SectionHeading(
// // //                 icon: Icons.fact_check_outlined,
// // //                 title: 'Damage Assessment',
// // //                 subtitle:
// // //                     'Provide your basic visual observation.',
// // //               ),

// // //               const SizedBox(
// // //                 height: 14,
// // //               ),

// // //               _SectionCard(
// // //                 child: Column(
// // //                   children: [
// // //                     DropdownButtonFormField<String>(
// // //                       initialValue:
// // //                           selectedObservedCondition,
// // //                       isExpanded: true,
// // //                       decoration:
// // //                           const InputDecoration(
// // //                         labelText:
// // //                             'Observed Crack Condition',
// // //                         prefixIcon: Icon(
// // //                           Icons
// // //                               .warning_amber_rounded,
// // //                         ),
// // //                       ),
// // //                       items: const [
// // //                         DropdownMenuItem<String>(
// // //                           value: 'Minor',
// // //                           child: Text(
// // //                             'Minor',
// // //                           ),
// // //                         ),
// // //                         DropdownMenuItem<String>(
// // //                           value: 'Moderate',
// // //                           child: Text(
// // //                             'Moderate',
// // //                           ),
// // //                         ),
// // //                         DropdownMenuItem<String>(
// // //                           value: 'Major',
// // //                           child: Text(
// // //                             'Major',
// // //                           ),
// // //                         ),
// // //                       ],
// // //                       onChanged:
// // //                           _isSubmitting
// // //                               ? null
// // //                               : (value) {
// // //                                   setState(
// // //                                     () {
// // //                                       selectedObservedCondition =
// // //                                           value;
// // //                                     },
// // //                                   );
// // //                                 },
// // //                     ),

// // //                     const SizedBox(
// // //                       height: 14,
// // //                     ),

// // //                     DropdownButtonFormField<String>(
// // //                       key: ValueKey(
// // //                         'sensitivity-${selectedLocationSensitivity ?? 'none'}-${_useSavedProperty ?? 'none'}',
// // //                       ),
// // //                       initialValue:
// // //                           selectedLocationSensitivity,
// // //                       isExpanded: true,
// // //                       decoration:
// // //                           InputDecoration(
// // //                         labelText:
// // //                             'Location Sensitivity',
// // //                         prefixIcon:
// // //                             const Icon(
// // //                           Icons.shield_outlined,
// // //                         ),
// // //                         suffixIcon:
// // //                             propertyLocked
// // //                                 ? const Icon(
// // //                                     Icons
// // //                                         .lock_outline_rounded,
// // //                                     size: 18,
// // //                                   )
// // //                                 : null,
// // //                       ),
// // //                       items: const [
// // //                         DropdownMenuItem<String>(
// // //                           value: 'Low',
// // //                           child: Text(
// // //                             'Low',
// // //                           ),
// // //                         ),
// // //                         DropdownMenuItem<String>(
// // //                           value: 'Moderate',
// // //                           child: Text(
// // //                             'Moderate',
// // //                           ),
// // //                         ),
// // //                         DropdownMenuItem<String>(
// // //                           value: 'High',
// // //                           child: Text(
// // //                             'High',
// // //                           ),
// // //                         ),
// // //                       ],
// // //                       onChanged:
// // //                           _isSubmitting ||
// // //                                   propertyLocked
// // //                               ? null
// // //                               : (value) {
// // //                                   setState(
// // //                                     () {
// // //                                       selectedLocationSensitivity =
// // //                                           value;
// // //                                     },
// // //                                   );
// // //                                 },
// // //                     ),

// // //                     const SizedBox(
// // //                       height: 14,
// // //                     ),

// // //                     Container(
// // //                       width: double.infinity,
// // //                       padding:
// // //                           const EdgeInsets.all(
// // //                         13,
// // //                       ),
// // //                       decoration:
// // //                           BoxDecoration(
// // //                         color: AppTheme.accent
// // //                             .withValues(
// // //                           alpha: 0.06,
// // //                         ),
// // //                         borderRadius:
// // //                             BorderRadius
// // //                                 .circular(
// // //                           12,
// // //                         ),
// // //                       ),
// // //                       child: const Row(
// // //                         crossAxisAlignment:
// // //                             CrossAxisAlignment
// // //                                 .start,
// // //                         children: [
// // //                           Icon(
// // //                             Icons
// // //                                 .info_outline_rounded,
// // //                             size: 18,
// // //                             color:
// // //                                 AppTheme.accent,
// // //                           ),
// // //                           SizedBox(
// // //                             width: 9,
// // //                           ),
// // //                           Expanded(
// // //                             child: Text(
// // //                               'These observations support priority calculation. Crack detection itself is performed by the AI model.',
// // //                               style:
// // //                                   TextStyle(
// // //                                 color: AppTheme
// // //                                     .textSecondary,
// // //                                 fontSize: 12,
// // //                                 height: 1.4,
// // //                               ),
// // //                             ),
// // //                           ),
// // //                         ],
// // //                       ),
// // //                     ),
// // //                   ],
// // //                 ),
// // //               ),

// // //               const SizedBox(
// // //                 height: 28,
// // //               ),

// // //               // ========================================
// // //               // DAMAGE DESCRIPTION
// // //               // ========================================

// // //               const _SectionHeading(
// // //                 icon: Icons.notes_rounded,
// // //                 title: 'Damage Description',
// // //                 subtitle:
// // //                     'Add any useful details for the admin. This does not affect the priority score.',
// // //               ),

// // //               const SizedBox(height: 14),

// // //               TextField(
// // //                 controller: descriptionController,
// // //                 enabled: !_isSubmitting,
// // //                 minLines: 3,
// // //                 maxLines: 5,
// // //                 maxLength: 500,
// // //                 textCapitalization:
// // //                     TextCapitalization.sentences,
// // //                 decoration: const InputDecoration(
// // //                   hintText:
// // //                       'Example: Crack is above the bedroom window and appears to be increasing.',
// // //                   prefixIcon: Icon(
// // //                     Icons.description_outlined,
// // //                   ),
// // //                   alignLabelWithHint: true,
// // //                 ),
// // //               ),

// // //               const SizedBox(height: 28),

// // //               // ========================================
// // //               // EVIDENCE
// // //               // ========================================

// // //               const _SectionHeading(
// // //                 icon:
// // //                     Icons.camera_alt_outlined,
// // //                 title: 'Damage Evidence',
// // //                 subtitle:
// // //                     'Take a photo or choose a clear image of the affected area.',
// // //               ),

// // //               const SizedBox(
// // //                 height: 14,
// // //               ),

// // //               _buildImageSection(),

// // //               const SizedBox(
// // //                 height: 28,
// // //               ),

// // //               // ========================================
// // //               // READY FOR AI
// // //               // ========================================

// // //               Container(
// // //                 width: double.infinity,
// // //                 padding:
// // //                     const EdgeInsets.all(
// // //                   16,
// // //                 ),
// // //                 decoration: BoxDecoration(
// // //                   color: Colors.white,
// // //                   borderRadius:
// // //                       BorderRadius.circular(
// // //                     16,
// // //                   ),
// // //                   border: Border.all(
// // //                     color: AppTheme.border,
// // //                   ),
// // //                 ),
// // //                 child: const Row(
// // //                   crossAxisAlignment:
// // //                       CrossAxisAlignment.start,
// // //                   children: [
// // //                     Icon(
// // //                       Icons
// // //                           .psychology_alt_outlined,
// // //                       color:
// // //                           AppTheme.primary,
// // //                       size: 22,
// // //                     ),
// // //                     SizedBox(
// // //                       width: 12,
// // //                     ),
// // //                     Expanded(
// // //                       child: Column(
// // //                         crossAxisAlignment:
// // //                             CrossAxisAlignment
// // //                                 .start,
// // //                         children: [
// // //                           Text(
// // //                             'Ready for AI Analysis',
// // //                             style:
// // //                                 TextStyle(
// // //                               color: AppTheme
// // //                                   .textPrimary,
// // //                               fontSize: 14,
// // //                               fontWeight:
// // //                                   FontWeight
// // //                                       .w800,
// // //                             ),
// // //                           ),
// // //                           SizedBox(
// // //                             height: 4,
// // //                           ),
// // //                           Text(
// // //                             'The image will be analyzed for crack detection and the submitted context will be used to calculate report priority.',
// // //                             style:
// // //                                 TextStyle(
// // //                               color: AppTheme
// // //                                   .textSecondary,
// // //                               fontSize: 12,
// // //                               height: 1.4,
// // //                             ),
// // //                           ),
// // //                         ],
// // //                       ),
// // //                     ),
// // //                   ],
// // //                 ),
// // //               ),

// // //               const SizedBox(
// // //                 height: 18,
// // //               ),

// // //               // ========================================
// // //               // SUBMIT
// // //               // ========================================

// // //               SizedBox(
// // //                 width: double.infinity,
// // //                 height: 56,
// // //                 child: ElevatedButton(
// // //                   onPressed:
// // //                       _isSubmitting
// // //                           ? null
// // //                           : _submitReport,
// // //                   child: _isSubmitting
// // //                       ? const Row(
// // //                           mainAxisAlignment:
// // //                               MainAxisAlignment
// // //                                   .center,
// // //                           children: [
// // //                             SizedBox(
// // //                               width: 20,
// // //                               height: 20,
// // //                               child:
// // //                                   CircularProgressIndicator(
// // //                                 strokeWidth:
// // //                                     2.2,
// // //                                 color:
// // //                                     Colors.white,
// // //                               ),
// // //                             ),
// // //                             SizedBox(
// // //                               width: 12,
// // //                             ),
// // //                             Text(
// // //                               'Analyzing Damage...',
// // //                             ),
// // //                           ],
// // //                         )
// // //                       : const Row(
// // //                           mainAxisAlignment:
// // //                               MainAxisAlignment
// // //                                   .center,
// // //                           children: [
// // //                             Icon(
// // //                               Icons
// // //                                   .auto_awesome_outlined,
// // //                               size: 20,
// // //                             ),
// // //                             SizedBox(
// // //                               width: 9,
// // //                             ),
// // //                             Text(
// // //                               'Analyze & Submit Report',
// // //                             ),
// // //                           ],
// // //                         ),
// // //                 ),
// // //               ),

// // //               const SizedBox(
// // //                 height: 12,
// // //               ),

// // //               const Center(
// // //                 child: Text(
// // //                   'AI results support assessment and do not replace professional structural inspection.',
// // //                   textAlign:
// // //                       TextAlign.center,
// // //                   style: TextStyle(
// // //                     color:
// // //                         AppTheme.textSecondary,
// // //                     fontSize: 11,
// // //                     height: 1.35,
// // //                   ),
// // //                 ),
// // //               ),
// // //             ],
// // //           ),
// // //         ),
// // //       ),
// // //     );
// // //   }

// // //   // ==================================================
// // //   // GPS UI
// // //   // ==================================================

// // //   Widget _buildLocationCard() {
// // //     if (_latitude != null &&
// // //         _longitude != null) {
// // //       return Container(
// // //         width: double.infinity,
// // //         padding: const EdgeInsets.all(
// // //           15,
// // //         ),
// // //         decoration: BoxDecoration(
// // //           color: AppTheme.success
// // //               .withValues(
// // //             alpha: 0.07,
// // //           ),
// // //           borderRadius:
// // //               BorderRadius.circular(
// // //             14,
// // //           ),
// // //           border: Border.all(
// // //             color: AppTheme.success
// // //                 .withValues(
// // //               alpha: 0.18,
// // //             ),
// // //           ),
// // //         ),
// // //         child: Row(
// // //           crossAxisAlignment:
// // //               CrossAxisAlignment.start,
// // //           children: [
// // //             Container(
// // //               width: 42,
// // //               height: 42,
// // //               decoration:
// // //                   BoxDecoration(
// // //                 color: AppTheme.success
// // //                     .withValues(
// // //                   alpha: 0.12,
// // //                 ),
// // //                 borderRadius:
// // //                     BorderRadius.circular(
// // //                   12,
// // //                 ),
// // //               ),
// // //               child: const Icon(
// // //                 Icons.my_location_rounded,
// // //                 color:
// // //                     AppTheme.success,
// // //                 size: 21,
// // //               ),
// // //             ),

// // //             const SizedBox(
// // //               width: 12,
// // //             ),

// // //             Expanded(
// // //               child: Column(
// // //                 crossAxisAlignment:
// // //                     CrossAxisAlignment.start,
// // //                 children: [
// // //                   const Row(
// // //                     children: [
// // //                       Icon(
// // //                         Icons
// // //                             .check_circle_rounded,
// // //                         size: 16,
// // //                         color:
// // //                             AppTheme.success,
// // //                       ),
// // //                       SizedBox(
// // //                         width: 5,
// // //                       ),
// // //                       Text(
// // //                         'Current GPS detected',
// // //                         style:
// // //                             TextStyle(
// // //                           color: AppTheme
// // //                               .success,
// // //                           fontSize: 13,
// // //                           fontWeight:
// // //                               FontWeight
// // //                                   .w800,
// // //                         ),
// // //                       ),
// // //                     ],
// // //                   ),

// // //                   const SizedBox(
// // //                     height: 7,
// // //                   ),

// // //                   Text(
// // //                     '${_latitude!.toStringAsFixed(6)}, '
// // //                     '${_longitude!.toStringAsFixed(6)}',
// // //                     style:
// // //                         const TextStyle(
// // //                       color: AppTheme
// // //                           .textPrimary,
// // //                       fontSize: 13,
// // //                       fontWeight:
// // //                           FontWeight.w600,
// // //                     ),
// // //                   ),

// // //                   const SizedBox(
// // //                     height: 4,
// // //                   ),

// // //                   const Text(
// // //                     'Fresh GPS coordinates are used for this report.',
// // //                     style: TextStyle(
// // //                       color: AppTheme
// // //                           .textSecondary,
// // //                       fontSize: 10,
// // //                     ),
// // //                   ),
// // //                 ],
// // //               ),
// // //             ),

// // //             IconButton(
// // //               tooltip:
// // //                   'Refresh location',
// // //               onPressed:
// // //                   _isSubmitting ||
// // //                           _isFetchingLocation
// // //                       ? null
// // //                       : _getLocation,
// // //               icon: const Icon(
// // //                 Icons.refresh_rounded,
// // //               ),
// // //               color:
// // //                   AppTheme.primary,
// // //             ),
// // //           ],
// // //         ),
// // //       );
// // //     }

// // //     return Container(
// // //       width: double.infinity,
// // //       padding: const EdgeInsets.all(
// // //         15,
// // //       ),
// // //       decoration: BoxDecoration(
// // //         color: AppTheme.warning
// // //             .withValues(
// // //           alpha: 0.07,
// // //         ),
// // //         borderRadius:
// // //             BorderRadius.circular(
// // //           14,
// // //         ),
// // //         border: Border.all(
// // //           color: AppTheme.warning
// // //               .withValues(
// // //             alpha: 0.18,
// // //           ),
// // //         ),
// // //       ),
// // //       child: Row(
// // //         children: [
// // //           Container(
// // //             width: 42,
// // //             height: 42,
// // //             decoration:
// // //                 BoxDecoration(
// // //               color: AppTheme.warning
// // //                   .withValues(
// // //                 alpha: 0.12,
// // //               ),
// // //               borderRadius:
// // //                   BorderRadius.circular(
// // //                 12,
// // //               ),
// // //             ),
// // //             child: _isFetchingLocation
// // //                 ? const Padding(
// // //                     padding:
// // //                         EdgeInsets.all(
// // //                       11,
// // //                     ),
// // //                     child:
// // //                         CircularProgressIndicator(
// // //                       strokeWidth: 2.5,
// // //                     ),
// // //                   )
// // //                 : const Icon(
// // //                     Icons
// // //                         .location_off_outlined,
// // //                     color:
// // //                         AppTheme.warning,
// // //                   ),
// // //           ),

// // //           const SizedBox(
// // //             width: 12,
// // //           ),

// // //           Expanded(
// // //             child: Column(
// // //               crossAxisAlignment:
// // //                   CrossAxisAlignment.start,
// // //               children: [
// // //                 Text(
// // //                   _isFetchingLocation
// // //                       ? 'Detecting current GPS...'
// // //                       : 'Location unavailable',
// // //                   style:
// // //                       const TextStyle(
// // //                     color: AppTheme
// // //                         .textPrimary,
// // //                     fontSize: 13,
// // //                     fontWeight:
// // //                         FontWeight.w800,
// // //                   ),
// // //                 ),

// // //                 const SizedBox(
// // //                   height: 3,
// // //                 ),

// // //                 Text(
// // //                   _isFetchingLocation
// // //                       ? 'Please wait while the current coordinates are retrieved.'
// // //                       : 'Current GPS location is required before submission.',
// // //                   style:
// // //                       const TextStyle(
// // //                     color: AppTheme
// // //                         .textSecondary,
// // //                     fontSize: 11,
// // //                     height: 1.35,
// // //                   ),
// // //                 ),
// // //               ],
// // //             ),
// // //           ),

// // //           if (!_isFetchingLocation)
// // //             TextButton(
// // //               onPressed:
// // //                   _isSubmitting
// // //                       ? null
// // //                       : _getLocation,
// // //               child: const Text(
// // //                 'Retry',
// // //               ),
// // //             ),
// // //         ],
// // //       ),
// // //     );
// // //   }

// // //   // ==================================================
// // //   // IMAGE UI
// // //   // ==================================================

// // //   Widget _buildImageSection() {
// // //     if (_image == null) {
// // //       return Material(
// // //         color: Colors.transparent,
// // //         child: InkWell(
// // //           onTap: _isSubmitting
// // //               ? null
// // //               : _showImageSourceOptions,
// // //           borderRadius:
// // //               BorderRadius.circular(
// // //             18,
// // //           ),
// // //           child: Ink(
// // //             width: double.infinity,
// // //             padding:
// // //                 const EdgeInsets.symmetric(
// // //               horizontal: 20,
// // //               vertical: 34,
// // //             ),
// // //             decoration: BoxDecoration(
// // //               color: Colors.white,
// // //               borderRadius:
// // //                   BorderRadius.circular(
// // //                 18,
// // //               ),
// // //               border: Border.all(
// // //                 color:
// // //                     AppTheme.border,
// // //                 width: 1.2,
// // //               ),
// // //             ),
// // //             child: Column(
// // //               children: [
// // //                 Container(
// // //                   width: 62,
// // //                   height: 62,
// // //                   decoration:
// // //                       BoxDecoration(
// // //                     color: AppTheme.accent
// // //                         .withValues(
// // //                       alpha: 0.09,
// // //                     ),
// // //                     borderRadius:
// // //                         BorderRadius.circular(
// // //                       18,
// // //                     ),
// // //                   ),
// // //                   child: const Icon(
// // //                     Icons
// // //                         .add_a_photo_outlined,
// // //                     color:
// // //                         AppTheme.accent,
// // //                     size: 29,
// // //                   ),
// // //                 ),

// // //                 const SizedBox(
// // //                   height: 16,
// // //                 ),

// // //                 const Text(
// // //                   'Add Damage Image',
// // //                   style: TextStyle(
// // //                     color:
// // //                         AppTheme.textPrimary,
// // //                     fontSize: 16,
// // //                     fontWeight:
// // //                         FontWeight.w800,
// // //                   ),
// // //                 ),

// // //                 const SizedBox(
// // //                   height: 6,
// // //                 ),

// // //                 const Text(
// // //                   'Take a clear photo or choose an existing image from your gallery.',
// // //                   textAlign:
// // //                       TextAlign.center,
// // //                   style: TextStyle(
// // //                     color:
// // //                         AppTheme.textSecondary,
// // //                     fontSize: 12,
// // //                     height: 1.4,
// // //                   ),
// // //                 ),

// // //                 const SizedBox(
// // //                   height: 18,
// // //                 ),

// // //                 const Row(
// // //                   mainAxisAlignment:
// // //                       MainAxisAlignment.center,
// // //                   children: [
// // //                     _ImageSourceBadge(
// // //                       icon: Icons.camera_alt_outlined,
// // //                       label: 'Take Photo',
// // //                     ),
// // //                     SizedBox(width: 10),
// // //                     _ImageSourceBadge(
// // //                       icon: Icons.photo_library_outlined,
// // //                       label: 'Gallery',
// // //                     ),
// // //                   ],
// // //                 ),
// // //               ],
// // //             ),
// // //           ),
// // //         ),
// // //       );
// // //     }

// // //     return Container(
// // //       width: double.infinity,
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
// // //       child: Column(
// // //         crossAxisAlignment:
// // //             CrossAxisAlignment.start,
// // //         children: [
// // //           ClipRRect(
// // //             borderRadius:
// // //                 const BorderRadius.vertical(
// // //               top: Radius.circular(
// // //                 17,
// // //               ),
// // //             ),
// // //             child: Stack(
// // //               children: [
// // //                 Image.file(
// // //                   _image!,
// // //                   width: double.infinity,
// // //                   height: 230,
// // //                   fit: BoxFit.cover,
// // //                 ),

// // //                 Positioned(
// // //                   top: 12,
// // //                   right: 12,
// // //                   child: Container(
// // //                     padding:
// // //                         const EdgeInsets.symmetric(
// // //                       horizontal: 10,
// // //                       vertical: 6,
// // //                     ),
// // //                     decoration:
// // //                         BoxDecoration(
// // //                       color: Colors.black
// // //                           .withValues(
// // //                         alpha: 0.65,
// // //                       ),
// // //                       borderRadius:
// // //                           BorderRadius.circular(
// // //                         20,
// // //                       ),
// // //                     ),
// // //                     child: const Row(
// // //                       mainAxisSize:
// // //                           MainAxisSize.min,
// // //                       children: [
// // //                         Icon(
// // //                           Icons
// // //                               .check_circle_rounded,
// // //                           color:
// // //                               Colors.white,
// // //                           size: 15,
// // //                         ),
// // //                         SizedBox(
// // //                           width: 5,
// // //                         ),
// // //                         Text(
// // //                           'Damage photo selected',
// // //                           style:
// // //                               TextStyle(
// // //                             color:
// // //                                 Colors.white,
// // //                             fontSize: 11,
// // //                             fontWeight:
// // //                                 FontWeight
// // //                                     .w700,
// // //                           ),
// // //                         ),
// // //                       ],
// // //                     ),
// // //                   ),
// // //                 ),
// // //               ],
// // //             ),
// // //           ),

// // //           Padding(
// // //             padding:
// // //                 const EdgeInsets.all(
// // //               14,
// // //             ),
// // //             child: Row(
// // //               children: [
// // //                 const Expanded(
// // //                   child: Column(
// // //                     crossAxisAlignment:
// // //                         CrossAxisAlignment
// // //                             .start,
// // //                     children: [
// // //                       Text(
// // //                         'Damage evidence ready',
// // //                         style:
// // //                             TextStyle(
// // //                           color: AppTheme
// // //                               .textPrimary,
// // //                           fontSize: 13,
// // //                           fontWeight:
// // //                               FontWeight
// // //                                   .w800,
// // //                         ),
// // //                       ),
// // //                       SizedBox(
// // //                         height: 3,
// // //                       ),
// // //                       Text(
// // //                         'Review the image before submitting.',
// // //                         style:
// // //                             TextStyle(
// // //                           color: AppTheme
// // //                               .textSecondary,
// // //                           fontSize: 11,
// // //                         ),
// // //                       ),
// // //                     ],
// // //                   ),
// // //                 ),

// // //                 TextButton.icon(
// // //                   onPressed:
// // //                       _isSubmitting
// // //                           ? null
// // //                           : _showImageSourceOptions,
// // //                   icon: const Icon(
// // //                     Icons.refresh_rounded,
// // //                     size: 18,
// // //                   ),
// // //                   label: const Text(
// // //                     'Change Photo',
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

// // // // ====================================================
// // // // REPORTING MODE CARD
// // // // ====================================================

// // // class _LocationModeCard extends StatelessWidget {
// // //   final IconData icon;
// // //   final String title;
// // //   final String description;
// // //   final bool selected;
// // //   final bool loading;
// // //   final bool enabled;
// // //   final VoidCallback onTap;

// // //   const _LocationModeCard({
// // //     required this.icon,
// // //     required this.title,
// // //     required this.description,
// // //     required this.selected,
// // //     required this.loading,
// // //     required this.enabled,
// // //     required this.onTap,
// // //   });

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     final borderColor = selected
// // //         ? AppTheme.accent
// // //         : AppTheme.border;

// // //     final backgroundColor = selected
// // //         ? AppTheme.accent.withValues(
// // //             alpha: 0.06,
// // //           )
// // //         : Colors.white;

// // //     return Material(
// // //       color: Colors.transparent,
// // //       child: InkWell(
// // //         onTap: enabled && !loading
// // //             ? onTap
// // //             : null,
// // //         borderRadius:
// // //             BorderRadius.circular(
// // //           17,
// // //         ),
// // //         child: Ink(
// // //           width: double.infinity,
// // //           padding: const EdgeInsets.all(
// // //             16,
// // //           ),
// // //           decoration: BoxDecoration(
// // //             color: backgroundColor,
// // //             borderRadius:
// // //                 BorderRadius.circular(
// // //               17,
// // //             ),
// // //             border: Border.all(
// // //               color: borderColor,
// // //               width: selected
// // //                   ? 1.5
// // //                   : 1,
// // //             ),
// // //           ),
// // //           child: Row(
// // //             children: [
// // //               Container(
// // //                 width: 46,
// // //                 height: 46,
// // //                 decoration:
// // //                     BoxDecoration(
// // //                   color: AppTheme.accent
// // //                       .withValues(
// // //                     alpha: 0.09,
// // //                   ),
// // //                   borderRadius:
// // //                       BorderRadius.circular(
// // //                     13,
// // //                   ),
// // //                 ),
// // //                 child: loading
// // //                     ? const Padding(
// // //                         padding:
// // //                             EdgeInsets.all(
// // //                           12,
// // //                         ),
// // //                         child:
// // //                             CircularProgressIndicator(
// // //                           strokeWidth: 2.4,
// // //                         ),
// // //                       )
// // //                     : Icon(
// // //                         icon,
// // //                         color:
// // //                             AppTheme.accent,
// // //                         size: 23,
// // //                       ),
// // //               ),

// // //               const SizedBox(
// // //                 width: 13,
// // //               ),

// // //               Expanded(
// // //                 child: Column(
// // //                   crossAxisAlignment:
// // //                       CrossAxisAlignment
// // //                           .start,
// // //                   children: [
// // //                     Text(
// // //                       title,
// // //                       style:
// // //                           const TextStyle(
// // //                         color: AppTheme
// // //                             .textPrimary,
// // //                         fontSize: 14,
// // //                         fontWeight:
// // //                             FontWeight.w800,
// // //                       ),
// // //                     ),

// // //                     const SizedBox(
// // //                       height: 3,
// // //                     ),

// // //                     Text(
// // //                       description,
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

// // //               const SizedBox(
// // //                 width: 8,
// // //               ),

// // //               if (selected)
// // //                 const Icon(
// // //                   Icons
// // //                       .check_circle_rounded,
// // //                   color:
// // //                       AppTheme.accent,
// // //                 )
// // //               else
// // //                 const Icon(
// // //                   Icons
// // //                       .chevron_right_rounded,
// // //                   color: AppTheme
// // //                       .textSecondary,
// // //                 ),
// // //             ],
// // //           ),
// // //         ),
// // //       ),
// // //     );
// // //   }
// // // }

// // // // ====================================================
// // // // HEADER ICON
// // // // ====================================================

// // // class _HeaderIcon extends StatelessWidget {
// // //   const _HeaderIcon();

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Container(
// // //       width: 46,
// // //       height: 46,
// // //       decoration: BoxDecoration(
// // //         color: AppTheme.primary
// // //             .withValues(
// // //           alpha: 0.10,
// // //         ),
// // //         borderRadius:
// // //             BorderRadius.circular(
// // //           13,
// // //         ),
// // //       ),
// // //       child: const Icon(
// // //         Icons.engineering_outlined,
// // //         color: AppTheme.primary,
// // //         size: 24,
// // //       ),
// // //     );
// // //   }
// // // }

// // // // ====================================================
// // // // SECTION HEADING
// // // // ====================================================

// // // class _SectionHeading extends StatelessWidget {
// // //   final IconData icon;
// // //   final String title;
// // //   final String subtitle;

// // //   const _SectionHeading({
// // //     required this.icon,
// // //     required this.title,
// // //     required this.subtitle,
// // //   });

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Row(
// // //       crossAxisAlignment:
// // //           CrossAxisAlignment.start,
// // //       children: [
// // //         Container(
// // //           width: 38,
// // //           height: 38,
// // //           decoration: BoxDecoration(
// // //             color: AppTheme.primary
// // //                 .withValues(
// // //               alpha: 0.07,
// // //             ),
// // //             borderRadius:
// // //                 BorderRadius.circular(
// // //               11,
// // //             ),
// // //           ),
// // //           child: Icon(
// // //             icon,
// // //             color: AppTheme.primary,
// // //             size: 20,
// // //           ),
// // //         ),

// // //         const SizedBox(
// // //           width: 11,
// // //         ),

// // //         Expanded(
// // //           child: Column(
// // //             crossAxisAlignment:
// // //                 CrossAxisAlignment.start,
// // //             children: [
// // //               Text(
// // //                 title,
// // //                 style:
// // //                     const TextStyle(
// // //                   color:
// // //                       AppTheme.textPrimary,
// // //                   fontSize: 16,
// // //                   fontWeight:
// // //                       FontWeight.w800,
// // //                 ),
// // //               ),

// // //               const SizedBox(
// // //                 height: 2,
// // //               ),

// // //               Text(
// // //                 subtitle,
// // //                 style:
// // //                     const TextStyle(
// // //                   color: AppTheme
// // //                       .textSecondary,
// // //                   fontSize: 12,
// // //                 ),
// // //               ),
// // //             ],
// // //           ),
// // //         ),
// // //       ],
// // //     );
// // //   }
// // // }

// // // // ====================================================
// // // // SECTION CARD
// // // // ====================================================

// // // class _SectionCard extends StatelessWidget {
// // //   final Widget child;

// // //   const _SectionCard({
// // //     required this.child,
// // //   });

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Container(
// // //       width: double.infinity,
// // //       padding: const EdgeInsets.all(
// // //         16,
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
// // //         boxShadow: [
// // //           BoxShadow(
// // //             color: Colors.black
// // //                 .withValues(
// // //               alpha: 0.025,
// // //             ),
// // //             blurRadius: 20,
// // //             offset: const Offset(
// // //               0,
// // //               6,
// // //             ),
// // //           ),
// // //         ],
// // //       ),
// // //       child: child,
// // //     );
// // //   }
// // // }


// // import 'dart:io';

// // import 'package:flutter/material.dart';
// // import 'package:geolocator/geolocator.dart';
// // import 'package:image_picker/image_picker.dart';
// // import 'package:permission_handler/permission_handler.dart';

// // import '../services/api_service.dart';
// // import '../services/session_service.dart';
// // import '../theme/app_theme.dart';
// // import 'status_screen.dart';

// // class _ImageSourceBadge extends StatelessWidget {
// //   final IconData icon;
// //   final String label;

// //   const _ImageSourceBadge({
// //     required this.icon,
// //     required this.label,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       padding: const EdgeInsets.symmetric(
// //         horizontal: 14,
// //         vertical: 10,
// //       ),
// //       decoration: BoxDecoration(
// //         color: AppTheme.primary,
// //         borderRadius: BorderRadius.circular(10),
// //       ),
// //       child: Row(
// //         mainAxisSize: MainAxisSize.min,
// //         children: [
// //           Icon(
// //             icon,
// //             color: Colors.white,
// //             size: 18,
// //           ),
// //           const SizedBox(width: 7),
// //           Text(
// //             label,
// //             style: const TextStyle(
// //               color: Colors.white,
// //               fontSize: 13,
// //               fontWeight: FontWeight.w700,
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // class ReportScreen extends StatefulWidget {
// //   const ReportScreen({super.key});

// //   @override
// //   State<ReportScreen> createState() => _ReportScreenState();
// // }

// // class _ReportScreenState extends State<ReportScreen> {
// //   File? _image;

// //   double? _latitude;
// //   double? _longitude;

// //   bool _isSubmitting = false;
// //   bool _isFetchingLocation = false;
// //   bool _isLoadingSavedProperty = false;

// //   // null = user has not selected a reporting mode yet
// //   bool? _useSavedProperty;

// //   String? selectedBuildingType;
// //   String? selectedLocationSensitivity;
// //   String? selectedObservedCondition;

// //   final TextEditingController flatController =
// //       TextEditingController();

// //   final TextEditingController addressController =
// //       TextEditingController();

// //   final TextEditingController descriptionController =
// //       TextEditingController();

// //   // ==================================================
// //   // MESSAGE
// //   // ==================================================

// //   void _showMessage(String message) {
// //     if (!mounted) return;

// //     ScaffoldMessenger.of(context).showSnackBar(
// //       SnackBar(
// //         content: Text(message),
// //       ),
// //     );
// //   }

// //   // ==================================================
// //   // REPORTING MODE
// //   // ==================================================

// //   Future<void> _selectSavedProperty() async {
// //     if (_isSubmitting || _isLoadingSavedProperty) {
// //       return;
// //     }

// //     setState(() {
// //       _isLoadingSavedProperty = true;
// //     });

// //     try {
// //       final results = await Future.wait<String?>([
// //         SessionService.getFlatNumber(),
// //         SessionService.getAddress(),
// //         SessionService.getBuildingType(),
// //         SessionService.getLocationSensitivity(),
// //       ]);

// //       final flatNumber = results[0]?.trim() ?? '';
// //       final address = results[1]?.trim() ?? '';
// //       final buildingType = results[2]?.trim() ?? '';
// //       final sensitivity = results[3]?.trim() ?? '';

// //       if (flatNumber.isEmpty ||
// //           address.isEmpty ||
// //           buildingType.isEmpty ||
// //           sensitivity.isEmpty) {
// //         _showMessage(
// //           'Saved property information is incomplete. Please use Report Another Location.',
// //         );
// //         return;
// //       }

// //       const validBuildingTypes = {
// //         'Residential',
// //         'Commercial',
// //         'Public Infrastructure',
// //       };

// //       const validSensitivityValues = {
// //         'Low',
// //         'Moderate',
// //         'High',
// //       };

// //       if (!validBuildingTypes.contains(buildingType) ||
// //           !validSensitivityValues.contains(sensitivity)) {
// //         _showMessage(
// //           'Saved property information is invalid. Please use Report Another Location.',
// //         );
// //         return;
// //       }

// //       if (!mounted) return;

// //       setState(() {
// //         _useSavedProperty = true;

// //         flatController.text = flatNumber;
// //         addressController.text = address;

// //         selectedBuildingType = buildingType;
// //         selectedLocationSensitivity = sensitivity;
// //       });
// //     } catch (e) {
// //       _showMessage(
// //         'Unable to load saved property information: $e',
// //       );
// //     } finally {
// //       if (mounted) {
// //         setState(() {
// //           _isLoadingSavedProperty = false;
// //         });
// //       }
// //     }
// //   }

// //   void _selectAnotherLocation() {
// //     if (_isSubmitting || _isLoadingSavedProperty) {
// //       return;
// //     }

// //     setState(() {
// //       _useSavedProperty = false;

// //       flatController.clear();
// //       addressController.clear();

// //       selectedBuildingType = null;
// //       selectedLocationSensitivity = null;
// //     });
// //   }

// //   // ==================================================
// //   // VALIDATION
// //   // ==================================================

// //   bool _validateReport() {
// //     if (_useSavedProperty == null) {
// //       _showMessage(
// //         'Please choose Use Saved Property or Report Another Location.',
// //       );
// //       return false;
// //     }

// //     if (flatController.text.trim().isEmpty) {
// //       _showMessage(
// //         'Please enter Flat / House Number.',
// //       );
// //       return false;
// //     }

// //     if (addressController.text.trim().isEmpty) {
// //       _showMessage(
// //         'Please enter Street / Area Address.',
// //       );
// //       return false;
// //     }

// //     if (_image == null) {
// //       _showMessage(
// //         'Please add a damage image using the camera or gallery.',
// //       );
// //       return false;
// //     }

// //     if (_latitude == null || _longitude == null) {
// //       _showMessage(
// //         'Location is not available. Please enable GPS and try again.',
// //       );
// //       return false;
// //     }

// //     if (selectedBuildingType == null) {
// //       _showMessage(
// //         'Please select building type.',
// //       );
// //       return false;
// //     }

// //     if (selectedLocationSensitivity == null) {
// //       _showMessage(
// //         'Please select location sensitivity.',
// //       );
// //       return false;
// //     }

// //     if (selectedObservedCondition == null) {
// //       _showMessage(
// //         'Please select observed crack condition.',
// //       );
// //       return false;
// //     }

// //     if (descriptionController.text.trim().length > 500) {
// //       _showMessage(
// //         'Damage description must be 500 characters or fewer.',
// //       );
// //       return false;
// //     }

// //     return true;
// //   }

// //   // ==================================================
// //   // DAMAGE IMAGE: CAMERA + GALLERY
// //   // ==================================================

// //   Future<void> _pickImage(
// //     ImageSource source,
// //   ) async {
// //     if (_isSubmitting) return;

// //     try {
// //       if (source == ImageSource.camera) {
// //         final cameraStatus =
// //             await Permission.camera.request();

// //         if (!cameraStatus.isGranted) {
// //           if (!mounted) return;

// //           if (cameraStatus.isPermanentlyDenied) {
// //             _showMessage(
// //               'Camera permission is permanently denied. '
// //               'Please enable it from app settings.',
// //             );
// //           } else {
// //             _showMessage(
// //               'Camera permission is required to take a photo.',
// //             );
// //           }

// //           return;
// //         }
// //       }

// //       final picker = ImagePicker();

// //       // Keep captured/selected images at a practical resolution.
// //       // The backend CNN resizes to 224x224, so retaining a very large
// //       // phone-camera image only increases Android/Flutter memory pressure.
// //       final pickedFile = await picker.pickImage(
// //         source: source,
// //         imageQuality: 80,
// //         maxWidth: 1280,
// //         maxHeight: 1280,
// //       );

// //       if (pickedFile == null) {
// //         return;
// //       }

// //       final selectedFile = File(
// //         pickedFile.path,
// //       );

// //       if (!await selectedFile.exists()) {
// //         if (!mounted) return;

// //         _showMessage(
// //           'Unable to access the selected image.',
// //         );
// //         return;
// //       }

// //       if (!mounted) return;

// //       setState(() {
// //         _image = selectedFile;
// //       });
// //     } catch (e) {
// //       if (!mounted) return;

// //       _showMessage(
// //         source == ImageSource.camera
// //             ? 'Unable to capture image: $e'
// //             : 'Unable to select image from gallery: $e',
// //       );
// //     }
// //   }

// //   Future<void> _showImageSourceOptions() async {
// //     if (_isSubmitting || !mounted) return;

// //     await showModalBottomSheet<void>(
// //       context: context,
// //       backgroundColor: Colors.white,
// //       shape: const RoundedRectangleBorder(
// //         borderRadius: BorderRadius.vertical(
// //           top: Radius.circular(24),
// //         ),
// //       ),
// //       builder: (sheetContext) {
// //         return SafeArea(
// //           child: Padding(
// //             padding: const EdgeInsets.fromLTRB(
// //               20,
// //               20,
// //               20,
// //               16,
// //             ),
// //             child: Column(
// //               mainAxisSize: MainAxisSize.min,
// //               crossAxisAlignment:
// //                   CrossAxisAlignment.start,
// //               children: [
// //                 const Text(
// //                   'Add Damage Photo',
// //                   style: TextStyle(
// //                     color: AppTheme.textPrimary,
// //                     fontSize: 20,
// //                     fontWeight: FontWeight.w800,
// //                   ),
// //                 ),
// //                 const SizedBox(height: 6),
// //                 const Text(
// //                   'Take a new photo or choose an existing '
// //                   'damage photo from your gallery.',
// //                   style: TextStyle(
// //                     color: AppTheme.textSecondary,
// //                     fontSize: 13,
// //                     height: 1.4,
// //                   ),
// //                 ),
// //                 const SizedBox(height: 16),
// //                 ListTile(
// //                   contentPadding: EdgeInsets.zero,
// //                   leading: const CircleAvatar(
// //                     backgroundColor:
// //                         const Color(0xFFE8F1FF),
// //                     child: Icon(
// //                       Icons.camera_alt_rounded,
// //                       color: AppTheme.primary,
// //                     ),
// //                   ),
// //                   title: const Text(
// //                     'Take Photo',
// //                     style: TextStyle(
// //                       fontWeight: FontWeight.w700,
// //                     ),
// //                   ),
// //                   subtitle: const Text(
// //                     'Capture damage using your camera',
// //                   ),
// //                   onTap: () {
// //                     Navigator.pop(sheetContext);
// //                     _pickImage(
// //                       ImageSource.camera,
// //                     );
// //                   },
// //                 ),
// //                 ListTile(
// //                   contentPadding: EdgeInsets.zero,
// //                   leading: const CircleAvatar(
// //                     backgroundColor:
// //                         const Color(0xFFE8F1FF),
// //                     child: Icon(
// //                       Icons.photo_library_rounded,
// //                       color: AppTheme.primary,
// //                     ),
// //                   ),
// //                   title: const Text(
// //                     'Choose from Gallery',
// //                     style: TextStyle(
// //                       fontWeight: FontWeight.w700,
// //                     ),
// //                   ),
// //                   subtitle: const Text(
// //                     'Select an existing damage photo',
// //                   ),
// //                   onTap: () {
// //                     Navigator.pop(sheetContext);
// //                     _pickImage(
// //                       ImageSource.gallery,
// //                     );
// //                   },
// //                 ),
// //               ],
// //             ),
// //           ),
// //         );
// //       },
// //     );
// //   }

// //   // ==================================================
// //   // GPS
// //   // ==================================================

// //   Future<void> _getLocation() async {
// //     if (_isFetchingLocation) return;

// //     if (mounted) {
// //       setState(() {
// //         _isFetchingLocation = true;
// //       });
// //     }

// //     try {
// //       final bool serviceEnabled =
// //           await Geolocator.isLocationServiceEnabled();

// //       if (!serviceEnabled) {
// //         _showMessage(
// //           'Location services are disabled. Please enable GPS and try again.',
// //         );
// //         return;
// //       }

// //       final locationStatus =
// //           await Permission.location.request();

// //       if (!locationStatus.isGranted) {
// //         if (!mounted) return;

// //         if (locationStatus.isPermanentlyDenied) {
// //           _showMessage(
// //             'Location permission is permanently denied. Please enable it from app settings.',
// //           );
// //         } else {
// //           _showMessage(
// //             'Location permission is required.',
// //           );
// //         }

// //         return;
// //       }

// //       final position =
// //           await Geolocator.getCurrentPosition(
// //         desiredAccuracy: LocationAccuracy.high,
// //       );

// //       if (!mounted) return;

// //       setState(() {
// //         _latitude = position.latitude;
// //         _longitude = position.longitude;
// //       });
// //     } catch (e) {
// //       if (!mounted) return;

// //       _showMessage(
// //         'Unable to get location: $e',
// //       );
// //     } finally {
// //       if (mounted) {
// //         setState(() {
// //           _isFetchingLocation = false;
// //         });
// //       }
// //     }
// //   }

// //   // ==================================================
// //   // SUBMIT REPORT
// //   // ==================================================

// //   Future<void> _submitReport() async {
// //     if (!_validateReport()) return;
// //     if (_isSubmitting) return;

// //     setState(() {
// //       _isSubmitting = true;
// //     });

// //     try {
// //       final String fullAddress = [
// //         flatController.text.trim(),
// //         addressController.text.trim(),
// //       ].where((value) => value.isNotEmpty).join(', ');

// //       final Map<String, dynamic> data =
// //           await ApiService.submitReport(
// //         imagePath: _image!.path,
// //         address: fullAddress,
// //         latitude: _latitude!,
// //         longitude: _longitude!,
// //         buildingType: selectedBuildingType!,
// //         locationSensitivity: selectedLocationSensitivity!,
// //         observedCondition: selectedObservedCondition!,
// //         description: descriptionController.text.trim(),
// //       );

// //       debugPrint('REPORT RESPONSE: $data');

// //       if (!mounted) return;

// //       if (data['duplicate_detected'] == true) {
// //         await _showDuplicateResult(data);
// //         return;
// //       }

// //       final dynamic reportValue = data['report'];

// //       if (reportValue is! Map) {
// //         throw Exception(
// //           'The server did not return the created report.',
// //         );
// //       }

// //       final Map<String, dynamic> reportData =
// //           Map<String, dynamic>.from(reportValue);

// //       if (!mounted) return;

// //       Navigator.push(
// //         context,
// //         MaterialPageRoute(
// //           builder: (context) => StatusScreen(
// //             reportData: reportData,
// //           ),
// //         ),
// //       );
// //     } catch (e) {
// //       if (!mounted) return;

// //       _showMessage(
// //         'Unable to submit report.\n\n'
// //         '${e.toString().replaceFirst('Exception: ', '')}',
// //       );
// //     } finally {
// //       if (mounted) {
// //         setState(() {
// //           _isSubmitting = false;
// //         });
// //       }
// //     }
// //   }

// //   Future<void> _showDuplicateResult(
// //     Map<String, dynamic> data,
// //   ) async {
// //     if (!mounted) return;

// //     final String message =
// //         data['message']?.toString() ??
// //             'Similar damage has already been reported.';

// //     final bool canViewExistingReport =
// //         data['can_view_existing_report'] == true;

// //     Map<String, dynamic>? existingReport;
// //     final dynamic reportValue = data['report'];

// //     if (canViewExistingReport && reportValue is Map) {
// //       existingReport =
// //           Map<String, dynamic>.from(reportValue);
// //     }

// //     final bool? viewExisting =
// //         await showDialog<bool>(
// //       context: context,
// //       barrierDismissible: false,
// //       builder: (dialogContext) {
// //         return AlertDialog(
// //           icon: const Icon(
// //             Icons.content_copy_rounded,
// //             size: 34,
// //             color: AppTheme.primary,
// //           ),
// //           title: const Text(
// //             'Similar Damage Already Reported',
// //           ),
// //           content: Text(
// //             canViewExistingReport
// //                 ? '$message\n\n'
// //                     'No duplicate report was created. '
// //                     'The existing report frequency and '
// //                     'priority have been updated.'
// //                 : '$message\n\n'
// //                     'No duplicate report was created. '
// //                     'The matching report belongs to '
// //                     'another user, so its private details '
// //                     'are not shown.',
// //           ),
// //           actions: [
// //             TextButton(
// //               onPressed: () {
// //                 Navigator.of(dialogContext).pop(false);
// //               },
// //               child: const Text('Back to Dashboard'),
// //             ),
// //             if (existingReport != null)
// //               ElevatedButton(
// //                 onPressed: () {
// //                   Navigator.of(dialogContext).pop(true);
// //                 },
// //                 child: const Text(
// //                   'View Existing Report',
// //                 ),
// //               ),
// //           ],
// //         );
// //       },
// //     );

// //     if (!mounted) return;

// //     if (viewExisting == true &&
// //         existingReport != null) {
// //       Navigator.push(
// //         context,
// //         MaterialPageRoute(
// //           builder: (context) => StatusScreen(
// //             reportData: existingReport!,
// //           ),
// //         ),
// //       );
// //       return;
// //     }

// //     Navigator.pushNamedAndRemoveUntil(
// //       context,
// //       '/user-home',
// //       (route) => false,
// //     );
// //   }

// //   // ==================================================
// //   // INIT
// //   // ==================================================

// //   @override
// //   void initState() {
// //     super.initState();

// //     // Always obtain fresh GPS for the report.
// //     _getLocation();
// //   }

// //   // ==================================================
// //   // DISPOSE
// //   // ==================================================

// //   @override
// //   void dispose() {
// //     flatController.dispose();
// //     addressController.dispose();
// //     descriptionController.dispose();

// //     super.dispose();
// //   }

// //   // ==================================================
// //   // UI
// //   // ==================================================

// //   @override
// //   Widget build(BuildContext context) {
// //     final propertyLocked =
// //         _useSavedProperty == true;

// //     return Scaffold(
// //       appBar: AppBar(
// //         leading: IconButton(
// //           onPressed: _isSubmitting
// //               ? null
// //               : () {
// //                   Navigator.pop(context);
// //                 },
// //           icon: const Icon(
// //             Icons.arrow_back_rounded,
// //           ),
// //         ),
// //         title: const Text(
// //           'Report Damage',
// //         ),
// //       ),

// //       body: SafeArea(
// //         top: false,
// //         child: SingleChildScrollView(
// //           padding: const EdgeInsets.fromLTRB(
// //             20,
// //             8,
// //             20,
// //             32,
// //           ),
// //           child: Column(
// //             crossAxisAlignment:
// //                 CrossAxisAlignment.start,
// //             children: [
// //               // ========================================
// //               // PAGE INTRO
// //               // ========================================

// //               Container(
// //                 width: double.infinity,
// //                 padding: const EdgeInsets.all(
// //                   18,
// //                 ),
// //                 decoration: BoxDecoration(
// //                   color: AppTheme.primary
// //                       .withValues(
// //                     alpha: 0.06,
// //                   ),
// //                   borderRadius:
// //                       BorderRadius.circular(
// //                     18,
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
// //                     _HeaderIcon(),

// //                     SizedBox(
// //                       width: 14,
// //                     ),

// //                     Expanded(
// //                       child: Column(
// //                         crossAxisAlignment:
// //                             CrossAxisAlignment.start,
// //                         children: [
// //                           Text(
// //                             'New Damage Report',
// //                             style: TextStyle(
// //                               color:
// //                                   AppTheme.textPrimary,
// //                               fontSize: 18,
// //                               fontWeight:
// //                                   FontWeight.w800,
// //                             ),
// //                           ),
// //                           SizedBox(
// //                             height: 5,
// //                           ),
// //                           Text(
// //                             'Provide the location, damage details and a clear photograph for AI-assisted assessment.',
// //                             style: TextStyle(
// //                               color: AppTheme
// //                                   .textSecondary,
// //                               fontSize: 13,
// //                               height: 1.45,
// //                             ),
// //                           ),
// //                         ],
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               ),

// //               const SizedBox(
// //                 height: 28,
// //               ),

// //               // ========================================
// //               // REPORT LOCATION MODE
// //               // ========================================

// //               const _SectionHeading(
// //                 icon: Icons.home_work_outlined,
// //                 title: 'Report Location',
// //                 subtitle:
// //                     'Choose which property you are reporting.',
// //               ),

// //               const SizedBox(
// //                 height: 14,
// //               ),

// //               _LocationModeCard(
// //                 icon: Icons.home_outlined,
// //                 title: 'Use Saved Property',
// //                 description:
// //                     'Use the property information saved with your account.',
// //                 selected:
// //                     _useSavedProperty == true,
// //                 loading:
// //                     _isLoadingSavedProperty,
// //                 enabled:
// //                     !_isSubmitting,
// //                 onTap:
// //                     _selectSavedProperty,
// //               ),

// //               const SizedBox(
// //                 height: 10,
// //               ),

// //               _LocationModeCard(
// //                 icon: Icons.add_location_alt_outlined,
// //                 title:
// //                     'Report Another Location',
// //                 description:
// //                     'Enter details for a different property or location.',
// //                 selected:
// //                     _useSavedProperty == false,
// //                 loading: false,
// //                 enabled:
// //                     !_isSubmitting &&
// //                         !_isLoadingSavedProperty,
// //                 onTap:
// //                     _selectAnotherLocation,
// //               ),

// //               if (_useSavedProperty == null) ...[
// //                 const SizedBox(
// //                   height: 12,
// //                 ),
// //                 Container(
// //                   width: double.infinity,
// //                   padding:
// //                       const EdgeInsets.all(
// //                     13,
// //                   ),
// //                   decoration: BoxDecoration(
// //                     color: AppTheme.accent
// //                         .withValues(
// //                       alpha: 0.06,
// //                     ),
// //                     borderRadius:
// //                         BorderRadius.circular(
// //                       12,
// //                     ),
// //                   ),
// //                   child: const Row(
// //                     crossAxisAlignment:
// //                         CrossAxisAlignment.start,
// //                     children: [
// //                       Icon(
// //                         Icons.info_outline_rounded,
// //                         size: 18,
// //                         color: AppTheme.accent,
// //                       ),
// //                       SizedBox(
// //                         width: 9,
// //                       ),
// //                       Expanded(
// //                         child: Text(
// //                           'Select a reporting option to continue with the property details.',
// //                           style: TextStyle(
// //                             color: AppTheme
// //                                 .textSecondary,
// //                             fontSize: 12,
// //                             height: 1.4,
// //                           ),
// //                         ),
// //                       ),
// //                     ],
// //                   ),
// //                 ),
// //               ],

// //               // ========================================
// //               // PROPERTY FORM
// //               // ========================================

// //               if (_useSavedProperty != null) ...[
// //                 const SizedBox(
// //                   height: 28,
// //                 ),

// //                 _SectionHeading(
// //                   icon:
// //                       Icons.location_on_outlined,
// //                   title: propertyLocked
// //                       ? 'Saved Property'
// //                       : 'Location',
// //                   subtitle: propertyLocked
// //                       ? 'Property details loaded from your account.'
// //                       : 'Enter the property where the damage was observed.',
// //                 ),

// //                 const SizedBox(
// //                   height: 14,
// //                 ),

// //                 _SectionCard(
// //                   child: Column(
// //                     children: [
// //                       if (propertyLocked) ...[
// //                         Container(
// //                           width:
// //                               double.infinity,
// //                           padding:
// //                               const EdgeInsets.all(
// //                             13,
// //                           ),
// //                           decoration:
// //                               BoxDecoration(
// //                             color: AppTheme.success
// //                                 .withValues(
// //                               alpha: 0.07,
// //                             ),
// //                             borderRadius:
// //                                 BorderRadius
// //                                     .circular(
// //                               12,
// //                             ),
// //                           ),
// //                           child: const Row(
// //                             children: [
// //                               Icon(
// //                                 Icons
// //                                     .check_circle_outline_rounded,
// //                                 color: AppTheme
// //                                     .success,
// //                                 size: 19,
// //                               ),
// //                               SizedBox(
// //                                 width: 9,
// //                               ),
// //                               Expanded(
// //                                 child: Text(
// //                                   'Using your saved property information.',
// //                                   style:
// //                                       TextStyle(
// //                                     color: AppTheme
// //                                         .textSecondary,
// //                                     fontSize: 12,
// //                                   ),
// //                                 ),
// //                               ),
// //                             ],
// //                           ),
// //                         ),

// //                         const SizedBox(
// //                           height: 14,
// //                         ),
// //                       ],

// //                       TextField(
// //                         controller:
// //                             flatController,
// //                         enabled:
// //                             !_isSubmitting &&
// //                                 !propertyLocked,
// //                         textInputAction:
// //                             TextInputAction.next,
// //                         decoration:
// //                             InputDecoration(
// //                           labelText:
// //                               'Flat / House Number',
// //                           hintText:
// //                               'e.g. House 24',
// //                           prefixIcon:
// //                               const Icon(
// //                             Icons.home_outlined,
// //                           ),
// //                           suffixIcon:
// //                               propertyLocked
// //                                   ? const Icon(
// //                                       Icons
// //                                           .lock_outline_rounded,
// //                                       size: 18,
// //                                     )
// //                                   : null,
// //                         ),
// //                       ),

// //                       const SizedBox(
// //                         height: 14,
// //                       ),

// //                       TextField(
// //                         controller:
// //                             addressController,
// //                         enabled:
// //                             !_isSubmitting &&
// //                                 !propertyLocked,
// //                         textInputAction:
// //                             TextInputAction.done,
// //                         maxLines: 2,
// //                         minLines: 1,
// //                         decoration:
// //                             InputDecoration(
// //                           labelText:
// //                               'Street / Area Address',
// //                           hintText:
// //                               'Enter street and area',
// //                           prefixIcon:
// //                               const Icon(
// //                             Icons
// //                                 .signpost_outlined,
// //                           ),
// //                           suffixIcon:
// //                               propertyLocked
// //                                   ? const Icon(
// //                                       Icons
// //                                           .lock_outline_rounded,
// //                                       size: 18,
// //                                     )
// //                                   : null,
// //                         ),
// //                       ),

// //                       const SizedBox(
// //                         height: 16,
// //                       ),

// //                       _buildLocationCard(),
// //                     ],
// //                   ),
// //                 ),

// //                 const SizedBox(
// //                   height: 28,
// //                 ),

// //                 // ======================================
// //                 // PROPERTY DETAILS
// //                 // ======================================

// //                 const _SectionHeading(
// //                   icon:
// //                       Icons.apartment_outlined,
// //                   title: 'Property Details',
// //                   subtitle:
// //                       'Structure information used for priority assessment.',
// //                 ),

// //                 const SizedBox(
// //                   height: 14,
// //                 ),

// //                 _SectionCard(
// //                   child: DropdownButtonFormField<
// //                       String>(
// //                     key: ValueKey(
// //                       'building-${selectedBuildingType ?? 'none'}-${_useSavedProperty ?? 'none'}',
// //                     ),
// //                     initialValue:
// //                         selectedBuildingType,
// //                     isExpanded: true,
// //                     decoration:
// //                         InputDecoration(
// //                       labelText:
// //                           'Building Type',
// //                       prefixIcon:
// //                           const Icon(
// //                         Icons
// //                             .business_outlined,
// //                       ),
// //                       suffixIcon:
// //                           propertyLocked
// //                               ? const Icon(
// //                                   Icons
// //                                       .lock_outline_rounded,
// //                                   size: 18,
// //                                 )
// //                               : null,
// //                     ),
// //                     items: const [
// //                       DropdownMenuItem<String>(
// //                         value:
// //                             'Residential',
// //                         child: Text(
// //                           'Residential',
// //                         ),
// //                       ),
// //                       DropdownMenuItem<String>(
// //                         value:
// //                             'Commercial',
// //                         child: Text(
// //                           'Commercial',
// //                         ),
// //                       ),
// //                       DropdownMenuItem<String>(
// //                         value:
// //                             'Public Infrastructure',
// //                         child: Text(
// //                           'Public Infrastructure',
// //                         ),
// //                       ),
// //                     ],
// //                     onChanged:
// //                         _isSubmitting ||
// //                                 propertyLocked
// //                             ? null
// //                             : (value) {
// //                                 setState(
// //                                   () {
// //                                     selectedBuildingType =
// //                                         value;
// //                                   },
// //                                 );
// //                               },
// //                   ),
// //                 ),

// //                 const SizedBox(
// //                   height: 28,
// //                 ),
// //               ],

// //               // ========================================
// //               // ASSESSMENT
// //               // ========================================

// //               const _SectionHeading(
// //                 icon: Icons.fact_check_outlined,
// //                 title: 'Damage Assessment',
// //                 subtitle:
// //                     'Provide your basic visual observation.',
// //               ),

// //               const SizedBox(
// //                 height: 14,
// //               ),

// //               _SectionCard(
// //                 child: Column(
// //                   children: [
// //                     DropdownButtonFormField<String>(
// //                       initialValue:
// //                           selectedObservedCondition,
// //                       isExpanded: true,
// //                       decoration:
// //                           const InputDecoration(
// //                         labelText:
// //                             'Observed Crack Condition',
// //                         prefixIcon: Icon(
// //                           Icons
// //                               .warning_amber_rounded,
// //                         ),
// //                       ),
// //                       items: const [
// //                         DropdownMenuItem<String>(
// //                           value: 'Minor',
// //                           child: Text(
// //                             'Minor',
// //                           ),
// //                         ),
// //                         DropdownMenuItem<String>(
// //                           value: 'Moderate',
// //                           child: Text(
// //                             'Moderate',
// //                           ),
// //                         ),
// //                         DropdownMenuItem<String>(
// //                           value: 'Major',
// //                           child: Text(
// //                             'Major',
// //                           ),
// //                         ),
// //                       ],
// //                       onChanged:
// //                           _isSubmitting
// //                               ? null
// //                               : (value) {
// //                                   setState(
// //                                     () {
// //                                       selectedObservedCondition =
// //                                           value;
// //                                     },
// //                                   );
// //                                 },
// //                     ),

// //                     const SizedBox(
// //                       height: 14,
// //                     ),

// //                     DropdownButtonFormField<String>(
// //                       key: ValueKey(
// //                         'sensitivity-${selectedLocationSensitivity ?? 'none'}-${_useSavedProperty ?? 'none'}',
// //                       ),
// //                       initialValue:
// //                           selectedLocationSensitivity,
// //                       isExpanded: true,
// //                       decoration:
// //                           InputDecoration(
// //                         labelText:
// //                             'Location Sensitivity',
// //                         prefixIcon:
// //                             const Icon(
// //                           Icons.shield_outlined,
// //                         ),
// //                         suffixIcon:
// //                             propertyLocked
// //                                 ? const Icon(
// //                                     Icons
// //                                         .lock_outline_rounded,
// //                                     size: 18,
// //                                   )
// //                                 : null,
// //                       ),
// //                       items: const [
// //                         DropdownMenuItem<String>(
// //                           value: 'Low',
// //                           child: Text(
// //                             'Low',
// //                           ),
// //                         ),
// //                         DropdownMenuItem<String>(
// //                           value: 'Moderate',
// //                           child: Text(
// //                             'Moderate',
// //                           ),
// //                         ),
// //                         DropdownMenuItem<String>(
// //                           value: 'High',
// //                           child: Text(
// //                             'High',
// //                           ),
// //                         ),
// //                       ],
// //                       onChanged:
// //                           _isSubmitting ||
// //                                   propertyLocked
// //                               ? null
// //                               : (value) {
// //                                   setState(
// //                                     () {
// //                                       selectedLocationSensitivity =
// //                                           value;
// //                                     },
// //                                   );
// //                                 },
// //                     ),

// //                     const SizedBox(
// //                       height: 14,
// //                     ),

// //                     Container(
// //                       width: double.infinity,
// //                       padding:
// //                           const EdgeInsets.all(
// //                         13,
// //                       ),
// //                       decoration:
// //                           BoxDecoration(
// //                         color: AppTheme.accent
// //                             .withValues(
// //                           alpha: 0.06,
// //                         ),
// //                         borderRadius:
// //                             BorderRadius
// //                                 .circular(
// //                           12,
// //                         ),
// //                       ),
// //                       child: const Row(
// //                         crossAxisAlignment:
// //                             CrossAxisAlignment
// //                                 .start,
// //                         children: [
// //                           Icon(
// //                             Icons
// //                                 .info_outline_rounded,
// //                             size: 18,
// //                             color:
// //                                 AppTheme.accent,
// //                           ),
// //                           SizedBox(
// //                             width: 9,
// //                           ),
// //                           Expanded(
// //                             child: Text(
// //                               'These observations support priority calculation. Crack detection itself is performed by the AI model.',
// //                               style:
// //                                   TextStyle(
// //                                 color: AppTheme
// //                                     .textSecondary,
// //                                 fontSize: 12,
// //                                 height: 1.4,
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
// //                 height: 28,
// //               ),

// //               // ========================================
// //               // DAMAGE DESCRIPTION
// //               // ========================================

// //               const _SectionHeading(
// //                 icon: Icons.notes_rounded,
// //                 title: 'Damage Description',
// //                 subtitle:
// //                     'Add any useful details for the admin. This does not affect the priority score.',
// //               ),

// //               const SizedBox(height: 14),

// //               TextField(
// //                 controller: descriptionController,
// //                 enabled: !_isSubmitting,
// //                 minLines: 3,
// //                 maxLines: 5,
// //                 maxLength: 500,
// //                 textCapitalization:
// //                     TextCapitalization.sentences,
// //                 decoration: const InputDecoration(
// //                   hintText:
// //                       'Example: Crack is above the bedroom window and appears to be increasing.',
// //                   prefixIcon: Icon(
// //                     Icons.description_outlined,
// //                   ),
// //                   alignLabelWithHint: true,
// //                 ),
// //               ),

// //               const SizedBox(height: 28),

// //               // ========================================
// //               // EVIDENCE
// //               // ========================================

// //               const _SectionHeading(
// //                 icon:
// //                     Icons.camera_alt_outlined,
// //                 title: 'Damage Evidence',
// //                 subtitle:
// //                     'Take a photo or choose a clear image of the affected area.',
// //               ),

// //               const SizedBox(
// //                 height: 14,
// //               ),

// //               _buildImageSection(),

// //               const SizedBox(
// //                 height: 28,
// //               ),

// //               // ========================================
// //               // READY FOR AI
// //               // ========================================

// //               Container(
// //                 width: double.infinity,
// //                 padding:
// //                     const EdgeInsets.all(
// //                   16,
// //                 ),
// //                 decoration: BoxDecoration(
// //                   color: Colors.white,
// //                   borderRadius:
// //                       BorderRadius.circular(
// //                     16,
// //                   ),
// //                   border: Border.all(
// //                     color: AppTheme.border,
// //                   ),
// //                 ),
// //                 child: const Row(
// //                   crossAxisAlignment:
// //                       CrossAxisAlignment.start,
// //                   children: [
// //                     Icon(
// //                       Icons
// //                           .psychology_alt_outlined,
// //                       color:
// //                           AppTheme.primary,
// //                       size: 22,
// //                     ),
// //                     SizedBox(
// //                       width: 12,
// //                     ),
// //                     Expanded(
// //                       child: Column(
// //                         crossAxisAlignment:
// //                             CrossAxisAlignment
// //                                 .start,
// //                         children: [
// //                           Text(
// //                             'Ready for AI Analysis',
// //                             style:
// //                                 TextStyle(
// //                               color: AppTheme
// //                                   .textPrimary,
// //                               fontSize: 14,
// //                               fontWeight:
// //                                   FontWeight
// //                                       .w800,
// //                             ),
// //                           ),
// //                           SizedBox(
// //                             height: 4,
// //                           ),
// //                           Text(
// //                             'The image will be analyzed for crack detection and the submitted context will be used to calculate report priority.',
// //                             style:
// //                                 TextStyle(
// //                               color: AppTheme
// //                                   .textSecondary,
// //                               fontSize: 12,
// //                               height: 1.4,
// //                             ),
// //                           ),
// //                         ],
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               ),

// //               const SizedBox(
// //                 height: 18,
// //               ),

// //               // ========================================
// //               // SUBMIT
// //               // ========================================

// //               SizedBox(
// //                 width: double.infinity,
// //                 height: 56,
// //                 child: ElevatedButton(
// //                   onPressed:
// //                       _isSubmitting
// //                           ? null
// //                           : _submitReport,
// //                   child: _isSubmitting
// //                       ? const Row(
// //                           mainAxisAlignment:
// //                               MainAxisAlignment
// //                                   .center,
// //                           children: [
// //                             SizedBox(
// //                               width: 20,
// //                               height: 20,
// //                               child:
// //                                   CircularProgressIndicator(
// //                                 strokeWidth:
// //                                     2.2,
// //                                 color:
// //                                     Colors.white,
// //                               ),
// //                             ),
// //                             SizedBox(
// //                               width: 12,
// //                             ),
// //                             Text(
// //                               'Analyzing Damage...',
// //                             ),
// //                           ],
// //                         )
// //                       : const Row(
// //                           mainAxisAlignment:
// //                               MainAxisAlignment
// //                                   .center,
// //                           children: [
// //                             Icon(
// //                               Icons
// //                                   .auto_awesome_outlined,
// //                               size: 20,
// //                             ),
// //                             SizedBox(
// //                               width: 9,
// //                             ),
// //                             Text(
// //                               'Analyze & Submit Report',
// //                             ),
// //                           ],
// //                         ),
// //                 ),
// //               ),

// //               const SizedBox(
// //                 height: 12,
// //               ),

// //               const Center(
// //                 child: Text(
// //                   'AI results support assessment and do not replace professional structural inspection.',
// //                   textAlign:
// //                       TextAlign.center,
// //                   style: TextStyle(
// //                     color:
// //                         AppTheme.textSecondary,
// //                     fontSize: 11,
// //                     height: 1.35,
// //                   ),
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }

// //   // ==================================================
// //   // GPS UI
// //   // ==================================================

// //   Widget _buildLocationCard() {
// //     if (_latitude != null &&
// //         _longitude != null) {
// //       return Container(
// //         width: double.infinity,
// //         padding: const EdgeInsets.all(
// //           15,
// //         ),
// //         decoration: BoxDecoration(
// //           color: AppTheme.success
// //               .withValues(
// //             alpha: 0.07,
// //           ),
// //           borderRadius:
// //               BorderRadius.circular(
// //             14,
// //           ),
// //           border: Border.all(
// //             color: AppTheme.success
// //                 .withValues(
// //               alpha: 0.18,
// //             ),
// //           ),
// //         ),
// //         child: Row(
// //           crossAxisAlignment:
// //               CrossAxisAlignment.start,
// //           children: [
// //             Container(
// //               width: 42,
// //               height: 42,
// //               decoration:
// //                   BoxDecoration(
// //                 color: AppTheme.success
// //                     .withValues(
// //                   alpha: 0.12,
// //                 ),
// //                 borderRadius:
// //                     BorderRadius.circular(
// //                   12,
// //                 ),
// //               ),
// //               child: const Icon(
// //                 Icons.my_location_rounded,
// //                 color:
// //                     AppTheme.success,
// //                 size: 21,
// //               ),
// //             ),

// //             const SizedBox(
// //               width: 12,
// //             ),

// //             Expanded(
// //               child: Column(
// //                 crossAxisAlignment:
// //                     CrossAxisAlignment.start,
// //                 children: [
// //                   const Row(
// //                     children: [
// //                       Icon(
// //                         Icons
// //                             .check_circle_rounded,
// //                         size: 16,
// //                         color:
// //                             AppTheme.success,
// //                       ),
// //                       SizedBox(
// //                         width: 5,
// //                       ),
// //                       Text(
// //                         'Current GPS detected',
// //                         style:
// //                             TextStyle(
// //                           color: AppTheme
// //                               .success,
// //                           fontSize: 13,
// //                           fontWeight:
// //                               FontWeight
// //                                   .w800,
// //                         ),
// //                       ),
// //                     ],
// //                   ),

// //                   const SizedBox(
// //                     height: 7,
// //                   ),

// //                   Text(
// //                     '${_latitude!.toStringAsFixed(6)}, '
// //                     '${_longitude!.toStringAsFixed(6)}',
// //                     style:
// //                         const TextStyle(
// //                       color: AppTheme
// //                           .textPrimary,
// //                       fontSize: 13,
// //                       fontWeight:
// //                           FontWeight.w600,
// //                     ),
// //                   ),

// //                   const SizedBox(
// //                     height: 4,
// //                   ),

// //                   const Text(
// //                     'Fresh GPS coordinates are used for this report.',
// //                     style: TextStyle(
// //                       color: AppTheme
// //                           .textSecondary,
// //                       fontSize: 10,
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ),

// //             IconButton(
// //               tooltip:
// //                   'Refresh location',
// //               onPressed:
// //                   _isSubmitting ||
// //                           _isFetchingLocation
// //                       ? null
// //                       : _getLocation,
// //               icon: const Icon(
// //                 Icons.refresh_rounded,
// //               ),
// //               color:
// //                   AppTheme.primary,
// //             ),
// //           ],
// //         ),
// //       );
// //     }

// //     return Container(
// //       width: double.infinity,
// //       padding: const EdgeInsets.all(
// //         15,
// //       ),
// //       decoration: BoxDecoration(
// //         color: AppTheme.warning
// //             .withValues(
// //           alpha: 0.07,
// //         ),
// //         borderRadius:
// //             BorderRadius.circular(
// //           14,
// //         ),
// //         border: Border.all(
// //           color: AppTheme.warning
// //               .withValues(
// //             alpha: 0.18,
// //           ),
// //         ),
// //       ),
// //       child: Row(
// //         children: [
// //           Container(
// //             width: 42,
// //             height: 42,
// //             decoration:
// //                 BoxDecoration(
// //               color: AppTheme.warning
// //                   .withValues(
// //                 alpha: 0.12,
// //               ),
// //               borderRadius:
// //                   BorderRadius.circular(
// //                 12,
// //               ),
// //             ),
// //             child: _isFetchingLocation
// //                 ? const Padding(
// //                     padding:
// //                         EdgeInsets.all(
// //                       11,
// //                     ),
// //                     child:
// //                         CircularProgressIndicator(
// //                       strokeWidth: 2.5,
// //                     ),
// //                   )
// //                 : const Icon(
// //                     Icons
// //                         .location_off_outlined,
// //                     color:
// //                         AppTheme.warning,
// //                   ),
// //           ),

// //           const SizedBox(
// //             width: 12,
// //           ),

// //           Expanded(
// //             child: Column(
// //               crossAxisAlignment:
// //                   CrossAxisAlignment.start,
// //               children: [
// //                 Text(
// //                   _isFetchingLocation
// //                       ? 'Detecting current GPS...'
// //                       : 'Location unavailable',
// //                   style:
// //                       const TextStyle(
// //                     color: AppTheme
// //                         .textPrimary,
// //                     fontSize: 13,
// //                     fontWeight:
// //                         FontWeight.w800,
// //                   ),
// //                 ),

// //                 const SizedBox(
// //                   height: 3,
// //                 ),

// //                 Text(
// //                   _isFetchingLocation
// //                       ? 'Please wait while the current coordinates are retrieved.'
// //                       : 'Current GPS location is required before submission.',
// //                   style:
// //                       const TextStyle(
// //                     color: AppTheme
// //                         .textSecondary,
// //                     fontSize: 11,
// //                     height: 1.35,
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ),

// //           if (!_isFetchingLocation)
// //             TextButton(
// //               onPressed:
// //                   _isSubmitting
// //                       ? null
// //                       : _getLocation,
// //               child: const Text(
// //                 'Retry',
// //               ),
// //             ),
// //         ],
// //       ),
// //     );
// //   }

// //   // ==================================================
// //   // IMAGE UI
// //   // ==================================================

// //   Widget _buildImageSection() {
// //     if (_image == null) {
// //       return Material(
// //         color: Colors.transparent,
// //         child: InkWell(
// //           onTap: _isSubmitting
// //               ? null
// //               : _showImageSourceOptions,
// //           borderRadius:
// //               BorderRadius.circular(
// //             18,
// //           ),
// //           child: Ink(
// //             width: double.infinity,
// //             padding:
// //                 const EdgeInsets.symmetric(
// //               horizontal: 20,
// //               vertical: 34,
// //             ),
// //             decoration: BoxDecoration(
// //               color: Colors.white,
// //               borderRadius:
// //                   BorderRadius.circular(
// //                 18,
// //               ),
// //               border: Border.all(
// //                 color:
// //                     AppTheme.border,
// //                 width: 1.2,
// //               ),
// //             ),
// //             child: Column(
// //               children: [
// //                 Container(
// //                   width: 62,
// //                   height: 62,
// //                   decoration:
// //                       BoxDecoration(
// //                     color: AppTheme.accent
// //                         .withValues(
// //                       alpha: 0.09,
// //                     ),
// //                     borderRadius:
// //                         BorderRadius.circular(
// //                       18,
// //                     ),
// //                   ),
// //                   child: const Icon(
// //                     Icons
// //                         .add_a_photo_outlined,
// //                     color:
// //                         AppTheme.accent,
// //                     size: 29,
// //                   ),
// //                 ),

// //                 const SizedBox(
// //                   height: 16,
// //                 ),

// //                 const Text(
// //                   'Add Damage Image',
// //                   style: TextStyle(
// //                     color:
// //                         AppTheme.textPrimary,
// //                     fontSize: 16,
// //                     fontWeight:
// //                         FontWeight.w800,
// //                   ),
// //                 ),

// //                 const SizedBox(
// //                   height: 6,
// //                 ),

// //                 const Text(
// //                   'Take a clear photo or choose an existing image from your gallery.',
// //                   textAlign:
// //                       TextAlign.center,
// //                   style: TextStyle(
// //                     color:
// //                         AppTheme.textSecondary,
// //                     fontSize: 12,
// //                     height: 1.4,
// //                   ),
// //                 ),

// //                 const SizedBox(
// //                   height: 18,
// //                 ),

// //                 const Row(
// //                   mainAxisAlignment:
// //                       MainAxisAlignment.center,
// //                   children: [
// //                     _ImageSourceBadge(
// //                       icon: Icons.camera_alt_outlined,
// //                       label: 'Take Photo',
// //                     ),
// //                     SizedBox(width: 10),
// //                     _ImageSourceBadge(
// //                       icon: Icons.photo_library_outlined,
// //                       label: 'Gallery',
// //                     ),
// //                   ],
// //                 ),
// //               ],
// //             ),
// //           ),
// //         ),
// //       );
// //     }

// //     return Container(
// //       width: double.infinity,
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
// //         crossAxisAlignment:
// //             CrossAxisAlignment.start,
// //         children: [
// //           ClipRRect(
// //             borderRadius:
// //                 const BorderRadius.vertical(
// //               top: Radius.circular(
// //                 17,
// //               ),
// //             ),
// //             child: Stack(
// //               children: [
// //                 Image.file(
// //                   _image!,
// //                   width: double.infinity,
// //                   height: 230,
// //                   fit: BoxFit.cover,
// //                 ),

// //                 Positioned(
// //                   top: 12,
// //                   right: 12,
// //                   child: Container(
// //                     padding:
// //                         const EdgeInsets.symmetric(
// //                       horizontal: 10,
// //                       vertical: 6,
// //                     ),
// //                     decoration:
// //                         BoxDecoration(
// //                       color: Colors.black
// //                           .withValues(
// //                         alpha: 0.65,
// //                       ),
// //                       borderRadius:
// //                           BorderRadius.circular(
// //                         20,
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
// //                               Colors.white,
// //                           size: 15,
// //                         ),
// //                         SizedBox(
// //                           width: 5,
// //                         ),
// //                         Text(
// //                           'Damage photo selected',
// //                           style:
// //                               TextStyle(
// //                             color:
// //                                 Colors.white,
// //                             fontSize: 11,
// //                             fontWeight:
// //                                 FontWeight
// //                                     .w700,
// //                           ),
// //                         ),
// //                       ],
// //                     ),
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ),

// //           Padding(
// //             padding:
// //                 const EdgeInsets.all(
// //               14,
// //             ),
// //             child: Row(
// //               children: [
// //                 const Expanded(
// //                   child: Column(
// //                     crossAxisAlignment:
// //                         CrossAxisAlignment
// //                             .start,
// //                     children: [
// //                       Text(
// //                         'Damage evidence ready',
// //                         style:
// //                             TextStyle(
// //                           color: AppTheme
// //                               .textPrimary,
// //                           fontSize: 13,
// //                           fontWeight:
// //                               FontWeight
// //                                   .w800,
// //                         ),
// //                       ),
// //                       SizedBox(
// //                         height: 3,
// //                       ),
// //                       Text(
// //                         'Review the image before submitting.',
// //                         style:
// //                             TextStyle(
// //                           color: AppTheme
// //                               .textSecondary,
// //                           fontSize: 11,
// //                         ),
// //                       ),
// //                     ],
// //                   ),
// //                 ),

// //                 TextButton.icon(
// //                   onPressed:
// //                       _isSubmitting
// //                           ? null
// //                           : _showImageSourceOptions,
// //                   icon: const Icon(
// //                     Icons.refresh_rounded,
// //                     size: 18,
// //                   ),
// //                   label: const Text(
// //                     'Change Photo',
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

// // // ====================================================
// // // REPORTING MODE CARD
// // // ====================================================

// // class _LocationModeCard extends StatelessWidget {
// //   final IconData icon;
// //   final String title;
// //   final String description;
// //   final bool selected;
// //   final bool loading;
// //   final bool enabled;
// //   final VoidCallback onTap;

// //   const _LocationModeCard({
// //     required this.icon,
// //     required this.title,
// //     required this.description,
// //     required this.selected,
// //     required this.loading,
// //     required this.enabled,
// //     required this.onTap,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     final borderColor = selected
// //         ? AppTheme.accent
// //         : AppTheme.border;

// //     final backgroundColor = selected
// //         ? AppTheme.accent.withValues(
// //             alpha: 0.06,
// //           )
// //         : Colors.white;

// //     return Material(
// //       color: Colors.transparent,
// //       child: InkWell(
// //         onTap: enabled && !loading
// //             ? onTap
// //             : null,
// //         borderRadius:
// //             BorderRadius.circular(
// //           17,
// //         ),
// //         child: Ink(
// //           width: double.infinity,
// //           padding: const EdgeInsets.all(
// //             16,
// //           ),
// //           decoration: BoxDecoration(
// //             color: backgroundColor,
// //             borderRadius:
// //                 BorderRadius.circular(
// //               17,
// //             ),
// //             border: Border.all(
// //               color: borderColor,
// //               width: selected
// //                   ? 1.5
// //                   : 1,
// //             ),
// //           ),
// //           child: Row(
// //             children: [
// //               Container(
// //                 width: 46,
// //                 height: 46,
// //                 decoration:
// //                     BoxDecoration(
// //                   color: AppTheme.accent
// //                       .withValues(
// //                     alpha: 0.09,
// //                   ),
// //                   borderRadius:
// //                       BorderRadius.circular(
// //                     13,
// //                   ),
// //                 ),
// //                 child: loading
// //                     ? const Padding(
// //                         padding:
// //                             EdgeInsets.all(
// //                           12,
// //                         ),
// //                         child:
// //                             CircularProgressIndicator(
// //                           strokeWidth: 2.4,
// //                         ),
// //                       )
// //                     : Icon(
// //                         icon,
// //                         color:
// //                             AppTheme.accent,
// //                         size: 23,
// //                       ),
// //               ),

// //               const SizedBox(
// //                 width: 13,
// //               ),

// //               Expanded(
// //                 child: Column(
// //                   crossAxisAlignment:
// //                       CrossAxisAlignment
// //                           .start,
// //                   children: [
// //                     Text(
// //                       title,
// //                       style:
// //                           const TextStyle(
// //                         color: AppTheme
// //                             .textPrimary,
// //                         fontSize: 14,
// //                         fontWeight:
// //                             FontWeight.w800,
// //                       ),
// //                     ),

// //                     const SizedBox(
// //                       height: 3,
// //                     ),

// //                     Text(
// //                       description,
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

// //               const SizedBox(
// //                 width: 8,
// //               ),

// //               if (selected)
// //                 const Icon(
// //                   Icons
// //                       .check_circle_rounded,
// //                   color:
// //                       AppTheme.accent,
// //                 )
// //               else
// //                 const Icon(
// //                   Icons
// //                       .chevron_right_rounded,
// //                   color: AppTheme
// //                       .textSecondary,
// //                 ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }

// // // ====================================================
// // // HEADER ICON
// // // ====================================================

// // class _HeaderIcon extends StatelessWidget {
// //   const _HeaderIcon();

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       width: 46,
// //       height: 46,
// //       decoration: BoxDecoration(
// //         color: AppTheme.primary
// //             .withValues(
// //           alpha: 0.10,
// //         ),
// //         borderRadius:
// //             BorderRadius.circular(
// //           13,
// //         ),
// //       ),
// //       child: const Icon(
// //         Icons.engineering_outlined,
// //         color: AppTheme.primary,
// //         size: 24,
// //       ),
// //     );
// //   }
// // }

// // // ====================================================
// // // SECTION HEADING
// // // ====================================================

// // class _SectionHeading extends StatelessWidget {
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
// //           decoration: BoxDecoration(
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
// //             color: AppTheme.primary,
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
// // // SECTION CARD
// // // ====================================================

// // class _SectionCard extends StatelessWidget {
// //   final Widget child;

// //   const _SectionCard({
// //     required this.child,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       width: double.infinity,
// //       padding: const EdgeInsets.all(
// //         16,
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
// //         boxShadow: [
// //           BoxShadow(
// //             color: Colors.black
// //                 .withValues(
// //               alpha: 0.025,
// //             ),
// //             blurRadius: 20,
// //             offset: const Offset(
// //               0,
// //               6,
// //             ),
// //           ),
// //         ],
// //       ),
// //       child: child,
// //     );
// //   }
// // }

// import 'dart:io';

// import 'package:flutter/material.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:permission_handler/permission_handler.dart';

// import '../services/api_service.dart';
// import '../services/session_service.dart';
// import '../theme/app_theme.dart';
// import 'status_screen.dart';

// class ReportScreen extends StatefulWidget {
//   const ReportScreen({super.key});

//   @override
//   State<ReportScreen> createState() => _ReportScreenState();
// }

// class _ReportScreenState extends State<ReportScreen> {
//   int _currentStep = 0;

//   File? _image;
//   double? _latitude;
//   double? _longitude;

//   bool _isSubmitting = false;
//   bool _isFetchingLocation = false;
//   bool _isLoadingSavedProperty = false;

//   bool? _useSavedProperty;

//   String? selectedBuildingType;
//   String? selectedLocationSensitivity;
//   String? selectedObservedCondition;

//   final TextEditingController flatController = TextEditingController();
//   final TextEditingController addressController = TextEditingController();
//   final TextEditingController descriptionController = TextEditingController();

//   static const List<String> _stepTitles = [
//     'Select Location',
//     'Property Details',
//     'Damage Details',
//     'Damage Image',
//     'Review & Submit',
//   ];

//   @override
//   void initState() {
//     super.initState();
//     // Fresh GPS is captured for every report, including saved properties.
//     _getLocation();
//   }

//   @override
//   void dispose() {
//     flatController.dispose();
//     addressController.dispose();
//     descriptionController.dispose();
//     super.dispose();
//   }

//   void _showMessage(String message) {
//     if (!mounted) return;
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text(message)),
//     );
//   }

//   void _goToStep(int step) {
//     if (!mounted) return;
//     setState(() => _currentStep = step.clamp(0, 4));
//   }

//   void _handleBack() {
//     if (_isSubmitting) return;
//     if (_currentStep > 0) {
//       _goToStep(_currentStep - 1);
//     } else {
//       Navigator.pop(context);
//     }
//   }

//   // ============================================================
//   // SCREEN 1 - LOCATION OPTION
//   // ============================================================

//   Future<void> _selectSavedProperty() async {
//     if (_isSubmitting || _isLoadingSavedProperty) return;

//     setState(() => _isLoadingSavedProperty = true);

//     try {
//       final results = await Future.wait<String?>([
//         SessionService.getFlatNumber(),
//         SessionService.getAddress(),
//         SessionService.getBuildingType(),
//         SessionService.getLocationSensitivity(),
//       ]);

//       final flatNumber = results[0]?.trim() ?? '';
//       final address = results[1]?.trim() ?? '';
//       final buildingType = results[2]?.trim() ?? '';
//       final sensitivity = results[3]?.trim() ?? '';

//       // Flat/unit is optional. The remaining property information is required.
//       if (address.isEmpty || buildingType.isEmpty || sensitivity.isEmpty) {
//         _showMessage(
//           'Saved property information is incomplete. Please use Different Location.',
//         );
//         return;
//       }

//       const validBuildingTypes = {
//         'Residential',
//         'Commercial',
//         'Public Infrastructure',
//       };
//       const validSensitivityValues = {'Low', 'Moderate', 'High'};

//       if (!validBuildingTypes.contains(buildingType) ||
//           !validSensitivityValues.contains(sensitivity)) {
//         _showMessage(
//           'Saved property information is invalid. Please use Different Location.',
//         );
//         return;
//       }

//       if (!mounted) return;
//       setState(() {
//         _useSavedProperty = true;
//         flatController.text = flatNumber;
//         addressController.text = address;
//         selectedBuildingType = buildingType;
//         selectedLocationSensitivity = sensitivity;
//         _currentStep = 1;
//       });
//     } catch (e) {
//       _showMessage('Unable to load saved property information: $e');
//     } finally {
//       if (mounted) setState(() => _isLoadingSavedProperty = false);
//     }
//   }

//   void _selectDifferentLocation() {
//     if (_isSubmitting || _isLoadingSavedProperty) return;

//     setState(() {
//       _useSavedProperty = false;
//       flatController.clear();
//       addressController.clear();
//       selectedBuildingType = null;
//       selectedLocationSensitivity = null;
//       _currentStep = 1;
//     });
//   }

//   // ============================================================
//   // GPS
//   // ============================================================

//   Future<void> _getLocation() async {
//     if (_isFetchingLocation) return;

//     if (mounted) setState(() => _isFetchingLocation = true);

//     try {
//       final serviceEnabled = await Geolocator.isLocationServiceEnabled();
//       if (!serviceEnabled) {
//         _showMessage(
//           'Location services are disabled. Please enable GPS and try again.',
//         );
//         return;
//       }

//       final locationStatus = await Permission.location.request();
//       if (!locationStatus.isGranted) {
//         if (locationStatus.isPermanentlyDenied) {
//           _showMessage(
//             'Location permission is permanently denied. Please enable it from app settings.',
//           );
//         } else {
//           _showMessage('Location permission is required.');
//         }
//         return;
//       }

//       final position = await Geolocator.getCurrentPosition(
//         desiredAccuracy: LocationAccuracy.high,
//       );

//       if (!mounted) return;
//       setState(() {
//         _latitude = position.latitude;
//         _longitude = position.longitude;
//       });
//     } catch (e) {
//       _showMessage('Unable to get location: $e');
//     } finally {
//       if (mounted) setState(() => _isFetchingLocation = false);
//     }
//   }

//   // ============================================================
//   // IMAGE
//   // ============================================================

//   Future<void> _pickImage(ImageSource source) async {
//     if (_isSubmitting) return;

//     try {
//       if (source == ImageSource.camera) {
//         final cameraStatus = await Permission.camera.request();
//         if (!cameraStatus.isGranted) {
//           if (cameraStatus.isPermanentlyDenied) {
//             _showMessage(
//               'Camera permission is permanently denied. Please enable it from app settings.',
//             );
//           } else {
//             _showMessage('Camera permission is required to take a photo.');
//           }
//           return;
//         }
//       }

//       final pickedFile = await ImagePicker().pickImage(
//         source: source,
//         imageQuality: 80,
//         maxWidth: 1280,
//         maxHeight: 1280,
//       );

//       if (pickedFile == null) return;
//       final selectedFile = File(pickedFile.path);
//       if (!await selectedFile.exists()) {
//         _showMessage('Unable to access the selected image.');
//         return;
//       }

//       if (!mounted) return;
//       setState(() => _image = selectedFile);
//     } catch (e) {
//       _showMessage(
//         source == ImageSource.camera
//             ? 'Unable to capture image: $e'
//             : 'Unable to select image from gallery: $e',
//       );
//     }
//   }

//   Future<void> _showImageSourceOptions() async {
//     if (_isSubmitting || !mounted) return;

//     await showModalBottomSheet<void>(
//       context: context,
//       backgroundColor: Colors.white,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
//       ),
//       builder: (sheetContext) => SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const Text(
//                 'Change Damage Image',
//                 style: TextStyle(
//                   color: AppTheme.textPrimary,
//                   fontSize: 20,
//                   fontWeight: FontWeight.w800,
//                 ),
//               ),
//               const SizedBox(height: 14),
//               ListTile(
//                 contentPadding: EdgeInsets.zero,
//                 leading: const CircleAvatar(
//                   backgroundColor: Color(0xFFE8F1FF),
//                   child: Icon(Icons.camera_alt_rounded, color: AppTheme.primary),
//                 ),
//                 title: const Text(
//                   'Take Photo',
//                   style: TextStyle(fontWeight: FontWeight.w700),
//                 ),
//                 onTap: () {
//                   Navigator.pop(sheetContext);
//                   _pickImage(ImageSource.camera);
//                 },
//               ),
//               ListTile(
//                 contentPadding: EdgeInsets.zero,
//                 leading: const CircleAvatar(
//                   backgroundColor: Color(0xFFE8F1FF),
//                   child: Icon(Icons.photo_library_rounded, color: AppTheme.primary),
//                 ),
//                 title: const Text(
//                   'Select From Gallery',
//                   style: TextStyle(fontWeight: FontWeight.w700),
//                 ),
//                 onTap: () {
//                   Navigator.pop(sheetContext);
//                   _pickImage(ImageSource.gallery);
//                 },
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   // ============================================================
//   // VALIDATION
//   // ============================================================

//   bool _validatePropertyStep() {
//     if (_useSavedProperty == null) {
//       _showMessage('Please select a reporting location.');
//       return false;
//     }
//     if (addressController.text.trim().isEmpty) {
//       _showMessage('Please enter the property address.');
//       return false;
//     }
//     if (selectedBuildingType == null) {
//       _showMessage('Please select building type.');
//       return false;
//     }
//     if (selectedLocationSensitivity == null) {
//       _showMessage('Please select location sensitivity.');
//       return false;
//     }
//     if (_latitude == null || _longitude == null) {
//       _showMessage(
//         'Current GPS location is required. Please enable GPS and try again.',
//       );
//       return false;
//     }
//     return true;
//   }

//   bool _validateDamageStep() {
//     if (selectedObservedCondition == null) {
//       _showMessage('Please select the observed condition.');
//       return false;
//     }
//     if (descriptionController.text.trim().length > 500) {
//       _showMessage('Damage description must be 500 characters or fewer.');
//       return false;
//     }
//     return true;
//   }

//   bool _validateImageStep() {
//     if (_image == null) {
//       _showMessage('Please add a damage image.');
//       return false;
//     }
//     return true;
//   }

//   bool _validateCompleteReport() =>
//       _validatePropertyStep() && _validateDamageStep() && _validateImageStep();

//   // ============================================================
//   // SUBMIT - ONLY CALLED FROM SCREEN 5
//   // ============================================================

//   Future<void> _submitReport() async {
//     if (!_validateCompleteReport() || _isSubmitting) return;

//     setState(() => _isSubmitting = true);
//     _showProcessingDialog();

//     try {
//       final String fullAddress = [
//         flatController.text.trim(),
//         addressController.text.trim(),
//       ].where((value) => value.isNotEmpty).join(', ');

//       // Existing backend contract is preserved exactly.
//       final Map<String, dynamic> data = await ApiService.submitReport(
//         imagePath: _image!.path,
//         address: fullAddress,
//         latitude: _latitude!,
//         longitude: _longitude!,
//         buildingType: selectedBuildingType!,
//         locationSensitivity: selectedLocationSensitivity!,
//         observedCondition: selectedObservedCondition!,
//         description: descriptionController.text.trim(),
//       );

//       debugPrint('REPORT RESPONSE: $data');
//       if (!mounted) return;

//       Navigator.of(context, rootNavigator: true).pop();

//       if (data['duplicate_detected'] == true) {
//         await _showDuplicateResult(data);
//         return;
//       }

//       final dynamic reportValue = data['report'];
//       if (reportValue is! Map) {
//         throw Exception('The server did not return the created report.');
//       }

//       final reportData = Map<String, dynamic>.from(reportValue);
//       if (!mounted) return;

//       Navigator.push(
//         context,
//         MaterialPageRoute(
//           builder: (context) => StatusScreen(reportData: reportData),
//         ),
//       );
//     } catch (e) {
//       if (!mounted) return;

//       // Close processing dialog if it is still visible.
//       if (Navigator.of(context, rootNavigator: true).canPop()) {
//         Navigator.of(context, rootNavigator: true).pop();
//       }

//       _showMessage(
//         'Unable to submit report.\n\n'
//         '${e.toString().replaceFirst('Exception: ', '')}',
//       );
//     } finally {
//       if (mounted) setState(() => _isSubmitting = false);
//     }
//   }

//   void _showProcessingDialog() {
//     showDialog<void>(
//       context: context,
//       barrierDismissible: false,
//       builder: (_) => PopScope(
//         canPop: false,
//         child: AlertDialog(
//           contentPadding: const EdgeInsets.all(24),
//           content: const Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               SizedBox(
//                 width: 46,
//                 height: 46,
//                 child: CircularProgressIndicator(strokeWidth: 4),
//               ),
//               SizedBox(height: 20),
//               Text(
//                 'Analyzing Damage...',
//                 style: TextStyle(
//                   color: AppTheme.textPrimary,
//                   fontSize: 19,
//                   fontWeight: FontWeight.w800,
//                 ),
//               ),
//               SizedBox(height: 7),
//               Text(
//                 'Please wait while your report is processed.',
//                 textAlign: TextAlign.center,
//                 style: TextStyle(color: AppTheme.textSecondary, fontSize: 12),
//               ),
//               SizedBox(height: 20),
//               _ProcessingRow(icon: Icons.cloud_upload_outlined, label: 'Image upload'),
//               _ProcessingRow(icon: Icons.psychology_alt_outlined, label: 'AI analysis'),
//               _ProcessingRow(icon: Icons.content_copy_outlined, label: 'Duplicate check'),
//               _ProcessingRow(icon: Icons.priority_high_rounded, label: 'Priority calculation'),
//               _ProcessingRow(icon: Icons.storage_outlined, label: 'Report storage'),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Future<void> _showDuplicateResult(Map<String, dynamic> data) async {
//     if (!mounted) return;

//     final String message = data['message']?.toString() ??
//         'Similar damage has already been reported.';
//     final bool canViewExistingReport =
//         data['can_view_existing_report'] == true;

//     Map<String, dynamic>? existingReport;
//     final dynamic reportValue = data['report'];
//     if (canViewExistingReport && reportValue is Map) {
//       existingReport = Map<String, dynamic>.from(reportValue);
//     }

//     final bool? viewExisting = await showDialog<bool>(
//       context: context,
//       barrierDismissible: false,
//       builder: (dialogContext) => AlertDialog(
//         icon: const Icon(
//           Icons.content_copy_rounded,
//           size: 34,
//           color: AppTheme.primary,
//         ),
//         title: const Text('Similar Damage Already Reported'),
//         content: Text(
//           canViewExistingReport
//               ? '$message\n\nNo duplicate report was created. The existing '
//                   'report frequency and priority have been updated.'
//               : '$message\n\nNo duplicate report was created. The matching '
//                   'report belongs to another user, so its private details are not shown.',
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.of(dialogContext).pop(false),
//             child: const Text('Back to Dashboard'),
//           ),
//           if (existingReport != null)
//             ElevatedButton(
//               onPressed: () => Navigator.of(dialogContext).pop(true),
//               child: const Text('View Existing Report'),
//             ),
//         ],
//       ),
//     );

//     if (!mounted) return;

//     if (viewExisting == true && existingReport != null) {
//       Navigator.push(
//         context,
//         MaterialPageRoute(
//           builder: (context) => StatusScreen(reportData: existingReport!),
//         ),
//       );
//       return;
//     }

//     Navigator.pushNamedAndRemoveUntil(
//       context,
//       '/user-home',
//       (route) => false,
//     );
//   }

//   // ============================================================
//   // ROOT UI
//   // ============================================================

//   @override
//   Widget build(BuildContext context) {
//     return PopScope(
//       canPop: _currentStep == 0 && !_isSubmitting,
//       onPopInvokedWithResult: (didPop, result) {
//         if (!didPop && !_isSubmitting && _currentStep > 0) {
//           _handleBack();
//         }
//       },
//       child: Scaffold(
//         appBar: AppBar(
//           leading: IconButton(
//             onPressed: _isSubmitting ? null : _handleBack,
//             icon: const Icon(Icons.arrow_back_rounded),
//           ),
//           title: Text(_stepTitles[_currentStep]),
//         ),
//         body: SafeArea(
//           top: false,
//           child: Column(
//             children: [
//               _buildProgressHeader(),
//               Expanded(
//                 child: AnimatedSwitcher(
//                   duration: const Duration(milliseconds: 220),
//                   child: SingleChildScrollView(
//                     key: ValueKey(_currentStep),
//                     padding: const EdgeInsets.fromLTRB(20, 22, 20, 32),
//                     child: _buildCurrentScreen(),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildProgressHeader() {
//     return Container(
//       color: Colors.white,
//       padding: const EdgeInsets.fromLTRB(20, 10, 20, 14),
//       child: Column(
//         children: [
//           Row(
//             children: List.generate(5, (index) {
//               final active = index <= _currentStep;
//               return Expanded(
//                 child: Container(
//                   height: 4,
//                   margin: EdgeInsets.only(right: index == 4 ? 0 : 6),
//                   decoration: BoxDecoration(
//                     color: active ? AppTheme.primary : AppTheme.border,
//                     borderRadius: BorderRadius.circular(20),
//                   ),
//                 ),
//               );
//             }),
//           ),
//           const SizedBox(height: 8),
//           Align(
//             alignment: Alignment.centerRight,
//             child: Text(
//               'Step ${_currentStep + 1} of 5',
//               style: const TextStyle(
//                 color: AppTheme.textSecondary,
//                 fontSize: 11,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildCurrentScreen() {
//     switch (_currentStep) {
//       case 0:
//         return _buildSelectLocationScreen();
//       case 1:
//         return _buildPropertyDetailsScreen();
//       case 2:
//         return _buildDamageDetailsScreen();
//       case 3:
//         return _buildDamageImageScreen();
//       case 4:
//         return _buildReviewScreen();
//       default:
//         return _buildSelectLocationScreen();
//     }
//   }

//   // ============================================================
//   // SCREEN 1
//   // ============================================================

//   Widget _buildSelectLocationScreen() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const _PageTitle(
//           icon: Icons.location_on_outlined,
//           title: 'Where are you reporting the damage?',
//           subtitle:
//               'Choose your saved property or report damage at a different location.',
//         ),
//         const SizedBox(height: 28),
//         _LargeOptionCard(
//           icon: Icons.home_work_outlined,
//           title: 'Use Saved Property',
//           subtitle: 'Use the property information already saved in your profile.',
//           loading: _isLoadingSavedProperty,
//           onTap: _selectSavedProperty,
//         ),
//         const SizedBox(height: 14),
//         _LargeOptionCard(
//           icon: Icons.add_location_alt_outlined,
//           title: 'Use Different Location',
//           subtitle: 'Enter property information for another building or location.',
//           loading: false,
//           onTap: _selectDifferentLocation,
//         ),
//         const SizedBox(height: 24),
//         const _InfoBox(
//           icon: Icons.my_location_rounded,
//           text:
//               'Fresh GPS coordinates are captured for every report, even when you use a saved property.',
//         ),
//       ],
//     );
//   }

//   // ============================================================
//   // SCREEN 2
//   // ============================================================

//   Widget _buildPropertyDetailsScreen() {
//     final saved = _useSavedProperty == true;

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         _PageTitle(
//           icon: saved ? Icons.home_outlined : Icons.apartment_outlined,
//           title: saved ? 'Your Saved Property' : 'Property Details',
//           subtitle: saved
//               ? 'Confirm your saved property information and current GPS.'
//               : 'Enter the details of the property where the damage was observed.',
//         ),
//         const SizedBox(height: 22),
//         if (saved) _buildSavedPropertyConfirmation() else _buildDifferentPropertyForm(),
//         const SizedBox(height: 24),
//         _buildLocationCard(),
//         const SizedBox(height: 26),
//         _PrimaryButton(
//           label: saved ? 'Use This Property' : 'Continue',
//           icon: Icons.arrow_forward_rounded,
//           onPressed: () {
//             if (_validatePropertyStep()) _goToStep(2);
//           },
//         ),
//       ],
//     );
//   }

//   Widget _buildSavedPropertyConfirmation() {
//     return _Card(
//       child: Column(
//         children: [
//           _ReviewLine(
//             label: 'Flat / Unit',
//             value: flatController.text.trim().isEmpty
//                 ? 'Not provided'
//                 : flatController.text.trim(),
//           ),
//           _divider(),
//           _ReviewLine(label: 'Address', value: addressController.text.trim()),
//           _divider(),
//           _ReviewLine(label: 'Building Type', value: selectedBuildingType ?? '-'),
//           _divider(),
//           _ReviewLine(
//             label: 'Sensitivity',
//             value: selectedLocationSensitivity ?? '-',
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildDifferentPropertyForm() {
//     return _Card(
//       child: Column(
//         children: [
//           TextField(
//             controller: flatController,
//             textInputAction: TextInputAction.next,
//             decoration: const InputDecoration(
//               labelText: 'Flat / Unit Number (optional)',
//               hintText: 'e.g. A-12',
//               prefixIcon: Icon(Icons.home_outlined),
//             ),
//           ),
//           const SizedBox(height: 14),
//           TextField(
//             controller: addressController,
//             minLines: 1,
//             maxLines: 2,
//             textInputAction: TextInputAction.next,
//             decoration: const InputDecoration(
//               labelText: 'Address',
//               hintText: 'Enter street / area address',
//               prefixIcon: Icon(Icons.signpost_outlined),
//             ),
//           ),
//           const SizedBox(height: 14),
//           DropdownButtonFormField<String>(
//             initialValue: selectedBuildingType,
//             isExpanded: true,
//             decoration: const InputDecoration(
//               labelText: 'Building Type',
//               prefixIcon: Icon(Icons.business_outlined),
//             ),
//             items: const [
//               DropdownMenuItem(value: 'Residential', child: Text('Residential')),
//               DropdownMenuItem(value: 'Commercial', child: Text('Commercial')),
//               DropdownMenuItem(
//                 value: 'Public Infrastructure',
//                 child: Text('Public Infrastructure'),
//               ),
//             ],
//             onChanged: (value) => setState(() => selectedBuildingType = value),
//           ),
//           const SizedBox(height: 14),
//           DropdownButtonFormField<String>(
//             initialValue: selectedLocationSensitivity,
//             isExpanded: true,
//             decoration: const InputDecoration(
//               labelText: 'Location Sensitivity',
//               prefixIcon: Icon(Icons.shield_outlined),
//             ),
//             items: const [
//               DropdownMenuItem(value: 'Low', child: Text('Low')),
//               DropdownMenuItem(value: 'Moderate', child: Text('Moderate')),
//               DropdownMenuItem(value: 'High', child: Text('High')),
//             ],
//             onChanged: (value) =>
//                 setState(() => selectedLocationSensitivity = value),
//           ),
//         ],
//       ),
//     );
//   }

//   // ============================================================
//   // SCREEN 3
//   // ============================================================

//   Widget _buildDamageDetailsScreen() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const _PageTitle(
//           icon: Icons.fact_check_outlined,
//           title: 'Damage Details',
//           subtitle:
//               'Provide your visual observation. This information supports priority calculation.',
//         ),
//         const SizedBox(height: 24),
//         const Text(
//           'Observed Condition',
//           style: TextStyle(
//             color: AppTheme.textPrimary,
//             fontSize: 15,
//             fontWeight: FontWeight.w800,
//           ),
//         ),
//         const SizedBox(height: 10),
//         for (final condition in ['Minor', 'Moderate', 'Major']) ...[
//           _ConditionOption(
//             title: condition,
//             selected: selectedObservedCondition == condition,
//             onTap: () => setState(() => selectedObservedCondition = condition),
//           ),
//           if (condition != 'Major') const SizedBox(height: 9),
//         ],
//         const SizedBox(height: 24),
//         const Text(
//           'Description',
//           style: TextStyle(
//             color: AppTheme.textPrimary,
//             fontSize: 15,
//             fontWeight: FontWeight.w800,
//           ),
//         ),
//         const SizedBox(height: 10),
//         TextField(
//           controller: descriptionController,
//           minLines: 4,
//           maxLines: 6,
//           maxLength: 500,
//           textCapitalization: TextCapitalization.sentences,
//           decoration: const InputDecoration(
//             hintText: 'Example: Wall crack near the bedroom window...',
//             alignLabelWithHint: true,
//           ),
//         ),
//         const SizedBox(height: 20),
//         _PrimaryButton(
//           label: 'Continue',
//           icon: Icons.arrow_forward_rounded,
//           onPressed: () {
//             if (_validateDamageStep()) _goToStep(3);
//           },
//         ),
//       ],
//     );
//   }

//   // ============================================================
//   // SCREEN 4
//   // ============================================================

//   Widget _buildDamageImageScreen() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const _PageTitle(
//           icon: Icons.camera_alt_outlined,
//           title: 'Add Damage Image',
//           subtitle: 'Use a clear image of the affected area for AI crack detection.',
//         ),
//         const SizedBox(height: 24),
//         if (_image == null)
//           _ImagePlaceholder(
//             onCamera: () => _pickImage(ImageSource.camera),
//             onGallery: () => _pickImage(ImageSource.gallery),
//           )
//         else ...[
//           ClipRRect(
//             borderRadius: BorderRadius.circular(18),
//             child: Image.file(
//               _image!,
//               width: double.infinity,
//               height: 300,
//               fit: BoxFit.cover,
//             ),
//           ),
//           const SizedBox(height: 14),
//           SizedBox(
//             width: double.infinity,
//             child: OutlinedButton.icon(
//               onPressed: _showImageSourceOptions,
//               icon: const Icon(Icons.refresh_rounded),
//               label: const Text('Retake / Change'),
//             ),
//           ),
//         ],
//         const SizedBox(height: 26),
//         _PrimaryButton(
//           label: 'Continue',
//           icon: Icons.arrow_forward_rounded,
//           onPressed: () {
//             if (_validateImageStep()) _goToStep(4);
//           },
//         ),
//       ],
//     );
//   }

//   // ============================================================
//   // SCREEN 5
//   // ============================================================

//   Widget _buildReviewScreen() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const _PageTitle(
//           icon: Icons.task_alt_rounded,
//           title: 'Review Damage Report',
//           subtitle: 'Check the information below before sending the report for analysis.',
//         ),
//         const SizedBox(height: 22),
//         const _ReviewSectionTitle(icon: Icons.home_work_outlined, title: 'PROPERTY'),
//         const SizedBox(height: 10),
//         _Card(
//           child: Column(
//             children: [
//               _ReviewLine(
//                 label: 'Flat / Unit',
//                 value: flatController.text.trim().isEmpty
//                     ? 'Not provided'
//                     : flatController.text.trim(),
//               ),
//               _divider(),
//               _ReviewLine(label: 'Address', value: addressController.text.trim()),
//               _divider(),
//               _ReviewLine(label: 'Building Type', value: selectedBuildingType ?? '-'),
//               _divider(),
//               _ReviewLine(label: 'Sensitivity', value: selectedLocationSensitivity ?? '-'),
//             ],
//           ),
//         ),
//         const SizedBox(height: 22),
//         const _ReviewSectionTitle(icon: Icons.my_location_rounded, title: 'LOCATION'),
//         const SizedBox(height: 10),
//         _Card(
//           child: _ReviewLine(
//             label: 'GPS',
//             value: _latitude != null && _longitude != null
//                 ? 'Captured ✓\n${_latitude!.toStringAsFixed(6)}, ${_longitude!.toStringAsFixed(6)}'
//                 : 'Not captured',
//           ),
//         ),
//         const SizedBox(height: 22),
//         const _ReviewSectionTitle(icon: Icons.warning_amber_rounded, title: 'DAMAGE'),
//         const SizedBox(height: 10),
//         _Card(
//           child: Column(
//             children: [
//               _ReviewLine(label: 'Condition', value: selectedObservedCondition ?? '-'),
//               _divider(),
//               _ReviewLine(
//                 label: 'Description',
//                 value: descriptionController.text.trim().isEmpty
//                     ? 'No description provided'
//                     : descriptionController.text.trim(),
//               ),
//             ],
//           ),
//         ),
//         const SizedBox(height: 22),
//         const _ReviewSectionTitle(icon: Icons.image_outlined, title: 'IMAGE'),
//         const SizedBox(height: 10),
//         if (_image != null)
//           ClipRRect(
//             borderRadius: BorderRadius.circular(18),
//             child: Image.file(
//               _image!,
//               width: double.infinity,
//               height: 220,
//               fit: BoxFit.cover,
//             ),
//           ),
//         const SizedBox(height: 26),
//         const _InfoBox(
//           icon: Icons.psychology_alt_outlined,
//           text:
//               'After submission, the backend performs AI crack classification, potential duplicate checking, priority calculation and report storage.',
//         ),
//         const SizedBox(height: 18),
//         _PrimaryButton(
//           label: 'Submit Report',
//           icon: Icons.send_rounded,
//           loading: _isSubmitting,
//           onPressed: _submitReport,
//         ),
//         const SizedBox(height: 12),
//         const Center(
//           child: Text(
//             'AI results support assessment and do not replace professional structural inspection.',
//             textAlign: TextAlign.center,
//             style: TextStyle(
//               color: AppTheme.textSecondary,
//               fontSize: 11,
//               height: 1.35,
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildLocationCard() {
//     if (_latitude != null && _longitude != null) {
//       return Container(
//         width: double.infinity,
//         padding: const EdgeInsets.all(16),
//         decoration: BoxDecoration(
//           color: AppTheme.success.withValues(alpha: 0.07),
//           borderRadius: BorderRadius.circular(16),
//           border: Border.all(color: AppTheme.success.withValues(alpha: 0.20)),
//         ),
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Icon(Icons.my_location_rounded, color: AppTheme.success, size: 25),
//             const SizedBox(width: 12),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     'Current GPS Location',
//                     style: TextStyle(
//                       color: AppTheme.textPrimary,
//                       fontWeight: FontWeight.w800,
//                     ),
//                   ),
//                   const SizedBox(height: 6),
//                   Text(
//                     'Latitude: ${_latitude!.toStringAsFixed(6)}',
//                     style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12),
//                   ),
//                   Text(
//                     'Longitude: ${_longitude!.toStringAsFixed(6)}',
//                     style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12),
//                   ),
//                   const SizedBox(height: 5),
//                   const Text(
//                     'Fresh location captured for this report.',
//                     style: TextStyle(
//                       color: AppTheme.success,
//                       fontSize: 11,
//                       fontWeight: FontWeight.w700,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             IconButton(
//               tooltip: 'Refresh GPS',
//               onPressed: _isFetchingLocation ? null : _getLocation,
//               icon: const Icon(Icons.refresh_rounded),
//             ),
//           ],
//         ),
//       );
//     }

//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: AppTheme.warning.withValues(alpha: 0.07),
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(color: AppTheme.warning.withValues(alpha: 0.20)),
//       ),
//       child: Row(
//         children: [
//           if (_isFetchingLocation)
//             const SizedBox(
//               width: 24,
//               height: 24,
//               child: CircularProgressIndicator(strokeWidth: 2.5),
//             )
//           else
//             const Icon(Icons.location_off_outlined, color: AppTheme.warning),
//           const SizedBox(width: 12),
//           Expanded(
//             child: Text(
//               _isFetchingLocation
//                   ? 'Capturing current GPS location...'
//                   : 'Current GPS location is required.',
//               style: const TextStyle(
//                 color: AppTheme.textPrimary,
//                 fontSize: 12,
//                 fontWeight: FontWeight.w700,
//               ),
//             ),
//           ),
//           if (!_isFetchingLocation)
//             TextButton(onPressed: _getLocation, child: const Text('Retry')),
//         ],
//       ),
//     );
//   }

//   Widget _divider() => const Padding(
//         padding: EdgeInsets.symmetric(vertical: 11),
//         child: Divider(height: 1),
//       );
// }

// // ============================================================
// // REUSABLE UI
// // ============================================================

// class _PageTitle extends StatelessWidget {
//   final IconData icon;
//   final String title;
//   final String subtitle;

//   const _PageTitle({required this.icon, required this.title, required this.subtitle});

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Container(
//           width: 50,
//           height: 50,
//           decoration: BoxDecoration(
//             color: AppTheme.primary.withValues(alpha: 0.08),
//             borderRadius: BorderRadius.circular(15),
//           ),
//           child: Icon(icon, color: AppTheme.primary, size: 25),
//         ),
//         const SizedBox(width: 14),
//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 title,
//                 style: const TextStyle(
//                   color: AppTheme.textPrimary,
//                   fontSize: 20,
//                   fontWeight: FontWeight.w800,
//                 ),
//               ),
//               const SizedBox(height: 5),
//               Text(
//                 subtitle,
//                 style: const TextStyle(
//                   color: AppTheme.textSecondary,
//                   fontSize: 12,
//                   height: 1.45,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }

// class _LargeOptionCard extends StatelessWidget {
//   final IconData icon;
//   final String title;
//   final String subtitle;
//   final bool loading;
//   final VoidCallback onTap;

//   const _LargeOptionCard({
//     required this.icon,
//     required this.title,
//     required this.subtitle,
//     required this.loading,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Material(
//       color: Colors.transparent,
//       child: InkWell(
//         onTap: loading ? null : onTap,
//         borderRadius: BorderRadius.circular(20),
//         child: Ink(
//           width: double.infinity,
//           padding: const EdgeInsets.all(20),
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(20),
//             border: Border.all(color: AppTheme.border),
//           ),
//           child: Row(
//             children: [
//               Container(
//                 width: 56,
//                 height: 56,
//                 decoration: BoxDecoration(
//                   color: AppTheme.primary.withValues(alpha: 0.08),
//                   borderRadius: BorderRadius.circular(16),
//                 ),
//                 child: loading
//                     ? const Padding(
//                         padding: EdgeInsets.all(16),
//                         child: CircularProgressIndicator(strokeWidth: 2.5),
//                       )
//                     : Icon(icon, color: AppTheme.primary, size: 28),
//               ),
//               const SizedBox(width: 15),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       title,
//                       style: const TextStyle(
//                         color: AppTheme.textPrimary,
//                         fontSize: 15,
//                         fontWeight: FontWeight.w800,
//                       ),
//                     ),
//                     const SizedBox(height: 5),
//                     Text(
//                       subtitle,
//                       style: const TextStyle(
//                         color: AppTheme.textSecondary,
//                         fontSize: 11,
//                         height: 1.4,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               const Icon(Icons.chevron_right_rounded, color: AppTheme.textSecondary),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// class _Card extends StatelessWidget {
//   final Widget child;
//   const _Card({required this.child});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(18),
//         border: Border.all(color: AppTheme.border),
//       ),
//       child: child,
//     );
//   }
// }

// class _ConditionOption extends StatelessWidget {
//   final String title;
//   final bool selected;
//   final VoidCallback onTap;

//   const _ConditionOption({required this.title, required this.selected, required this.onTap});

//   @override
//   Widget build(BuildContext context) {
//     return Material(
//       color: Colors.transparent,
//       child: InkWell(
//         onTap: onTap,
//         borderRadius: BorderRadius.circular(14),
//         child: Ink(
//           padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 14),
//           decoration: BoxDecoration(
//             color: selected ? AppTheme.primary.withValues(alpha: 0.06) : Colors.white,
//             borderRadius: BorderRadius.circular(14),
//             border: Border.all(
//               color: selected ? AppTheme.primary : AppTheme.border,
//               width: selected ? 1.5 : 1,
//             ),
//           ),
//           child: Row(
//             children: [
//               Icon(
//                 selected
//                     ? Icons.radio_button_checked_rounded
//                     : Icons.radio_button_off_rounded,
//                 color: selected ? AppTheme.primary : AppTheme.textSecondary,
//               ),
//               const SizedBox(width: 11),
//               Text(
//                 title,
//                 style: TextStyle(
//                   color: AppTheme.textPrimary,
//                   fontSize: 14,
//                   fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// class _ImagePlaceholder extends StatelessWidget {
//   final VoidCallback onCamera;
//   final VoidCallback onGallery;

//   const _ImagePlaceholder({required this.onCamera, required this.onGallery});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.fromLTRB(20, 34, 20, 28),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(color: AppTheme.border),
//       ),
//       child: Column(
//         children: [
//           Container(
//             width: 82,
//             height: 82,
//             decoration: BoxDecoration(
//               color: AppTheme.primary.withValues(alpha: 0.07),
//               borderRadius: BorderRadius.circular(22),
//             ),
//             child: const Icon(
//               Icons.add_a_photo_outlined,
//               color: AppTheme.primary,
//               size: 38,
//             ),
//           ),
//           const SizedBox(height: 18),
//           const Text(
//             'Capture the damaged area clearly',
//             textAlign: TextAlign.center,
//             style: TextStyle(
//               color: AppTheme.textPrimary,
//               fontSize: 15,
//               fontWeight: FontWeight.w800,
//             ),
//           ),
//           const SizedBox(height: 18),
//           SizedBox(
//             width: double.infinity,
//             height: 50,
//             child: ElevatedButton.icon(
//               onPressed: onCamera,
//               icon: const Icon(Icons.camera_alt_rounded),
//               label: const Text('Take Photo'),
//             ),
//           ),
//           const Padding(
//             padding: EdgeInsets.symmetric(vertical: 13),
//             child: Text(
//               'OR',
//               style: TextStyle(
//                 color: AppTheme.textSecondary,
//                 fontSize: 11,
//                 fontWeight: FontWeight.w800,
//               ),
//             ),
//           ),
//           SizedBox(
//             width: double.infinity,
//             height: 50,
//             child: OutlinedButton.icon(
//               onPressed: onGallery,
//               icon: const Icon(Icons.photo_library_outlined),
//               label: const Text('Select From Gallery'),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _PrimaryButton extends StatelessWidget {
//   final String label;
//   final IconData icon;
//   final VoidCallback onPressed;
//   final bool loading;

//   const _PrimaryButton({
//     required this.label,
//     required this.icon,
//     required this.onPressed,
//     this.loading = false,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       width: double.infinity,
//       height: 56,
//       child: ElevatedButton(
//         onPressed: loading ? null : onPressed,
//         child: loading
//             ? const SizedBox(
//                 width: 22,
//                 height: 22,
//                 child: CircularProgressIndicator(strokeWidth: 2.4, color: Colors.white),
//               )
//             : Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Text(label),
//                   const SizedBox(width: 9),
//                   Icon(icon, size: 20),
//                 ],
//               ),
//       ),
//     );
//   }
// }

// class _InfoBox extends StatelessWidget {
//   final IconData icon;
//   final String text;

//   const _InfoBox({required this.icon, required this.text});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         color: AppTheme.accent.withValues(alpha: 0.06),
//         borderRadius: BorderRadius.circular(14),
//       ),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Icon(icon, color: AppTheme.accent, size: 19),
//           const SizedBox(width: 10),
//           Expanded(
//             child: Text(
//               text,
//               style: const TextStyle(
//                 color: AppTheme.textSecondary,
//                 fontSize: 11,
//                 height: 1.4,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _ReviewSectionTitle extends StatelessWidget {
//   final IconData icon;
//   final String title;

//   const _ReviewSectionTitle({required this.icon, required this.title});

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         Icon(icon, color: AppTheme.primary, size: 19),
//         const SizedBox(width: 8),
//         Text(
//           title,
//           style: const TextStyle(
//             color: AppTheme.textPrimary,
//             fontSize: 12,
//             fontWeight: FontWeight.w800,
//             letterSpacing: 0.6,
//           ),
//         ),
//       ],
//     );
//   }
// }

// class _ReviewLine extends StatelessWidget {
//   final String label;
//   final String value;

//   const _ReviewLine({required this.label, required this.value});

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         SizedBox(
//           width: 112,
//           child: Text(
//             label,
//             style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12),
//           ),
//         ),
//         Expanded(
//           child: Text(
//             value,
//             style: const TextStyle(
//               color: AppTheme.textPrimary,
//               fontSize: 12,
//               fontWeight: FontWeight.w700,
//               height: 1.4,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }

// class _ProcessingRow extends StatelessWidget {
//   final IconData icon;
//   final String label;

//   const _ProcessingRow({required this.icon, required this.label});

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 5),
//       child: Row(
//         children: [
//           Icon(icon, color: AppTheme.primary, size: 18),
//           const SizedBox(width: 10),
//           Expanded(
//             child: Text(
//               label,
//               style: const TextStyle(
//                 color: AppTheme.textPrimary,
//                 fontSize: 12,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//           ),
//           const SizedBox(
//             width: 15,
//             height: 15,
//             child: CircularProgressIndicator(strokeWidth: 2),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

import '../services/api_service.dart';
import '../services/session_service.dart';
import 'status_screen.dart';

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

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  int _currentStep = 0;

  File? _image;
  double? _latitude;
  double? _longitude;

  bool _isSubmitting = false;
  bool _isFetchingLocation = false;
  bool _isLoadingSavedProperty = false;

  bool? _useSavedProperty;

  String? selectedBuildingType;
  String? selectedLocationSensitivity;
  String? selectedObservedCondition;

  final TextEditingController flatController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  static const List<String> _stepTitles = [
    'Select Location',
    'Property Details',
    'Damage Details',
    'Damage Image',
    'Review & Submit',
  ];

  @override
  void initState() {
    super.initState();
    // Fresh GPS is captured for every report, including saved properties.
    _getLocation();
  }

  @override
  void dispose() {
    flatController.dispose();
    addressController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  void _showMessage(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  void _goToStep(int step) {
    if (!mounted) return;
    setState(() => _currentStep = step.clamp(0, 4));
  }

  void _handleBack() {
    if (_isSubmitting) return;
    if (_currentStep > 0) {
      _goToStep(_currentStep - 1);
    } else {
      Navigator.pop(context);
    }
  }

  // ============================================================
  // SCREEN 1 - LOCATION OPTION
  // ============================================================

  Future<void> _selectSavedProperty() async {
    if (_isSubmitting || _isLoadingSavedProperty) return;

    setState(() => _isLoadingSavedProperty = true);

    try {
      final results = await Future.wait<String?>([
        SessionService.getFlatNumber(),
        SessionService.getAddress(),
        SessionService.getBuildingType(),
        SessionService.getLocationSensitivity(),
      ]);

      final flatNumber = results[0]?.trim() ?? '';
      final address = results[1]?.trim() ?? '';
      final buildingType = results[2]?.trim() ?? '';
      final sensitivity = results[3]?.trim() ?? '';

      // Flat/unit is optional. The remaining property information is required.
      if (address.isEmpty || buildingType.isEmpty || sensitivity.isEmpty) {
        _showMessage(
          'Saved property information is incomplete. Please use Different Location.',
        );
        return;
      }

      const validBuildingTypes = {
        'Residential',
        'Commercial',
        'Public Infrastructure',
      };
      const validSensitivityValues = {'Low', 'Moderate', 'High'};

      if (!validBuildingTypes.contains(buildingType) ||
          !validSensitivityValues.contains(sensitivity)) {
        _showMessage(
          'Saved property information is invalid. Please use Different Location.',
        );
        return;
      }

      if (!mounted) return;
      setState(() {
        _useSavedProperty = true;
        flatController.text = flatNumber;
        addressController.text = address;
        selectedBuildingType = buildingType;
        selectedLocationSensitivity = sensitivity;
        _currentStep = 1;
      });
    } catch (e) {
      _showMessage('Unable to load saved property information: $e');
    } finally {
      if (mounted) setState(() => _isLoadingSavedProperty = false);
    }
  }

  void _selectDifferentLocation() {
    if (_isSubmitting || _isLoadingSavedProperty) return;

    setState(() {
      _useSavedProperty = false;
      flatController.clear();
      addressController.clear();
      selectedBuildingType = null;
      selectedLocationSensitivity = null;
      _currentStep = 1;
    });
  }

  // ============================================================
  // GPS
  // ============================================================

  Future<void> _getLocation() async {
    if (_isFetchingLocation) return;

    if (mounted) setState(() => _isFetchingLocation = true);

    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        _showMessage(
          'Location services are disabled. Please enable GPS and try again.',
        );
        return;
      }

      final locationStatus = await Permission.location.request();
      if (!locationStatus.isGranted) {
        if (locationStatus.isPermanentlyDenied) {
          _showMessage(
            'Location permission is permanently denied. Please enable it from app settings.',
          );
        } else {
          _showMessage('Location permission is required.');
        }
        return;
      }

      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      if (!mounted) return;
      setState(() {
        _latitude = position.latitude;
        _longitude = position.longitude;
      });
    } catch (e) {
      _showMessage('Unable to get location: $e');
    } finally {
      if (mounted) setState(() => _isFetchingLocation = false);
    }
  }

  // ============================================================
  // IMAGE
  // ============================================================

  Future<void> _pickImage(ImageSource source) async {
    if (_isSubmitting) return;

    try {
      if (source == ImageSource.camera) {
        final cameraStatus = await Permission.camera.request();
        if (!cameraStatus.isGranted) {
          if (cameraStatus.isPermanentlyDenied) {
            _showMessage(
              'Camera permission is permanently denied. Please enable it from app settings.',
            );
          } else {
            _showMessage('Camera permission is required to take a photo.');
          }
          return;
        }
      }

      final pickedFile = await ImagePicker().pickImage(
        source: source,
        imageQuality: 80,
        maxWidth: 1280,
        maxHeight: 1280,
      );

      if (pickedFile == null) return;
      final selectedFile = File(pickedFile.path);
      if (!await selectedFile.exists()) {
        _showMessage('Unable to access the selected image.');
        return;
      }

      if (!mounted) return;
      setState(() => _image = selectedFile);
    } catch (e) {
      _showMessage(
        source == ImageSource.camera
            ? 'Unable to capture image: $e'
            : 'Unable to select image from gallery: $e',
      );
    }
  }

  Future<void> _showImageSourceOptions() async {
    if (_isSubmitting || !mounted) return;

    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Change Damage Image',
                style: TextStyle(
                  color: _Ui.dark,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 14),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const CircleAvatar(
                  backgroundColor: Color(0xFFE8F1FF),
                  child: Icon(Icons.camera_alt_rounded, color: _Ui.navy),
                ),
                title: const Text(
                  'Take Photo',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                onTap: () {
                  Navigator.pop(sheetContext);
                  _pickImage(ImageSource.camera);
                },
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const CircleAvatar(
                  backgroundColor: Color(0xFFE8F1FF),
                  child: Icon(Icons.photo_library_rounded, color: _Ui.navy),
                ),
                title: const Text(
                  'Select From Gallery',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                onTap: () {
                  Navigator.pop(sheetContext);
                  _pickImage(ImageSource.gallery);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ============================================================
  // VALIDATION
  // ============================================================

  bool _validatePropertyStep() {
    if (_useSavedProperty == null) {
      _showMessage('Please select a reporting location.');
      return false;
    }
    if (addressController.text.trim().isEmpty) {
      _showMessage('Please enter the property address.');
      return false;
    }
    if (selectedBuildingType == null) {
      _showMessage('Please select building type.');
      return false;
    }
    if (selectedLocationSensitivity == null) {
      _showMessage('Please select location sensitivity.');
      return false;
    }
    if (_latitude == null || _longitude == null) {
      _showMessage(
        'Current GPS location is required. Please enable GPS and try again.',
      );
      return false;
    }
    return true;
  }

  bool _validateDamageStep() {
    if (selectedObservedCondition == null) {
      _showMessage('Please select the observed condition.');
      return false;
    }
    if (descriptionController.text.trim().length > 500) {
      _showMessage('Damage description must be 500 characters or fewer.');
      return false;
    }
    return true;
  }

  bool _validateImageStep() {
    if (_image == null) {
      _showMessage('Please add a damage image.');
      return false;
    }
    return true;
  }

  bool _validateCompleteReport() =>
      _validatePropertyStep() && _validateDamageStep() && _validateImageStep();

  // ============================================================
  // SUBMIT - ONLY CALLED FROM SCREEN 5
  // ============================================================

  Future<void> _submitReport() async {
    if (!_validateCompleteReport() || _isSubmitting) return;

    setState(() => _isSubmitting = true);
    _showProcessingDialog();

    try {
      final String fullAddress = [
        flatController.text.trim(),
        addressController.text.trim(),
      ].where((value) => value.isNotEmpty).join(', ');

      // Existing backend contract is preserved exactly.
      final Map<String, dynamic> data = await ApiService.submitReport(
        imagePath: _image!.path,
        address: fullAddress,
        latitude: _latitude!,
        longitude: _longitude!,
        buildingType: selectedBuildingType!,
        locationSensitivity: selectedLocationSensitivity!,
        observedCondition: selectedObservedCondition!,
        description: descriptionController.text.trim(),
      );

      debugPrint('REPORT RESPONSE: $data');
      if (!mounted) return;

      Navigator.of(context, rootNavigator: true).pop();

      if (data['duplicate_detected'] == true) {
        await _showDuplicateResult(data);
        return;
      }

      final dynamic reportValue = data['report'];
      if (reportValue is! Map) {
        throw Exception('The server did not return the created report.');
      }

      final reportData = Map<String, dynamic>.from(reportValue);
      if (!mounted) return;

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => StatusScreen(reportData: reportData),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      // Close processing dialog if it is still visible.
      if (Navigator.of(context, rootNavigator: true).canPop()) {
        Navigator.of(context, rootNavigator: true).pop();
      }

      _showMessage(
        'Unable to submit report.\n\n'
        '${e.toString().replaceFirst('Exception: ', '')}',
      );
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  void _showProcessingDialog() {
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => PopScope(
        canPop: false,
        child: AlertDialog(
          contentPadding: const EdgeInsets.all(24),
          content: const Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 46,
                height: 46,
                child: CircularProgressIndicator(strokeWidth: 4),
              ),
              SizedBox(height: 20),
              Text(
                'Analyzing Damage...',
                style: TextStyle(
                  color: _Ui.dark,
                  fontSize: 19,
                  fontWeight: FontWeight.w800,
                ),
              ),
              SizedBox(height: 7),
              Text(
                'Please wait while your report is processed.',
                textAlign: TextAlign.center,
                style: TextStyle(color: _Ui.muted, fontSize: 12),
              ),
              SizedBox(height: 20),
              _ProcessingRow(icon: Icons.cloud_upload_outlined, label: 'Image upload'),
              _ProcessingRow(icon: Icons.psychology_alt_outlined, label: 'AI analysis'),
              _ProcessingRow(icon: Icons.content_copy_outlined, label: 'Duplicate check'),
              _ProcessingRow(icon: Icons.priority_high_rounded, label: 'Priority calculation'),
              _ProcessingRow(icon: Icons.storage_outlined, label: 'Report storage'),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _showDuplicateResult(Map<String, dynamic> data) async {
    if (!mounted) return;

    final String message = data['message']?.toString() ??
        'Similar damage has already been reported.';
    final bool canViewExistingReport =
        data['can_view_existing_report'] == true;

    Map<String, dynamic>? existingReport;
    final dynamic reportValue = data['report'];
    if (canViewExistingReport && reportValue is Map) {
      existingReport = Map<String, dynamic>.from(reportValue);
    }

    final bool? viewExisting = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        icon: const Icon(
          Icons.content_copy_rounded,
          size: 34,
          color: _Ui.navy,
        ),
        title: const Text('Similar Damage Already Reported'),
        content: Text(
          canViewExistingReport
              ? '$message\n\nNo duplicate report was created. The existing '
                  'report frequency and priority have been updated.'
              : '$message\n\nNo duplicate report was created. The matching '
                  'report belongs to another user, so its private details are not shown.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Back to Dashboard'),
          ),
          if (existingReport != null)
            ElevatedButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: const Text('View Existing Report'),
            ),
        ],
      ),
    );

    if (!mounted) return;

    if (viewExisting == true && existingReport != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => StatusScreen(reportData: existingReport!),
        ),
      );
      return;
    }

    Navigator.pushNamedAndRemoveUntil(
      context,
      '/user-home',
      (route) => false,
    );
  }

  // ============================================================
  // ROOT UI
  // ============================================================

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: _currentStep == 0 && !_isSubmitting,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop && !_isSubmitting && _currentStep > 0) {
          _handleBack();
        }
      },
      child: Scaffold(
        backgroundColor: _Ui.background,
        appBar: AppBar(
          elevation: 0,
          scrolledUnderElevation: 0,
          backgroundColor: _Ui.background,
          foregroundColor: _Ui.navy,
          leading: Padding(
            padding: const EdgeInsets.only(left: 8),
            child: IconButton(
              onPressed: _isSubmitting ? null : _handleBack,
              icon: const Icon(Icons.arrow_back_rounded),
            ),
          ),
          titleSpacing: 8,
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'NEW DAMAGE REPORT',
                style: TextStyle(
                  color: _Ui.navy,
                  fontSize: 15,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.6,
                ),
              ),
              const SizedBox(height: 1),
              Text(
                _stepTitles[_currentStep],
                style: const TextStyle(
                  color: _Ui.muted,
                  fontSize: 10.5,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 14),
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: _Ui.teal.withValues(alpha: 0.10),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '${_currentStep + 1}/5',
                    style: const TextStyle(
                      color: _Ui.teal,
                      fontSize: 11,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        body: SafeArea(
          top: false,
          child: Column(
            children: [
              _buildProgressHeader(),
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 220),
                  child: SingleChildScrollView(
                    key: ValueKey(_currentStep),
                    padding: const EdgeInsets.fromLTRB(20, 22, 20, 32),
                    child: _buildCurrentScreen(),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProgressHeader() {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 6, 16, 0),
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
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
        children: [
          Row(
            children: List.generate(5, (index) {
              final completed = index < _currentStep;
              final current = index == _currentStep;
              return Expanded(
                child: Container(
                  height: 6,
                  margin: EdgeInsets.only(right: index == 4 ? 0 : 6),
                  decoration: BoxDecoration(
                    gradient: completed || current
                        ? const LinearGradient(colors: [_Ui.navyLight, _Ui.teal])
                        : null,
                    color: completed || current ? null : _Ui.border,
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [_Ui.navyLight, _Ui.teal]),
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Center(
                  child: Text(
                    '${_currentStep + 1}',
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  _stepTitles[_currentStep],
                  style: const TextStyle(
                    color: _Ui.dark,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const Text(
                '5 STEPS',
                style: TextStyle(
                  color: _Ui.muted,
                  fontSize: 9.5,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.8,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCurrentScreen() {
    switch (_currentStep) {
      case 0:
        return _buildSelectLocationScreen();
      case 1:
        return _buildPropertyDetailsScreen();
      case 2:
        return _buildDamageDetailsScreen();
      case 3:
        return _buildDamageImageScreen();
      case 4:
        return _buildReviewScreen();
      default:
        return _buildSelectLocationScreen();
    }
  }

  // ============================================================
  // SCREEN 1
  // ============================================================

  Widget _buildSelectLocationScreen() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _PageTitle(
          icon: Icons.location_on_outlined,
          title: 'Where are you reporting the damage?',
          subtitle:
              'Choose your saved property or report damage at a different location.',
        ),
        const SizedBox(height: 28),
        _LargeOptionCard(
          icon: Icons.home_work_outlined,
          title: 'Use Saved Property',
          subtitle: 'Use the property information already saved in your profile.',
          loading: _isLoadingSavedProperty,
          onTap: _selectSavedProperty,
        ),
        const SizedBox(height: 14),
        _LargeOptionCard(
          icon: Icons.add_location_alt_outlined,
          title: 'Use Different Location',
          subtitle: 'Enter property information for another building or location.',
          loading: false,
          onTap: _selectDifferentLocation,
        ),
        const SizedBox(height: 24),
        const _InfoBox(
          icon: Icons.my_location_rounded,
          text:
              'Fresh GPS coordinates are captured for every report, even when you use a saved property.',
        ),
      ],
    );
  }

  // ============================================================
  // SCREEN 2
  // ============================================================

  Widget _buildPropertyDetailsScreen() {
    final saved = _useSavedProperty == true;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _PageTitle(
          icon: saved ? Icons.home_outlined : Icons.apartment_outlined,
          title: saved ? 'Your Saved Property' : 'Property Details',
          subtitle: saved
              ? 'Confirm your saved property information and current GPS.'
              : 'Enter the details of the property where the damage was observed.',
        ),
        const SizedBox(height: 22),
        if (saved) _buildSavedPropertyConfirmation() else _buildDifferentPropertyForm(),
        const SizedBox(height: 24),
        _buildLocationCard(),
        const SizedBox(height: 26),
        _PrimaryButton(
          label: saved ? 'Use This Property' : 'Continue',
          icon: Icons.arrow_forward_rounded,
          onPressed: () {
            if (_validatePropertyStep()) _goToStep(2);
          },
        ),
      ],
    );
  }

  Widget _buildSavedPropertyConfirmation() {
    return _Card(
      child: Column(
        children: [
          _ReviewLine(
            label: 'Flat / Unit',
            value: flatController.text.trim().isEmpty
                ? 'Not provided'
                : flatController.text.trim(),
          ),
          _divider(),
          _ReviewLine(label: 'Address', value: addressController.text.trim()),
          _divider(),
          _ReviewLine(label: 'Building Type', value: selectedBuildingType ?? '-'),
          _divider(),
          _ReviewLine(
            label: 'Sensitivity',
            value: selectedLocationSensitivity ?? '-',
          ),
        ],
      ),
    );
  }

  Widget _buildDifferentPropertyForm() {
    return _Card(
      child: Column(
        children: [
          TextField(
            controller: flatController,
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(
              labelText: 'Flat / Unit Number (optional)',
              hintText: 'e.g. A-12',
              prefixIcon: Icon(Icons.home_outlined),
            ),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: addressController,
            minLines: 1,
            maxLines: 2,
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(
              labelText: 'Address',
              hintText: 'Enter street / area address',
              prefixIcon: Icon(Icons.signpost_outlined),
            ),
          ),
          const SizedBox(height: 14),
          DropdownButtonFormField<String>(
            initialValue: selectedBuildingType,
            isExpanded: true,
            decoration: const InputDecoration(
              labelText: 'Building Type',
              prefixIcon: Icon(Icons.business_outlined),
            ),
            items: const [
              DropdownMenuItem(value: 'Residential', child: Text('Residential')),
              DropdownMenuItem(value: 'Commercial', child: Text('Commercial')),
              DropdownMenuItem(
                value: 'Public Infrastructure',
                child: Text('Public Infrastructure'),
              ),
            ],
            onChanged: (value) => setState(() => selectedBuildingType = value),
          ),
          const SizedBox(height: 14),
          DropdownButtonFormField<String>(
            initialValue: selectedLocationSensitivity,
            isExpanded: true,
            decoration: const InputDecoration(
              labelText: 'Location Sensitivity',
              prefixIcon: Icon(Icons.shield_outlined),
            ),
            items: const [
              DropdownMenuItem(value: 'Low', child: Text('Low')),
              DropdownMenuItem(value: 'Moderate', child: Text('Moderate')),
              DropdownMenuItem(value: 'High', child: Text('High')),
            ],
            onChanged: (value) =>
                setState(() => selectedLocationSensitivity = value),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // SCREEN 3
  // ============================================================

  Widget _buildDamageDetailsScreen() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _PageTitle(
          icon: Icons.fact_check_outlined,
          title: 'Damage Details',
          subtitle:
              'Provide your visual observation. This information supports priority calculation.',
        ),
        const SizedBox(height: 24),
        const Text(
          'Observed Condition',
          style: TextStyle(
            color: _Ui.dark,
            fontSize: 15,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 10),
        for (final condition in ['Minor', 'Moderate', 'Major']) ...[
          _ConditionOption(
            title: condition,
            selected: selectedObservedCondition == condition,
            onTap: () => setState(() => selectedObservedCondition = condition),
          ),
          if (condition != 'Major') const SizedBox(height: 9),
        ],
        const SizedBox(height: 24),
        const Text(
          'Description',
          style: TextStyle(
            color: _Ui.dark,
            fontSize: 15,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: descriptionController,
          minLines: 4,
          maxLines: 6,
          maxLength: 500,
          textCapitalization: TextCapitalization.sentences,
          decoration: const InputDecoration(
            hintText: 'Example: Wall crack near the bedroom window...',
            alignLabelWithHint: true,
          ),
        ),
        const SizedBox(height: 20),
        _PrimaryButton(
          label: 'Continue',
          icon: Icons.arrow_forward_rounded,
          onPressed: () {
            if (_validateDamageStep()) _goToStep(3);
          },
        ),
      ],
    );
  }

  // ============================================================
  // SCREEN 4
  // ============================================================

  Widget _buildDamageImageScreen() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _PageTitle(
          icon: Icons.camera_alt_outlined,
          title: 'Add Damage Image',
          subtitle: 'Use a clear image of the affected area for AI crack detection.',
        ),
        const SizedBox(height: 24),
        if (_image == null)
          _ImagePlaceholder(
            onCamera: () => _pickImage(ImageSource.camera),
            onGallery: () => _pickImage(ImageSource.gallery),
          )
        else ...[
          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: Image.file(
              _image!,
              width: double.infinity,
              height: 300,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: _showImageSourceOptions,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Retake / Change'),
            ),
          ),
        ],
        const SizedBox(height: 26),
        _PrimaryButton(
          label: 'Continue',
          icon: Icons.arrow_forward_rounded,
          onPressed: () {
            if (_validateImageStep()) _goToStep(4);
          },
        ),
      ],
    );
  }

  // ============================================================
  // SCREEN 5
  // ============================================================

  Widget _buildReviewScreen() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _PageTitle(
          icon: Icons.task_alt_rounded,
          title: 'Review Damage Report',
          subtitle: 'Check the information below before sending the report for analysis.',
        ),
        const SizedBox(height: 22),
        const _ReviewSectionTitle(icon: Icons.home_work_outlined, title: 'PROPERTY'),
        const SizedBox(height: 10),
        _Card(
          child: Column(
            children: [
              _ReviewLine(
                label: 'Flat / Unit',
                value: flatController.text.trim().isEmpty
                    ? 'Not provided'
                    : flatController.text.trim(),
              ),
              _divider(),
              _ReviewLine(label: 'Address', value: addressController.text.trim()),
              _divider(),
              _ReviewLine(label: 'Building Type', value: selectedBuildingType ?? '-'),
              _divider(),
              _ReviewLine(label: 'Sensitivity', value: selectedLocationSensitivity ?? '-'),
            ],
          ),
        ),
        const SizedBox(height: 22),
        const _ReviewSectionTitle(icon: Icons.my_location_rounded, title: 'LOCATION'),
        const SizedBox(height: 10),
        _Card(
          child: _ReviewLine(
            label: 'GPS',
            value: _latitude != null && _longitude != null
                ? 'Captured ✓\n${_latitude!.toStringAsFixed(6)}, ${_longitude!.toStringAsFixed(6)}'
                : 'Not captured',
          ),
        ),
        const SizedBox(height: 22),
        const _ReviewSectionTitle(icon: Icons.warning_amber_rounded, title: 'DAMAGE'),
        const SizedBox(height: 10),
        _Card(
          child: Column(
            children: [
              _ReviewLine(label: 'Condition', value: selectedObservedCondition ?? '-'),
              _divider(),
              _ReviewLine(
                label: 'Description',
                value: descriptionController.text.trim().isEmpty
                    ? 'No description provided'
                    : descriptionController.text.trim(),
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        const _ReviewSectionTitle(icon: Icons.image_outlined, title: 'IMAGE'),
        const SizedBox(height: 10),
        if (_image != null)
          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: Image.file(
              _image!,
              width: double.infinity,
              height: 220,
              fit: BoxFit.cover,
            ),
          ),
        const SizedBox(height: 26),
        const _InfoBox(
          icon: Icons.psychology_alt_outlined,
          text:
              'After submission, the backend performs AI crack classification, potential duplicate checking, priority calculation and report storage.',
        ),
        const SizedBox(height: 18),
        _PrimaryButton(
          label: 'Submit Report',
          icon: Icons.send_rounded,
          loading: _isSubmitting,
          onPressed: _submitReport,
        ),
        const SizedBox(height: 12),
        const Center(
          child: Text(
            'AI results support assessment and do not replace professional structural inspection.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: _Ui.muted,
              fontSize: 11,
              height: 1.35,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLocationCard() {
    if (_latitude != null && _longitude != null) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: _Ui.success.withValues(alpha: 0.07),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: _Ui.success.withValues(alpha: 0.20)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.my_location_rounded, color: _Ui.success, size: 25),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Current GPS Location',
                    style: TextStyle(
                      color: _Ui.dark,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Latitude: ${_latitude!.toStringAsFixed(6)}',
                    style: const TextStyle(color: _Ui.muted, fontSize: 12),
                  ),
                  Text(
                    'Longitude: ${_longitude!.toStringAsFixed(6)}',
                    style: const TextStyle(color: _Ui.muted, fontSize: 12),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    'Fresh location captured for this report.',
                    style: TextStyle(
                      color: _Ui.success,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              tooltip: 'Refresh GPS',
              onPressed: _isFetchingLocation ? null : _getLocation,
              icon: const Icon(Icons.refresh_rounded),
            ),
          ],
        ),
      );
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _Ui.warning.withValues(alpha: 0.07),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _Ui.warning.withValues(alpha: 0.20)),
      ),
      child: Row(
        children: [
          if (_isFetchingLocation)
            const SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(strokeWidth: 2.5),
            )
          else
            const Icon(Icons.location_off_outlined, color: _Ui.warning),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              _isFetchingLocation
                  ? 'Capturing current GPS location...'
                  : 'Current GPS location is required.',
              style: const TextStyle(
                color: _Ui.dark,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          if (!_isFetchingLocation)
            TextButton(onPressed: _getLocation, child: const Text('Retry')),
        ],
      ),
    );
  }

  Widget _divider() => const Padding(
        padding: EdgeInsets.symmetric(vertical: 11),
        child: Divider(height: 1),
      );
}

// ============================================================
// REUSABLE UI
// ============================================================

class _PageTitle extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _PageTitle({required this.icon, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [_Ui.navyLight, _Ui.teal],
            ),
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                color: _Ui.teal.withValues(alpha: 0.16),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Icon(icon, color: Colors.white, size: 25),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: _Ui.dark,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                subtitle,
                style: const TextStyle(
                  color: _Ui.muted,
                  fontSize: 12,
                  height: 1.45,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _LargeOptionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool loading;
  final VoidCallback onTap;

  const _LargeOptionCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.loading,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: loading ? null : onTap,
        borderRadius: BorderRadius.circular(20),
        child: Ink(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: _Ui.border),
            boxShadow: [
              BoxShadow(
                color: _Ui.navy.withValues(alpha: 0.05),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: _Ui.navy.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: loading
                    ? const Padding(
                        padding: EdgeInsets.all(16),
                        child: CircularProgressIndicator(strokeWidth: 2.5),
                      )
                    : Icon(icon, color: _Ui.navy, size: 28),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: _Ui.dark,
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: _Ui.muted,
                        fontSize: 11,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right_rounded, color: _Ui.muted),
            ],
          ),
        ),
      ),
    );
  }
}

class _Card extends StatelessWidget {
  final Widget child;
  const _Card({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _Ui.border),
      ),
      child: child,
    );
  }
}

class _ConditionOption extends StatelessWidget {
  final String title;
  final bool selected;
  final VoidCallback onTap;

  const _ConditionOption({required this.title, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Ink(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 14),
          decoration: BoxDecoration(
            color: selected ? _Ui.navy.withValues(alpha: 0.06) : Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: selected ? _Ui.navy : _Ui.border,
              width: selected ? 1.5 : 1,
            ),
          ),
          child: Row(
            children: [
              Icon(
                selected
                    ? Icons.radio_button_checked_rounded
                    : Icons.radio_button_off_rounded,
                color: selected ? _Ui.navy : _Ui.muted,
              ),
              const SizedBox(width: 11),
              Text(
                title,
                style: TextStyle(
                  color: _Ui.dark,
                  fontSize: 14,
                  fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ImagePlaceholder extends StatelessWidget {
  final VoidCallback onCamera;
  final VoidCallback onGallery;

  const _ImagePlaceholder({required this.onCamera, required this.onGallery});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 34, 20, 28),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _Ui.border),
      ),
      child: Column(
        children: [
          Container(
            width: 82,
            height: 82,
            decoration: BoxDecoration(
              color: _Ui.navy.withValues(alpha: 0.07),
              borderRadius: BorderRadius.circular(22),
            ),
            child: const Icon(
              Icons.add_a_photo_outlined,
              color: _Ui.navy,
              size: 38,
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'Capture the damaged area clearly',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: _Ui.dark,
              fontSize: 15,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton.icon(
              onPressed: onCamera,
              icon: const Icon(Icons.camera_alt_rounded),
              label: const Text('Take Photo'),
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 13),
            child: Text(
              'OR',
              style: TextStyle(
                color: _Ui.muted,
                fontSize: 11,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: OutlinedButton.icon(
              onPressed: onGallery,
              icon: const Icon(Icons.photo_library_outlined),
              label: const Text('Select From Gallery'),
            ),
          ),
        ],
      ),
    );
  }
}

class _PrimaryButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onPressed;
  final bool loading;

  const _PrimaryButton({
    required this.label,
    required this.icon,
    required this.onPressed,
    this.loading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 56,
      decoration: BoxDecoration(
        gradient: loading
            ? null
            : const LinearGradient(colors: [_Ui.navyLight, _Ui.teal]),
        color: loading ? _Ui.border : null,
        borderRadius: BorderRadius.circular(16),
        boxShadow: loading
            ? null
            : [
                BoxShadow(
                  color: _Ui.teal.withValues(alpha: 0.20),
                  blurRadius: 18,
                  offset: const Offset(0, 8),
                ),
              ],
      ),
      child: ElevatedButton(
        onPressed: loading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          disabledBackgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        child: loading
            ? const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(strokeWidth: 2.4, color: Colors.white),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(label, style: const TextStyle(fontWeight: FontWeight.w800)),
                  const SizedBox(width: 9),
                  Icon(icon, size: 20),
                ],
              ),
      ),
    );
  }
}

class _InfoBox extends StatelessWidget {
  final IconData icon;
  final String text;

  const _InfoBox({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _Ui.teal.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: _Ui.teal, size: 19),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: _Ui.muted,
                fontSize: 11,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ReviewSectionTitle extends StatelessWidget {
  final IconData icon;
  final String title;

  const _ReviewSectionTitle({required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: _Ui.navy, size: 19),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(
            color: _Ui.dark,
            fontSize: 12,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.6,
          ),
        ),
      ],
    );
  }
}

class _ReviewLine extends StatelessWidget {
  final String label;
  final String value;

  const _ReviewLine({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 112,
          child: Text(
            label,
            style: const TextStyle(color: _Ui.muted, fontSize: 12),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              color: _Ui.dark,
              fontSize: 12,
              fontWeight: FontWeight.w700,
              height: 1.4,
            ),
          ),
        ),
      ],
    );
  }
}

class _ProcessingRow extends StatelessWidget {
  final IconData icon;
  final String label;

  const _ProcessingRow({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Icon(icon, color: _Ui.navy, size: 18),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                color: _Ui.dark,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(
            width: 15,
            height: 15,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ],
      ),
    );
  }
}
