import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/services/offline_cache_service.dart';
import '../../core/widgets/plainora_logo.dart';
import '../notices/data/notice_repository.dart';
import '../tasks/providers/checklist_provider.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final notices = ref.watch(noticesProvider);
    final categories = ref.watch(categoriesProvider);
    final tasks = ref.watch(checklistProvider);
    final pendingCount = tasks.where((t) => !t.isCompleted).length;
    final isOnline = ref.watch(connectivityProvider).valueOrNull ?? true;

    return Scaffold(
      appBar: AppBar(
        title: const PlainoraLogo(size: 32),
        actions: [
          IconButton(
            icon: const Icon(Icons.support_agent_rounded),
            tooltip: l10n.t('askAssistant'),
            onPressed: () => context.push('/assistant'),
          ),
          IconButton(
            icon: const Icon(Icons.admin_panel_settings_outlined),
            tooltip: 'Admin Dashboard',
            onPressed: () => context.push('/admin'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (!isOnline)
            Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: theme.colorScheme.tertiaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.cloud_off_rounded, size: 20),
                  const SizedBox(width: 8),
                  Expanded(child: Text(l10n.t('offlineBanner'))),
                ],
              ),
            ),
          Text(
            l10n.t('greeting'),
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            l10n.t('tagline'),
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),
          InkWell(
            onTap: () => context.go('/explore'),
            borderRadius: BorderRadius.circular(12),
            child: IgnorePointer(
              child: TextField(
                decoration: InputDecoration(
                  hintText: l10n.t('searchHint'),
                  prefixIcon: const Icon(Icons.search_rounded),
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            l10n.t('quickActions'),
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              ActionChip(
                avatar: const Icon(Icons.auto_awesome_rounded, size: 18),
                label: Text(l10n.t('simplifyNotice')),
                onPressed: () => context.go('/simplify'),
              ),
              ActionChip(
                avatar: const Icon(Icons.fact_check_outlined, size: 18),
                label: Text(l10n.t('checkEligibility')),
                onPressed: () => context.push('/eligibility'),
              ),
              ActionChip(
                avatar: const Icon(Icons.chat_outlined, size: 18),
                label: Text(l10n.t('askAssistant')),
                onPressed: () => context.push('/assistant'),
              ),
              ActionChip(
                avatar: const Icon(Icons.folder_shared_outlined, size: 18),
                label: const Text('Documents'),
                onPressed: () => context.push('/documents'),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: theme.colorScheme.primaryContainer,
                child: Text('$pendingCount'),
              ),
              title: Text(l10n.t('myTasks')),
              subtitle: Text('$pendingCount pending action items'),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => context.go('/tasks'),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            l10n.t('categories'),
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 92,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 10),
              itemBuilder: (context, index) {
                final cat = categories[index];
                return InkWell(
                  onTap: () => context.go('/explore'),
                  borderRadius: BorderRadius.circular(14),
                  child: Container(
                    width: 120,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surface,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: theme.colorScheme.outlineVariant
                            .withValues(alpha: 0.5),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          l10n.isTamil ? cat.nameTa : cat.nameEn,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.labelLarge?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${cat.noticeCount} notices',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 20),
          Text(
            l10n.t('recentNotices'),
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          ...notices.map((notice) {
            final daysLeft = notice.deadline?.difference(DateTime.now()).inDays;
            return Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                title: Text(
                  l10n.isTamil ? notice.titleTa : notice.titleEn,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: Text(
                  '${notice.department} • ${daysLeft != null ? '$daysLeft days left' : 'Open'}',
                ),
                trailing: notice.isVerified
                    ? Icon(
                        Icons.verified_rounded,
                        color: theme.colorScheme.secondary,
                      )
                    : null,
                onTap: () => context.push('/notice/${notice.id}'),
              ),
            );
          }),
        ],
      ),
    );
  }
}
