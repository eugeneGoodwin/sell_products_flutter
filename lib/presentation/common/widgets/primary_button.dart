import 'package:flutter/material.dart';

class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onClick;
  const PrimaryButton({super.key, required this.text, required this.onClick});

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints.tightFor(
          width: double.infinity,
          height: 60,
        ),
      child: ElevatedButton(
          style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(35)
              )
          ),
          onPressed: onClick,
          child: Text(text.toUpperCase(), 
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
              )
            )
      ),
    );
  }
}

class PrimaryOutlinedButton extends StatelessWidget {
  final String text;
  final VoidCallback? onClick;
  const PrimaryOutlinedButton({super.key, required this.text, required this.onClick});

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints.tightFor(
          width: double.infinity,
          height: 60,
        ),
      child: OutlinedButton(
          style: OutlinedButton.styleFrom(
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(35)
              )
          ),
          onPressed: onClick,
          child: Text(text.toUpperCase(), 
            style: const TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 16,
              )
            )
      ),
    );
  }
}