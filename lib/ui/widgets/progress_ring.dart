import 'package:flutter/material.dart';

class ProgressRing extends StatelessWidget {
  final double progress;
  const ProgressRing({Key? key, required this.progress}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 64,
      height: 64,
      child: CircularProgressIndicator(value: progress),
    );
  }
}
