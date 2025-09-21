import 'package:flutter/material.dart';

import '../../screens/favorates_screen.dart';
import '../../utils/constanst.dart';
import '../../utils/dummy_data.dart';

class ForYouSection extends StatelessWidget {
  const ForYouSection({super.key});

  @override
  Widget build(BuildContext context) {
    final totalNumberOfForYouPost = DUMMY_POSTS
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
        for (int index = 0; index < totalNumberOfForYouPost.length; index++)
          ForYouPost(
            cat: DUMMY_POSTS[index].category,
            title: DUMMY_POSTS[index].title,
            image: DUMMY_POSTS[index].image,
            date: '2 hours',
            press: () => navigate(context),
          ),
      ],
    );
  }
}

class ForYouPost extends StatelessWidget {
  const ForYouPost({
    super.key,
    required this.cat,
    required this.title,
    required this.image,
    required this.date,
    required this.press,
  });

  final String cat;
  final String title;
  final String image;
  final String date;
  final Function press;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => press(),
      child: Card(
        elevation: kDefaultElevation,
        margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      cat,
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.grey.shade400,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      title,
                      style: Theme.of(
                        context,
                      ).textTheme.titleLarge!.copyWith(fontSize: 20.0),
                      textAlign: TextAlign.left,
                    ),
                    const SizedBox(height: 5),
                    Text(date),
                  ],
                ),
              ),
              const SizedBox(width: 3),
              Expanded(
                child: ClipRRect(
                  clipBehavior: Clip.antiAlias,
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    image,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: 100,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
