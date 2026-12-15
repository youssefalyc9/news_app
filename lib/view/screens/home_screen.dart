import 'package:material_ui/material_ui.dart';
import '../../core/routes/app_routes.dart';
import '../widgets/item_card_news.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const List> _newsList = [
    {
      'image': 'https://images.unsplash.com/photo-1504711434969-e33886168f5c?w=800',
      'category': 'Europe',
      'title': 'Russian warship: Moskva sinks in Black Sea',
      'description':
          'The guided-missile cruiser Moskva sank while being towed to port in stormy weather after suffering heavy damage.',
    },
    {
      'image': 'https://images.unsplash.com/photo-1529107386315-e1a2ed48a620?w=800',
      'category': 'Europe',
      'title': "Ukraine's President Zelensky to BBC: Blood money being paid for Russian oil",
      'description':
          "Ukraine's President Zelensky to BBC: Blood money being paid for Russian oil across international markets.",
    },
    {
      'image': 'https://images.unsplash.com/photo-1519741497674-611481863552?w=800',
      'category': 'Europe',
      'title': 'Her train broke down. Her phone died. And then she met her future husband',
      'description':
          'An unexpected delay on an evening commute turned into a chance encounter that changed both of their lives.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('News'),
      ),
      body: ListView.builder(
        itemCount: _newsList.length,
        itemBuilder: (context, index) {
          final item = _newsList[index];
          return ItemCardNews(
            imageUrl: item['image']!,
            category: item['category']!,
            title: item['title']!,
            onTap: () {
              Navigator.pushNamed(
                context,
                AppRoutes.details,
                arguments: item,
              );
            },
          );
        },
      ),
    );
  }
}