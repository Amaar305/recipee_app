import 'package:flutter/material.dart';

import '../../utils/constanst.dart';
import '../../utils/dummy_data.dart';

class NewsPostSection extends StatelessWidget {
  const NewsPostSection({super.key, required this.size, e});

  final Size size;

  @override
  Widget build(BuildContext context) {
    final newsPost = DUMMY_POSTS
        .where(
          (post) => post.category == 'Hot News',
        )
        .toList();
    // print(newsPost.length);

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (int post = 0; post < newsPost.length; post++)
            NewsPost(size: size, post: post),
        ],
      ),
    );
  }
}

class NewsPost extends StatelessWidget {
  const NewsPost({
    super.key,
    required this.size,
    required this.post,
  });

  final Size size;
  final int post;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size.width * 0.99,
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 15),
        elevation: kDefaultElevation,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  Container(
                    // width: double.infinity,
                    // height: 400,
                    decoration: BoxDecoration(
                      // color: Colors.black,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(10),
                        topRight: Radius.circular(10),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Theme.of(context)
                              .colorScheme
                              .secondary
                              .withValues(alpha:0.23),
                          blurRadius: 50.0,
                          offset: const Offset(0, 10),
                        )
                      ],
                    ),

                    child: ClipRRect(
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(10),
                        topRight: Radius.circular(10),
                      ),
                      child: Image.asset(
                        DUMMY_POSTS[post].image,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: 230,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 5,
                    child: Container(
                      padding: const EdgeInsets.all(3),
                      decoration: const BoxDecoration(
                        color: Colors.white60,
                        shape: BoxShape.circle,
                      ),
                      child: const CircleAvatar(
                        radius: 30,
                        child: Icon(
                          Icons.bookmark_add,
                          size: 35,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 20,
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.yellow.shade100,
                ),
                child: Text(
                  DUMMY_POSTS[post].category,
                  style: const TextStyle(
                    fontSize: 20,
                  ),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Text(
                DUMMY_POSTS[post].title,
                style: Theme.of(context)
                    .textTheme
                    .titleLarge!
                    .copyWith(fontSize: 20.0),
              ),
              const SizedBox(
                height: 10,
              ),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      // borderRadius: BorderRadius.circular(20),
                      color: Colors.deepOrange,
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [
                          Colors.yellowAccent,
                          Colors.pink.withValues(alpha:0.7)
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: Text(
                      'L',
                      style: Theme.of(context).textTheme.titleLarge!.copyWith(
                          fontSize: 20.0, fontWeight: FontWeight.w400),
                    ),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Text(
                    DUMMY_POSTS[post].user.userName,
                    style: Theme.of(context)
                        .textTheme
                        .titleLarge!
                        .copyWith(fontSize: 20.0, fontWeight: FontWeight.w400),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Text(
                    '.  8 min read',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey.shade400,
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
