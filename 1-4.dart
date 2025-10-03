import 'package:flutter/material.dart';

class LikeButton extends StatefulWidget {
  const LikeButton({super.key});

  @override
  State<LikeButton> createState() => _LikeButtonState();
}




class _LikeButtonState extends State<LikeButton> {
  bool pressed = false;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(pressed ? Icons.favorite : Icons.favorite_border),
      onPressed: () {
        setState(() {
          pressed = !pressed;
        });
      },
    );
  }
}
