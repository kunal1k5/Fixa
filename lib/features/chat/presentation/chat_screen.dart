import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  final List<ChatMessageData> _messages = <ChatMessageData>[
    ChatMessageData.system("Repair status updated to 'Repairing'"),
    const ChatMessageData.support(
      text:
          'Hi Kunal, your technician has started the repair. Feel free to ask any questions.',
      timeLabel: '2:14 PM',
    ),
    const ChatMessageData.customer(
      text: 'Thanks. Will it be ready by evening?',
      timeLabel: '2:16 PM',
    ),
    const ChatMessageData.support(
      text: 'Yes, current estimate is by 7:30 PM today. We will keep you updated.',
      timeLabel: '2:18 PM',
    ),
  ];

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  bool get _canSend => _messageController.text.trim().isNotEmpty;

  void _sendMessage() {
    if (!_canSend) return;

    setState(() {
      _messages.add(
        ChatMessageData.customer(
          text: _messageController.text.trim(),
          timeLabel: 'Now',
        ),
      );
      _messageController.clear();
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent + 120,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOutCubic,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool hasMessages = _messages.isNotEmpty;

    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FD),
      appBar: const ChatAppBar(),
      body: SafeArea(
        top: false,
        child: Column(
          children: <Widget>[
            Expanded(
              child: hasMessages
                  ? ListView.separated(
                      controller: _scrollController,
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.fromLTRB(14, 16, 14, 12),
                      itemBuilder: (BuildContext context, int index) {
                        final ChatMessageData item = _messages[index];
                        if (item.type == ChatMessageType.system) {
                          return SystemMessage(text: item.text);
                        }
                        return MessageBubble(message: item);
                      },
                      separatorBuilder: (_, __) => const SizedBox(height: 10),
                      itemCount: _messages.length,
                    )
                  : const _EmptyChatState(),
            ),
            ChatInputBar(
              controller: _messageController,
              canSend: _canSend,
              onChanged: (_) => setState(() {}),
              onSend: _sendMessage,
            ),
          ],
        ),
      ),
    );
  }
}

class ChatAppBar extends StatelessWidget implements PreferredSizeWidget {
  const ChatAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(74);

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = GoogleFonts.interTextTheme(Theme.of(context).textTheme);

    return AppBar(
      scrolledUnderElevation: 0,
      elevation: 0,
      backgroundColor: Colors.white,
      titleSpacing: 12,
      title: Row(
        children: <Widget>[
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: <Color>[Color(0xFF2F63E6), Color(0xFF537AF0)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.support_agent_rounded, color: Colors.white, size: 22),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Text(
                  'FIXA Support',
                  style: textTheme.titleMedium?.copyWith(
                    color: const Color(0xFF163268),
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  'Typically replies in a few minutes',
                  style: textTheme.bodySmall?.copyWith(
                    color: const Color(0xFF6B7B9D),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      actions: <Widget>[
        IconButton.filledTonal(
          onPressed: null,
          icon: const Icon(Icons.call_rounded),
          disabledColor: const Color(0xFFA3B2D2),
        ),
        const SizedBox(width: 10),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(height: 1, color: const Color(0xFFE8EEFA)),
      ),
    );
  }
}

class MessageBubble extends StatelessWidget {
  const MessageBubble({required this.message, super.key});

  final ChatMessageData message;

  @override
  Widget build(BuildContext context) {
    final bool isCustomer = message.type == ChatMessageType.customer;
    final TextTheme textTheme = GoogleFonts.interTextTheme(Theme.of(context).textTheme);

    return Align(
      alignment: isCustomer ? Alignment.centerRight : Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 320),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: isCustomer ? const Color(0xFF345DDE) : Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: const Radius.circular(20),
              topRight: const Radius.circular(20),
              bottomLeft: Radius.circular(isCustomer ? 20 : 8),
              bottomRight: Radius.circular(isCustomer ? 8 : 20),
            ),
            boxShadow: isCustomer
                ? null
                : const <BoxShadow>[
                    BoxShadow(
                      color: Color(0x14102B7A),
                      blurRadius: 10,
                      offset: Offset(0, 5),
                    ),
                  ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                message.text,
                style: textTheme.bodyMedium?.copyWith(
                  color: isCustomer ? Colors.white : const Color(0xFF1E376A),
                  height: 1.4,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                message.timeLabel,
                style: textTheme.labelSmall?.copyWith(
                  color: isCustomer
                      ? Colors.white.withValues(alpha: 0.85)
                      : const Color(0xFF7B8BAC),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SystemMessage extends StatelessWidget {
  const SystemMessage({required this.text, super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = GoogleFonts.interTextTheme(Theme.of(context).textTheme);

    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: const Color(0xFFECF2FF),
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: textTheme.labelMedium?.copyWith(
            color: const Color(0xFF60729A),
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

class ChatInputBar extends StatelessWidget {
  const ChatInputBar({
    required this.controller,
    required this.canSend,
    required this.onChanged,
    required this.onSend,
    super.key,
  });

  final TextEditingController controller;
  final bool canSend;
  final ValueChanged<String> onChanged;
  final VoidCallback onSend;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = GoogleFonts.interTextTheme(Theme.of(context).textTheme);
    final double bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return AnimatedPadding(
      duration: const Duration(milliseconds: 160),
      curve: Curves.easeOut,
      padding: EdgeInsets.only(bottom: bottomInset),
      child: Container(
        padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Color(0xFFE8EEFA))),
        ),
        child: Row(
          children: <Widget>[
            IconButton.filledTonal(
              onPressed: null,
              icon: const Icon(Icons.attach_file_rounded),
              disabledColor: const Color(0xFFA3B2D2),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: TextField(
                controller: controller,
                onChanged: onChanged,
                minLines: 1,
                maxLines: 4,
                textInputAction: TextInputAction.newline,
                style: textTheme.bodyMedium?.copyWith(
                  color: const Color(0xFF1E376A),
                ),
                decoration: InputDecoration(
                  hintText: 'Type your message...',
                  hintStyle: textTheme.bodyMedium?.copyWith(
                    color: const Color(0xFF8A99B8),
                  ),
                  filled: true,
                  fillColor: const Color(0xFFF6F8FD),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: canSend ? onSend : null,
                borderRadius: BorderRadius.circular(999),
                child: Ink(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: canSend
                        ? const LinearGradient(
                            colors: <Color>[Color(0xFF2F63E6), Color(0xFF537AF0)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          )
                        : null,
                    color: canSend ? null : const Color(0xFFD9E3FA),
                  ),
                  child: const Icon(Icons.send_rounded, color: Colors.white, size: 21),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ChatMessageData {
  const ChatMessageData({
    required this.type,
    required this.text,
    this.timeLabel = '',
  });

  const ChatMessageData.customer({
    required String text,
    required String timeLabel,
  }) : this(type: ChatMessageType.customer, text: text, timeLabel: timeLabel);

  const ChatMessageData.support({
    required String text,
    required String timeLabel,
  }) : this(type: ChatMessageType.support, text: text, timeLabel: timeLabel);

  const ChatMessageData.system(String text)
      : this(type: ChatMessageType.system, text: text);

  final ChatMessageType type;
  final String text;
  final String timeLabel;
}

enum ChatMessageType { customer, support, system }

class _EmptyChatState extends StatelessWidget {
  const _EmptyChatState();

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = GoogleFonts.interTextTheme(Theme.of(context).textTheme);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              width: 78,
              height: 78,
              decoration: BoxDecoration(
                color: const Color(0x1A345DDE),
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Icon(Icons.chat_bubble_outline_rounded,
                  color: Color(0xFF345DDE), size: 36),
            ),
            const SizedBox(height: 14),
            Text(
              'Start a conversation with our support team',
              textAlign: TextAlign.center,
              style: textTheme.titleMedium?.copyWith(
                color: const Color(0xFF2B4477),
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
