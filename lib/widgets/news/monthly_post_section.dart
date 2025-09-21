import 'package:flutter/material.dart';

import '../../utils/constanst.dart';
import '../../utils/dummy_data.dart';

class PostOfTheMonth extends StatelessWidget {
  final Size size;
  const PostOfTheMonth({super.key, required this.size});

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
            Container(
              width: size.width * 0.8,
              margin: const EdgeInsets.symmetric(horizontal: 15),
              child: Stack(
                children: [
                  Container(
                    width: size.width,
                    height: size.height * 0.5,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      // image: DecorationImage(
                      //   image: AssetImage(
                      //     totalNumberOfPopularPost[post].image,
                      //   ),
                      //   filterQuality: FilterQuality.high,
                      //   fit: BoxFit.cover,
                      // ),
                    ),
                    foregroundDecoration: const BoxDecoration(
                      color: Colors.black38,
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        totalNumberOfPopularPost[post].image,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.only(
                        left: 20,
                        right: 20,
                        top: 150,
                      ),
                      child: Column(
                        children: [
                          Text(
                            totalNumberOfPopularPost[post].title,
                            textAlign: TextAlign.left,
                            style: kPostTitleTextStyle.copyWith(
                              letterSpacing: 0.5,
                              wordSpacing: 1,
                              fontSize: 30,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(2),
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: kPropertiesColour,
                                ),
                                child: CircleAvatar(
                                  radius: 30,
                                  backgroundImage: AssetImage(
                                    totalNumberOfPopularPost[post].image,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    totalNumberOfPopularPost[post]
                                        .user
                                        .userName,
                                    style: kPostSubTitleTextStyle.copyWith(
                                      color: Colors.white,
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  Row(
                                    children: [
                                      const SizedBox(width: 10),
                                      Row(
                                        children: [
                                          const Icon(
                                            Icons.timelapse,
                                            color: Colors.white,
                                            size: 20,
                                          ),
                                          const SizedBox(width: 5),
                                          Text(
                                            '2023 june 12',
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleLarge!
                                                .copyWith(
                                                  fontSize: 20.0,
                                                  color: Colors.white,
                                                ),
                                          ),
                                        ],
                                      ),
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
                ],
              ),
            ),
        ],
      ),
    );
  }
}
