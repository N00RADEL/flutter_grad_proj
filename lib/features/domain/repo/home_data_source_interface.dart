import 'package:news_app/core/api/result_api.dart';
import 'package:news_app/features/domain/entities/news_entity.dart';
abstract class HomeDataSourceInterface {
  Future<ResultApi<NewsEntity>> getNews();
}