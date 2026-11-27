import 'dart:convert';

import 'package:http/http.dart';

import '../models/post.dart';

class HttpService {
  final String postsURL =
      "https://jsonplaceholder.typicode.com/posts";

  Future<List<Post>> getPosts() async {
    Response res =
    await get(Uri.parse(postsURL));

    if (res.statusCode == 200) {
      List<dynamic> body = jsonDecode(
        res.body,
      );

      List<Post> posts = body
          .map(
            (item) => Post.fromJson(item),
      )
          .toList();

      return posts;
    }

    throw Exception(
      "Unable to retrieve posts",
    );
  }

  Future<Post> storePost(
      Map<String, String> data) async {
    Response res = await post(
      Uri.parse(postsURL),
      body: data,
    );

    if (res.statusCode == 201) {
      dynamic body =
      jsonDecode(res.body);

      Post post =
      Post.fromJson(body);

      return post;
    }

    throw Exception(
      "Unable to create post",
    );
  }
}