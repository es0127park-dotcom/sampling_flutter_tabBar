class Post {
  const Post({
    required this.author,
    required this.location,
    required this.caption,
    required this.likes,
  });

  final String author;
  final String location;
  final String caption;
  final int likes;
}
