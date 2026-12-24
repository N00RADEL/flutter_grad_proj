import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:news_app/core/api/result_api.dart';
import 'package:news_app/features/data/model/news_model.dart';

abstract class ApiManagerInterface {
  Future<ResultApi<NewsModel>> getNews();
}



class ApiManagerImp  implements ApiManagerInterface {
  @override
  Future<ResultApi<NewsModel>> getNews() async {
    try {
      final response = await http.get(
        Uri.parse(
            'https://newsapi.org/v2/top-headlines?country=us&apiKey=YOUR_API_KEY'),
      );

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        final newsModel = NewsModel.fromJson(jsonData);
        return Success(newsModel);
      } else {
        return Error('Failed to fetch news. Status code: ${response.statusCode}');
      }
    } on SocketException {
      return Error('No Internet connection');
    } catch (e) {
      return Error('An error occurred: $e');
    }
  }
}