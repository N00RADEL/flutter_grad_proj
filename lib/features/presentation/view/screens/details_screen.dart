import 'package:flutter/material.dart';
import 'package:news_app/features/domain/entities/news_entity.dart';
import '../widgets/image_news.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key, required this.article});

  final ArticleEntity article;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Details News"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Column(
          spacing: 20,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ImageNews(
              image: article.urlToImage,
              height: 300,
            ),
            Text(
              article.title,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            Text(
              article.description.isNotEmpty
                  ? article.description
                  : article.content,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
      ),
    );
  }
}