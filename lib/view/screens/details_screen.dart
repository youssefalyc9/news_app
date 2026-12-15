import 'package:material_ui/material_ui.dart';
import '../../data/news_model.dart';
import '../widgets/image_news.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final article = ModalRoute.of(context)?.settings.arguments as Article?;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Details News'),
      ),
      body: article == null
          ? const Center(child: Text('No news data'))
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ImageNews(
                    image: article.urlToImage ?? '',
                    height: 248,
                  ),
                  const SizedBox(height: 14),
                  Text(
                    article.title ?? '',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: const Color(0xFFE4E6EB),
                          fontSize: 22,
                          fontWeight: FontWeight.w500,
                          height: 1.4,
                        ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    article.author ?? 'News',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: const Color(0xFFB0B3B8),
                          fontSize: 14,
                        ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    article.description ?? article.content ?? '',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: const Color(0xFFD9DBDD),
                          fontSize: 16,
                          height: 1.5,
                        ),
                  ),
                ],
              ),
            ),
    );
  }
}