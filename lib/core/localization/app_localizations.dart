import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = [
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ];

  static const List<Locale> supportedLocales = [
    Locale('en', ''),
    Locale('ta', ''),
  ];

  // App strings
  String get appTitle => _localizedValues[locale.languageCode]!['appTitle']!;
  String get welcomeBack => _localizedValues[locale.languageCode]!['welcomeBack']!;
  String get signInToAccount => _localizedValues[locale.languageCode]!['signInToAccount']!;
  String get createAccount => _localizedValues[locale.languageCode]!['createAccount']!;
  String get joinGramConnect => _localizedValues[locale.languageCode]!['joinGramConnect']!;
  String get adminPortal => _localizedValues[locale.languageCode]!['adminPortal']!;
  String get accessAdminDashboard => _localizedValues[locale.languageCode]!['accessAdminDashboard']!;
  String get emailOrPhone => _localizedValues[locale.languageCode]!['emailOrPhone']!;
  String get enterEmailOrPhone => _localizedValues[locale.languageCode]!['enterEmailOrPhone']!;
  String get password => _localizedValues[locale.languageCode]!['password']!;
  String get enterPassword => _localizedValues[locale.languageCode]!['enterPassword']!;
  String get login => _localizedValues[locale.languageCode]!['login']!;
  String get loginAsAdmin => _localizedValues[locale.languageCode]!['loginAsAdmin']!;
  String get dontHaveAccount => _localizedValues[locale.languageCode]!['dontHaveAccount']!;
  String get signUp => _localizedValues[locale.languageCode]!['signUp']!;
  String get alreadyHaveAccount => _localizedValues[locale.languageCode]!['alreadyHaveAccount']!;
  String get notAnAdmin => _localizedValues[locale.languageCode]!['notAnAdmin']!;
  String get home => _localizedValues[locale.languageCode]!['home']!;
  String get complaints => _localizedValues[locale.languageCode]!['complaints']!;
  String get garbage => _localizedValues[locale.languageCode]!['garbage']!;
  String get history => _localizedValues[locale.languageCode]!['history']!;
  String get notifications => _localizedValues[locale.languageCode]!['notifications']!;
  String get profile => _localizedValues[locale.languageCode]!['profile']!;
  String get newComplaint => _localizedValues[locale.languageCode]!['newComplaint']!;
  String get myComplaints => _localizedValues[locale.languageCode]!['myComplaints']!;
  String get complaintDetails => _localizedValues[locale.languageCode]!['complaintDetails']!;
  String get selectCategory => _localizedValues[locale.languageCode]!['selectCategory']!;
  String get garbageCollectionCategory => _localizedValues[locale.languageCode]!['garbageCollection']!;
  String get waterSupply => _localizedValues[locale.languageCode]!['waterSupply']!;
  String get electricity => _localizedValues[locale.languageCode]!['electricity']!;
  String get drainage => _localizedValues[locale.languageCode]!['drainage']!;
  String get roadDamage => _localizedValues[locale.languageCode]!['roadDamage']!;
  String get healthServices => _localizedValues[locale.languageCode]!['healthServices']!;
  String get transportation => _localizedValues[locale.languageCode]!['transportation']!;
  String get description => _localizedValues[locale.languageCode]!['description']!;
  String get location => _localizedValues[locale.languageCode]!['location']!;
  String get district => _localizedValues[locale.languageCode]!['district']!;
  String get panchayat => _localizedValues[locale.languageCode]!['panchayat']!;
  String get village => _localizedValues[locale.languageCode]!['village']!;
  String get ward => _localizedValues[locale.languageCode]!['ward']!;
  String get submitComplaint => _localizedValues[locale.languageCode]!['submitComplaint']!;
  String get pending => _localizedValues[locale.languageCode]!['pending']!;
  String get inProgress => _localizedValues[locale.languageCode]!['inProgress']!;
  String get resolved => _localizedValues[locale.languageCode]!['resolved']!;
  String get editProfile => _localizedValues[locale.languageCode]!['editProfile']!;
  String get changePassword => _localizedValues[locale.languageCode]!['changePassword']!;
  String get notificationSettings => _localizedValues[locale.languageCode]!['notificationSettings']!;
  String get language => _localizedValues[locale.languageCode]!['language']!;
  String get helpSupport => _localizedValues[locale.languageCode]!['helpSupport']!;
  String get about => _localizedValues[locale.languageCode]!['about']!;
  String get logout => _localizedValues[locale.languageCode]!['logout']!;
  String get english => _localizedValues[locale.languageCode]!['english']!;
  String get tamil => _localizedValues[locale.languageCode]!['tamil']!;
  String get enterVerificationCode => _localizedValues[locale.languageCode]!['enterVerificationCode']!;
  String get otpSentTo => _localizedValues[locale.languageCode]!['otpSentTo']!;
  String get verifyCode => _localizedValues[locale.languageCode]!['verifyCode']!;
  String get didntReceiveCode => _localizedValues[locale.languageCode]!['didntReceiveCode']!;
  String get resend => _localizedValues[locale.languageCode]!['resend']!;

  static const Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'appTitle': 'GramConnect',
      'welcomeBack': 'Welcome Back',
      'signInToAccount': 'Sign in to your account',
      'createAccount': 'Create Account',
      'joinGramConnect': 'Join GramConnect to report civic issues',
      'adminPortal': 'Admin Portal',
      'accessAdminDashboard': 'Access administrative dashboard',
      'emailOrPhone': 'Email or Phone Number',
      'enterEmailOrPhone': 'Enter your email or phone',
      'password': 'Password',
      'enterPassword': 'Enter your password',
      'login': 'Login',
      'loginAsAdmin': 'Login as Admin',
      'dontHaveAccount': 'Don\'t have an account?',
      'signUp': 'Sign Up',
      'alreadyHaveAccount': 'Already have an account?',
      'notAnAdmin': 'Not an admin?',
      'home': 'Home',
      'complaints': 'Complaints',
      'garbage': 'Garbage',
      'history': 'History',
      'notifications': 'Notifications',
      'profile': 'Profile',
      'newComplaint': 'New Complaint',
      'myComplaints': 'My Complaints',
      'complaintDetails': 'Complaint Details',
      'selectCategory': 'Select Category',
      'garbageCollection': 'Garbage Collection',
      'waterSupply': 'Water Supply',
      'electricity': 'Electricity',
      'drainage': 'Drainage',
      'roadDamage': 'Road Damage',
      'healthServices': 'Health Services',
      'transportation': 'Transportation',
      'description': 'Description',
      'location': 'Location',
      'district': 'District',
      'panchayat': 'Panchayat',
      'village': 'Village',
      'ward': 'Ward',
      'submitComplaint': 'Submit Complaint',
      'pending': 'Pending',
      'inProgress': 'In Progress',
      'resolved': 'Resolved',
      'editProfile': 'Edit Profile',
      'changePassword': 'Change Password',
      'notificationSettings': 'Notification Settings',
      'language': 'Language',
      'helpSupport': 'Help & Support',
      'about': 'About',
      'logout': 'Logout',
      'english': 'English',
      'tamil': 'தமிழ்',
      'enterVerificationCode': 'Enter Verification Code',
      'otpSentTo': 'We sent a 6-digit code to',
      'verifyCode': 'Verify Code',
      'didntReceiveCode': 'Didn\'t receive code?',
      'resend': 'Resend',
    },
    'ta': {
      'appTitle': 'கிராம்கனெக்ட்',
      'welcomeBack': 'மீண்டும் வரவேற்கிறோம்',
      'signInToAccount': 'உங்கள் கணக்கில் உள்நுழையவும்',
      'createAccount': 'கணக்கு உருவாக்கவும்',
      'joinGramConnect': 'குடிமக்கள் பிரச்சினைகளை தெரிவிக்க கிராம்கனெக்ட்டில் சேரவும்',
      'adminPortal': 'நிர்வாக போர்ட்டல்',
      'accessAdminDashboard': 'நிர்வாக டாஷ்போர்டை அணுகவும்',
      'emailOrPhone': 'மின்னஞ்சல் அல்லது தொலைபேசி எண்',
      'enterEmailOrPhone': 'உங்கள் மின்னஞ்சல் அல்லது தொலைபேசியை உள்ளிடவும்',
      'password': 'கடவுச்சொல்',
      'enterPassword': 'உங்கள் கடவுச்சொல்லை உள்ளிடவும்',
      'login': 'உள்நுழைய',
      'loginAsAdmin': 'நிர்வாகியாக உள்நுழையவும்',
      'dontHaveAccount': 'கணக்கு இல்லையா?',
      'signUp': 'பதிவு செய்யவும்',
      'alreadyHaveAccount': 'ஏற்கனவே கணக்கு உள்ளதா?',
      'notAnAdmin': 'நிர்வாகி அல்லவா?',
      'home': 'முகப்பு',
      'complaints': 'புகார்கள்',
      'garbage': 'குப்பை',
      'history': 'வரலாறு',
      'notifications': 'அறிவிப்புகள்',
      'profile': 'சுயவிவரம்',
      'newComplaint': 'புதிய புகார்',
      'myComplaints': 'என் புகார்கள்',
      'complaintDetails': 'புகார் விவரங்கள்',
      'selectCategory': 'வகையை தேர்ந்தெடுக்கவும்',
      'garbageCollection': 'குப்பை சேகரிப்பு',
      'waterSupply': 'நீர் வழங்கல்',
      'electricity': 'மின்சாரம்',
      'drainage': 'வடிகால்',
      'roadDamage': 'சாலை சேதம்',
      'healthServices': 'சுகாதார சேவைகள்',
      'transportation': 'போக்குவரத்து',
      'description': 'விளக்கம்',
      'location': 'இடம்',
      'district': 'மாவட்டம்',
      'panchayat': 'பஞ்சாயத்து',
      'village': 'கிராமம்',
      'ward': 'வார்டு',
      'submitComplaint': 'புகார் சமர்ப்பிக்கவும்',
      'pending': 'நிலுவையில்',
      'inProgress': 'செயல்பாட்டில்',
      'resolved': 'தீர்க்கப்பட்டது',
      'editProfile': 'சுயவிவரத்தை திருத்தவும்',
      'changePassword': 'கடவுச்சொல்லை மாற்றவும்',
      'notificationSettings': 'அறிவிப்பு அமைப்புகள்',
      'language': 'மொழி',
      'helpSupport': 'உதவி மற்றும் ஆதரவு',
      'about': 'பற்றி',
      'logout': 'வெளியேறு',
      'english': 'English',
      'tamil': 'தமிழ்',
      'enterVerificationCode': 'சரிபார்ப்பு குறியீட்டை உள்ளிடவும்',
      'otpSentTo': '6-இலக்க குறியீடு அனுப்பப்பட்டது',
      'verifyCode': 'குறியீட்டை சரிபார்க்கவும்',
      'didntReceiveCode': 'குறியீடு வரவில்லையா?',
      'resend': 'மீண்டும் அனுப்பவும்',
    },
  };
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['en', 'ta'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(AppLocalizations(locale));
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}