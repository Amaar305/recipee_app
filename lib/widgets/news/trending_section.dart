import 'package:flutter/material.dart';

import '../../models/post.dart';
import '../../screens/favorates_screen.dart';
import '../../utils/constanst.dart';
import '../../utils/dummy_data.dart';

class TrendingSectionPosts extends StatelessWidget {
  const TrendingSectionPosts({super.key});

  @override
  Widget build(BuildContext context) {
    final totalNumberOfTrendingPost = DUMMY_POSTS
        .where((element) => element.likes >= 500)
        .where((element) => element.views >= 500)
        .toList();

    void navigate(BuildContext context) {
      Navigator.of(
        context,
      ).push(MaterialPageRoute(builder: (context) => const FavoratesScreen()));
    }

    return Column(
      children: [
        for (Post post in totalNumberOfTrendingPost)
          TrendingPost(
            image: post.image,
            title: post.title,
            subTitle:
                'The easiest way to ensure unity across a presentation is by duplicating pages then editint..',
            userAvatar: 'assets/images/18.jpg',
            userName: post.user.userName,
            date: '2023 June 09',
            likes: post.likes,
            press: () => navigate(context),
          ),
      ],
    );
  }
}

class TrendingPost extends StatelessWidget {
  const TrendingPost({
    super.key,
    required this.image,
    required this.title,
    required this.subTitle,
    required this.userAvatar,
    required this.userName,
    required this.date,
    required this.likes,
    required this.press,
  });

  final String image;
  final String title;
  final String subTitle;
  final String userAvatar;
  final String userName;
  final String date;
  final int likes;
  final Function press;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => press(),
      child: Card(
        elevation: kDefaultElevation,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: Column(
            // mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: ClipRRect(
                      clipBehavior: Clip.antiAlias,
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        image,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: 110,
                      ),
                    ),
                  ),
                  const SizedBox(width: 5),
                  Expanded(
                    flex: 2,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: Theme.of(
                            context,
                          ).textTheme.titleLarge!.copyWith(fontSize: 20.0),
                          textAlign: TextAlign.left,
                        ),
                        const SizedBox(height: 5),
                        Text(
                          subTitle,
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.grey.shade400,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 5),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 25,
                        foregroundImage: AssetImage(userAvatar),
                      ),
                      const SizedBox(width: 5),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            userName,
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            date,
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      const Icon(Icons.bookmark_add_outlined),
                      const SizedBox(width: 10),
                      Row(
                        children: [
                          const Icon(Icons.comment_outlined),
                          const SizedBox(width: 5),
                          Text(likes.toString()),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
