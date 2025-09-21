import 'package:flutter/material.dart';
// import 'package:carousel_slider/carousel_controller.dart';
// import 'package:carousel_slider/carousel_slider.dart';

import '../widgets/news/athletic_and_sports_section.dart';
import '../widgets/news/campus_event_post_section.dart';
import '../widgets/news/advertise_section.dart';
import '../widgets/news/category_section.dart';
import '../widgets/news/courasel_header_section.dart';
import '../widgets/news/for_you_section.dart';
import '../widgets/news/news_posts.dart';
import '../widgets/news/sponsor_section.dart';
import '../widgets/news/title_with_more.dart';
import '../widgets/news/trending_section.dart';

class NewsScreen extends StatefulWidget {
  const NewsScreen({super.key});

  @override
  State<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
  Future<void> _refresh() async {
    setState(() {
      debugPrint('refreshed');
    });
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return RefreshIndicator(
      onRefresh: _refresh,
      child: SingleChildScrollView(
        child: Column(
          children: [
            TitleWithMore(text: 'Popular posts', press: () {}),
            // PopularPostSection(size: size),
            const CouraselHeaderSection(),
            TitleWithMore(text: 'Top categories', press: () {}),
            const CategorySection(),
            TitleWithMore(text: 'Campus news', press: () {}),
            const ForYouSection(),
            TitleWithMore(text: 'Recent posts', press: () {}),
            NewsPostSection(size: size),
            const AdvertButton(),
            TitleWithMore(text: 'Trending', press: () {}),
            const TrendingSectionPosts(),
            const SponsorBanner(),
            TitleWithMore(text: 'Campus event', press: () {}),
            CompusEventPostSection(
              size: size,
            ),
            TitleWithMore(text: 'Athletic and sports', press: () {}),
            const AthleticAndSportsSection(),
          ],
        ),
      ),
    );
  }
}
