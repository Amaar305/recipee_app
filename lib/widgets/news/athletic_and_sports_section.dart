import 'package:flutter/material.dart';

import '../../models/post.dart';
import '../../utils/dummy_data.dart';
import 'for_you_section.dart';

class AthleticAndSportsSection extends StatelessWidget {
  const AthleticAndSportsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final totalNumberOfPopularPost = DUMMY_POSTS
        .where((element) => element.likes >= 500)
        .where((element) => element.views >= 500)
        .toList();

    return Column(
      children: [
        for (Post post in totalNumberOfPopularPost)
          ForYouPost(
            cat: post.category,
            title: post.title,
            image: post.image,
            date: '20 hours',
            press: () {},
          ),
      ],
    );
  }
}
