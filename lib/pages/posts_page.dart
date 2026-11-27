import 'package:flutter/material.dart';

import '../models/post.dart';
import '../services/http_service.dart';
import 'create_post.dart';
import 'post_detail.dart';

class PostsPage extends StatefulWidget {
  const PostsPage({super.key});

  @override
  State<PostsPage> createState() =>
      _PostsPageState();
}

class _PostsPageState
    extends State<PostsPage> {

  List<Post> _posts = [];

  final HttpService _httpService =
  HttpService();

  Future<void> _loadPost() async {
    _posts =
    await _httpService.getPosts();

    setState(() {});
  }

  @override
  void initState() {
    super.initState();

    _loadPost();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Liste des Posts",
        ),
      ),

      body: _posts.isNotEmpty

          ? ListView.builder(
        padding:
        const EdgeInsets.all(
          10,
        ),
        itemCount: _posts.length,

        itemBuilder:
            (context, index) {

          return Card(
            child: ListTile(

              leading: Text(
                _posts[index]
                    .id
                    .toString(),
              ),

              title: Text(
                _posts[index]
                    .title
                    .toString(),
              ),

              subtitle: Text(
                _posts[index]
                    .body
                    .toString(),
                maxLines: 2,
                overflow:
                TextOverflow
                    .ellipsis,
              ),

              onTap: () {

                Navigator.of(
                  context,
                ).push(

                  MaterialPageRoute(

                    builder:
                        (context) =>
                        PostDetail(
                          post: _posts[
                          index],
                        ),
                  ),
                );
              },
            ),
          );
        },
      )

          : const Center(
        child:
        CircularProgressIndicator(),
      ),

      floatingActionButton:
      FloatingActionButton(
        child:
        const Icon(Icons.add),

        onPressed: () async {

          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
              const CreatePost(),
            ),
          );
          _loadPost();
        },
      ),
    );
  }
}