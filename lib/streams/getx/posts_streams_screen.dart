import 'package:flutter/material.dart';
import '../posts_stream.dart';

class PostsStreamsScreen extends StatelessWidget {
  const PostsStreamsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    PostsStream postsStream = PostsStream();
    return Scaffold(
      appBar: AppBar(title: const Text('Posts Stream')),
      body: StreamBuilder<List<dynamic>>(
        stream: postsStream.fetchPosts(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final posts = snapshot.data ?? [];
          return ListView.builder(
            itemCount: posts.length,
            itemBuilder: (context, index) {
              final post = posts[index];
              return ListTile(
                title: Text(post['title']),
                subtitle: Text(post['body']),
              );
            },
          );
        },
      ),
    );
  }
}