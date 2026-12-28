import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/l10n/app_localizations.dart';
import '../notices/data/notice_repository.dart';
import '../profile/providers/bookmarks_history_provider.dart';

class ExploreScreen extends ConsumerStatefulWidget {
  const ExploreScreen({super.key});

  @override
  ConsumerState<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends ConsumerState<ExploreScreen> {
  final _searchCtrl = TextEditingController();
  String _selectedCategory = 'all';
  bool _verifiedOnly = false;
  String _sortBy = 'newest';

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final categories = ref.watch(categoriesProvider);
    final allNotices = ref.watch(noticesProvider);
    final recentSearches = ref.watch(bookmarksHistoryProvider).searchHistory;
    final query = _searchCtrl.text.trim().toLowerCase();

    final filtered = allNotices.where((n) {
      if (_selectedCategory != 'all' && n.categoryId != _selectedCategory) {
        return false;
      }
      if (_verifiedOnly && !n.isVerified) return false;
      if (query.isEmpty) return true;
      return n.titleEn.toLowerCase().contains(query) ||
          n.titleTa.toLowerCase().contains(query) ||
          n.department.toLowerCase().contains(query) ||
          n.location.toLowerCase().contains(query);
    }).toList();

    if (_sortBy == 'deadline') {
      filtered.sort((a, b) => (a.deadline ?? DateTime(2099))
          .compareTo(b.deadline ?? DateTime(2099)));
    } else {
      filtered.sort((a, b) => b.publishedAt.compareTo(a.publishedAt));
    }

    return Scaffold(
      appBar: AppBar(title: Text(l10n.t('explore'))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _searchCtrl,
            decoration: InputDecoration(
              hintText: l10n.t('searchHint'),
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: query.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear_rounded),
                      onPressed: () {
                        _searchCtrl.clear();
                        setState(() {});
                      },
                    )
                  : null,
            ),
            onChanged: (_) => setState(() {}),
            onSubmitted: (val) =>
                ref.read(bookmarksHistoryProvider.notifier).addSearch(val),
          ),
          if (recentSearches.isNotEmpty && query.isEmpty) ...[
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              children: recentSearches
                  .take(4)
                  .map(
                    (s) => ActionChip(
                      label: Text(s),
                      onPressed: () {
                        _searchCtrl.text = s;
                        setState(() {});
                      },
                    ),
                  )
                  .toList(),
            ),
          ],
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                FilterChip(
                  label: const Text('All'),
                  selected: _selectedCategory == 'all',
                  onSelected: (_) => setState(() => _selectedCategory = 'all'),
                ),
                const SizedBox(width: 8),
                ...categories.map(
                  (c) => Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text(l10n.isTamil ? c.nameTa : c.nameEn),
                      selected: _selectedCategory == c.id,
                      onSelected: (_) =>
                          setState(() => _selectedCategory = c.id),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              FilterChip(
                label: const Text('Verified Only'),
                selected: _verifiedOnly,
                onSelected: (v) => setState(() => _verifiedOnly = v),
              ),
              const Spacer(),
              DropdownButton<String>(
                value: _sortBy,
                items: const [
                  DropdownMenuItem(value: 'newest', child: Text('Newest')),
                  DropdownMenuItem(
                      value: 'deadline', child: Text('Nearest Deadline')),
                ],
                onChanged: (v) => setState(() => _sortBy = v ?? 'newest'),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (filtered.isEmpty)
            const Padding(
              padding: EdgeInsets.all(32),
              child: Center(child: Text('No matching notices found.')),
            )
          else
            ...filtered.map(
              (n) => Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  title: Text(
                    l10n.isTamil ? n.titleTa : n.titleEn,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text('${n.department} • ${n.location}'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => context.push('/notice/${n.id}'),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
