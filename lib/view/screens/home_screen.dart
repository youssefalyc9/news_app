import 'package:flutter/material.dart';
import '../../core/routes/app_routes.dart';
import '../../data/api_manager.dart';
import '../../data/news_model.dart';
import '../widgets/item_card_news.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Article> articles = [];

  @override
  void initState() {
    super.initState();
    getArticles();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('News'),
      ),
      body: ListView.builder(
        itemBuilder: (context, index) => ItemCardNews(
          article: articles[index],
          onTap: () {
            Navigator.pushNamed(
              context,
              AppRoutes.details,
              arguments: articles[index],
            );
          },
        ),
        itemCount: articles.length,
      ),
    );
  }

  void getArticles() async {
    var newsModel = await ApiManager.getNews();
    articles = newsModel.articles ?? [];
    if (!mounted) return; //check if the widget is still mounted before calling setState
    setState(() {});
  }
}