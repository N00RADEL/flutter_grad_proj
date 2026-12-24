import 'package:news_app/core/api/result_api.dart';
import 'package:news_app/features/data/api/home_api_interface.dart';
import 'package:news_app/features/data/model/news_dto.dart';
import 'package:news_app/features/domain/entities/news_entity.dart';
import '../../../domain/repo/home_data_source_interface.dart';

class HomeDataSourceImp implements HomeDataSourceInterface {
  final HomeApiInterface _api;
  HomeDataSourceImp(this._api);

  @override
  Future<ResultApi<NewsEntity>> getNews() async {
    final result = await _api.callNewsApi();
    switch (result) {
      case Success<NewsDto>():
        return Success(result.data.toEntity());
      case Error<NewsDto>():
        return Error(result.error);
    }
  }
}