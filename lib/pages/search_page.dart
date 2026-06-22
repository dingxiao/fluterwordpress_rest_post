import 'dart:async';

import 'package:flutter/material.dart';

import '../models/post.dart';
import '../repositories/wordpress_repository.dart';
import '../widgets/post_card.dart';
import 'post_detail_page.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final WordPressRepository repository =
      WordPressRepository();

  final TextEditingController _controller =
      TextEditingController();

  Timer? _debounce;

  List<BlogPost> _results = [];

  bool _loading = false;
  String? _error;

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  Future<void> _search(String keyword) async {

    if (keyword.trim().isEmpty) {
      setState(() {
        _results = [];
        _error = null;
      });
      return;
    }

    setState(() {
      _loading = true;
      _error = null;
    });

    try {

      final posts =
          await repository.searchPosts(keyword);

      if (!mounted) return;

      setState(() {
        _results = posts;
        _loading = false;
      });

    } catch (e) {

      if (!mounted) return;

      setState(() {
        _loading = false;
        _error = e.toString();
      });
    }
  }

  void _onChanged(String value) {

    _debounce?.cancel();

    _debounce = Timer(
      const Duration(milliseconds: 500),
      () => _search(value),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Search"),
      ),

      body: Column(
        children: [

          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: _controller,
              onChanged: _onChanged,

              decoration: InputDecoration(
                hintText:
                    'Search articles...',
                prefixIcon:
                    const Icon(Icons.search),

                suffixIcon:
                    _controller.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(
                                Icons.clear),
                            onPressed: () {
                              _controller.clear();

                              setState(() {
                                _results = [];
                                _error = null;
                              });
                            },
                          )
                        : null,

                border:
                    const OutlineInputBorder(),
              ),
            ),
          ),

          Expanded(
            child: _buildBody(),
          ),
        ],
      ),
    );
  }

  Widget _buildBody() {

    if (_loading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (_error != null) {
      return Center(
        child: Text(
          _error!,
          textAlign: TextAlign.center,
        ),
      );
    }

    if (_controller.text.isEmpty) {
      return const Center(
        child: Text(
          'Enter a keyword to search',
        ),
      );
    }

    if (_results.isEmpty) {
      return const Center(
        child: Text(
          'No articles found',
        ),
      );
    }

    return ListView.builder(
      itemCount: _results.length,

      itemBuilder: (context, index) {

        final post = _results[index];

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
  }
}