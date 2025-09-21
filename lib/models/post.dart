class User {
  final String id;
  final String userName;

  const User({
    required this.id,
    required this.userName,
  });
}

class Categorys {
  final String id;
  final String title;

  const Categorys(this.id, this.title);
}

class Post {
  final String id, title, image, category;
  final User user;
  final int views, likes;

  const Post({
    this.views = 0,
    this.likes = 0,
    required this.user,
    required this.id,
    required this.title,
    required this.image,
    required this.category,
  });
}
