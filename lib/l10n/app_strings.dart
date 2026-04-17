import 'package:flutter/material.dart';

// Uygulamanın merkezi dil sözlüğü. Kod tekrarını önler.
class AppStrings {
  final Locale locale;
  AppStrings(this.locale);

  // İstenilen sayfadan metinlere anında ulaşmayı sağlar.
  static AppStrings of(BuildContext context) {
    return Localizations.of<AppStrings>(context, AppStrings)!;
  }

  bool get _isTr => locale.languageCode == 'tr';

  String get appTitle => 'CIPHER';
  String get searchHint => _isTr ? 'Sistemde ara...' : 'Search logs...';
  String get vaultTitle => _isTr ? 'LOG KASASI' : 'LOG VAULT';
  String get decryptedLog => _isTr ? 'ŞİFRE ÇÖZÜLDÜ' : 'DECRYPTED LOG';

  String get tabAllLogs => _isTr ? 'TÜM LOGLAR' : 'ALL LOGS';
  String get tabBreaches => _isTr ? 'SIZINTILAR' : 'BREACHES';
  String get tabMalware => 'MALWARE';

  String get vaultEmpty => _isTr
      ? 'Kasa boş. Henüz log kaydedilmedi.'
      : 'Vault is empty. No logs saved yet.';
  String get savedToVault =>
      _isTr ? 'Log Kasasına eklendi!' : 'Added to Log Vault!';
  String get removedFromVault =>
      _isTr ? 'Kasadan çıkarıldı!' : 'Removed from Vault!';

  String get readFullArticle => _isTr
      ? 'KAYNAĞA GİT VE TAMAMINI OKU'
      : 'GO TO SOURCE & READ FULL ARTICLE';
  String get cannotOpenLink =>
      _isTr ? 'Bağlantı açılamıyor!' : 'Cannot open link!';

  String get languageLabel => _isTr ? 'Dil' : 'Language';
  String get langTurkish => 'Türkçe';
  String get langEnglish => 'English';
}

// Flutter motoruna kendi çeviri sınıfımızı tanıtan kılavuz.
class AppStringsDelegate extends LocalizationsDelegate<AppStrings> {
  const AppStringsDelegate();

  @override
  bool isSupported(Locale locale) => ['tr', 'en'].contains(locale.languageCode);

  @override
  Future<AppStrings> load(Locale locale) async => AppStrings(locale);

  @override
  bool shouldReload(AppStringsDelegate old) => false;
}
