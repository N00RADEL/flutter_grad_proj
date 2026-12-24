import 'package:flutter/material.dart';
import 'package:news_app/features/domain/entities/news_entity.dart';
import '../screens/details_screen.dart';
import 'image_news.dart';

class ItemCardNews extends StatefulWidget {
  const ItemCardNews({super.key, required this.article});

  final ArticleEntity article;

  @override
  State<ItemCardNews> createState() => _ItemCardNewsState();
}

class _ItemCardNewsState extends State<ItemCardNews> {
  bool _imageFailed = false;

  @override
  Widget build(BuildContext context) {
    if (_imageFailed) {
      return const SizedBox.shrink();
    }

    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailsScreen(article: widget.article),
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
              image: widget.article.urlToImage,
              onError: () {
                if (mounted && !_imageFailed) {
                  setState(() {
                    _imageFailed = true;
                  });
                }
              },
            ),
            Text(
              widget.article.author,
              style: Theme.of(context).textTheme.titleSmall,
            ),
            Text(
              widget.article.title,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
      ),
    );
  }
}