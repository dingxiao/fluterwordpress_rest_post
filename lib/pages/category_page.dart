import 'package:flutter/material.dart';

import '../repositories/wordpress_repository.dart';

import '../widgets/category_tile.dart';
import '../widgets/loading_widget.dart';

import 'category_posts_page.dart';

class CategoryPage
    extends StatefulWidget {

  const CategoryPage({super.key});

  @override
  State<CategoryPage> createState() =>
      _CategoryPageState();
}

class _CategoryPageState
    extends State<CategoryPage> {

  final repository =
      WordPressRepository();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Categories',
        ),
      ),

      body: FutureBuilder(
        future:
          repository.getCategories(),

        builder: (context, snapshot) {

          if (!snapshot.hasData) {
            return const LoadingWidget();
          }

          final categories =
              snapshot.data!;

          return ListView.builder(
            itemCount:
                categories.length,

            itemBuilder:
                (context, index) {

              final category =
                  categories[index];

              return CategoryTile(
                category: category,

                onTap: () {

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                        CategoryPostsPage(
                          category:
                              category,
                        ),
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