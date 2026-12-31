
import '../core/enums/app_mode.dart';
import '../core/models/language_model.dart';

class AppConstants {
  static const String appName = 'App ';
  static const double appVersion = 7.2;
  static const AppMode appMode = AppMode.release;
  static const String fontFamily = 'Exo';

  static const String baseUrl = 'http://10.0.2.2/wholesale-hub-admin';
 
  // Shared Key
  static const String theme = 'theme';
  static const String token = 'token';
  static const String countryCode = 'country_code';
  static const String languageCode = 'language_code';
  static const String cartList = 'cart_list';
  static const String userPassword = 'user_password';
  static const String userAddress = 'user_address';
  static const String userNumber = 'user_number';
  static const String searchAddress = 'search_address';
  static const String topic = 'market';
  static const String onBoardingSkip = 'on_boarding_skip';
  static const String langSkip = 'lang_skip';
  static const String userId = 'user_id';
  static const String cookingManagement = 'cookies_management';
  static const String placeOrderData = 'place_order_data';

  static List<LanguageModel> languages = [
    LanguageModel(
        languageName: 'English',
        countryCode: 'US',
        languageCode: 'en'),
    LanguageModel(
        languageName: 'Arabic',
        countryCode: 'SA',
        languageCode: 'ar'),
  ];
}
