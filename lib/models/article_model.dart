class ArticleModel {
  final String title;
  final String description;
  final String imageUrl;
  final String content;
  final String publishedAt;
  final String author;

  new({
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.content,
    required this.publishedAt,
    required this.author,
  });
}

class Articles {
  final List<ArticleModel> articless;

  new({required this.articless});
  factory Articles.fromjson(Map json) {
    final templist = json["articles"]
        .map<ArticleModel>(
          (article) => ArticleModel(
            title: article["title"] ?? "",
            description: article["description"] ?? "",
            imageUrl: article["urlToImage"] ?? "",
            content: article["content"] ?? "",
            publishedAt: article["publishedAt"] ?? "",
            author: article["author"] ?? "",
          ),
        )
        .toList();
    return Articles(articless: templist);
  }
}
