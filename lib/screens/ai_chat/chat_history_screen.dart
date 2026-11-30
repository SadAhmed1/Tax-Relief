import 'package:flutter/material.dart';

import '../../widgets/common_widgets.dart';
import 'ai_chat_widgets.dart';
import 'components/chat_history_controls.dart';
import 'components/chat_history_widgets.dart';
import 'components/delete_chat_dialogs.dart';
import 'new_chat_screen.dart';

class ChatHistoryScreen extends StatefulWidget {
  final bool empty;

  const ChatHistoryScreen({super.key, this.empty = false});

  @override
  State<ChatHistoryScreen> createState() => _ChatHistoryScreenState();
}

class _ChatHistoryScreenState extends State<ChatHistoryScreen> {
  final _searchController = TextEditingController();
  int _filterIndex = 0;
  late List<Conversation> _conversations;

  static const _filters = ['All', 'Today', 'This Week', 'This Month'];

  @override
  void initState() {
    super.initState();
    _conversations = widget.empty
        ? []
        : List.generate(
            9,
            (i) => Conversation(
              title:
                  i == 1 ? 'Home office deduction' : 'Income Tax Calculation',
              subtitle: i == 1
                  ? 'You can deduct a portion of…'
                  : 'Here’s how to calculate your income tax..',
              time: i == 1 ? '2 h' : '26 minutes',
            ),
          );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Conversation> get _visible {
    final q = _searchController.text.trim().toLowerCase();
    if (q.isEmpty) return _conversations;
    return _conversations.where((c) => c.title.toLowerCase().contains(q)).toList();
  }

  Future<void> _confirmDelete(Conversation conversation) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      barrierColor: const Color(0xFF1F2937).withValues(alpha: 0.45),
      builder: (context) => DeleteChatDialog(title: conversation.title),
    );
    if (shouldDelete == true) {
      setState(() => _conversations.remove(conversation));
    }
  }

  Future<void> _confirmDeleteAll() async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      barrierColor: const Color(0xFF1F2937).withValues(alpha: 0.45),
      builder: (context) => const DeleteAllChatsDialog(),
    );
    if (shouldDelete == true) {
      setState(() => _conversations.clear());
    }
  }

  @override
  Widget build(BuildContext context) {
    final visible = _visible;

    return Scaffold(
      body: SkyGradientBackground(
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Row(
                  children: [
                    CircularBackButton(
                      backgroundColor: Colors.white.withValues(alpha: 0.75),
                      iconColor: const Color(0xFF111827),
                      onPressed: () => Navigator.of(context).maybePop(),
                    ),
                    const SizedBox(width: 16),
                    Text(
                      'Chat History',
                      style: pjs(
                        size: 22,
                        weight: FontWeight.w700,
                        color: const Color(0xFF111827),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: HistorySearchField(
                  controller: _searchController,
                  onChanged: (_) => setState(() {}),
                ),
              ),
              const SizedBox(height: 16),
              HistoryFilterChips(
                labels: _filters,
                selected: _filterIndex,
                onSelected: (i) => setState(() => _filterIndex = i),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: visible.isEmpty
                    ? EmptyHistory(
                        onStartChat: () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => const NewChatScreen(),
                          ),
                        ),
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.fromLTRB(18, 0, 18, 12),
                        itemCount: visible.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 10),
                        itemBuilder: (context, index) {
                          final conversation = visible[index];
                          return ConversationTile(
                            conversation: conversation,
                            onLongPress: () => _confirmDelete(conversation),
                          );
                        },
                      ),
              ),
              if (visible.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 4, 18, 14),
                  child: DeleteOlderChatsTile(onTap: _confirmDeleteAll),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
