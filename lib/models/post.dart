class BlogPost {
  final int id;
  final String title;
  final String content;
  final String date;

  BlogPost({
    required this.id,
    required this.title,
    required this.content,
    required this.date,
  });

  factory BlogPost.fromJson(Map<String, dynamic> json) {
    return BlogPost(
      id: json['id'],
      title: json['title']['rendered'],
      content: json['content']['rendered'],
      date: json['date'],
    );
  }
}