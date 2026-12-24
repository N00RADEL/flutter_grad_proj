class NewsEntity {
  String status;
  int totalResults;
  List<ArticleEntity> articles;

  NewsEntity(this.status, this.totalResults, this.articles);
}

class ArticleEntity {
  String author;
  String title;
  String description;
  String urlToImage;
  String content;

  ArticleEntity(
    this.author,
    this.title,
    this.description,
    this.urlToImage,
    this.content,
  );
}