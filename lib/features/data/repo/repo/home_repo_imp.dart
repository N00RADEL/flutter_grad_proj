import 'package:news_app/core/api/result_api.dart';
import 'package:news_app/features/domain/entities/news_entity.dart';
import 'package:news_app/features/domain/repo/home_data_source_interface.dart';
import 'package:news_app/features/domain/repo/home_repo_interface.dart';

class HomeRepoImp implements HomeRepoInterface {
  final HomeDataSourceInterface _dataSource;
  HomeRepoImp(this._dataSource);

  @override
  Future<ResultApi<NewsEntity>> getNews() async {
    final result = await _dataSource.getNews();
    switch (result) {
      case Success<NewsEntity>():
        var newEntityPure = result.data;
        newEntityPure.articles.removeWhere(
          (element) => element.urlToImage.isEmpty,
        );
        return Success(newEntityPure);
      case Error<NewsEntity>():
        return Error(result.error);
    }
  }
}