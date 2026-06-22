import 'package:flutter/material.dart';

import 'package:flutter_html/flutter_html.dart';
//import '../models/category.dart';
import '../models/post.dart';
//import '../services/wordpress_service.dart';

class PostDetailPage extends StatelessWidget {

  final BlogPost post;

  const PostDetailPage(this.post,
      {super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text(post.title),
      ),
      body: SingleChildScrollView(
        child: Html(
          data: post.content,
        ),
      ),
    );
  }
}