import '../main.dart';

final Map<String, Map<String, String>> translations = {
  'en': {
    'settings': 'Settings',
    'language': 'Language',
    'logout': 'Logout',
    'changePassword': 'Change Password',
    'editProfile': 'Edit Profile',
    'favorites': 'Favorites',
    'deleteAccount': 'Delete Account',

    'login': 'Login',
    'email': 'Email',
    'password': 'Password',
    'forgotPassword': 'Forgot Password?',
    'signUp': 'Sign Up',
    'welcome': 'Welcome Back',
  },

  'gu': {
    //profile screen
    'settings': 'સેટિંગ્સ',
    'language': 'ભાષા',
    'logout': 'લૉગઆઉટ',
    'changePassword': 'પાસવર્ડ બદલો',
    'editProfile': 'પ્રોફાઇલ સંપાદિત કરો',
    'favorites': 'મનપસંદ',
    'deleteAccount': 'એકાઉન્ટ કાઢી નાખો',

    //Login screen
    'login': 'લૉગિન',
    'email': 'ઈમેલ',
    'password': 'પાસવર્ડ',
    'forgotPassword': 'પાસવર્ડ ભૂલી ગયા?',
    'signUp': 'સાઇન અપ',
    'welcome': 'ફરી સ્વાગત છે',
  },

  'hi': {
    'settings': 'सेटिंग्स',
    'language': 'भाषा',
    'logout': 'लॉगआउट',
    'changePassword': 'पासवर्ड बदलें',
    'editProfile': 'प्रोफाइल संपादित करें',
    'favorites': 'पसंदीदा',
    'deleteAccount': 'खाता हटाएं',

    'login': 'लॉगिन',
    'email': 'ईमेल',
    'password': 'पासवर्ड',
    'forgotPassword': 'पासवर्ड भूल गए?',
    'signUp': 'साइन अप',
    'welcome': 'वापसी पर स्वागत है',
  },
};

String getText(String key) {
  return translations[
  languageController.locale.languageCode]?[key] ?? key;
}