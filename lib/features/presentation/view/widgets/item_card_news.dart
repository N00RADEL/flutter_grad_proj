import 'package:flutter/material.dart';
import 'package:news_app/features/domain/entities/news_entity.dart';
import '../screens/details_screen.dart';
import 'image_news.dart';

class ItemCardNews extends StatelessWidget {
  const ItemCardNews({super.key, required this.article});

  final ArticleEntity article;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailsScreen(article: article),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(8.0),
        margin: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 10,
          children: [
            ImageNews(
              image: article.urlToImage,
            ),
            Text(
              article.author,
              style: Theme.of(context).textTheme.titleSmall,
            ),
            Text(
              article.title,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
      ),
    );
  }
}