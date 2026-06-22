import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/post.dart';
import '../models/category.dart';

class WordPressService {
  static const String baseUrl = 'https://grace.gccvapca.org/wp-json/wp/v2';
  //'http://elder4china.local/wp-json/wp/v2';
  //'https://yourblog.com/wp-json/wp/v2';

  Future<List<BlogPost>> getPosts() async {
    final response = await http.get(Uri.parse('$baseUrl/posts'));

    if (response.statusCode != 200) {
      throw Exception('Failed');
    }

    final List data = json.decode(response.body);

    return data.map((e) => BlogPost.fromJson(e)).toList();
  }

  Future<List<BlogCategory>> getCategories() async {
    final response = await http.get(Uri.parse('$baseUrl/categories'));

    if (response.statusCode != 200) {
      throw Exception('Failed');
    }

    final List data = jsonDecode(response.body);

    return data.map((e) => BlogCategory.fromJson(e)).toList();
  }

  Future<List<BlogPost>> getPostsByCategory(int categoryId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/posts?categories=$categoryId'),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed');
    }

    final List data = jsonDecode(response.body);

    return data.map((e) => BlogPost.fromJson(e)).toList();
  }

  Future<List<BlogPost>> searchPosts(String keyword) async {
    final response = await http.get(
      Uri.parse('$baseUrl/posts?search=$keyword'),
    );

    if (response.statusCode != 200) {
      throw Exception('Search failed');
    }

    final List data = jsonDecode(response.body);

    return data.map((e) => BlogPost.fromJson(e)).toList();
  }
}
