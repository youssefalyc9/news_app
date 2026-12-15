import 'package:flutter/material.dart';
import 'image_news.dart';

class ItemCardNews extends StatelessWidget {
  const ItemCardNews({
    super.key,
    required this.imageUrl,
    required this.category,
    required this.title,
    this.onTap,
  });

  final String imageUrl;
  final String category;
  final String title;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ImageNews(image: imageUrl, height: 200),
            const SizedBox(height: 10),
            Text(
              category,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 6),
            Text(
              title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
      ),
    );
  }
}