import 'package:news_app/core/api/result_api.dart';
import 'package:news_app/features/data/model/news_model.dart';
import 'package:news_app/features/data/repo/data_source/home_data_source_interface.dart';
import 'package:news_app/features/data/repo/repo/home_repo_interface.dart';
class HomeRepoImp implements HomeRepoInterface {
  final HomeDataSourceInterface dataSource;
  HomeRepoImp(this.dataSource);
  @override
  Future<ResultApi<NewsModel>> getNews() async => await dataSource.getNews();
}