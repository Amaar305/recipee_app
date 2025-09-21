import 'package:flutter/material.dart';

class OurContainer extends StatelessWidget {
  final Widget child;
  final Color color;

  const OurContainer({
    super.key,
    required this.child,
    this.color = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15.0),
        color: color,
      ),
      child: child,
    );
  }
}
