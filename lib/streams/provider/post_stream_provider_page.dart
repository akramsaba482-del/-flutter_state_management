import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'posts_stream_provider.dart';

class PostStreamProviderPage extends StatelessWidget {
  const PostStreamProviderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Posts Stream Provider')),
      body: Consumer<PostsStreamProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          final posts = provider.posts;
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