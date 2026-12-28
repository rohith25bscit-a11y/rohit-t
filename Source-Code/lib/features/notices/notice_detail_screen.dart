import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/services/tts_service.dart';
import '../notices/data/notice_repository.dart';
import '../profile/providers/bookmarks_history_provider.dart';
import '../tasks/providers/checklist_provider.dart';

class NoticeDetailScreen extends ConsumerWidget {
  const NoticeDetailScreen({super.key, required this.noticeId});

  final String noticeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final notices = ref.watch(noticesProvider);
    final notice = notices.firstWhere(
      (n) => n.id == noticeId,
      orElse: () => notices.first,
    );
    final isBookmarked =
        ref.watch(bookmarksHistoryProvider).bookmarkedIds.contains(notice.id);

    final summaryText = l10n.isTamil
        ? notice.simplified.summaryTa
        : notice.simplified.summaryEn;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notice Details'),
        actions: [
          IconButton(
            icon: Icon(
              isBookmarked ? Icons.bookmark_rounded : Icons.bookmark_outline,
            ),
            onPressed: () => ref
                .read(bookmarksHistoryProvider.notifier)
                .toggleBookmark(notice.id),
          ),
          IconButton(
            icon: const Icon(Icons.volume_up_rounded),
            tooltip: 'Read Aloud',
            onPressed: () => TtsService.speak(
              summaryText,
              languageCode: l10n.locale.languageCode,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.share_rounded),
            onPressed: () => Share.share(
              '${notice.titleEn}\n${notice.simplified.summaryEn}\nSource: ${notice.sourceUrl}',
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              if (notice.isVerified)
                Chip(
                  avatar: const Icon(Icons.verified_rounded, size: 16),
                  label: const Text('Verified Official Source'),
                ),
              const SizedBox(width: 8),
              Chip(label: Text(notice.location)),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            l10n.isTamil ? notice.titleTa : notice.titleEn,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            notice.department,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),
          Card(
            color: theme.colorScheme.primaryContainer.withValues(alpha: 0.4),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Plain-Language Summary',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(summaryText),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          _SectionList(
            title: 'Eligibility',
            items: notice.simplified.eligibility,
            icon: Icons.check_circle_outline,
          ),
          _SectionList(
            title: 'Required Documents',
            items: notice.simplified.requiredDocuments,
            icon: Icons.description_outlined,
          ),
          _SectionList(
            title: 'Application Steps',
            items: notice.simplified.applicationSteps,
            icon: Icons.format_list_numbered_rounded,
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.payments_outlined),
              title: const Text('Fees'),
              subtitle: Text(notice.simplified.fees),
            ),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            icon: const Icon(Icons.add_task_rounded),
            label: const Text('Add Steps to My Checklist'),
            onPressed: () {
              for (final step in notice.simplified.applicationSteps) {
                ref.read(checklistProvider.notifier).addTask(
                      title: step,
                      noticeId: notice.id,
                      dueDate: notice.deadline,
                    );
              }
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Added application steps to My Tasks.'),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _SectionList extends StatelessWidget {
  const _SectionList({
    required this.title,
    required this.items,
    required this.icon,
  });

  final String title;
  final List<String> items;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            ...items.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(icon, size: 18),
                    const SizedBox(width: 8),
                    Expanded(child: Text(item)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
