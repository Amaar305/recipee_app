import 'package:flutter/material.dart';

class TitleWithMore extends StatelessWidget {
  const TitleWithMore({super.key, required this.text, required this.press});
  final String text;
  final Function press;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 15, right: 15, top: 2),
      child: Row(
        children: [
          TitleWithCustomUnderline(text: text),
          const Spacer(),
          TextButton(
            style: ButtonStyle(
              backgroundColor: WidgetStateProperty.all(Colors.pink),
              shape: WidgetStateProperty.all(
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              ),
            ),
            onPressed: () => press,
            child: const Text('More', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}

class TitleWithCustomUnderline extends StatelessWidget {
  const TitleWithCustomUnderline({super.key, required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 28,
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 20.0 / 4),
                child: Text(
                  text,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  margin: const EdgeInsets.only(left: 20.0 / 4),
                  height: 7,
                  color: Colors.pink.withValues(alpha: 0.2),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
