import 'dart:async';
import 'package:flutter/material.dart';
import '../posts_stream.dart';

class PostsStreamProvider extends ChangeNotifier {
  PostsStream postsStream = PostsStream();

  bool _isLoading = false;
  String? _errorMessage;
  List<dynamic> _posts = [];
  StreamSubscription<List<dynamic>>? streamSubscription;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  List<dynamic> get posts => _posts;

  PostsStreamProvider() {
    Future.microtask(() => fetchPosts());
  }

  void fetchPosts() {
    streamSubscription?.cancel();
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    streamSubscription = postsStream.fetchPosts().listen(
      (event) {
        _posts = event;
        _isLoading = false;
        _errorMessage = null;
        notifyListeners();
      },
      onError: (e) {
        _errorMessage = e.toString();
        _isLoading = false;
        notifyListeners();
      },
    );
  }

  @override
  void dispose() {
    streamSubscription?.cancel();
    super.dispose();
  }
}