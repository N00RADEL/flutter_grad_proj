import 'package:flutter/material.dart';
import '../widgets/image_news.dart';
import '../widgets/item_card_news.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Details News"),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Column(
          spacing: 20,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ImageNews(
              image: imageTest,
              height: 300,
            ),
            Text(
              "Ukraine's President Zelensky to BBC: Blood money being paid for Russian oil",
              style: Theme.of(context).textTheme.titleLarge,
            ),
            Text(
              "Ukraine's President Zelensky to BBC: Blood money being paid for Russian oil",
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
      ),
    );
  }
}