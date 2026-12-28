import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/providers/app_settings_provider.dart';
import 'providers/bookmarks_history_provider.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final settings = ref.watch(appSettingsProvider);
    final bookmarks = ref.watch(bookmarksHistoryProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.t('profile'))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              leading: const CircleAvatar(child: Icon(Icons.person_rounded)),
              title: Text(settings.isGuest ? 'Guest Citizen' : 'Citizen Account'),
              subtitle: Text(
                'Bookmarks: ${bookmarks.bookmarkedIds.length} • History: ${bookmarks.recentlyViewedIds.length}',
              ),
            ),
          ),
          const SizedBox(height: 16),
          ListTile(
            leading: const Icon(Icons.folder_shared_outlined),
            title: const Text('Personal Document Manager'),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () => context.push('/documents'),
          ),
          ListTile(
            leading: const Icon(Icons.admin_panel_settings_outlined),
            title: const Text('Administrator Dashboard'),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () => context.push('/admin'),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.language_rounded),
            title: const Text('Language / மொழி'),
            trailing: SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'en', label: Text('EN')),
                ButtonSegment(value: 'ta', label: Text('தமிழ்')),
              ],
              selected: {settings.locale.languageCode},
              onSelectionChanged: (val) => ref
                  .read(appSettingsProvider.notifier)
                  .setLocale(Locale(val.first)),
            ),
          ),
          SwitchListTile(
            secondary: const Icon(Icons.contrast_rounded),
            title: const Text('High Contrast Mode'),
            value: settings.highContrast,
            onChanged: (v) =>
                ref.read(appSettingsProvider.notifier).setHighContrast(v),
          ),
          ListTile(
            leading: const Icon(Icons.dark_mode_outlined),
            title: const Text('Theme'),
            trailing: DropdownButton<ThemeMode>(
              value: settings.themeMode,
              items: const [
                DropdownMenuItem(value: ThemeMode.system, child: Text('System')),
                DropdownMenuItem(value: ThemeMode.light, child: Text('Light')),
                DropdownMenuItem(value: ThemeMode.dark, child: Text('Dark')),
              ],
              onChanged: (m) {
                if (m != null) {
                  ref.read(appSettingsProvider.notifier).setThemeMode(m);
                }
              },
            ),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.delete_sweep_outlined),
            title: const Text('Clear Browsing & Search History'),
            onTap: () {
              ref.read(bookmarksHistoryProvider.notifier).clearHistory();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('History cleared.')),
              );
            },
          ),
        ],
      ),
    );
  }
}
