// import 'package:flutter/material.dart';

// import '../services/chatbot_service.dart';
// import '../theme/app_theme.dart';

// class ChatbotScreen extends StatefulWidget {
//   const ChatbotScreen({super.key});

//   @override
//   State<ChatbotScreen> createState() => _ChatbotScreenState();
// }

// class _ChatbotScreenState extends State<ChatbotScreen> {
//   final TextEditingController _messageController =
//       TextEditingController();

//   final ScrollController _scrollController =
//       ScrollController();

//   final FocusNode _messageFocusNode = FocusNode();

//   final List<_ChatMessage> _messages = [];

//   bool _isTyping = false;

//   @override
//   void initState() {
//     super.initState();

//     _messages.add(
//       const _ChatMessage(
//         text: ChatbotService.welcomeMessage,
//         isUser: false,
//       ),
//     );
//   }

//   @override
//   void dispose() {
//     _messageController.dispose();
//     _scrollController.dispose();
//     _messageFocusNode.dispose();
//     super.dispose();
//   }

//   // ============================================================
//   // SEND MESSAGE
//   // ============================================================

//   Future<void> _sendMessage([
//     String? selectedMessage,
//   ]) async {
//     if (_isTyping) return;

//     final String message =
//         (selectedMessage ?? _messageController.text)
//             .trim();

//     if (message.isEmpty) return;

//     _messageController.clear();
//     _messageFocusNode.unfocus();

//     setState(() {
//       _messages.add(
//         _ChatMessage(
//           text: message,
//           isUser: true,
//         ),
//       );

//       _isTyping = true;
//     });

//     _scrollToBottom();

//     // Small delay makes the assistant interaction
//     // feel more natural without requiring an API.
//     await Future<void>.delayed(
//       const Duration(milliseconds: 450),
//     );

//     final String response =
//         ChatbotService.getResponse(message);

//     if (!mounted) return;

//     setState(() {
//       _messages.add(
//         _ChatMessage(
//           text: response,
//           isUser: false,
//         ),
//       );

//       _isTyping = false;
//     });

//     _scrollToBottom();
//   }

//   // ============================================================
//   // SCROLL TO LATEST MESSAGE
//   // ============================================================

//   void _scrollToBottom() {
//     WidgetsBinding.instance.addPostFrameCallback(
//       (_) {
//         if (!_scrollController.hasClients) return;

//         _scrollController.animateTo(
//           _scrollController
//               .position
//               .maxScrollExtent,
//           duration:
//               const Duration(milliseconds: 300),
//           curve: Curves.easeOut,
//         );
//       },
//     );
//   }

//   // ============================================================
//   // CLEAR CHAT
//   // ============================================================

//   Future<void> _clearChat() async {
//     final bool? shouldClear =
//         await showDialog<bool>(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           title: const Text(
//             'Clear Conversation',
//           ),
//           content: const Text(
//             'Do you want to clear this conversation?',
//           ),
//           actions: [
//             TextButton(
//               onPressed: () {
//                 Navigator.pop(
//                   context,
//                   false,
//                 );
//               },
//               child: const Text(
//                 'Cancel',
//               ),
//             ),
//             ElevatedButton(
//               onPressed: () {
//                 Navigator.pop(
//                   context,
//                   true,
//                 );
//               },
//               child: const Text(
//                 'Clear',
//               ),
//             ),
//           ],
//         );
//       },
//     );

//     if (shouldClear != true ||
//         !mounted) {
//       return;
//     }

//     setState(() {
//       _messages
//         ..clear()
//         ..add(
//           const _ChatMessage(
//             text:
//                 ChatbotService.welcomeMessage,
//             isUser: false,
//           ),
//         );

//       _isTyping = false;
//     });

//     _scrollToBottom();
//   }

//   // ============================================================
//   // UI
//   // ============================================================

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor:
//           AppTheme.background,

//       appBar: AppBar(
//         titleSpacing: 0,
//         title: const Row(
//           children: [
//             _AssistantAvatar(
//               size: 38,
//             ),
//             SizedBox(
//               width: 11,
//             ),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment:
//                     CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     'Smart Damage Assistant',
//                     maxLines: 1,
//                     overflow:
//                         TextOverflow.ellipsis,
//                     style: TextStyle(
//                       fontSize: 16,
//                       fontWeight:
//                           FontWeight.w800,
//                     ),
//                   ),
//                   SizedBox(
//                     height: 2,
//                   ),
//                   Row(
//                     children: [
//                       _OnlineIndicator(),
//                       SizedBox(
//                         width: 5,
//                       ),
//                       Text(
//                         'Ready to help',
//                         style: TextStyle(
//                           fontSize: 11,
//                           fontWeight:
//                               FontWeight.w500,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//         actions: [
//           IconButton(
//             tooltip: 'Clear conversation',
//             onPressed: _clearChat,
//             icon: const Icon(
//               Icons
//                   .delete_outline_rounded,
//             ),
//           ),
//           const SizedBox(
//             width: 4,
//           ),
//         ],
//       ),

//       body: SafeArea(
//         child: Column(
//           children: [
//             // ==================================================
//             // SAFETY / PURPOSE BANNER
//             // ==================================================

//             Container(
//               width: double.infinity,
//               margin:
//                   const EdgeInsets.fromLTRB(
//                 16,
//                 14,
//                 16,
//                 0,
//               ),
//               padding:
//                   const EdgeInsets.all(
//                 12,
//               ),
//               decoration:
//                   BoxDecoration(
//                 color: AppTheme.accent
//                     .withValues(
//                   alpha: 0.07,
//                 ),
//                 borderRadius:
//                     BorderRadius.circular(
//                   14,
//                 ),
//                 border: Border.all(
//                   color: AppTheme.accent
//                       .withValues(
//                     alpha: 0.15,
//                   ),
//                 ),
//               ),
//               child: const Row(
//                 crossAxisAlignment:
//                     CrossAxisAlignment.start,
//                 children: [
//                   Icon(
//                     Icons
//                         .info_outline_rounded,
//                     color:
//                         AppTheme.accent,
//                     size: 19,
//                   ),
//                   SizedBox(
//                     width: 9,
//                   ),
//                   Expanded(
//                     child: Text(
//                       'Ask about using the app, reports, statuses, priority levels and general crack information.',
//                       style: TextStyle(
//                         color: AppTheme
//                             .textSecondary,
//                         fontSize: 11,
//                         height: 1.4,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             // ==================================================
//             // CHAT MESSAGES
//             // ==================================================

//             Expanded(
//               child: ListView.builder(
//                 controller:
//                     _scrollController,
//                 padding:
//                     const EdgeInsets.fromLTRB(
//                   16,
//                   18,
//                   16,
//                   18,
//                 ),
//                 itemCount:
//                     _messages.length +
//                         (_isTyping ? 1 : 0),
//                 itemBuilder:
//                     (context, index) {
//                   if (_isTyping &&
//                       index ==
//                           _messages.length) {
//                     return const _TypingBubble();
//                   }

//                   final message =
//                       _messages[index];

//                   return _MessageBubble(
//                     message: message,
//                   );
//                 },
//               ),
//             ),

//             // ==================================================
//             // QUICK ACTIONS
//             // ==================================================

//             _QuickActions(
//               onSelected: _sendMessage,
//             ),

//             // ==================================================
//             // MESSAGE INPUT
//             // ==================================================

//             _MessageInput(
//               controller:
//                   _messageController,
//               focusNode:
//                   _messageFocusNode,
//               isSending: _isTyping,
//               onSend: () =>
//                   _sendMessage(),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ============================================================
// // CHAT MESSAGE MODEL
// // ============================================================

// class _ChatMessage {
//   final String text;
//   final bool isUser;

//   const _ChatMessage({
//     required this.text,
//     required this.isUser,
//   });
// }

// // ============================================================
// // MESSAGE BUBBLE
// // ============================================================

// class _MessageBubble
//     extends StatelessWidget {
//   final _ChatMessage message;

//   const _MessageBubble({
//     required this.message,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final bool isUser =
//         message.isUser;

//     return Padding(
//       padding:
//           const EdgeInsets.only(
//         bottom: 14,
//       ),
//       child: Row(
//         mainAxisAlignment:
//             isUser
//                 ? MainAxisAlignment.end
//                 : MainAxisAlignment.start,
//         crossAxisAlignment:
//             CrossAxisAlignment.end,
//         children: [
//           if (!isUser) ...[
//             const _AssistantAvatar(
//               size: 32,
//             ),
//             const SizedBox(
//               width: 8,
//             ),
//           ],

//           Flexible(
//             child: Container(
//               constraints:
//                   const BoxConstraints(
//                 maxWidth: 520,
//               ),
//               padding:
//                   const EdgeInsets.symmetric(
//                 horizontal: 15,
//                 vertical: 12,
//               ),
//               decoration:
//                   BoxDecoration(
//                 color: isUser
//                     ? AppTheme.primary
//                     : Colors.white,
//                 borderRadius:
//                     BorderRadius.only(
//                   topLeft:
//                       const Radius.circular(
//                     17,
//                   ),
//                   topRight:
//                       const Radius.circular(
//                     17,
//                   ),
//                   bottomLeft:
//                       Radius.circular(
//                     isUser ? 17 : 4,
//                   ),
//                   bottomRight:
//                       Radius.circular(
//                     isUser ? 4 : 17,
//                   ),
//                 ),
//                 border: isUser
//                     ? null
//                     : Border.all(
//                         color:
//                             AppTheme.border,
//                       ),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black
//                         .withValues(
//                       alpha: 0.025,
//                     ),
//                     blurRadius: 12,
//                     offset:
//                         const Offset(
//                       0,
//                       4,
//                     ),
//                   ),
//                 ],
//               ),
//               child: SelectableText(
//                 message.text,
//                 style: TextStyle(
//                   color: isUser
//                       ? Colors.white
//                       : AppTheme
//                           .textPrimary,
//                   fontSize: 13,
//                   height: 1.45,
//                 ),
//               ),
//             ),
//           ),

//           if (isUser)
//             const SizedBox(
//               width: 4,
//             ),
//         ],
//       ),
//     );
//   }
// }

// // ============================================================
// // QUICK ACTIONS
// // ============================================================

// class _QuickActions
//     extends StatelessWidget {
//   final ValueChanged<String>
//       onSelected;

//   const _QuickActions({
//     required this.onSelected,
//   });

//   IconData _iconForAction(
//     String action,
//   ) {
//     switch (action) {
//       case 'How to Use the App':
//         return Icons
//             .menu_book_outlined;

//       case 'How to Report Damage':
//         return Icons
//             .add_a_photo_outlined;

//       case 'Track My Report':
//         return Icons
//             .track_changes_rounded;

//       case 'Priority Levels':
//         return Icons
//             .priority_high_rounded;

//       case 'Report Status':
//         return Icons
//             .pending_actions_outlined;

//       case 'Crack & Damage Information':
//         return Icons
//             .foundation_outlined;

//       default:
//         return Icons
//             .help_outline_rounded;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       color: AppTheme.background,
//       padding:
//           const EdgeInsets.fromLTRB(
//         16,
//         4,
//         16,
//         10,
//       ),
//       child: Column(
//         crossAxisAlignment:
//             CrossAxisAlignment.start,
//         children: [
//           const Text(
//             'Quick Help',
//             style: TextStyle(
//               color:
//                   AppTheme.textSecondary,
//               fontSize: 11,
//               fontWeight:
//                   FontWeight.w700,
//             ),
//           ),

//           const SizedBox(
//             height: 8,
//           ),

//           SizedBox(
//             height: 38,
//             child: ListView.separated(
//               scrollDirection:
//                   Axis.horizontal,
//               itemCount:
//                   ChatbotService
//                       .quickActions
//                       .length,
//               separatorBuilder:
//                   (context, index) =>
//                       const SizedBox(
//                 width: 8,
//               ),
//               itemBuilder:
//                   (context, index) {
//                 final action =
//                     ChatbotService
//                         .quickActions[
//                       index
//                     ];

//                 return ActionChip(
//                   avatar: Icon(
//                     _iconForAction(
//                       action,
//                     ),
//                     size: 16,
//                     color:
//                         AppTheme.accent,
//                   ),
//                   label: Text(
//                     action,
//                   ),
//                   labelStyle:
//                       const TextStyle(
//                     color: AppTheme
//                         .textPrimary,
//                     fontSize: 11,
//                     fontWeight:
//                         FontWeight.w600,
//                   ),
//                   backgroundColor:
//                       Colors.white,
//                   side: const BorderSide(
//                     color:
//                         AppTheme.border,
//                   ),
//                   shape:
//                       RoundedRectangleBorder(
//                     borderRadius:
//                         BorderRadius.circular(
//                       20,
//                     ),
//                   ),
//                   onPressed: () {
//                     onSelected(
//                       action,
//                     );
//                   },
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ============================================================
// // MESSAGE INPUT
// // ============================================================

// class _MessageInput
//     extends StatelessWidget {
//   final TextEditingController
//       controller;

//   final FocusNode focusNode;

//   final bool isSending;

//   final VoidCallback onSend;

//   const _MessageInput({
//     required this.controller,
//     required this.focusNode,
//     required this.isSending,
//     required this.onSend,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding:
//           const EdgeInsets.fromLTRB(
//         14,
//         10,
//         14,
//         12,
//       ),
//       decoration:
//           BoxDecoration(
//         color: Colors.white,
//         border: Border(
//           top: BorderSide(
//             color: AppTheme.border,
//           ),
//         ),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black
//                 .withValues(
//               alpha: 0.025,
//             ),
//             blurRadius: 12,
//             offset:
//                 const Offset(
//               0,
//               -3,
//             ),
//           ),
//         ],
//       ),
//       child: Row(
//         crossAxisAlignment:
//             CrossAxisAlignment.end,
//         children: [
//           Expanded(
//             child: TextField(
//               controller: controller,
//               focusNode: focusNode,
//               enabled: !isSending,
//               minLines: 1,
//               maxLines: 4,
//               textCapitalization:
//                   TextCapitalization
//                       .sentences,
//               textInputAction:
//                   TextInputAction.send,
//               onSubmitted: (_) {
//                 if (!isSending) {
//                   onSend();
//                 }
//               },
//               decoration:
//                   InputDecoration(
//                 hintText:
//                     'Ask Smart Damage...',
//                 prefixIcon:
//                     const Icon(
//                   Icons
//                       .chat_bubble_outline_rounded,
//                   size: 20,
//                 ),
//                 filled: true,
//                 fillColor:
//                     AppTheme.background,
//                 contentPadding:
//                     const EdgeInsets
//                         .symmetric(
//                   horizontal: 14,
//                   vertical: 12,
//                 ),
//                 border:
//                     OutlineInputBorder(
//                   borderRadius:
//                       BorderRadius
//                           .circular(
//                     16,
//                   ),
//                   borderSide:
//                       BorderSide.none,
//                 ),
//                 enabledBorder:
//                     OutlineInputBorder(
//                   borderRadius:
//                       BorderRadius
//                           .circular(
//                     16,
//                   ),
//                   borderSide:
//                       BorderSide(
//                     color:
//                         AppTheme.border,
//                   ),
//                 ),
//                 focusedBorder:
//                     OutlineInputBorder(
//                   borderRadius:
//                       BorderRadius
//                           .circular(
//                     16,
//                   ),
//                   borderSide:
//                       const BorderSide(
//                     color:
//                         AppTheme.accent,
//                     width: 1.4,
//                   ),
//                 ),
//               ),
//             ),
//           ),

//           const SizedBox(
//             width: 10,
//           ),

//           SizedBox(
//             width: 48,
//             height: 48,
//             child:
//                 ElevatedButton(
//               onPressed:
//                   isSending
//                       ? null
//                       : onSend,
//               style:
//                   ElevatedButton.styleFrom(
//                 padding:
//                     EdgeInsets.zero,
//                 shape:
//                     RoundedRectangleBorder(
//                   borderRadius:
//                       BorderRadius
//                           .circular(
//                     15,
//                   ),
//                 ),
//               ),
//               child: isSending
//                   ? const SizedBox(
//                       width: 18,
//                       height: 18,
//                       child:
//                           CircularProgressIndicator(
//                         strokeWidth: 2,
//                       ),
//                     )
//                   : const Icon(
//                       Icons
//                           .send_rounded,
//                       size: 21,
//                     ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ============================================================
// // ASSISTANT AVATAR
// // ============================================================

// class _AssistantAvatar
//     extends StatelessWidget {
//   final double size;

//   const _AssistantAvatar({
//     required this.size,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: size,
//       height: size,
//       decoration:
//           BoxDecoration(
//         color: AppTheme.accent
//             .withValues(
//           alpha: 0.12,
//         ),
//         borderRadius:
//             BorderRadius.circular(
//           size * 0.32,
//         ),
//       ),
//       alignment:
//           Alignment.center,
//       child: Icon(
//         Icons
//             .smart_toy_outlined,
//         color:
//             AppTheme.accent,
//         size: size * 0.58,
//       ),
//     );
//   }
// }

// // ============================================================
// // ONLINE INDICATOR
// // ============================================================

// class _OnlineIndicator
//     extends StatelessWidget {
//   const _OnlineIndicator();

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 7,
//       height: 7,
//       decoration:
//           const BoxDecoration(
//         color: Colors.green,
//         shape: BoxShape.circle,
//       ),
//     );
//   }
// }

// // ============================================================
// // TYPING INDICATOR
// // ============================================================

// class _TypingBubble
//     extends StatelessWidget {
//   const _TypingBubble();

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding:
//           const EdgeInsets.only(
//         bottom: 14,
//       ),
//       child: Row(
//         crossAxisAlignment:
//             CrossAxisAlignment.end,
//         children: [
//           const _AssistantAvatar(
//             size: 32,
//           ),

//           const SizedBox(
//             width: 8,
//           ),

//           Container(
//             padding:
//                 const EdgeInsets
//                     .symmetric(
//               horizontal: 15,
//               vertical: 13,
//             ),
//             decoration:
//                 BoxDecoration(
//               color: Colors.white,
//               borderRadius:
//                   const BorderRadius.only(
//                 topLeft:
//                     Radius.circular(17),
//                 topRight:
//                     Radius.circular(17),
//                 bottomLeft:
//                     Radius.circular(4),
//                 bottomRight:
//                     Radius.circular(17),
//               ),
//               border: Border.all(
//                 color:
//                     AppTheme.border,
//               ),
//             ),
//             child: const SizedBox(
//               width: 38,
//               child:
//                   LinearProgressIndicator(
//                 minHeight: 3,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';

import '../services/chatbot_service.dart';

class ChatbotScreen extends StatefulWidget {
  const ChatbotScreen({super.key});

  @override
  State<ChatbotScreen> createState() => _ChatbotScreenState();
}

class _ChatbotScreenState extends State<ChatbotScreen> {
  static const Color _navy = Color(0xFF0B2545);
  static const Color _deepNavy = Color(0xFF071E3D);
  static const Color _blue = Color(0xFF155E8A);
  static const Color _teal = Color(0xFF0EA5A4);
  static const Color _dark = Color(0xFF0F172A);
  static const Color _muted = Color(0xFF64748B);
  static const Color _background = Color(0xFFF4F7FB);
  static const Color _border = Color(0xFFE3E9F0);

  final TextEditingController _messageController =
      TextEditingController();

  final ScrollController _scrollController =
      ScrollController();

  final FocusNode _messageFocusNode = FocusNode();

  final List<_ChatMessage> _messages = [];

  bool _isTyping = false;

  @override
  void initState() {
    super.initState();

    _messages.add(
      const _ChatMessage(
        text: ChatbotService.welcomeMessage,
        isUser: false,
      ),
    );
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    _messageFocusNode.dispose();
    super.dispose();
  }

  // ============================================================
  // SEND MESSAGE
  // ============================================================

  Future<void> _sendMessage([
    String? selectedMessage,
  ]) async {
    if (_isTyping) return;

    final String message =
        (selectedMessage ?? _messageController.text).trim();

    if (message.isEmpty) return;

    _messageController.clear();
    _messageFocusNode.unfocus();

    setState(() {
      _messages.add(
        _ChatMessage(
          text: message,
          isUser: true,
        ),
      );

      _isTyping = true;
    });

    _scrollToBottom();

    await Future<void>.delayed(
      const Duration(milliseconds: 450),
    );

    final String response =
        ChatbotService.getResponse(message);

    if (!mounted) return;

    setState(() {
      _messages.add(
        _ChatMessage(
          text: response,
          isUser: false,
        ),
      );

      _isTyping = false;
    });

    _scrollToBottom();
  }

  // ============================================================
  // SCROLL
  // ============================================================

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback(
      (_) {
        if (!_scrollController.hasClients) return;

        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      },
    );
  }

  // ============================================================
  // CLEAR CHAT
  // ============================================================

  Future<void> _clearChat() async {
    final bool? shouldClear = await showDialog<bool>(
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
              _ClearDialogIcon(),
              SizedBox(width: 13),
              Expanded(
                child: Text(
                  'Clear Conversation',
                  style: TextStyle(
                    color: _dark,
                    fontSize: 19,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ],
          ),
          content: const Text(
            'This will remove the current conversation and start a fresh assistant session.',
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
              child: const Text(
                'Cancel',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              icon: const Icon(
                Icons.delete_outline_rounded,
                size: 17,
              ),
              label: const Text('Clear'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFEF4444),
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 11,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        );
      },
    );

    if (shouldClear != true || !mounted) {
      return;
    }

    setState(() {
      _messages
        ..clear()
        ..add(
          const _ChatMessage(
            text: ChatbotService.welcomeMessage,
            isUser: false,
          ),
        );

      _isTyping = false;
    });

    _scrollToBottom();
  }

  // ============================================================
  // UI
  // ============================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildAssistantInfo(),

            Expanded(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: 850,
                  ),
                  child: ListView.builder(
                    controller: _scrollController,
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior
                            .onDrag,
                    padding: const EdgeInsets.fromLTRB(
                      16,
                      18,
                      16,
                      18,
                    ),
                    itemCount: _messages.length +
                        (_isTyping ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (_isTyping &&
                          index == _messages.length) {
                        return const _TypingBubble();
                      }

                      return _MessageBubble(
                        message: _messages[index],
                      );
                    },
                  ),
                ),
              ),
            ),

            _QuickActions(
              onSelected: _sendMessage,
            ),

            _MessageInput(
              controller: _messageController,
              focusNode: _messageFocusNode,
              isSending: _isTyping,
              onSend: () => _sendMessage(),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // PREMIUM HEADER
  // ============================================================

  Widget _buildHeader() {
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
            right: -40,
            top: -75,
            child: Container(
              width: 190,
              height: 190,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(
                  alpha: 0.045,
                ),
              ),
            ),
          ),

          Positioned(
            right: 55,
            bottom: -65,
            child: Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF5EEAD4)
                    .withValues(alpha: 0.045),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.fromLTRB(
              14,
              14,
              14,
              20,
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    _GlassHeaderButton(
                      tooltip: 'Back',
                      onTap: () {
                        Navigator.pop(context);
                      },
                      icon: Icons.arrow_back_rounded,
                    ),

                    const SizedBox(width: 12),

                    const Expanded(
                      child: Row(
                        children: [
                          _AssistantAvatar(
                            size: 45,
                            headerMode: true,
                          ),
                          SizedBox(width: 11),
                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Smart Assistant',
                                  maxLines: 1,
                                  overflow:
                                      TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 17,
                                    fontWeight:
                                        FontWeight.w900,
                                    letterSpacing: -0.2,
                                  ),
                                ),
                                SizedBox(height: 3),
                                Row(
                                  children: [
                                    _OnlineIndicator(),
                                    SizedBox(width: 6),
                                    Flexible(
                                      child: Text(
                                        'Online • Ready to help',
                                        maxLines: 1,
                                        overflow:
                                            TextOverflow.ellipsis,
                                        style: TextStyle(
                                          color: Color(
                                            0xFFB9DDD9,
                                          ),
                                          fontSize: 10.5,
                                          fontWeight:
                                              FontWeight.w600,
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

                    const SizedBox(width: 8),

                    _GlassHeaderButton(
                      tooltip: 'Clear conversation',
                      onTap: _clearChat,
                      icon: Icons
                          .delete_outline_rounded,
                    ),
                  ],
                ),

                const SizedBox(height: 19),

                const Row(
                  crossAxisAlignment:
                      CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Text(
                            'AI GUIDANCE',
                            style: TextStyle(
                              color: Color(0xFF70E2D9),
                              fontSize: 9,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 1.4,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            'How can I help?',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 25,
                              height: 1.1,
                              fontWeight: FontWeight.w900,
                              letterSpacing: -0.5,
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            'Ask about reports, priorities, app usage or visible structural damage.',
                            style: TextStyle(
                              color: Color(0xFFC4D9E1),
                              fontSize: 11,
                              height: 1.45,
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(width: 16),

                    _HeaderSparkle(),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // ASSISTANT INFORMATION CARD
  // ============================================================

  Widget _buildAssistantInfo() {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: 850,
        ),
        child: Container(
          width: double.infinity,
          margin: const EdgeInsets.fromLTRB(
            16,
            14,
            16,
            0,
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 12,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: _border,
            ),
            boxShadow: [
              BoxShadow(
                color: _dark.withValues(alpha: 0.04),
                blurRadius: 18,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: const Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _InfoIcon(),
              SizedBox(width: 11),
              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Your reporting assistant',
                      style: TextStyle(
                        color: _dark,
                        fontSize: 11.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      'I can guide you through the app and provide general damage information.',
                      style: TextStyle(
                        color: _muted,
                        fontSize: 9.5,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 8),
              _SafeBadge(),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================
// CHAT MESSAGE MODEL
// ============================================================

class _ChatMessage {
  final String text;
  final bool isUser;

  const _ChatMessage({
    required this.text,
    required this.isUser,
  });
}

// ============================================================
// MESSAGE BUBBLE
// ============================================================

class _MessageBubble extends StatelessWidget {
  final _ChatMessage message;

  const _MessageBubble({
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    final bool isUser = message.isUser;

    return Padding(
      padding: const EdgeInsets.only(
        bottom: 16,
      ),
      child: Row(
        mainAxisAlignment: isUser
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!isUser) ...[
            const _AssistantAvatar(
              size: 34,
            ),
            const SizedBox(width: 8),
          ],

          Flexible(
            child: Column(
              crossAxisAlignment: isUser
                  ? CrossAxisAlignment.end
                  : CrossAxisAlignment.start,
              children: [
                if (!isUser)
                  const Padding(
                    padding: EdgeInsets.only(
                      left: 3,
                      bottom: 5,
                    ),
                    child: Text(
                      'SMART ASSISTANT',
                      style: TextStyle(
                        color: Color(0xFF0EA5A4),
                        fontSize: 7.5,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 0.9,
                      ),
                    ),
                  ),

                Container(
                  constraints: const BoxConstraints(
                    maxWidth: 560,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    gradient: isUser
                        ? const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              Color(0xFF0B4962),
                              Color(0xFF0D8B8E),
                            ],
                          )
                        : null,
                    color: isUser ? null : Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft:
                          const Radius.circular(19),
                      topRight:
                          const Radius.circular(19),
                      bottomLeft: Radius.circular(
                        isUser ? 19 : 5,
                      ),
                      bottomRight: Radius.circular(
                        isUser ? 5 : 19,
                      ),
                    ),
                    border: isUser
                        ? null
                        : Border.all(
                            color: const Color(
                              0xFFE3E9F0,
                            ),
                          ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF0F172A)
                            .withValues(
                          alpha: isUser ? 0.09 : 0.045,
                        ),
                        blurRadius: 16,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: SelectableText(
                    message.text,
                    style: TextStyle(
                      color: isUser
                          ? Colors.white
                          : const Color(0xFF172033),
                      fontSize: 12.5,
                      height: 1.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),

          if (isUser)
            const SizedBox(width: 4),
        ],
      ),
    );
  }
}

// ============================================================
// QUICK ACTIONS
// ============================================================

class _QuickActions extends StatelessWidget {
  final ValueChanged<String> onSelected;

  const _QuickActions({
    required this.onSelected,
  });

  IconData _iconForAction(
    String action,
  ) {
    switch (action) {
      case 'How to Use the App':
        return Icons.menu_book_outlined;

      case 'How to Report Damage':
        return Icons.add_a_photo_outlined;

      case 'Track My Report':
        return Icons.track_changes_rounded;

      case 'Priority Levels':
        return Icons.priority_high_rounded;

      case 'Report Status':
        return Icons.pending_actions_outlined;

      case 'Crack & Damage Information':
        return Icons.foundation_outlined;

      default:
        return Icons.help_outline_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: const Color(0xFFF4F7FB),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: 850,
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              16,
              5,
              16,
              10,
            ),
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(
                      Icons.bolt_rounded,
                      color: Color(0xFF0EA5A4),
                      size: 14,
                    ),
                    SizedBox(width: 5),
                    Text(
                      'SUGGESTED QUESTIONS',
                      style: TextStyle(
                        color: Color(0xFF64748B),
                        fontSize: 8.5,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 0.9,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                SizedBox(
                  height: 42,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount:
                        ChatbotService.quickActions.length,
                    separatorBuilder:
                        (context, index) =>
                            const SizedBox(width: 8),
                    itemBuilder: (context, index) {
                      final action =
                          ChatbotService.quickActions[
                              index];

                      return _SuggestionChip(
                        icon: _iconForAction(action),
                        label: action,
                        onTap: () {
                          onSelected(action);
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================
// SUGGESTION CHIP
// ============================================================

class _SuggestionChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _SuggestionChip({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(22),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 13,
            vertical: 8,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: const Color(0xFFDDE6EC),
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF0F172A)
                    .withValues(alpha: 0.025),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 25,
                height: 25,
                decoration: BoxDecoration(
                  color: const Color(0xFFECFDFB),
                  borderRadius:
                      BorderRadius.circular(8),
                ),
                child: Icon(
                  icon,
                  color: const Color(0xFF0EA5A4),
                  size: 14,
                ),
              ),

              const SizedBox(width: 7),

              Text(
                label,
                style: const TextStyle(
                  color: Color(0xFF334155),
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================
// MESSAGE INPUT
// ============================================================

class _MessageInput extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final bool isSending;
  final VoidCallback onSend;

  const _MessageInput({
    required this.controller,
    required this.focusNode,
    required this.isSending,
    required this.onSend,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.fromLTRB(
        14,
        10,
        14,
        10 + MediaQuery.paddingOf(context).bottom,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: 850,
          ),
          child: Container(
            padding: const EdgeInsets.fromLTRB(
              6,
              6,
              6,
              6,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFFF4F7FB),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(
                color: const Color(0xFFDCE5EC),
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF0F172A)
                      .withValues(alpha: 0.055),
                  blurRadius: 18,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Row(
              crossAxisAlignment:
                  CrossAxisAlignment.end,
              children: [
                const SizedBox(width: 5),

                const Padding(
                  padding: EdgeInsets.only(
                    bottom: 12,
                  ),
                  child: Icon(
                    Icons
                        .chat_bubble_outline_rounded,
                    size: 19,
                    color: Color(0xFF94A3B8),
                  ),
                ),

                const SizedBox(width: 4),

                Expanded(
                  child: TextField(
                    controller: controller,
                    focusNode: focusNode,
                    enabled: !isSending,
                    minLines: 1,
                    maxLines: 4,
                    textCapitalization:
                        TextCapitalization.sentences,
                    textInputAction:
                        TextInputAction.send,
                    onSubmitted: (_) {
                      if (!isSending) {
                        onSend();
                      }
                    },
                    style: const TextStyle(
                      color: Color(0xFF172033),
                      fontSize: 12.5,
                      height: 1.4,
                      fontWeight: FontWeight.w500,
                    ),
                    decoration:
                        const InputDecoration(
                      hintText:
                          'Ask Smart Damage anything...',
                      hintStyle: TextStyle(
                        color: Color(0xFF94A3B8),
                        fontSize: 11.5,
                        fontWeight: FontWeight.w500,
                      ),
                      filled: false,
                      border: InputBorder.none,
                      enabledBorder:
                          InputBorder.none,
                      focusedBorder:
                          InputBorder.none,
                      contentPadding:
                          EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 11,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 5),

                _SendButton(
                  isSending: isSending,
                  onSend: onSend,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================
// SEND BUTTON
// ============================================================

class _SendButton extends StatelessWidget {
  final bool isSending;
  final VoidCallback onSend;

  const _SendButton({
    required this.isSending,
    required this.onSend,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: isSending ? null : onSend,
        borderRadius: BorderRadius.circular(16),
        child: Ink(
          width: 47,
          height: 47,
          decoration: BoxDecoration(
            gradient: isSending
                ? const LinearGradient(
                    colors: [
                      Color(0xFF94A3B8),
                      Color(0xFF64748B),
                    ],
                  )
                : const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFF0B4962),
                      Color(0xFF0EA5A4),
                    ],
                  ),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF0EA5A4)
                    .withValues(alpha: 0.20),
                blurRadius: 12,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Center(
            child: isSending
                ? const SizedBox(
                    width: 17,
                    height: 17,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : const Icon(
                    Icons.arrow_upward_rounded,
                    color: Colors.white,
                    size: 21,
                  ),
          ),
        ),
      ),
    );
  }
}

// ============================================================
// ASSISTANT AVATAR
// ============================================================

class _AssistantAvatar extends StatelessWidget {
  final double size;
  final bool headerMode;

  const _AssistantAvatar({
    required this.size,
    this.headerMode = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: headerMode
            ? LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white.withValues(alpha: 0.16),
                  const Color(0xFF5EEAD4)
                      .withValues(alpha: 0.12),
                ],
              )
            : const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFFDDF9F6),
                  Color(0xFFEAF7FB),
                ],
              ),
        borderRadius: BorderRadius.circular(
          size * 0.34,
        ),
        border: headerMode
            ? Border.all(
                color:
                    Colors.white.withValues(alpha: 0.14),
              )
            : Border.all(
                color: const Color(0xFFD4F0ED),
              ),
      ),
      alignment: Alignment.center,
      child: Icon(
        Icons.smart_toy_outlined,
        color: headerMode
            ? const Color(0xFF7EF2E6)
            : const Color(0xFF0EA5A4),
        size: size * 0.56,
      ),
    );
  }
}

// ============================================================
// ONLINE INDICATOR
// ============================================================

class _OnlineIndicator extends StatelessWidget {
  const _OnlineIndicator();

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
                .withValues(alpha: 0.65),
            blurRadius: 6,
          ),
        ],
      ),
    );
  }
}

// ============================================================
// TYPING INDICATOR
// ============================================================

class _TypingBubble extends StatelessWidget {
  const _TypingBubble();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.only(
        bottom: 16,
      ),
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.end,
        children: [
          _AssistantAvatar(
            size: 34,
          ),
          SizedBox(width: 8),
          _TypingCard(),
        ],
      ),
    );
  }
}

class _TypingCard extends StatelessWidget {
  const _TypingCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 14,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(19),
          topRight: Radius.circular(19),
          bottomLeft: Radius.circular(5),
          bottomRight: Radius.circular(19),
        ),
        border: Border.all(
          color: const Color(0xFFE3E9F0),
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0F172A)
                .withValues(alpha: 0.04),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _TypingDot(
            opacity: 0.35,
          ),
          SizedBox(width: 5),
          _TypingDot(
            opacity: 0.60,
          ),
          SizedBox(width: 5),
          _TypingDot(
            opacity: 1,
          ),
        ],
      ),
    );
  }
}

class _TypingDot extends StatelessWidget {
  final double opacity;

  const _TypingDot({
    required this.opacity,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 7,
      height: 7,
      decoration: BoxDecoration(
        color: const Color(0xFF0EA5A4)
            .withValues(alpha: opacity),
        shape: BoxShape.circle,
      ),
    );
  }
}

// ============================================================
// HEADER COMPONENTS
// ============================================================

class _GlassHeaderButton extends StatelessWidget {
  final String tooltip;
  final VoidCallback onTap;
  final IconData icon;

  const _GlassHeaderButton({
    required this.tooltip,
    required this.onTap,
    required this.icon,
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
              color:
                  Colors.white.withValues(alpha: 0.09),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: Colors.white
                    .withValues(alpha: 0.10),
              ),
            ),
            child: Icon(
              icon,
              color: Colors.white,
              size: 20,
            ),
          ),
        ),
      ),
    );
  }
}

class _HeaderSparkle extends StatelessWidget {
  const _HeaderSparkle();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 55,
      height: 55,
      decoration: BoxDecoration(
        color: const Color(0xFF5EEAD4)
            .withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: const Color(0xFF5EEAD4)
              .withValues(alpha: 0.12),
        ),
      ),
      child: const Icon(
        Icons.auto_awesome_rounded,
        color: Color(0xFF7EF2E6),
        size: 26,
      ),
    );
  }
}

// ============================================================
// INFO COMPONENTS
// ============================================================

class _InfoIcon extends StatelessWidget {
  const _InfoIcon();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(
        color: const Color(0xFFECFDFB),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Icon(
        Icons.psychology_alt_outlined,
        color: Color(0xFF0EA5A4),
        size: 21,
      ),
    );
  }
}

class _SafeBadge extends StatelessWidget {
  const _SafeBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFECFDF5),
        borderRadius: BorderRadius.circular(30),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.shield_outlined,
            size: 11,
            color: Color(0xFF059669),
          ),
          SizedBox(width: 4),
          Text(
            'GUIDANCE',
            style: TextStyle(
              color: Color(0xFF047857),
              fontSize: 7.5,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.4,
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// CLEAR DIALOG ICON
// ============================================================

class _ClearDialogIcon extends StatelessWidget {
  const _ClearDialogIcon();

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
        Icons.delete_outline_rounded,
        color: Color(0xFFEF4444),
        size: 21,
      ),
    );
  }
}