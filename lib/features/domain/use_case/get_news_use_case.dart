import 'package:news_app/core/api/result_api.dart';
import 'package:news_app/features/domain/entities/news_entity.dart';
import 'package:news_app/features/domain/repo/home_repo_interface.dart';

class GetNewsUseCase {
  final HomeRepoInterface _repo;
  GetNewsUseCase(this._repo);


  Future<ResultApi<NewsEntity>>invoke() async => await _repo.getNews();
  }
