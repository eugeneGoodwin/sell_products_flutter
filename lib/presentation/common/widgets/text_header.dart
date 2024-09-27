import 'package:flutter/material.dart';

class TextHeader extends StatelessWidget {
  final String text;
  const TextHeader({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(this.text, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),);
  }
}