import 'package:flutter/material.dart';

import '../models/post.dart';

class PostDetail extends StatefulWidget {

  final Post post;

  const PostDetail({
    super.key,
    required this.post,
  });

  @override
  State<PostDetail> createState() =>
      _PostDetailState();
}

class _PostDetailState
    extends State<PostDetail> {

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text(
          widget.post.title!,
        ),
      ),

      body: Padding(
        padding:
        const EdgeInsets.all(10),

        child: Column(
          mainAxisAlignment:
          MainAxisAlignment
              .spaceBetween,

          children: [

            Card(
              child: Column(
                children: [

                  ListTile(
                    title:
                    const Text("ID"),

                    subtitle: Text(
                      "${widget.post.id}",
                    ),
                  ),

                  ListTile(
                    title:
                    const Text(
                        "Title"),

                    subtitle: Text(
                      widget.post.title!,
                    ),
                  ),

                  ListTile(
                    title:
                    const Text(
                        "Body"),

                    subtitle: Text(
                      widget.post.body!,
                    ),
                  ),
                ],
              ),
            ),

            Container(),
            Container(),
          ],
        ),
      ),
    );
  }
}