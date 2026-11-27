import 'package:flutter/material.dart';

import '../models/post.dart';
import '../services/http_service.dart';

class CreatePost extends StatefulWidget {
  const CreatePost({super.key});

  @override
  State<CreatePost> createState() =>
      _CreatePostState();
}

class _CreatePostState
    extends State<CreatePost> {

  final _formKey =
  GlobalKey<FormState>();

  final TextEditingController
  _titleController =
  TextEditingController();

  final TextEditingController
  _bodyController =
  TextEditingController();

  bool loading = false;

  final HttpService _httpService =
  HttpService();

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Création d'un poste",
        ),
      ),

      body: Padding(
        padding:
        const EdgeInsets.all(16),

        child: Form(
          key: _formKey,

          child: Column(
            children: [

              TextFormField(
                controller:
                _titleController,

                keyboardType:
                TextInputType.text,

                decoration:
                const InputDecoration(
                  labelText:
                  "Titre",
                  hintText:
                  "Entrez le titre",
                ),

                validator:
                    (String? str) {

                  return str == null ||
                      str.isEmpty
                      ? "Ce champ est obligatoire"
                      : null;
                },
              ),

              const SizedBox(
                height: 10,
              ),

              TextFormField(
                controller:
                _bodyController,

                minLines: 3,
                maxLines: 5,

                keyboardType:
                TextInputType.text,

                decoration:
                const InputDecoration(
                  labelText:
                  "Contenu",
                  hintText:
                  "Entrez le contenu",
                ),

                validator:
                    (String? str) {

                  return str == null ||
                      str.isEmpty
                      ? "Ce champ est obligatoire"
                      : null;
                },
              ),

              const SizedBox(
                height: 20,
              ),

              ElevatedButton(

                onPressed: () async {

                  if (_formKey
                      .currentState!
                      .validate()) {

                    setState(() {
                      loading = true;
                    });

                    Post post =
                    await _httpService
                        .storePost({

                      'title':
                      _titleController
                          .text,

                      'body':
                      _bodyController
                          .text,

                      'userId': '10',
                    });

                    if (post.id !=
                        null) {

                      ScaffoldMessenger.of(
                          context)
                          .showSnackBar(
                        const SnackBar(
                          content: Text(
                            "Poste ajoutée avec succès",
                          ),
                        ),
                      );
                    }

                    setState(() {
                      loading = false;
                    });
                  }
                },

                child: loading

                    ? const SizedBox(
                  height: 20,
                  width: 20,

                  child:
                  CircularProgressIndicator(
                    strokeWidth:
                    2,
                    color: Colors
                        .white,
                  ),
                )

                    : const Text(
                  "Poster",
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}