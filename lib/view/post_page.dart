import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_state_management/provider/post_provider.dart';
import 'package:provider/provider.dart';

class PostPage extends StatefulWidget {
  const new({super.key});

  @override
  State<PostPage> createState() => _PostPageState();
}

class _PostPageState extends State<PostPage> {

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp){
      context.read<PostProvider>().getPosts();

      
    });
    
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Apis with provider"),
        backgroundColor: Colors.red,

      ),
      body: Consumer<PostProvider>(
        
        builder:(context, provider, child) {
          if (provider.isLoading) {
            return Center(
              child: CircularProgressIndicator(),
            );
            
          }

          if (provider.errorMessage !=null) {
            return Center(
              child: Text(provider.errorMessage.toString()),
            );
            
          }

          return ListView.builder(
            itemCount: provider.posts.length,
            itemBuilder:(context, index) {

              final post = provider.posts[index];

              final title = post['title'];
              final body = post['body'];


              return Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black, width: 1),
                  borderRadius: BorderRadius.circular(12),

                ),

                child: ListTile(
                  tileColor: Colors.white,
                  title: Text(title.toString()),
                  subtitle: Text(body.toString()),
                ),
              );

            
          },);
        },
        ),
    );
  }
}