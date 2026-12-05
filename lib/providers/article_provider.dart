import 'package:flutter/foundation.dart';
import 'package:third_news_app/models/article_model.dart';
import 'package:third_news_app/services/article_service.dart';

class ArticleProvider extends ChangeNotifier {
  Articles? model;
  Articles? searchmodel;
  Future<void> fechData({required String category}) async {
    model = await ArticleService.fechData(category: category);
    notifyListeners();
  }

  Future<void> SearchData({required String title}) async {
    searchmodel = await ArticleService.SearchData(title: title);
    notifyListeners();
  }
}
