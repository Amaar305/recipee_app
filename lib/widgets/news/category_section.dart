import 'package:flutter/material.dart';

import '../../screens/favorates_screen.dart';

class CategorySection extends StatelessWidget {
  const CategorySection({super.key});

  @override
  Widget build(BuildContext context) {
    void navigate(BuildContext cxc) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const FavoratesScreen()),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Column(
        children: [
          Row(
            children: [
              CategoryContainerTitle(
                text: 'Campus news',
                press: () => navigate(context),
              ),
              const SizedBox(width: 2),
              CategoryContainerTitle(text: 'Campus updates', press: () {}),
              const SizedBox(width: 2),
              CategoryContainerTitle(text: 'Campus event', press: () {}),
            ],
          ),
          const SizedBox(height: 5),
          Row(
            children: [
              CategoryContainerTitle(text: 'Campus safety', press: () {}),
              const SizedBox(width: 2),
              CategoryContainerTitle(
                text: 'Clubs and organisation',
                press: () {},
              ),
              const SizedBox(width: 2),
              CategoryContainerTitle(text: 'Athletic and spots', press: () {}),
            ],
          ),
        ],
      ),
    );
  }
}

class CategoryContainerTitle extends StatelessWidget {
  const CategoryContainerTitle({
    super.key,
    required this.text,
    required this.press,
  });
  final String text;
  final Function press;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: () => press(),
        borderRadius: BorderRadius.circular(10),
        child: Container(
          // width: 50,
          height: 50,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Colors.amber,
          ),
          child: Text(text, textAlign: TextAlign.left),
        ),
      ),
    );
  }
}
