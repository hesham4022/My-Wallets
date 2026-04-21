import 'package:first_task/custom_widget/custom_widget_of_homePage/circlepainter.dart';
import 'package:flutter/material.dart';

class CustomShape extends StatelessWidget {
  final Color color;
  final String text;

  const CustomShape({
    super.key,
    required this.color,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: const Color(0xff3b3a5a),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Flexible(
            child: Text(
              text,
              style: const TextStyle(color: Colors.white, fontSize: 12),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 6),
          GlowingHexagon(color: color),
        ],
      ),
    );
  }
}
