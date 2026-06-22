import 'package:flutter/material.dart';

import '../models/category.dart';
import '../models/post.dart';
import '../services/wordpress_service.dart';
import 'post_detail_page.dart';

class CategoryPostsPage
    extends StatelessWidget {

  final BlogCategory category;

  const CategoryPostsPage({
    super.key,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {

    final service = WordPressService();

    return Scaffold(
      appBar: AppBar(
        title: Text(category.name),
      ),
      body: FutureBuilder<List<BlogPost>>(
        future:
            service.getPostsByCategory(
                category.id),
        builder: (context, snapshot) {

          if (!snapshot.hasData) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          final posts = snapshot.data!;

          return ListView.builder(
            itemCount: posts.length,
            itemBuilder: (context, index) {

              final post = posts[index];

              return ListTile(
                title: Text(post.title),
                subtitle: Text(post.date),
                onTap: () {

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          PostDetailPage(post),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}