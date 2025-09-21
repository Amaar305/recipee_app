import 'package:flutter/material.dart';

import '../../models/post.dart';
import '../../utils/constanst.dart';
import '../../utils/dummy_data.dart';

class CompusEventPostSection extends StatelessWidget {
  const CompusEventPostSection({super.key, required this.size});

  final Size size;

  @override
  Widget build(BuildContext context) {
    final totalNumberOfPopularPost = DUMMY_POSTS
        .where((element) => element.likes >= 500)
        .where((element) => element.views >= 500)
        .toList();

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (int post = 0; post < totalNumberOfPopularPost.length; post++)
            CampusEventPost(
              size: size,
              totalNumberOfPopularPost: totalNumberOfPopularPost,
              post: post,
            ),
        ],
      ),
    );
  }
}

class CampusEventPost extends StatelessWidget {
  const CampusEventPost({
    super.key,
    required this.size,
    required this.totalNumberOfPopularPost,
    required this.post,
  });

  final Size size;
  final List<Post> totalNumberOfPopularPost;
  final int post;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size.width * 0.99,
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 15),
        elevation: kDefaultElevation,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                // height: 300,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(10),
                    topRight: Radius.circular(10),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Theme.of(
                        context,
                      ).colorScheme.secondary.withValues(alpha: 0.23),
                      blurRadius: 50.0,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(10),
                    topRight: Radius.circular(10),
                  ),
                  child: Image.asset(
                    totalNumberOfPopularPost[post].image,
                    height: 220,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              // const SizedBox(
              //   height: 10,
              // ),
              // Text(
              //   totalNumberOfPopularPost[post].category,
              //   style: const TextStyle(
              //     fontSize: 20,
              //   ),
              // ),
              const SizedBox(height: 10),
              Text(
                totalNumberOfPopularPost[post].title,
                style: Theme.of(
                  context,
                ).textTheme.titleLarge!.copyWith(fontSize: 20.0),
              ),
              const SizedBox(height: 5),
              Text(
                'Published on 5 June 2022',
                style: TextStyle(fontSize: 18, color: Colors.grey.shade400),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
