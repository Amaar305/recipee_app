import 'package:flutter/material.dart';

import '../../utils/constanst.dart';

class AdvertButton extends StatelessWidget {
  const AdvertButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Card(
            // color: kCardColour,
            elevation: kDefaultElevation,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.0),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Advertise with us',
                    style: Theme.of(
                      context,
                    ).textTheme.titleLarge!.copyWith(fontSize: 23.0),
                  ),
                  const SizedBox(height: 20.0),
                  ElevatedButton(
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.all(Colors.pink),
                      padding: WidgetStateProperty.all(
                        const EdgeInsets.all(15),
                      ),
                    ),
                    onPressed: () {},
                    child: Text(
                      'Learn more',
                      style: kPostSubTitleTextStyle.copyWith(
                        fontWeight: FontWeight.normal,
                        color: const Color(0xFFFFFFFF),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
