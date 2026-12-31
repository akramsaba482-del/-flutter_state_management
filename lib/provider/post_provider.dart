import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class PostProvider extends ChangeNotifier {

  bool _isLoading = false;
  String? _errorMessage = '';
  List<dynamic> _post = [];

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  List<dynamic> get posts => _post;


  Future<void> getPosts () async{

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();


    try {

      final url = Uri.parse("https://jsonplaceholder.typicode.com/posts");

      final response = await http.get(url);


      if (response.statusCode == 200) {
        _post = jsonDecode(response.body) as List<dynamic>;

        
      }else{
        _errorMessage = "Unable to fetch";

      }
      
    } catch (e) {
      
      _errorMessage = "Unable to fetch";

    }finally{
      _isLoading = true;
      notifyListeners();
      
    }

  }







  
}