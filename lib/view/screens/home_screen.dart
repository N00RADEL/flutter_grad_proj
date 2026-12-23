import 'package:flutter/material.dart';
import '../../core/api/result_api.dart';
import '../../data/news_model.dart';
import '../widgets/item_card_news.dart';
import '../../data/api_manager.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Articles> articles = [];
  bool isLoading = True;
  String? error;

  @override
  void initState() {
    super.initState();
    getArticles();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("News"),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: articles.length,
              itemBuilder: (context, index) => ItemCardNews(
                article: articles[index],
              ),
            ),
    );
  }

  void getArticles() async {
    final result = await ApiManager.getNews();
    // articles = result.data.articles??[];
    //setState(() {});

    //});

    switch (result) {
      case Success<NewsModel>():
        articles = result.data.articles ?? [];
      case Error<NewsModel>():
        error = result.error;
    }
    isLoading = false;
    setState(() {});
  }
}