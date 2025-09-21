import 'package:flutter/material.dart';

import '../../utils/constanst.dart';

class SponsorBanner extends StatelessWidget {
  const SponsorBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: appPadding,
      child: Column(
        children: [
          Container(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height * 0.3,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              image: const DecorationImage(
                image: AssetImage('assets/images/3.jpg'),
                filterQuality: FilterQuality.high,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Text(
            'Advertise With Us',
            textAlign: TextAlign.center,
            style: kPostSubTitleTextStyle.copyWith(
              fontWeight: FontWeight.normal,
              fontSize: 17,
              color: Colors.pink,
            ),
          )
        ],
      ),
    );
  }
}
