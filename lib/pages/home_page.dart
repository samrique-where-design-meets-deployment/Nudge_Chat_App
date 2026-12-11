import 'package:flutter/material.dart';
import 'package:nudge/components/my_drawer.dart';
import 'package:nudge/components/nudge_logo.dart';
import 'package:nudge/pages/chat_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const List<_DemoChat> _chats = [
    _DemoChat(
      name: 'Maya Chen',
      initials: 'MC',
      message: 'On my way, see you soon!',
      time: '9:41',
      color: Color(0xFF18A999),
      unreadCount: 2,
      isOnline: true,
    ),
    _DemoChat(
      name: 'Jordan Lee',
      initials: 'JL',
      message: 'That photo is amazing',
      time: '8:16',
      color: Color(0xFF7587D8),
      isOnline: true,
    ),
    _DemoChat(
      name: 'Ava Patel',
      initials: 'AP',
      message: 'Are we still on for coffee?',
      time: 'Yesterday',
      color: Color(0xFFD78A5B),
      unreadCount: 1,
    ),
    _DemoChat(
      name: 'Weekend plans',
      initials: 'WP',
      message: 'You: Perfect, see you all there',
      time: 'Yesterday',
      color: Color(0xFF9A75C7),
      isGroup: true,
    ),
    _DemoChat(
      name: 'Noah Kim',
      initials: 'NK',
      message: 'Thanks for the recommendation!',
      time: 'Tuesday',
      color: Color(0xFF5C9CB5),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F7F8),
      appBar: AppBar(
        title: const Row(
          children: [NudgeLogo(size: 38), SizedBox(width: 10), Text('Nudge')],
        ),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF142B3B),
      ),
      drawer: const MyDrawer(),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(22, 24, 22, 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Messages',
                  style: TextStyle(
                    color: Color(0xFF142B3B),
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'Catch up with your people.',
                  style: TextStyle(color: Color(0xFF71818A), fontSize: 15),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 0, 22, 12),
            child: Row(
              children: [
                const Text(
                  'Recent chats',
                  style: TextStyle(
                    color: Color(0xFF142B3B),
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Spacer(),
                Text(
                  '${_chats.length} conversations',
                  style: const TextStyle(
                    color: Color(0xFF82929A),
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 20),
              itemCount: _chats.length,
              separatorBuilder: (context, index) => const SizedBox(height: 4),
              itemBuilder: (context, index) {
                final chat = _chats[index];
                return _ChatTile(
                  chat: chat,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder: (context) => ChatPage(receiverName: chat.name),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ChatTile extends StatelessWidget {
  const _ChatTile({required this.chat, required this.onTap});

  final _DemoChat chat;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          child: Row(
            children: [
              Stack(
                children: [
                  CircleAvatar(
                    radius: 27,
                    backgroundColor: chat.color,
                    child:
                        chat.isGroup
                            ? const Icon(
                              Icons.groups_rounded,
                              color: Colors.white,
                            )
                            : Text(
                              chat.initials,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                  ),
                  if (chat.isOnline)
                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: Container(
                        width: 14,
                        height: 14,
                        decoration: BoxDecoration(
                          color: const Color(0xFF35B779),
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      chat.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Color(0xFF142B3B),
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      chat.message,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Color(0xFF71818A),
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    chat.time,
                    style: const TextStyle(
                      color: Color(0xFF82929A),
                      fontSize: 11,
                    ),
                  ),
                  const SizedBox(height: 7),
                  if (chat.unreadCount > 0)
                    Container(
                      constraints: const BoxConstraints(
                        minWidth: 20,
                        minHeight: 20,
                      ),
                      alignment: Alignment.center,
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      decoration: const BoxDecoration(
                        color: Color(0xFF18A999),
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        '${chat.unreadCount}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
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

class _DemoChat {
  const _DemoChat({
    required this.name,
    required this.initials,
    required this.message,
    required this.time,
    required this.color,
    this.unreadCount = 0,
    this.isOnline = false,
    this.isGroup = false,
  });

  final String name;
  final String initials;
  final String message;
  final String time;
  final Color color;
  final int unreadCount;
  final bool isOnline;
  final bool isGroup;
}
