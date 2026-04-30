import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  /// Access localization anywhere in the app
  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(
      context,
      AppLocalizations,
    )!;
  }

  /// Delegate used by Flutter
  static const LocalizationsDelegate<AppLocalizations> delegate =
  _AppLocalizationsDelegate();

  /// Translated values
  static final Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'appTitle': 'EyeCare+',
      'register': 'Register',
      'login': 'Login',
      'fullName': 'Full Name',
      'email': 'Email',
      'password': 'Password',
      'confirmPassword': 'Confirm Password',
      'selectRole': 'Select Role',
      'patient': 'Patient',
      'doctor': 'Doctor',
      'createAccount': 'Create Account',
      'alreadyHaveAccount': 'Already have an account? Login',
      'welcome': 'Welcome',
      'doctorDashboard': 'Doctor Dashboard',
      'viewAppointments': 'View Appointments',
      'viewReports': 'View Reports',
      'logout': 'Logout',
      'appointments': 'Appointments',
      'eyeReports': 'Eye Reports',
      'viewPatientBookings': 'View patient bookings',
      'reviewReports': 'Review reports',



    },

    'hi': {
      'appTitle': 'आई केयर प्लस',
      'register': 'रजिस्टर',
      'login': 'लॉगिन',
      'fullName': 'पूरा नाम',
      'email': 'ईमेल',
      'password': 'पासवर्ड',
      'confirmPassword': 'पासवर्ड की पुष्टि करें',
      'selectRole': 'भूमिका चुनें',
      'patient': 'मरीज़',
      'doctor': 'डॉक्टर',
      'createAccount': 'खाता बनाएँ',
      'alreadyHaveAccount': 'पहले से खाता है? लॉगिन करें',
      'welcome': 'स्वागत है',
      'doctorDashboard': 'डॉक्टर डैशबोर्ड',
      'viewAppointments': 'अपॉइंटमेंट देखें',
      'viewReports': 'रिपोर्ट देखें',
      'logout': 'लॉगआउट',
      'appointments': 'अपॉइंटमेंट',
      'eyeReports': 'आंखों की रिपोर्ट',
      'viewPatientBookings': 'मरीजों की बुकिंग देखें',
      'reviewReports': 'रिपोर्ट की समीक्षा करें',

    },
  };

  // 🔹 Getters used in UI
  String get appTitle => _localizedValues[locale.languageCode]!['appTitle']!;
  String get register => _localizedValues[locale.languageCode]!['register']!;
  String get login => _localizedValues[locale.languageCode]!['login']!;
  String get fullName => _localizedValues[locale.languageCode]!['fullName']!;
  String get email => _localizedValues[locale.languageCode]!['email']!;
  String get password => _localizedValues[locale.languageCode]!['password']!;
  String get confirmPassword =>
      _localizedValues[locale.languageCode]!['confirmPassword']!;
  String get selectRole =>
      _localizedValues[locale.languageCode]!['selectRole']!;
  String get patient => _localizedValues[locale.languageCode]!['patient']!;
  String get doctor => _localizedValues[locale.languageCode]!['doctor']!;
  String get createAccount =>
      _localizedValues[locale.languageCode]!['createAccount']!;
  String get alreadyHaveAccount =>
      _localizedValues[locale.languageCode]!['alreadyHaveAccount']!;
  String get welcome => _localizedValues[locale.languageCode]!['welcome']!;
  String get doctorDashboard =>
      _localizedValues[locale.languageCode]!['doctorDashboard']!;

  String get viewAppointments =>
      _localizedValues[locale.languageCode]!['viewAppointments']!;

  String get viewReports =>
      _localizedValues[locale.languageCode]!['viewReports']!;

  String get logout =>
      _localizedValues[locale.languageCode]!['logout']!;

  String get appointments =>
      _localizedValues[locale.languageCode]!['appointments']!;

  String get viewPatientBookings =>
      _localizedValues[locale.languageCode]!['viewPatientBookings']!;

  String get eyeReports =>
      _localizedValues[locale.languageCode]!['eyeReports']!;

  String get reviewReports =>
      _localizedValues[locale.languageCode]!['reviewReports']!;

}

/// 🔹 Delegate class (DO NOT MODIFY)
class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['en', 'hi'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_) => false;
}
