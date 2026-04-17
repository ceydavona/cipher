import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/news.dart';
import '../theme/colors.dart';
import '../models/vault.dart';
import '../l10n/app_strings.dart';

class DetailScreen extends StatefulWidget {
  final News news;
  const DetailScreen({super.key, required this.news});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  // Kullanıcıyı uygulamadan atmadan (InAppWebView ile) orijinal haberi açar
  Future<void> _launchFullArticle(BuildContext context) async {
    final s = AppStrings.of(context);
    final Uri url = Uri.parse(widget.news.url);
    if (!await launchUrl(url, mode: LaunchMode.inAppWebView)) {
      // Asenkron işlem sonrası UI'ın hala ekranda olup olmadığını doğrular
      if (!context.mounted) {
        return;
      }
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(s.cannotOpenLink)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    final dateStr = DateFormat(
      'dd MMM yyyy, HH:mm',
    ).format(widget.news.publishedAt);

    // Haberin kasada olup olmadığını URL üzerinden kontrol eder
    final bool isSaved = LogVault.contains(widget.news.url);

    return Scaffold(
      backgroundColor: CipherColors.background,
      appBar: AppBar(
        title: Text(
          s.decryptedLog,
          style: const TextStyle(fontSize: 16, letterSpacing: 2),
        ),
        actions: [
          IconButton(
            icon: Icon(
              isSaved ? Icons.bookmark : Icons.bookmark_border,
              color: CipherColors.accent,
            ),
            onPressed: () async {
              // Kaydetme/Çıkarma işlemi
              isSaved
                  ? await LogVault.remove(widget.news.url)
                  : await LogVault.add(widget.news);

              // Veri diske yazıldıktan sonra UI'ı güvenli şekilde günceller
              if (!context.mounted) {
                return;
              }
              setState(() {});

              // Kullanıcıya işlemin başarılı olduğuna dair geri bildirim verir
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    isSaved ? s.removedFromVault : s.savedToVault,
                    style: TextStyle(
                      color: isSaved ? Colors.white : CipherColors.background,
                      fontWeight: isSaved ? FontWeight.normal : FontWeight.bold,
                    ),
                  ),
                  backgroundColor: isSaved
                      ? Colors.redAccent
                      : CipherColors.accent,
                  duration: const Duration(seconds: 1),
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget.news.imageUrl != null)
              CachedNetworkImage(
                imageUrl: widget.news.imageUrl!,
                width: double.infinity,
                height: 250,
                fit: BoxFit.cover,
                placeholder: (_, _) =>
                    Container(color: Colors.black26, height: 250),
                errorWidget: (_, _, _) => const SizedBox(height: 20),
              ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        widget.news.source.toUpperCase(),
                        style: const TextStyle(
                          color: CipherColors.accent,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        dateStr,
                        style: const TextStyle(
                          color: CipherColors.textSecondary,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    widget.news.title,
                    style: const TextStyle(
                      color: CipherColors.textPrimary,
                      fontSize: 24,
                      fontFamily: 'Georgia',
                      fontWeight: FontWeight.bold,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    widget.news.description,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 40),
                  Center(
                    child: OutlinedButton.icon(
                      onPressed: () => _launchFullArticle(context),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: CipherColors.accent),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 14,
                        ),
                      ),
                      icon: const Icon(
                        Icons.public,
                        color: CipherColors.accent,
                      ),
                      label: Text(
                        s.readFullArticle,
                        style: const TextStyle(
                          color: CipherColors.accent,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
