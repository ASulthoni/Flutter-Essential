import 'package:flutter/material.dart';

class OnOffIndicator extends StatelessWidget {
  final bool isOn;
  final Color color;
  const OnOffIndicator({super.key, this.isOn = false, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 25,
      height: 25,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isOn ? color : Colors.grey.shade800,
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 5),
        ],
      ),
    );
  }
}
