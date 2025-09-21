import 'package:flutter/material.dart';

import '../../utils/constanst.dart';

class CouraselHeaderSection extends StatelessWidget {
  const CouraselHeaderSection({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      // reverse: false,
      scrollDirection: Axis.horizontal,
      child: Row(
        children: const[
           StackHeader(
              title: 'How to build & manage an effective product development team.',
              image: 'assets/images/13.jpg',
              userName: 'Amarr ',
              userAvatar: 'assets/images/20.jpg',
              date: 'date'),
              StackHeader(
              title: 'How to build & manage an effective product development team.',
              image: 'assets/images/13.jpg',
              userName: 'Amarr ',
              userAvatar: 'assets/images/20.jpg',
              date: 'date'),
              
        ],
      ),
    );
  }
}

class StackHeader extends StatelessWidget {
  const StackHeader({
    super.key,
    required this.image,
    required this.title,
    required this.userAvatar,
    required this.userName,
    required this.date,
  });

  final String image;
  final String title;
  final String userAvatar;
  final String userName;
  final String date;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return SizedBox(
      width: size.width * 0.99,
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20),),
        margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        elevation: kDefaultElevation,
        child: Stack(
          children: [
            Container(
              // padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  foregroundDecoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.black26,
                  ),
                  child: Image.asset(
                    image,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: 250,
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 20,
              left: 10,
              right: 10,
              // top: 0,
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        title,
                        // textAlign: TextAlign.left,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: Image.asset(
                                    userAvatar,
                                    width: 30,
                                    height: 30,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              const SizedBox(
                                width: 5,
                              ),
                              Text(
                                userName,
                                style: const TextStyle(color: Colors.white),
                              )
                            ],
                          ),
                          // Spacer(),
                          Row(
                            children: [
                              Text(
                                date,
                                style: const TextStyle(color: Colors.white),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: const [
                          UtilsContainer(
                              text: '123',
                              child: Icon(
                                Icons.favorite_outline,
                                size: 15,
                                color: Colors.white,
                              )),
                          UtilsContainer(
                              text: '102',
                              child: Icon(
                                Icons.share_outlined,
                                size: 15,
                                color: Colors.white,
                              )),
                          UtilsContainer(
                              text: '56',
                              child: Icon(
                                Icons.bookmark_outline,
                                size: 15,
                                color: Colors.white,
                              )),
                          UtilsContainer(
                              text: '500',
                              child: Icon(
                                Icons.remove_red_eye_outlined,
                                size: 15,
                                color: Colors.white,
                              )),
                        ],
                      )
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

class UtilsContainer extends StatelessWidget {
  const UtilsContainer({
    super.key,
    required this.child,
    required this.text,
  });

  final String text;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      // padding: const EdgeInsets.all(10),
      // height: 30,

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.amber.withValues(alpha:0.5),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          // mainAxisAlignment: MainAxisAlignment.center,
          // crossAxisAlignment: CrossAxisAlignment.baseline,
          // textBaseline: TextBaseline.ideographic,
          children: [
            child,
            const SizedBox(
              width: 2,
            ),
            Text(text,
                style: const TextStyle(color: Colors.white, fontSize: 15))
          ],
        ),
      ),
    );
  }
}
