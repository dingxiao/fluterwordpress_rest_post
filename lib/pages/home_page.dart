import 'package:flutter/material.dart';

import '../repositories/wordpress_repository.dart';
import '../models/category.dart';
import '../models/post.dart';
import '../services/wordpress_service.dart';
import '../widgets/post_card.dart';
import '../widgets/loading_widget.dart';

import 'post_detail_page.dart';

class HomePage extends StatefulWidget {

  const HomePage({super.key});

  @override
  State<HomePage> createState() =>
      _HomePageState();
}

class _HomePageState
    extends State<HomePage> {

  final repository =
      WordPressRepository();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Latest Posts',
        ),
      ),

      body: FutureBuilder<List<BlogPost>>(
        future: repository.getPosts(),

        builder: (context, snapshot) {

          if (!snapshot.hasData) {
            return const LoadingWidget();
          }

          final posts =
              snapshot.data!;

          return ListView.builder(
            itemCount: posts.length,

            itemBuilder: (context, index) {

              final post =
                  posts[index];

              return PostCard(
                post: post,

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