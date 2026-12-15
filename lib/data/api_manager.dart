import 'dart:convert';
import 'package:flutter_application_4/data/news_model.dart';
import 'package:http/http.dart' as http;

class ApiManager {
  // https://newsapi.org/v2/everything?q=bitcoin&apiKey=f0340e6a7fe04710965561d4ad08a751
   static Future<NewsModel>getNews() async {
    Uri url = Uri.https(
      'newsapi.org',
      'v2/everything',
      {
        'q': 'bitcoin',
        'apiKey': 'f0340e6a7fe04710965561d4ad08a751',
      },
    );

var response = await http.get(url);
var responseString= response.body;
var json= jsonDecode(responseString);
return NewsModel.fromJson(json);
   
}}