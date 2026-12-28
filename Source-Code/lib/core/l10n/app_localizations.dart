import 'package:flutter/material.dart';

/// English & Tamil localization helper for Plainora.
class AppLocalizations {
  AppLocalizations(this.locale);

  final Locale locale;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations) ??
        AppLocalizations(const Locale('en'));
  }

  bool get isTamil => locale.languageCode == 'ta';

  static const Map<String, Map<String, String>> _strings = {
    'en': {
      'appName': 'Plainora',
      'tagline': 'Public Notices, Simply Explained',
      'home': 'Home',
      'explore': 'Explore',
      'simplify': 'Simplify',
      'myTasks': 'My Tasks',
      'profile': 'Profile',
      'greeting': 'Welcome, Citizen',
      'searchHint': 'Search notices, schemes, departments...',
      'recentNotices': 'Recent Notices',
      'categories': 'Categories',
      'deadlines': 'Upcoming Deadlines',
      'quickActions': 'Quick Actions',
      'simplifyNotice': 'Simplify a Notice',
      'uploadPdf': 'Upload PDF / Scan',
      'checkEligibility': 'Check Eligibility',
      'askAssistant': 'Ask AI Assistant',
      'getStarted': 'Get Started',
      'continueGuest': 'Continue as Guest',
      'offlineBanner': 'Offline mode: showing cached notices',
    },
    'ta': {
      'appName': 'பிளெய்னோரா (Plainora)',
      'tagline': 'அரசு அறிவிப்புகள், எளிய தமிழில்',
      'home': 'முகப்பு',
      'explore': 'ஆராய்க',
      'simplify': 'எளிமையாக்கு',
      'myTasks': 'என் பணிகள்',
      'profile': 'சுயவிவரம்',
      'greeting': 'வணக்கம், குடிமகனே',
      'searchHint': 'அறிவிப்புகள், திட்டங்கள், துறைகளைத் தேடுங்கள்...',
      'recentNotices': 'சமீபத்திய அறிவிப்புகள்',
      'categories': 'வகைகள்',
      'deadlines': 'வரவிருக்கும் கடைசி தேதிகள்',
      'quickActions': 'விரைவு செயல்கள்',
      'simplifyNotice': 'அறிவிப்பை எளிமையாக்கு',
      'uploadPdf': 'PDF / ஸ்கேன் பதிவேற்று',
      'checkEligibility': 'தகுதியைச் சரிபார்',
      'askAssistant': 'AI உதவியாளரிடம் கேள்',
      'getStarted': 'தொடங்குங்கள்',
      'continueGuest': 'விருந்தினராகத் தொடரவும்',
      'offlineBanner': 'ஆஃப்லைன் நிலை: சேமிக்கப்பட்ட அறிவிப்புகள்',
    },
  };

  String t(String key) {
    final lang = isTamil ? 'ta' : 'en';
    return _strings[lang]?[key] ?? _strings['en']?[key] ?? key;
  }
}

class AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => ['en', 'ta'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async => AppLocalizations(locale);

  @override
  bool shouldReload(covariant LocalizationsDelegate<AppLocalizations> old) =>
      false;
}
