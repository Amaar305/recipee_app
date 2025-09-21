import 'package:flutter/material.dart';
import 'package:recipee_app/widgets/our_container.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  OurContainer _ourContainer({
    Color color = Colors.white10,
    required String txt,
    required String subtxt,
  }) {
    return OurContainer(
      color: color,
      child: Row(
        children: [
          const Icon(Icons.access_alarm, color: Colors.white, size: 35.0),
          const SizedBox(width: 5.0),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                txt,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15.0,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.left,
              ),
              Text(
                subtxt,
                style: const TextStyle(color: Colors.white, fontSize: 10.0),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0.0,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              BackButton(color: Colors.black),
              Text('Your Application', style: TextStyle(color: Colors.black)),
              Icon(Icons.linked_camera_sharp, color: Colors.black),
            ],
          ),
          // centerTitle: true,
        ),
        backgroundColor: Colors.white,
        body: ListView(
          children: [
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                children: [
                  Row(
                    // mainAxisAlignment: MainAxisAlignment.start,
                    children: const [
                      Text(
                        'Application Status',
                        textAlign: TextAlign.left,
                        style: TextStyle(
                          fontSize: 20.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20.0),
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: OurContainer(
                          color: Colors.blueAccent,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 20.0),
                            child: Column(
                              children: const [
                                Icon(
                                  Icons.access_alarm,
                                  size: 50,
                                  color: Colors.white,
                                ),
                                Text(
                                  '14 Jobs',
                                  style: TextStyle(
                                    fontSize: 20.0,
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  'Total applications',
                                  style: TextStyle(
                                    fontSize: 10.0,
                                    color: Colors.white38,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        flex: 2,
                        child: Column(
                          children: [
                            _ourContainer(
                              color: const Color.fromARGB(255, 130, 185, 231),
                              txt: '5 Jobs',
                              subtxt: 'Accepted jobs',
                            ),
                            const SizedBox(height: 10),
                            _ourContainer(
                              color: const Color.fromARGB(255, 238, 118, 228),
                              txt: '9 Jobs',
                              subtxt: 'Rejected jobs',
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20.0),
                  Row(
                    // mainAxisAlignment: MainAxisAlignment.start,
                    children: const [
                      Text(
                        'Last Application',
                        textAlign: TextAlign.left,
                        style: TextStyle(
                          fontSize: 20.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10.0),
                  Column(
                    children: [
                      OurContainer(
                        color: const Color.fromARGB(255, 205, 233, 206),
                        child: Row(
                          // mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const CircleAvatar(
                              radius: 20,
                              backgroundColor: Colors.white,
                              child: Icon(
                                Icons.baby_changing_station,
                                size: 30,
                                color: Colors.greenAccent,
                              ),
                            ),
                            const SizedBox(width: 10.0),
                            Column(
                              // mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Row(
                                  children: const [
                                    Text(
                                      'UI/UX Designer',
                                      style: TextStyle(fontSize: 20.0),
                                      textAlign: TextAlign.left,
                                    ),
                                    SizedBox(width: 50.0),
                                    Icon(Icons.bookmark),
                                  ],
                                ),
                                Row(
                                  children: const [
                                    Text(
                                      'Full TIme . Berlin Germany',
                                      style: TextStyle(fontSize: 12.0),
                                      textAlign: TextAlign.left,
                                    ),
                                    SizedBox(width: 30.0),
                                    Text(
                                      '13k/months',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 5.0),

                      OurContainer(
                        color: const Color.fromARGB(255, 205, 233, 206),
                        child: Row(
                          // mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const CircleAvatar(
                              radius: 20,
                              backgroundColor: Colors.white,
                              child: Icon(
                                Icons.baby_changing_station,
                                size: 30,
                                color: Colors.greenAccent,
                              ),
                            ),
                            const SizedBox(width: 10.0),
                            Column(
                              // mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Row(
                                  children: const [
                                    Text(
                                      'UI/UX Designer',
                                      style: TextStyle(fontSize: 20.0),
                                      textAlign: TextAlign.left,
                                    ),
                                    SizedBox(width: 50.0),
                                    Icon(Icons.bookmark),
                                  ],
                                ),
                                Row(
                                  children: const [
                                    Text(
                                      'Full TIme . Berlin Germany',
                                      style: TextStyle(fontSize: 12.0),
                                      textAlign: TextAlign.left,
                                    ),
                                    SizedBox(width: 30.0),
                                    Text(
                                      '13k/months',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 5.0),

                      OurContainer(
                        color: const Color.fromARGB(255, 205, 233, 206),
                        child: Row(
                          // mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const CircleAvatar(
                              radius: 20,
                              backgroundColor: Colors.white,
                              child: Icon(
                                Icons.baby_changing_station,
                                size: 30,
                                color: Colors.greenAccent,
                              ),
                            ),
                            const SizedBox(width: 10.0),
                            Column(
                              // mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Row(
                                  children: const [
                                    Text(
                                      'UI/UX Designer',
                                      style: TextStyle(fontSize: 20.0),
                                      textAlign: TextAlign.left,
                                    ),
                                    SizedBox(width: 50.0),
                                    Icon(Icons.bookmark),
                                  ],
                                ),
                                Row(
                                  children: const [
                                    Text(
                                      'Full TIme . Berlin Germany',
                                      style: TextStyle(fontSize: 12.0),
                                      textAlign: TextAlign.left,
                                    ),
                                    SizedBox(width: 30.0),
                                    Text(
                                      '13k/months',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 5.0),

                      OurContainer(
                        color: const Color.fromARGB(255, 205, 233, 206),
                        child: Row(
                          // mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const CircleAvatar(
                              radius: 20,
                              backgroundColor: Colors.white,
                              child: Icon(
                                Icons.baby_changing_station,
                                size: 30,
                                color: Colors.greenAccent,
                              ),
                            ),
                            const SizedBox(width: 10.0),
                            Column(
                              // mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Row(
                                  children: const [
                                    Text(
                                      'UI/UX Designer',
                                      style: TextStyle(fontSize: 20.0),
                                      textAlign: TextAlign.left,
                                    ),
                                    SizedBox(width: 50.0),
                                    Icon(Icons.bookmark),
                                  ],
                                ),
                                Row(
                                  children: const [
                                    Text(
                                      'Full TIme . Berlin Germany',
                                      style: TextStyle(fontSize: 12.0),
                                      textAlign: TextAlign.left,
                                    ),
                                    SizedBox(width: 30.0),
                                    Text(
                                      '13k/months',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 5.0),

                      OurContainer(
                        color: const Color.fromARGB(255, 205, 233, 206),
                        child: Row(
                          // mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const CircleAvatar(
                              radius: 20,
                              backgroundColor: Colors.white,
                              child: Icon(
                                Icons.baby_changing_station,
                                size: 30,
                                color: Colors.greenAccent,
                              ),
                            ),
                            const SizedBox(width: 10.0),
                            Column(
                              // mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Row(
                                  children: const [
                                    Text(
                                      'UI/UX Designer',
                                      style: TextStyle(fontSize: 20.0),
                                      textAlign: TextAlign.left,
                                    ),
                                    SizedBox(width: 50.0),
                                    Icon(Icons.bookmark),
                                  ],
                                ),
                                Row(
                                  children: const [
                                    Text(
                                      'Full TIme . Berlin Germany',
                                      style: TextStyle(fontSize: 12.0),
                                      textAlign: TextAlign.left,
                                    ),
                                    SizedBox(width: 30.0),
                                    Text(
                                      '13k/months',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 5.0),

                      OurContainer(
                        color: const Color.fromARGB(255, 205, 233, 206),
                        child: Row(
                          // mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const CircleAvatar(
                              radius: 20,
                              backgroundColor: Colors.white,
                              child: Icon(
                                Icons.baby_changing_station,
                                size: 30,
                                color: Colors.greenAccent,
                              ),
                            ),
                            const SizedBox(width: 10.0),
                            Column(
                              // mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Row(
                                  children: const [
                                    Text(
                                      'UI/UX Designer',
                                      style: TextStyle(fontSize: 20.0),
                                      textAlign: TextAlign.left,
                                    ),
                                    SizedBox(width: 50.0),
                                    Icon(Icons.bookmark),
                                  ],
                                ),
                                Row(
                                  children: const [
                                    Text(
                                      'Full TIme . Berlin Germany',
                                      style: TextStyle(fontSize: 12.0),
                                      textAlign: TextAlign.left,
                                    ),
                                    SizedBox(width: 30.0),
                                    Text(
                                      '13k/months',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 5.0),

                      OurContainer(
                        color: const Color.fromARGB(255, 205, 233, 206),
                        child: Row(
                          // mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const CircleAvatar(
                              radius: 20,
                              backgroundColor: Colors.white,
                              child: Icon(
                                Icons.baby_changing_station,
                                size: 30,
                                color: Colors.greenAccent,
                              ),
                            ),
                            const SizedBox(width: 10.0),
                            Column(
                              // mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Row(
                                  children: const [
                                    Text(
                                      'UI/UX Designer',
                                      style: TextStyle(fontSize: 20.0),
                                      textAlign: TextAlign.left,
                                    ),
                                    SizedBox(width: 50.0),
                                    Icon(Icons.bookmark),
                                  ],
                                ),
                                Row(
                                  children: const [
                                    Text(
                                      'Full TIme . Berlin Germany',
                                      style: TextStyle(fontSize: 12.0),
                                      textAlign: TextAlign.left,
                                    ),
                                    SizedBox(width: 30.0),
                                    Text(
                                      '13k/months',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 5.0),

                      OurContainer(
                        color: const Color.fromARGB(255, 205, 233, 206),
                        child: Row(
                          // mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const CircleAvatar(
                              radius: 20,
                              backgroundColor: Colors.white,
                              child: Icon(
                                Icons.baby_changing_station,
                                size: 30,
                                color: Colors.greenAccent,
                              ),
                            ),
                            const SizedBox(width: 10.0),
                            Column(
                              // mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Row(
                                  children: const [
                                    Text(
                                      'UI/UX Designer',
                                      style: TextStyle(fontSize: 20.0),
                                      textAlign: TextAlign.left,
                                    ),
                                    SizedBox(width: 50.0),
                                    Icon(Icons.bookmark),
                                  ],
                                ),
                                Row(
                                  children: const [
                                    Text(
                                      'Full TIme . Berlin Germany',
                                      style: TextStyle(fontSize: 12.0),
                                      textAlign: TextAlign.left,
                                    ),
                                    SizedBox(width: 30.0),
                                    Text(
                                      '13k/months',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}



/*
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_controller.dart';

import '../../utils/constanst.dart';
import 'reusable_category_button.dart';

class PopularPost extends StatelessWidget {
  final String title;
  final String cat;
  final String image;
  final String subtitle;
  const PopularPost(
      {super.key,
      required this.title,
      required this.cat,
      required this.image,
      required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CarouselSlider(
          items: [
            //  const SizedBox(width: 2,),
            Column(
              children: [
                ReusableCategoryButton(
                  onPressed: () {},
                  size: 20,
                  title: cat,
                ),
                const SizedBox(
                  height: 10.0,
                ),
                Text(
                  title,
                  style: kPostTitleTextStyle,
                ),
                const SizedBox(
                  height: 20.0,
                ),
                Text(
                  subtitle,
                  style: kPostSubTitleTextStyle,
                  textAlign: TextAlign.left,
                ),
                const SizedBox(
                  height: 20,
                ),
                Container(
                  // width: MediaQuery.of(context).size.width,
                  // height: 300,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    image: DecorationImage(
                        image: AssetImage(image),
                        filterQuality: FilterQuality.high,
                        fit: BoxFit.fill),
                  ),
                ),
                const SizedBox(
                  height: 40,
                ),
              ],
            ),
            // const SizedBox(width: 2,),
         
            Column(
              children: [
                ReusableCategoryButton(
                  onPressed: () {},
                  size: 20,
                  title: cat,
                ),
                const SizedBox(
                  height: 10.0,
                ),
                Text(
                  title,
                  style: kPostTitleTextStyle,
                ),
                const SizedBox(
                  height: 20.0,
                ),
                Text(
                  subtitle,
                  style: kPostSubTitleTextStyle,
                  textAlign: TextAlign.left,
                ),
                const SizedBox(
                  height: 20,
                ),
                Container(
                  // width: MediaQuery.of(context).size.width,
                  height: MediaQuery.of(context).size.height * 0.40,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    image: DecorationImage(
                        image: AssetImage(image),
                        filterQuality: FilterQuality.high,
                        fit: BoxFit.fill),
                  ),
                ),
                const SizedBox(
                  height: 40,
                ),
              ],
            ),
              // const SizedBox(width: 2,),
         
          ],
          options: CarouselOptions(
            height:850,
            enlargeCenterPage: false,
            autoPlay: true,
            aspectRatio: 16 / 9,
            autoPlayCurve: Curves.fastOutSlowIn,
            autoPlayAnimationDuration: const Duration(milliseconds: 800),
            viewportFraction: 0.8,
          ),
        )
      ],
    );
  }
}

*/