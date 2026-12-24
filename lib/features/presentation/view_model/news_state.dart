import 'package:news_app/features/data/model/news_model.dart';

sealed class NewsState {}

class NewsLoading extends NewsState {}

class NewsSuccess extends NewsState {
  List<Articles> articles;
  NewsSuccess(this.articles);
}

class NewsError extends NewsState {
  String messageError;
  NewsError(this.messageError);
}

sealed class IntentNews {}

class GetArticles extends IntentNews {
  final int sourceId;
  GetArticles(this.sourceId);
}

class Source extends IntentNews {}