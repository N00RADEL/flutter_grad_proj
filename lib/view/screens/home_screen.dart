import 'package:flutter/material.dart';
import '../widgets/item_card_news.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("News"),
      ),
      body: Column(
        children: const [
          ItemCardNews(),
        ],
      ),
    );
  }
}