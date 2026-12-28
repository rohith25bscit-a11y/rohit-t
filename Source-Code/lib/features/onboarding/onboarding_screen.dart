import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/providers/app_settings_provider.dart';
import '../../core/widgets/plainora_logo.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _finish({bool asGuest = true}) async {
    await ref
        .read(appSettingsProvider.notifier)
        .completeOnboarding(asGuest: asGuest);
    if (mounted) {
      context.go('/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(appSettingsProvider);
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    final pages = [
      (
        icon: Icons.auto_awesome_rounded,
        title: l10n.isTamil
            ? 'அரசு அறிவிப்புகள் எளிய மொழியில்'
            : 'Public Notices, Simply Explained',
        desc: l10n.isTamil
            ? 'சிக்கலான அரசு சுற்றறிக்கைகள் மற்றும் அறிவிப்புகளை எளிய தமிழ் மற்றும் ஆங்கிலத்தில் புரிந்து கொள்ளுங்கள்.'
            : 'Turn complex government circulars, schemes, and deadlines into clear, actionable steps.',
      ),
      (
        icon: Icons.checklist_rounded,
        title: l10n.isTamil
            ? 'தகுதி மற்றும் ஆவண சரிபார்ப்பு'
            : 'Check Eligibility & Track Tasks',
        desc: l10n.isTamil
            ? 'தேவையான ஆவணங்கள், கட்டணங்கள் மற்றும் கடைசி தேதிகளை ஒரே இடத்தில் கண்காணிக்கவும்.'
            : 'Verify if you qualify, see required documents, and get reminders before deadlines.',
      ),
      (
        icon: Icons.accessibility_new_rounded,
        title: l10n.isTamil
            ? 'உங்கள் மொழி & அணுகல்தன்மை'
            : 'Choose Language & Accessibility',
        desc: l10n.isTamil
            ? 'தமிழ் / ஆங்கிலம், குரல் வாசிப்பு (TTS) மற்றும் எழுத்து அளவை அமைக்கவும்.'
            : 'Select Tamil or English, high contrast, and text size for comfortable reading.',
      ),
    ];

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const PlainoraLogo(size: 36),
                  SegmentedButton<String>(
                    segments: const [
                      ButtonSegment(value: 'en', label: Text('EN')),
                      ButtonSegment(value: 'ta', label: Text('தமிழ்')),
                    ],
                    selected: {settings.locale.languageCode},
                    onSelectionChanged: (val) {
                      ref
                          .read(appSettingsProvider.notifier)
                          .setLocale(Locale(val.first));
                    },
                  ),
                ],
              ),
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: pages.length,
                  onPageChanged: (i) => setState(() => _currentPage = i),
                  itemBuilder: (context, index) {
                    final item = pages[index];
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircleAvatar(
                          radius: 52,
                          backgroundColor: theme.colorScheme.primaryContainer,
                          child: Icon(
                            item.icon,
                            size: 52,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                        const SizedBox(height: 28),
                        Text(
                          item.title,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          item.desc,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyLarge?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                        if (index == 2) ...[
                          const SizedBox(height: 24),
                          SwitchListTile(
                            title: const Text('High Contrast Mode'),
                            value: settings.highContrast,
                            onChanged: (v) => ref
                                .read(appSettingsProvider.notifier)
                                .setHighContrast(v),
                          ),
                        ],
                      ],
                    );
                  },
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  pages.length,
                  (i) => Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: _currentPage == i ? 24 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: _currentPage == i
                          ? theme.colorScheme.primary
                          : theme.colorScheme.outlineVariant,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => _finish(asGuest: true),
                      child: Text(l10n.t('continueGuest')),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton(
                      onPressed: () {
                        if (_currentPage < pages.length - 1) {
                          _pageController.nextPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeOut,
                          );
                        } else {
                          _finish(asGuest: false);
                        }
                      },
                      child: Text(
                        _currentPage < pages.length - 1
                            ? 'Next'
                            : l10n.t('getStarted'),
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
