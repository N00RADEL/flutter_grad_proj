import 'package:news_app/core/api/result_api.dart';
import 'package:news_app/features/data/model/news_dto.dart';

abstract interface class HomeApiInterface {
  Future<ResultApi<NewsDto>> callNewsApi();
}