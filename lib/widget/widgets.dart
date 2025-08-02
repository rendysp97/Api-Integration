import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class Widgets {
  static Widget reusableDesc(
    IconData icons1,
    IconData icons2,
    String desc1,
    String desc2,
    String lottie,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Lottie.asset(lottie, width: 200, height: 150),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            children: [
              ListTile(leading: Icon(icons1), title: Text(desc1)),
              ListTile(leading: Icon(icons2), title: Text(desc2)),
            ],
          ),
        ),
      ],
    );
  }
}
