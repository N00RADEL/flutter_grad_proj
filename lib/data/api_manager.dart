import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as http;
import 'news_model.dart';

class ApiManger {
  static Future<NewsModel> getNews() async {
    Uri url = Uri.https("newsapi.org", "/v2/everything", {
      "q": "bitcoin",
      "apiKey": "84a76054f1b54e2daecb7257473cfd07",
    });
    var response = await http.get(url);
    var responseString = response.body;
    var json = jsonDecode(responseString);
    return NewsModel.fromJson(json);
  }
}