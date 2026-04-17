import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'news.dart';

// Kasadaki verilerin RAM ve Disk üzerindeki kontrol merkezi
class LogVault {
  static List<News> savedNews = [];
  static const _key = 'vault_saved_news';

  // Diskteki JSON listesini Dart objelerine çevirip yükler
  static Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    savedNews = (prefs.getStringList(_key) ?? [])
        .map((j) => News.fromJson(jsonDecode(j)))
        .toList();
  }

  static Future<void> add(News news) async {
    savedNews.add(news);
    await _persist();
  }

  static Future<void> remove(String url) async {
    savedNews.removeWhere((i) => i.url == url);
    await _persist();
  }

  static bool contains(String url) => savedNews.any((i) => i.url == url);

  static Future<void> _persist() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _key,
      savedNews.map((n) => jsonEncode(n.toJson())).toList(),
    );
  }
}
