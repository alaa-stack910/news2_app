import 'package:flutter/material.dart';
import 'package:news2_app/Models/article_model.dart';
import 'package:news2_app/Service/article_service.dart';

class ArticleProvider extends ChangeNotifier {
Article? article;
Article? searchResults;
Future<void> getCategory({required String category}) async{
  article=await ArticleService.getByCategory(category: category);
  notifyListeners();
}
Future<void> searchNow({required String title}) async{
  searchResults=await ArticleService.search(title: title);
  notifyListeners();
}



}