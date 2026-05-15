// lib/screens/chat/chat_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/chat_provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common_widgets.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  static const _chats = [
    {'name': 'Tuan Tran', 'msg': "It's a beautiful place", 'time': '10:30 AM', 's': 10, 'uid': 'guide001'},
    {'name': 'Emmy',      'msg': 'We can start at 8am',   'time': '10:31 AM', 's': 11, 'uid': 'guide002'},
    {'name': 'Khai Ho',   'msg': 'See you tomorrow',       'time': '11:30 AM', 's': 12, 'uid': 'guide003'},
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
    body: CustomScrollView(slivers: [
      SliverAppBar(expandedHeight: 120, pinned: true, backgroundColor: AppColors.primary, automaticallyImplyLeading: false,
        flexibleSpace: FlexibleSpaceBar(titlePadding: const EdgeInsets.only(left: 16, bottom: 16),
          title: const Text('Chat', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20)),
          background: Stack(fit: StackFit.expand, children: [
            SafeImage('https://picsum.photos/600/150?random=169', fit: BoxFit.cover),
            Container(color: Colors.black26)]))),
      SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.fromLTRB(16,12,16,0),
        child: TextField(decoration: InputDecoration(hintText: 'Search Chat',
          prefixIcon: const Icon(Icons.search, color: AppColors.textGrey, size: 20),
          filled: true, fillColor: Colors.grey.shade100,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
          contentPadding: const EdgeInsets.symmetric(vertical: 10))))),
      SliverList(delegate: SliverChildBuilderDelegate((_, i) {
        final c = _chats[i];
        return Column(children: [
          ListTile(
            leading: SafeAvatar(url: 'https://picsum.photos/48/48?random=${c['s']}', radius: 24),
            title: Text(c['name'] as String, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
            subtitle: Text(c['msg'] as String, style: const TextStyle(color: AppColors.textGrey, fontSize: 12)),
            trailing: Text(c['time'] as String, style: const TextStyle(fontSize: 11, color: AppColors.textGrey)),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) =>
              ChatDetailScreen(otherUserId: c['uid'] as String, otherName: c['name'] as String, avatarSeed: c['s'] as int)))),
          const Divider(height: 0, indent: 72),
        ]);
      }, childCount: _chats.length)),
    ]),
  );
}

class ChatDetailScreen extends StatefulWidget {
  final String otherUserId, otherName;
  final int avatarSeed;
  const ChatDetailScreen({super.key, required this.otherUserId, required this.otherName, this.avatarSeed = 11});
  @override
  State<ChatDetailScreen> createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends State<ChatDetailScreen> {
  final _ctrl       = TextEditingController();
  final _scrollCtrl = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final myId = context.read<AuthProvider>().user?.id ?? '';
      context.read<ChatProvider>().startChat(myId: myId, otherId: widget.otherUserId);
    });
  }

  @override
  void dispose() { _ctrl.dispose(); _scrollCtrl.dispose(); context.read<ChatProvider>().stopChat(); super.dispose(); }

  Future<void> _send() async {
    final text = _ctrl.text.trim();
    if (text.isEmpty) return;
    final myId = context.read<AuthProvider>().user?.id ?? '';
    _ctrl.clear();
    await context.read<ChatProvider>().sendMessage(senderId: myId, receiverId: widget.otherUserId, content: text);
    if (_scrollCtrl.hasClients) _scrollCtrl.animateTo(_scrollCtrl.position.maxScrollExtent, duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
  }

  @override
  Widget build(BuildContext context) {
    final myId = context.watch<AuthProvider>().user?.id ?? '';
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(backgroundColor: Colors.white, foregroundColor: AppColors.textDark, elevation: 0.5,
        leading: IconButton(icon: const Icon(Icons.arrow_back, size: 22), onPressed: () => Navigator.pop(context)),
        title: Row(children: [SafeAvatar(url: 'https://picsum.photos/32/32?random=${widget.avatarSeed}', radius: 16), const SizedBox(width: 10),
          Text(widget.otherName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: AppColors.textDark))]),
        titleSpacing: 0),
      body: Column(children: [
        const Padding(padding: EdgeInsets.symmetric(vertical: 8), child: Text('Today', style: TextStyle(color: AppColors.textGrey, fontSize: 11))),
        Expanded(child: Consumer<ChatProvider>(builder: (_, chat, __) {
          if (chat.messages.isEmpty) return const Center(child: Text('Bắt đầu cuộc trò chuyện!', style: TextStyle(color: AppColors.textGrey)));
          return ListView.builder(controller: _scrollCtrl, padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: chat.messages.length,
            itemBuilder: (_, i) {
              final msg  = chat.messages[i];
              final isMe = msg.isMine(myId);
              return Padding(padding: const EdgeInsets.only(bottom: 10), child: Column(
                crossAxisAlignment: isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                children: [
                  Row(mainAxisAlignment: isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      if (!isMe) ...[SafeAvatar(url: 'https://picsum.photos/28/28?random=${widget.avatarSeed}', radius: 14), const SizedBox(width: 6)],
                      Container(constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.68),
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        decoration: BoxDecoration(color: isMe ? AppColors.primary : Colors.white,
                          borderRadius: BorderRadius.only(topLeft: const Radius.circular(16), topRight: const Radius.circular(16),
                            bottomLeft: Radius.circular(isMe ? 16 : 0), bottomRight: Radius.circular(isMe ? 0 : 16)),
                          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4)]),
                        child: Text(msg.content, style: TextStyle(color: isMe ? Colors.white : AppColors.textDark, fontSize: 13))),
                    ]),
                  const SizedBox(height: 2),
                  Text(msg.timeDisplay, style: const TextStyle(fontSize: 10, color: AppColors.textGrey)),
                ],
              ));
            });
        })),
        Container(color: Colors.white, padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          child: Row(children: [
            IconButton(icon: const Icon(Icons.image_outlined, color: AppColors.textGrey, size: 22), onPressed: () {}),
            Expanded(child: TextField(controller: _ctrl, decoration: const InputDecoration(hintText: 'Type message', border: InputBorder.none, contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 8)), onSubmitted: (_) => _send())),
            Consumer<ChatProvider>(builder: (_, chat, __) => GestureDetector(onTap: chat.isSending ? null : _send,
              child: Container(width: 36, height: 36, decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                child: chat.isSending ? const Padding(padding: EdgeInsets.all(8), child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2)) : const Icon(Icons.send, color: Colors.white, size: 16)))),
          ])),
      ]),
    );
  }
}
