import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/features/data/api/home_api_imp.dart';
import 'package:news_app/features/data/repo/data_source/home_data_source_imp.dart';
import 'package:news_app/features/data/repo/repo/home_repo_imp.dart';
import 'package:news_app/features/domain/entities/news_entity.dart';
import 'package:news_app/features/domain/use_case/get_news_use_case.dart';
import '../../view_model/news_cubit.dart';
import '../../view_model/news_state.dart';
import '../widgets/item_card_news.dart';
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => NewsCubit(GetNewsUseCase(HomeRepoImp(HomeDataSourceImp(HomeApiImp()))))
        ..intent(GetArticles(1))
        ..intent(Source()),
      child: Scaffold(
        appBar: AppBar(title: Text("News")),
        body: BlocBuilder<NewsCubit, NewsState>(
          builder: (context, state) {
            if (state is NewsSuccess) {
              return _successView(state.articles);
            }
            if (state is NewsError) {
              return _errorView(state.messageError);
            }
            return _loadingView();
          },
        ),
      ),
    );
  }

  Widget _successView(List<ArticleEntity> articles) {
    return ListView.builder(
      itemCount: articles.length,
      itemBuilder: (context, index) {
        return ItemCardNews(
          article: articles[index],
        );
      },
    );
  }

  Widget _errorView(String errorMessage) {
    return Center(
      child: Text(
        errorMessage,
        style: TextStyle(color: Colors.white),
      ),
    );
  }

  Widget _loadingView() {
    return Center(
      child: CircularProgressIndicator(),
    );
  }
}