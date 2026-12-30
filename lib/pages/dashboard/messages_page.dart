import 'package:material_ui/material_ui.dart';

import '../../constants/app_colors.dart';

class MessagesPage extends StatelessWidget {
  const MessagesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Your conversations',
          style: TextStyle(
            color: AppColors.textDark,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'Keep project conversations in one place.',
          style: TextStyle(color: AppColors.textGrey),
        ),
        const SizedBox(height: 16),
        const _ConversationTile(
          initials: 'AS',
          name: 'Aarav Sharma',
          project: 'Mobile app UI redesign',
          message: 'Could you share the first design draft?',
          time: '10:42 AM',
          unread: true,
        ),
        const _ConversationTile(
          initials: 'MG',
          name: 'Maya Gurung',
          project: 'Business website',
          message: 'The milestone is ready for your review.',
          time: 'Yesterday',
        ),
        const _ConversationTile(
          initials: 'ST',
          name: 'Suman Thapa',
          project: 'Delivery app',
          message: 'Thanks, that works for us.',
          time: 'Mon',
        ),
      ],
    );
  }
}

class _ConversationTile extends StatelessWidget {
  const _ConversationTile({
    required this.initials,
    required this.name,
    required this.project,
    required this.message,
    required this.time,
    this.unread = false,
  });

  final String initials;
  final String name;
  final String project;
  final String message;
  final String time;
  final bool unread;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.fieldFill,
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        leading: CircleAvatar(
          backgroundColor: AppColors.background,
          child: Text(
            initials,
            style: const TextStyle(
              color: AppColors.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        title: Text(
          name,
          style: const TextStyle(
            color: AppColors.textDark,
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(project, style: const TextStyle(color: AppColors.primary)),
            const SizedBox(height: 3),
            Text(
              message,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: AppColors.textGrey),
            ),
          ],
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              time,
              style: const TextStyle(color: AppColors.textGrey, fontSize: 11),
            ),
            if (unread)
              const Padding(
                padding: EdgeInsets.only(top: 6),
                child: Icon(Icons.circle, size: 9, color: AppColors.primary),
              ),
          ],
        ),
      ),
    );
  }
}
