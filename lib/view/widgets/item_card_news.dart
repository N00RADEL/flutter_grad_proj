import 'package:flutter/material.dart';
import 'image_news.dart';

class ItemCardNews extends StatelessWidget {
  const ItemCardNews({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8.0),
      margin: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 10,
        children: [
          ImageNews(
            image: imageTest,
          ),
          Text(
            "Europe",
            style: Theme.of(context).textTheme.titleSmall,
          ),
          Text(
            "Russian warship: Moskva sinks in Black Sea",
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ],
      ),
    );
  }
}

String imageTest = "https://picsum.photos/600/400";