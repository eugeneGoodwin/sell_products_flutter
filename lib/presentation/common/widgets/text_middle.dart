import 'package:flutter/material.dart';

class TextMiddle extends StatelessWidget {
  final String text;
  const TextMiddle({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(this.text, style: const TextStyle(fontSize: 23),);
  }
}