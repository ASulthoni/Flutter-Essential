import 'package:flutter/material.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';

class IconWidget {
  static Widget iconWidget() {
    return Center(
      child: Icon(
        MdiIcons.diamond,
        // Icons.home_work_outlined,
        size: 70,
        color: Colors.orange,
        shadows: const [
          Shadow(offset: Offset(3, 3), blurRadius: 8, color: Colors.black),
        ],
      ),
    );
  }
}
