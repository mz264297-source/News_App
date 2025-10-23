import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as http;
import 'package:news_app/models/article_data.dart';
import 'package:news_app/models/source_data.dart';
import 'package:news_app/network/api_constants.dart';
import 'end_point.dart';

abstract class ApiServices {
  static Future<List<SourceData>> getAllSources(String categoryID) async {

    try {
      Map<String, dynamic> queryParameters = {
        "apiKey": ApiConstants.apiKey,
        "category": categoryID,
      };

      final response = await http.get(
        Uri.https(ApiConstants.baseURl, EndPoint.sources, queryParameters),
      );

      List<SourceData> sourcesList =[];
      if(response.statusCode == 200){
      var data = jsonDecode(response.body);
      for (var element in data ["sources"]){
       var dataObject = SourceData.fromJson(element);
        sourcesList.add(dataObject);
      }
      log(sourcesList.length.toString());
      }
      log(response.body);
      return sourcesList ;
    } catch (error){
      throw Exception();
    }

  }
  static Future<List<ArticleData>> getAllArticles(String sourceID) async {

    try {
      Map<String, dynamic>? queryParameters = {
        "apiKey": ApiConstants.apiKey,
        "sources": sourceID,
      };

      final response = await http.get(
        Uri.https(ApiConstants.baseURl,
            EndPoint.topHeadLines,
            queryParameters),
      );

      List<ArticleData> articlesList =[];

      if(response.statusCode == 200){

      var data = jsonDecode(response.body);
      for (var element in data ["articles"]){
       var dataObject = ArticleData.formJson(element);
       articlesList.add(dataObject);
      }
      log(articlesList.length.toString());
      }
      return articlesList ;
    } catch (error){
      throw Exception();
    }
  }
}
