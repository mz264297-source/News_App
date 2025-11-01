import 'package:flutter/material.dart';
import 'package:news_app/models/article_data.dart';
import 'package:news_app/models/source_data.dart';
import 'package:news_app/network/api_services.dart';

class ArticlesViewModel extends ChangeNotifier{
 bool _isLoadingSources = true ;
 bool _isLoadingArticles = true ;
int _selectedIndex = 0 ;
  List<SourceData> _sourcesList = [];
  List<ArticleData> _articlesList = [];

  bool get isLoadingSources => _isLoadingSources;

  bool get isLoadingArticles => _isLoadingArticles;

  int get selectedIndex => _selectedIndex;

  List<SourceData> get sourcesList =>_sourcesList ;

  List<ArticleData> get articlesList => _articlesList ;




  Future<void> getAllSources (String categoryID) async {

    try {
      _sourcesList = await ApiServices.getAllSources(categoryID);
      changeLoadingSourcesState(false);
      getAllArticles(_sourcesList[_selectedIndex].sourceId);
    } catch(error){
      throw Exception();
    }
    notifyListeners();
  }
  Future<void> getAllArticles (String sourceID) async {
  try {
    _articlesList = await ApiServices.getAllArticles(sourceID);
    changeLoadingArticlesState(false);
  } catch(error){
  throw Exception();
  }
    notifyListeners();
  }
void changeTabIndex(int index) {
  _selectedIndex = index;
  getAllArticles(_sourcesList[_selectedIndex].sourceId);
  notifyListeners();
}
   void changeLoadingSourcesState (bool value ){
     _isLoadingSources = value;
     notifyListeners();
   }
 void changeLoadingArticlesState (bool value ){
   _isLoadingArticles = value;
   notifyListeners();
 }
}