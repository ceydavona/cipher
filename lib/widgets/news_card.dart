import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/news.dart';
import '../theme/colors.dart';

// Kart bileşeni
class NewsCard extends StatelessWidget {
  final News news;
  const NewsCard({super.key, required this.news});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: CipherColors.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Hatalı linklere karşı 'placeholder' ve 'errorWidget' korumalı
          Expanded(
            flex: 45,
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(8),
              ),
              child: news.imageUrl != null
                  ? CachedNetworkImage(
                      imageUrl: news.imageUrl!,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      placeholder: (_, _) => Container(color: Colors.black26),
                      errorWidget: (_, _, _) =>
                          const Icon(Icons.broken_image, color: Colors.white24),
                    )
                  : Container(
                      color: Colors.black26,
                      width: double.infinity,
                      child: const Icon(Icons.article, color: Colors.white24),
                    ),
            ),
          ),

          // 'TextOverflow.ellipsis' ile uzun metinlerin UI'ı bozması engellenir
          Expanded(
            flex: 55,
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    news.source.toUpperCase(),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: CipherColors.accent,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Expanded(
                    child: Text(
                      news.title,
                      maxLines: 4,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: CipherColors.textPrimary,
                        fontSize: 13,
                        fontFamily: 'Georgia',
                        fontWeight: FontWeight.w600,
                        height: 1.3,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
