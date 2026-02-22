import 'package:dio/dio.dart';
import '../model/generalNews.dart';

class ApiService{
  Dio dio = Dio();
  Future<List<GeneralNews>> getNews({String category= "sports"})async{

   Response  response =await  dio.get("https://newsapi.org/v2/top-headlines?country=us&category=$category&apiKey=fa994a1e0eee41eb85527b1b1000da1b");
    Map<String,dynamic> json = response.data;
   List articles = json["articles"];
   List<GeneralNews> info = articles.map((article) => GeneralNews.fromJson(article)).toList();
   return info;

  }

}