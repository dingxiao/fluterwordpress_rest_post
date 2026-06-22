import '../models/post.dart';
import '../models/category.dart';
import '../services/wordpress_service.dart';

class WordPressRepository {

  final WordPressService _service =
      WordPressService();

  Future<List<BlogPost>> getPosts() {
    return _service.getPosts();
  }

  Future<List<BlogCategory>>
      getCategories() {

    return _service.getCategories();
  }

  Future<List<BlogPost>>
      getPostsByCategory(
          int categoryId) {

    return _service
        .getPostsByCategory(categoryId);
  }

  Future<List<BlogPost>>
      searchPosts(String keyword) {

    return _service.searchPosts(keyword);
  }
}