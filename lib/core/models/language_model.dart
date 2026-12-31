
class LanguageModel {
  String? _languageName;
  String? _languageCode;
  String? _countryCode;


  LanguageModel({required String languageName, required String languageCode, required String countryCode}) {
    _languageName = languageName;
    _languageCode = languageCode;
    _countryCode = countryCode;
  }

  String? get countryCode => _countryCode;
  String? get languageCode => _languageCode;
  String? get languageName => _languageName;
}
