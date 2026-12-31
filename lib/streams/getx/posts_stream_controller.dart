import 'dart:async';
import 'package:get/get.dart';
import '../posts_stream.dart';

class PostsStreamController extends GetxController {
  final RxBool _isLoading = false.obs;
  final RxnString _errorMessage = RxnString();
  final RxList<dynamic> _posts = <dynamic>[].obs;

  RxBool get isLoading => _isLoading;
  RxnString get errorMessage => _errorMessage;
  RxList<dynamic> get posts => _posts;

  PostsStream postsStream = PostsStream();
  StreamSubscription<List<dynamic>>? streamSubscription;

  @override
  void onInit() {
    super.onInit();
    fetchPosts();
  }

  Future<void> fetchPosts() async {
    _isLoading.value = true;
    _errorMessage.value = null;

    streamSubscription = postsStream.fetchPosts().listen(
      (event) {
        _posts.value = event;
        _isLoading.value = false;
        _errorMessage.value = null;
      },
      onError: (e) {
        _errorMessage.value = e.toString();
        _isLoading.value = false;
      },
    );
  }

  @override
  void onClose() {
    streamSubscription?.cancel();
    super.onClose();
  }
}