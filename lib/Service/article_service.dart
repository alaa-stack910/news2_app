import 'package:dio/dio.dart';
import 'package:news2_app/Models/article_model.dart';

class ArticleService{
   static Dio dio=Dio();
  static Future<Article> getByCategory({required String category}) async{
    try {
      Response response=await dio.get("https://newsapi.org/v2/top-headlines?country=us&category=$category&apiKey=92eb6f89ab8e46dba63b220f58eab5d8"
);
     
      return Article.formJson(response.data);
    }

    on DioException catch(error){
      throw Exception(error.message);

    }
    on Exception catch(error){
      throw Exception(error.toString());
      
    }
  }

  static Future<Article> search({required String title}) async{
    try {
      Response response=await dio.get("https://newsapi.org/v2/everything?q=$title&from=2026-11-04&sortBy=publishedAt&apiKey=92eb6f89ab8e46dba63b220f58eab5d8"
);
     
      return Article.formJson(response.data);
    }

    on DioException catch(error){
      throw Exception(error.message);

    }
    on Exception catch(error){
      throw Exception(error.toString());
      
    }
  }
}