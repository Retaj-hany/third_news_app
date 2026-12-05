import 'package:dio/dio.dart';
import 'package:third_news_app/models/article_model.dart';

class ArticleService {
  static Dio dio = Dio();
  static Future<Articles> fechData({required String category}) async {
    try {
      Response response = await dio.get(
        "https://newsapi.org/v2/top-headlines?country=us&category=$category&apiKey=28ebf3181c76493d8367e212f26fed6d",
      );
      return Articles.fromjson(response.data);
    } on DioException catch (ex) {
      throw Exception(ex.message);
    } catch (ex) {
      throw Exception("Another Exception: ${ex.toString()}");
    }
  }

  static Future<Articles> SearchData({required String title}) async {
    try {
      Response response = await dio.get(
        "https://newsapi.org/v2/everything?q=$title&from=2026-11-05&sortBy=publishedAt&apiKey=408fbcb41be441eca3e25f79f270fe07",
      );
      return Articles.fromjson(response.data);
    } on DioException catch (ex) {
      throw Exception(ex.message);
    } catch (ex) {
      throw Exception("Another Exception: ${ex.toString()}");
    }
  }
}
