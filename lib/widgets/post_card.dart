import 'package:flutter/material.dart';

import '../models/post.dart';

class PostCard extends StatelessWidget {

  final BlogPost post;
  final VoidCallback onTap;

  const PostCard({
    super.key,
    required this.post,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    return Card(
      margin: const EdgeInsets.all(8),

      child: ListTile(
        title: Text(
          post.title,
          maxLines: 2,
          overflow:
              TextOverflow.ellipsis,
        ),

        subtitle: Text(post.date),

        trailing: const Icon(
          Icons.arrow_forward_ios,
        ),

        onTap: onTap,
      ),
    );
  }
}