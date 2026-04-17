import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'theme/colors.dart';
import 'models/vault.dart';
import 'l10n/app_strings.dart';
import 'screens/splash_screen.dart';

// Arayüz çizilmeden önce diske ulaşıp kayıtları çekmek için async kullanıldı
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LogVault.load();
  runApp(const CipherApp());
}

// Dilin anlık değişebilmesi için kök widget Stateful yapıldı
class CipherApp extends StatefulWidget {
  const CipherApp({super.key});

  static _CipherAppState? _instance;

  // Dili global olarak değiştiren tetikleyici fonksiyon
  static void setLocale(Locale locale) => _instance?._setLocale(locale);

  @override
  State<CipherApp> createState() => _CipherAppState();
}

class _CipherAppState extends State<CipherApp> {
  Locale _locale = const Locale('tr'); // Varsayılan dil

  @override
  void initState() {
    super.initState();
    CipherApp._instance = this;
  }

  void _setLocale(Locale locale) {
    setState(() => _locale = locale); // Dil değişince tüm UI baştan çizilir
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cipher',
      debugShowCheckedModeBanner: false,
      locale: _locale,
      supportedLocales: const [Locale('tr'), Locale('en')],
      localizationsDelegates: const [
        AppStringsDelegate(),
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: CipherColors.background,
        appBarTheme: const AppBarTheme(
          backgroundColor: CipherColors.background,
          elevation: 0,
          centerTitle: true,
        ),
      ),
      home: const SplashScreen(),
    );
  }
}
