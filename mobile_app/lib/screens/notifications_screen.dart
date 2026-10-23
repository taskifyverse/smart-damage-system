// import 'package:flutter/material.dart';

// import '../services/api_service.dart';
// import '../theme/app_theme.dart';

// class NotificationsScreen extends StatefulWidget {
//   const NotificationsScreen({super.key});

//   @override
//   State<NotificationsScreen> createState() =>
//       _NotificationsScreenState();
// }

// class _NotificationsScreenState
//     extends State<NotificationsScreen> {
//   List<Map<String, dynamic>> _notifications = [];
//   bool _isLoading = true;
//   bool _isMarkingAll = false;
//   String? _error;

//   @override
//   void initState() {
//     super.initState();
//     _loadNotifications();
//   }

//   Future<void> _loadNotifications() async {
//     if (mounted) {
//       setState(() {
//         _isLoading = true;
//         _error = null;
//       });
//     }

//     try {
//       final notifications =
//           await ApiService.getNotifications();

//       if (!mounted) return;

//       setState(() {
//         _notifications = notifications;
//         _isLoading = false;
//       });
//     } catch (e) {
//       if (!mounted) return;

//       setState(() {
//         _error = e.toString().replaceFirst(
//               'Exception: ',
//               '',
//             );
//         _isLoading = false;
//       });
//     }
//   }

//   Future<void> _markAsRead(
//     Map<String, dynamic> notification,
//   ) async {
//     final isRead = notification['is_read'] == true;
//     if (isRead) return;

//     final id = int.tryParse(
//       notification['id'].toString(),
//     );
//     if (id == null) return;

//     try {
//       await ApiService.markNotificationAsRead(id);

//       if (!mounted) return;

//       setState(() {
//         notification['is_read'] = true;
//       });
//     } catch (e) {
//       if (!mounted) return;

//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(
//             e.toString().replaceFirst(
//                   'Exception: ',
//                   '',
//                 ),
//           ),
//         ),
//       );
//     }
//   }

//   Future<void> _markAllAsRead() async {
//     if (_isMarkingAll) return;

//     setState(() {
//       _isMarkingAll = true;
//     });

//     try {
//       await ApiService.markAllNotificationsAsRead();

//       if (!mounted) return;

//       setState(() {
//         for (final notification in _notifications) {
//           notification['is_read'] = true;
//         }
//         _isMarkingAll = false;
//       });
//     } catch (e) {
//       if (!mounted) return;

//       setState(() {
//         _isMarkingAll = false;
//       });

//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(
//             e.toString().replaceFirst(
//                   'Exception: ',
//                   '',
//                 ),
//           ),
//         ),
//       );
//     }
//   }

//   String _formatDate(dynamic value) {
//     if (value == null) return '';

//     final parsed = DateTime.tryParse(
//       value.toString(),
//     );

//     if (parsed == null) {
//       return value.toString();
//     }

//     final local = parsed.toLocal();
//     final day = local.day.toString().padLeft(2, '0');
//     final month =
//         local.month.toString().padLeft(2, '0');
//     final hour =
//         local.hour.toString().padLeft(2, '0');
//     final minute =
//         local.minute.toString().padLeft(2, '0');

//     return '$day/$month/${local.year}  $hour:$minute';
//   }

//   @override
//   Widget build(BuildContext context) {
//     final hasUnread = _notifications.any(
//       (item) => item['is_read'] != true,
//     );

//     return Scaffold(
//       backgroundColor: AppTheme.background,
//       appBar: AppBar(
//         title: const Text('Notifications'),
//         actions: [
//           if (!_isLoading &&
//               _notifications.isNotEmpty &&
//               hasUnread)
//             TextButton(
//               onPressed:
//                   _isMarkingAll ? null : _markAllAsRead,
//               child: _isMarkingAll
//                   ? const SizedBox(
//                       width: 18,
//                       height: 18,
//                       child: CircularProgressIndicator(
//                         strokeWidth: 2,
//                       ),
//                     )
//                   : const Text('Mark all read'),
//             ),
//           const SizedBox(width: 8),
//         ],
//       ),
//       body: RefreshIndicator(
//         onRefresh: _loadNotifications,
//         child: _buildBody(),
//       ),
//     );
//   }

//   Widget _buildBody() {
//     if (_isLoading) {
//       return const Center(
//         child: CircularProgressIndicator(),
//       );
//     }

//     if (_error != null) {
//       return ListView(
//         physics:
//             const AlwaysScrollableScrollPhysics(),
//         padding: const EdgeInsets.all(24),
//         children: [
//           const SizedBox(height: 100),
//           const Icon(
//             Icons.error_outline_rounded,
//             size: 48,
//             color: AppTheme.textSecondary,
//           ),
//           const SizedBox(height: 14),
//           Text(
//             _error!,
//             textAlign: TextAlign.center,
//             style: const TextStyle(
//               color: AppTheme.textSecondary,
//             ),
//           ),
//           const SizedBox(height: 18),
//           Center(
//             child: ElevatedButton(
//               onPressed: _loadNotifications,
//               child: const Text('Try Again'),
//             ),
//           ),
//         ],
//       );
//     }

//     if (_notifications.isEmpty) {
//       return ListView(
//         physics:
//             const AlwaysScrollableScrollPhysics(),
//         padding: const EdgeInsets.all(24),
//         children: const [
//           SizedBox(height: 110),
//           Icon(
//             Icons.notifications_none_rounded,
//             size: 56,
//             color: AppTheme.textSecondary,
//           ),
//           SizedBox(height: 14),
//           Text(
//             'No notifications yet',
//             textAlign: TextAlign.center,
//             style: TextStyle(
//               color: AppTheme.textPrimary,
//               fontSize: 18,
//               fontWeight: FontWeight.w800,
//             ),
//           ),
//           SizedBox(height: 6),
//           Text(
//             'Status updates for your damage reports will appear here.',
//             textAlign: TextAlign.center,
//             style: TextStyle(
//               color: AppTheme.textSecondary,
//               height: 1.4,
//             ),
//           ),
//         ],
//       );
//     }

//     return ListView.separated(
//       physics:
//           const AlwaysScrollableScrollPhysics(),
//       padding: const EdgeInsets.fromLTRB(
//         16,
//         18,
//         16,
//         30,
//       ),
//       itemCount: _notifications.length,
//       separatorBuilder: (_, __) =>
//           const SizedBox(height: 10),
//       itemBuilder: (context, index) {
//         final item = _notifications[index];
//         final isRead = item['is_read'] == true;
//         final title =
//             item['title']?.toString() ?? 'Notification';
//         final message =
//             item['message']?.toString() ?? '';
//         final reportId = item['report_id'];

//         return Material(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(16),
//           child: InkWell(
//             borderRadius: BorderRadius.circular(16),
//             onTap: () => _markAsRead(item),
//             child: Container(
//               padding: const EdgeInsets.all(16),
//               decoration: BoxDecoration(
//                 borderRadius:
//                     BorderRadius.circular(16),
//                 border: Border.all(
//                   color: isRead
//                       ? AppTheme.border
//                       : AppTheme.accent.withValues(
//                           alpha: 0.45,
//                         ),
//                 ),
//               ),
//               child: Row(
//                 crossAxisAlignment:
//                     CrossAxisAlignment.start,
//                 children: [
//                   Container(
//                     width: 44,
//                     height: 44,
//                     decoration: BoxDecoration(
//                       color: AppTheme.accent
//                           .withValues(
//                         alpha: isRead ? 0.06 : 0.12,
//                       ),
//                       borderRadius:
//                           BorderRadius.circular(13),
//                     ),
//                     child: Icon(
//                       isRead
//                           ? Icons
//                               .notifications_none_rounded
//                           : Icons
//                               .notifications_active_rounded,
//                       color: AppTheme.accent,
//                       size: 22,
//                     ),
//                   ),
//                   const SizedBox(width: 13),
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment:
//                           CrossAxisAlignment.start,
//                       children: [
//                         Row(
//                           children: [
//                             Expanded(
//                               child: Text(
//                                 title,
//                                 style: TextStyle(
//                                   color: AppTheme
//                                       .textPrimary,
//                                   fontSize: 14,
//                                   fontWeight: isRead
//                                       ? FontWeight.w600
//                                       : FontWeight.w800,
//                                 ),
//                               ),
//                             ),
//                             if (!isRead)
//                               Container(
//                                 width: 8,
//                                 height: 8,
//                                 decoration:
//                                     const BoxDecoration(
//                                   color:
//                                       AppTheme.accent,
//                                   shape:
//                                       BoxShape.circle,
//                                 ),
//                               ),
//                           ],
//                         ),
//                         const SizedBox(height: 6),
//                         Text(
//                           message,
//                           style: const TextStyle(
//                             color:
//                                 AppTheme.textSecondary,
//                             fontSize: 12,
//                             height: 1.4,
//                           ),
//                         ),
//                         const SizedBox(height: 9),
//                         Row(
//                           children: [
//                             if (reportId != null) ...[
//                               Text(
//                                 'Report #$reportId',
//                                 style: const TextStyle(
//                                   color: AppTheme.accent,
//                                   fontSize: 11,
//                                   fontWeight:
//                                       FontWeight.w700,
//                                 ),
//                               ),
//                               const SizedBox(width: 10),
//                             ],
//                             Expanded(
//                               child: Text(
//                                 _formatDate(
//                                   item['created_at'],
//                                 ),
//                                 textAlign:
//                                     TextAlign.right,
//                                 style: const TextStyle(
//                                   color: AppTheme
//                                       .textSecondary,
//                                   fontSize: 10,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }
// }
import 'package:flutter/material.dart';

import '../services/api_service.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() =>
      _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  static const Color _deepNavy = Color(0xFF071E3D);
  static const Color _navy = Color(0xFF0B2545);
  static const Color _blue = Color(0xFF155E8A);
  static const Color _teal = Color(0xFF0EA5A4);
  static const Color _dark = Color(0xFF0F172A);
  static const Color _muted = Color(0xFF64748B);
  static const Color _background = Color(0xFFF4F7FB);
  static const Color _border = Color(0xFFE2E8F0);

  List<Map<String, dynamic>> _notifications = [];
  bool _isLoading = true;
  bool _isMarkingAll = false;
  String? _error;

  int get _unreadCount => _notifications
      .where((item) => item['is_read'] != true)
      .length;

  @override
  void initState() {
    super.initState();
    _loadNotifications();
  }

  Future<void> _loadNotifications() async {
    if (mounted) {
      setState(() {
        _isLoading = true;
        _error = null;
      });
    }

    try {
      final notifications = await ApiService.getNotifications();

      if (!mounted) return;

      setState(() {
        _notifications = notifications;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _error = e.toString().replaceFirst('Exception: ', '');
        _isLoading = false;
      });
    }
  }

  Future<void> _markAsRead(
    Map<String, dynamic> notification,
  ) async {
    final isRead = notification['is_read'] == true;
    if (isRead) return;

    final id = int.tryParse(notification['id'].toString());
    if (id == null) return;

    try {
      await ApiService.markNotificationAsRead(id);

      if (!mounted) return;

      setState(() {
        notification['is_read'] = true;
      });
    } catch (e) {
      if (!mounted) return;
      _showError(e);
    }
  }

  Future<void> _markAllAsRead() async {
    if (_isMarkingAll) return;

    setState(() {
      _isMarkingAll = true;
    });

    try {
      await ApiService.markAllNotificationsAsRead();

      if (!mounted) return;

      setState(() {
        for (final notification in _notifications) {
          notification['is_read'] = true;
        }
        _isMarkingAll = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _isMarkingAll = false;
      });

      _showError(e);
    }
  }

  void _showError(Object error) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor: const Color(0xFFB91C1C),
          margin: const EdgeInsets.all(16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          content: Row(
            children: [
              const Icon(
                Icons.error_outline_rounded,
                color: Colors.white,
                size: 19,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  error.toString().replaceFirst('Exception: ', ''),
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
  }

  String _formatDate(dynamic value) {
    if (value == null) return '';

    final parsed = DateTime.tryParse(value.toString());

    if (parsed == null) {
      return value.toString();
    }

    final local = parsed.toLocal();
    final day = local.day.toString().padLeft(2, '0');
    final month = local.month.toString().padLeft(2, '0');
    final hour = local.hour.toString().padLeft(2, '0');
    final minute = local.minute.toString().padLeft(2, '0');

    return '$day/$month/${local.year}  $hour:$minute';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: RefreshIndicator(
                color: _teal,
                onRefresh: _loadNotifications,
                child: _buildBody(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    final unread = _unreadCount;

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            _deepNavy,
            _navy,
            Color(0xFF0D6675),
          ],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -55,
            top: -85,
            child: Container(
              width: 210,
              height: 210,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.05),
              ),
            ),
          ),
          Positioned(
            right: 42,
            bottom: -78,
            child: Container(
              width: 155,
              height: 155,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF5EEAD4)
                    .withValues(alpha: 0.05),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 20),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 850),
                child: Column(
                  children: [
                    Row(
                      children: [
                        _HeaderButton(
                          tooltip: 'Back',
                          icon: Icons.arrow_back_rounded,
                          onTap: () => Navigator.pop(context),
                        ),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Row(
                            children: [
                              _HeaderIcon(),
                              SizedBox(width: 11),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Notifications',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 18,
                                        fontWeight: FontWeight.w900,
                                        letterSpacing: -0.2,
                                      ),
                                    ),
                                    SizedBox(height: 3),
                                    Text(
                                      'Report updates & activity',
                                      style: TextStyle(
                                        color: Color(0xFFBFD7DE),
                                        fontSize: 10,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        _HeaderButton(
                          tooltip: 'Refresh',
                          icon: Icons.refresh_rounded,
                          onTap: _isLoading ? null : _loadNotifications,
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'NOTIFICATION CENTER',
                                style: TextStyle(
                                  color: Color(0xFF70E2D9),
                                  fontSize: 8.5,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 1.35,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                unread == 0
                                    ? 'You’re all caught up'
                                    : '$unread unread ${unread == 1 ? 'update' : 'updates'}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 24,
                                  height: 1.1,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: -0.5,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                _notifications.isEmpty
                                    ? 'Status changes for your reports will appear here.'
                                    : '${_notifications.length} total ${_notifications.length == 1 ? 'notification' : 'notifications'} in your activity feed.',
                                style: const TextStyle(
                                  color: Color(0xFFC4D9E1),
                                  fontSize: 10.5,
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (!_isLoading &&
                            _notifications.isNotEmpty &&
                            unread > 0) ...[
                          const SizedBox(width: 12),
                          _MarkAllButton(
                            isLoading: _isMarkingAll,
                            onTap: _markAllAsRead,
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: const [
          SizedBox(height: 145),
          _LoadingState(),
        ],
      );
    }

    if (_error != null) {
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(20, 80, 20, 30),
        children: [
          _StateCard(
            icon: Icons.cloud_off_rounded,
            title: 'Couldn’t load notifications',
            description: _error!,
            actionLabel: 'Try Again',
            onAction: _loadNotifications,
            isError: true,
          ),
        ],
      );
    }

    if (_notifications.isEmpty) {
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(20, 70, 20, 30),
        children: const [
          _StateCard(
            icon: Icons.notifications_none_rounded,
            title: 'No notifications yet',
            description:
                'When the status of one of your damage reports changes, the update will appear here.',
          ),
        ],
      );
    }

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 850),
        child: ListView.separated(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(16, 18, 16, 32),
          itemCount: _notifications.length + 1,
          separatorBuilder: (context, index) =>
              index == 0 ? const SizedBox(height: 12) : const SizedBox(height: 10),
          itemBuilder: (context, index) {
            if (index == 0) {
              return _FeedSummary(
                total: _notifications.length,
                unread: _unreadCount,
              );
            }

            final item = _notifications[index - 1];
            final isRead = item['is_read'] == true;
            final title = item['title']?.toString() ?? 'Notification';
            final message = item['message']?.toString() ?? '';
            final reportId = item['report_id'];

            return _NotificationCard(
              title: title,
              message: message,
              reportId: reportId,
              date: _formatDate(item['created_at']),
              isRead: isRead,
              onTap: () => _markAsRead(item),
            );
          },
        ),
      ),
    );
  }
}

class _HeaderButton extends StatelessWidget {
  final String tooltip;
  final IconData icon;
  final VoidCallback? onTap;

  const _HeaderButton({
    required this.tooltip,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14),
          child: Ink(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.09),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.10),
              ),
            ),
            child: Icon(
              icon,
              color: onTap == null
                  ? Colors.white.withValues(alpha: 0.45)
                  : Colors.white,
              size: 20,
            ),
          ),
        ),
      ),
    );
  }
}

class _HeaderIcon extends StatelessWidget {
  const _HeaderIcon();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 45,
      height: 45,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.12),
        ),
      ),
      child: const Icon(
        Icons.notifications_active_outlined,
        color: Color(0xFF7EF2E6),
        size: 24,
      ),
    );
  }
}

class _MarkAllButton extends StatelessWidget {
  final bool isLoading;
  final VoidCallback onTap;

  const _MarkAllButton({
    required this.isLoading,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: isLoading ? null : onTap,
        borderRadius: BorderRadius.circular(14),
        child: Ink(
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 10,
          ),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.11),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.13),
            ),
          ),
          child: isLoading
              ? const SizedBox(
                  width: 17,
                  height: 17,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.done_all_rounded,
                      color: Color(0xFF8FF5EA),
                      size: 16,
                    ),
                    SizedBox(width: 6),
                    Text(
                      'MARK ALL READ',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 7.5,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 0.55,
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}

class _FeedSummary extends StatelessWidget {
  final int total;
  final int unread;

  const _FeedSummary({
    required this.total,
    required this.unread,
  });

  @override
  Widget build(BuildContext context) {
    final read = total - unread;

    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0F172A).withValues(alpha: 0.04),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          const _SummaryIcon(),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Recent activity',
                  style: TextStyle(
                    color: Color(0xFF0F172A),
                    fontSize: 13,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  'Tap an unread update to mark it as read.',
                  style: TextStyle(
                    color: Color(0xFF64748B),
                    fontSize: 9.5,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          _MiniCount(label: 'UNREAD', value: unread),
          const SizedBox(width: 7),
          _MiniCount(label: 'READ', value: read),
        ],
      ),
    );
  }
}

class _SummaryIcon extends StatelessWidget {
  const _SummaryIcon();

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
            Color(0xFFDDF9F6),
            Color(0xFFEAF7FB),
          ],
        ),
        borderRadius: BorderRadius.circular(13),
      ),
      child: const Icon(
        Icons.inbox_outlined,
        color: Color(0xFF0EA5A4),
        size: 21,
      ),
    );
  }
}

class _MiniCount extends StatelessWidget {
  final String label;
  final int value;

  const _MiniCount({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minWidth: 46),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE7EDF3)),
      ),
      child: Column(
        children: [
          Text(
            '$value',
            style: const TextStyle(
              color: Color(0xFF0F172A),
              fontSize: 13,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFF64748B),
              fontSize: 6.5,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.4,
            ),
          ),
        ],
      ),
    );
  }
}

class _NotificationCard extends StatelessWidget {
  final String title;
  final String message;
  final dynamic reportId;
  final String date;
  final bool isRead;
  final VoidCallback onTap;

  const _NotificationCard({
    required this.title,
    required this.message,
    required this.reportId,
    required this.date,
    required this.isRead,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Ink(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: isRead ? Colors.white : const Color(0xFFF6FFFE),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isRead
                  ? const Color(0xFFE2E8F0)
                  : const Color(0xFF86DCD4),
              width: isRead ? 1 : 1.2,
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF0F172A)
                    .withValues(alpha: isRead ? 0.035 : 0.06),
                blurRadius: 18,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  gradient: isRead
                      ? const LinearGradient(
                          colors: [
                            Color(0xFFF1F5F9),
                            Color(0xFFF8FAFC),
                          ],
                        )
                      : const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Color(0xFFD7FAF6),
                            Color(0xFFE7F7FB),
                          ],
                        ),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  isRead
                      ? Icons.notifications_none_rounded
                      : Icons.notifications_active_rounded,
                  color: isRead
                      ? const Color(0xFF64748B)
                      : const Color(0xFF0EA5A4),
                  size: 23,
                ),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            title,
                            style: TextStyle(
                              color: const Color(0xFF0F172A),
                              fontSize: 13.5,
                              height: 1.25,
                              fontWeight:
                                  isRead ? FontWeight.w700 : FontWeight.w900,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        _ReadStateBadge(isRead: isRead),
                      ],
                    ),
                    if (message.isNotEmpty) ...[
                      const SizedBox(height: 7),
                      Text(
                        message,
                        style: const TextStyle(
                          color: Color(0xFF64748B),
                          fontSize: 11,
                          height: 1.45,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                    const SizedBox(height: 11),
                    Row(
                      children: [
                        if (reportId != null) ...[
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFECFDFB),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.description_outlined,
                                  color: Color(0xFF0EA5A4),
                                  size: 11,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  'Report #$reportId',
                                  style: const TextStyle(
                                    color: Color(0xFF0B7E7D),
                                    fontSize: 8.5,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                        ],
                        const Spacer(),
                        const Icon(
                          Icons.schedule_rounded,
                          color: Color(0xFF94A3B8),
                          size: 12,
                        ),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            date,
                            textAlign: TextAlign.right,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Color(0xFF94A3B8),
                              fontSize: 8.5,
                              fontWeight: FontWeight.w600,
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
      ),
    );
  }
}

class _ReadStateBadge extends StatelessWidget {
  final bool isRead;

  const _ReadStateBadge({required this.isRead});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
      decoration: BoxDecoration(
        color: isRead
            ? const Color(0xFFF1F5F9)
            : const Color(0xFFDCFCE7),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (!isRead) ...[
            Container(
              width: 5,
              height: 5,
              decoration: const BoxDecoration(
                color: Color(0xFF10B981),
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 4),
          ],
          Text(
            isRead ? 'READ' : 'NEW',
            style: TextStyle(
              color: isRead
                  ? const Color(0xFF64748B)
                  : const Color(0xFF047857),
              fontSize: 6.5,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }
}

class _LoadingState extends StatelessWidget {
  const _LoadingState();

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        SizedBox(
          width: 30,
          height: 30,
          child: CircularProgressIndicator(
            strokeWidth: 3,
            color: Color(0xFF0EA5A4),
          ),
        ),
        SizedBox(height: 14),
        Text(
          'Loading your updates...',
          style: TextStyle(
            color: Color(0xFF64748B),
            fontSize: 11,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _StateCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final String? actionLabel;
  final VoidCallback? onAction;
  final bool isError;

  const _StateCard({
    required this.icon,
    required this.title,
    required this.description,
    this.actionLabel,
    this.onAction,
    this.isError = false,
  });

  @override
  Widget build(BuildContext context) {
    final accent =
        isError ? const Color(0xFFDC2626) : const Color(0xFF0EA5A4);

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520),
        child: Container(
          padding: const EdgeInsets.fromLTRB(22, 26, 22, 24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: const Color(0xFFE2E8F0)),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF0F172A).withValues(alpha: 0.045),
                blurRadius: 22,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.09),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Icon(icon, color: accent, size: 31),
              ),
              const SizedBox(height: 17),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Color(0xFF0F172A),
                  fontSize: 17,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 7),
              Text(
                description,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Color(0xFF64748B),
                  fontSize: 10.5,
                  height: 1.45,
                ),
              ),
              if (actionLabel != null && onAction != null) ...[
                const SizedBox(height: 18),
                ElevatedButton.icon(
                  onPressed: onAction,
                  icon: const Icon(Icons.refresh_rounded, size: 17),
                  label: Text(actionLabel!),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: accent,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(13),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
