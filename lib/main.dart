import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_state_management/provider/post_provider.dart';
import 'package:flutter_state_management/riverpod/view/riverpodview.dart';
import 'package:flutter_state_management/streams/getx/posts_streams_screen.dart';
import 'package:flutter_state_management/streams/provider/post_stream_provider_page.dart';
import 'package:flutter_state_management/streams/provider/posts_stream_provider.dart';
import 'package:flutter_state_management/view/post_page.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ProviderScope(
      child: MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (context) => PostProvider()),
          ChangeNotifierProvider(create: (context) => PostsStreamProvider()),
        ],
        child: const MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Apis Practice Project",
      home: const PostsStreamsScreen(),
    );
  }
}