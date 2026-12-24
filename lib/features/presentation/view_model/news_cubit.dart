import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/api/result_api.dart';
import 'package:news_app/features/domain/entities/news_entity.dart';
import 'package:news_app/features/domain/use_case/get_news_use_case.dart';
import 'news_state.dart';

class NewsCubit extends Cubit<NewsState> {
  NewsCubit(this._getNewsUseCase) : super(NewsLoading());
  final GetNewsUseCase _getNewsUseCase;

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
    final result = await _getNewsUseCase.invoke();
    switch (result) {
      case Success<NewsEntity>():
        var articles = result.data.articles;
        emit(NewsSuccess(articles));
      case Error<NewsEntity>():
        var error = result.error;
        emit(NewsError(error));
    }
  }

  void _source() {}
}