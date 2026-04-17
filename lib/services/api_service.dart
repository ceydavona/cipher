import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/news.dart';

// NewsAPI Veri Çekme Servisi
class ApiService {
  static const _apiKey = 'b3073df759884752a18807d442a43f3f';
  static const _url = 'https://newsapi.org/v2/everything';

  // 'page' parametresi - sonsuz kaydırma
  static Future<List<News>> fetchCyberNews({
    String? userQuery,
    int page = 1,
  }) async {
    final q = userQuery != null
        ? 'cybersecurity AND $userQuery'
        : 'cybersecurity OR hacking OR malware OR "data breach"';

    try {
      // Her sayfada 20 haber çeker
      final res = await http.get(
        Uri.parse(
          '$_url?q=$q&sortBy=publishedAt&language=en&pageSize=20&page=$page&apiKey=$_apiKey',
        ),
      );
      if (res.statusCode == 200) {
        final seen = <String>{};
        return (jsonDecode(res.body)['articles'] as List)
            .map((j) => News.fromJson(j))
            .where((n) => n.title != '[Removed]' && seen.add(n.title))
            .toList();
      }
    } catch (_) {}
    return [];
  }
}
