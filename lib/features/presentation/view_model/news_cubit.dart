import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/api/result_api.dart';
import 'package:news_app/features/data/model/news_model.dart' hide Source;
import 'package:news_app/features/data/repo/repo/home_repo_interface.dart';
import 'news_state.dart';

class NewsCubit extends Cubit<NewsState> {
  NewsCubit(this._repo) : super(NewsLoading());
  final HomeRepoInterface _repo;

  void intent(IntentNews intent) {
    switch (intent) {
      case GetArticles():
        _getArticles(intent.sourceId);
      case Source():
        _source();
    }
  }

  void _getArticles(int sourceId) async {
    emit(NewsLoading());
    final result = await _repo.getNews();
    switch (result) {
      case Success<NewsModel>():
        var articles = result.data.articles ?? [];
        emit(NewsSuccess(articles));
      case Error<NewsModel>():
        var error = result.error;
        emit(NewsError(error));
    }
  }

  void _source() {}
}