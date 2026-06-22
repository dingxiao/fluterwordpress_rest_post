import 'package:flutter/material.dart';

import '../models/category.dart';

class CategoryTile
    extends StatelessWidget {

  final BlogCategory category;
  final VoidCallback onTap;

  const CategoryTile({
    super.key,
    required this.category,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    return ListTile(
      leading: const Icon(
        Icons.folder,
      ),

      title: Text(category.name),

      trailing: const Icon(
        Icons.chevron_right,
      ),

      onTap: onTap,
    );
  }
}