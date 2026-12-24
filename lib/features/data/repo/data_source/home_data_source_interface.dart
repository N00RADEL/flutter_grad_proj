import 'package:news_app/core/api/result_api.dart';
import 'package:news_app/features/data/model/news_model.dart';
abstract class HomeDataSourceInterface {
  Future<ResultApi<NewsModel>> getNews();
}