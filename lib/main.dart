import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'core/routes/app_routes.dart';
import 'view/screens/home_screen.dart';
import 'view/screens/details_screen.dart';
import 'dart:developer';
import 'data/api_manager.dart';
void main() async {
  var newsModel = await ApiManager.getNews();
  log(newsModel.status ?? "");
  log(newsModel.articles?.first.title ?? "");
  runApp(const NewsApp());
}

class NewsApp extends StatelessWidget {
  const NewsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AppTheme.lightTheme,
      themeMode: ThemeMode.light,
      initialRoute: AppRoutes.home,
      routes: {
        AppRoutes.home: (context) => const HomeScreen(),
        AppRoutes.newsDetail: (context) => const DetailsScreen(),
      },
    );
  }
}