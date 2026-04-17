import 'package:flutter/material.dart';
import '../models/vault.dart';
import '../theme/colors.dart';
import '../widgets/news_card.dart';
import '../l10n/app_strings.dart';
import 'detail_screen.dart';

class VaultScreen extends StatefulWidget {
  const VaultScreen({super.key});

  @override
  State<VaultScreen> createState() => _VaultScreenState();
}

class _VaultScreenState extends State<VaultScreen> {
  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);

    return Scaffold(
      backgroundColor: CipherColors.background,
      appBar: AppBar(
        title: Text(s.vaultTitle, style: const TextStyle(letterSpacing: 3)),
      ),
      body: LogVault.savedNews.isEmpty
          ? Center(
              child: Text(
                s.vaultEmpty,
                style: const TextStyle(color: CipherColors.textSecondary),
                textAlign: TextAlign.center,
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: LogVault.savedNews.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.65,
              ),
              itemBuilder: (context, index) {
                final news = LogVault.savedNews[index];
                return GestureDetector(
                  onTap: () async {
                    // Kullanıcı habere tıkladığında detay sayfasına gider
                    // Kullanıcı o sayfadan "Geri" döndüğünde kasa listesini günceller
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetailScreen(news: news),
                      ),
                    );
                    if (mounted) setState(() {});
                  },
                  child: NewsCard(news: news),
                );
              },
            ),
    );
  }
}
