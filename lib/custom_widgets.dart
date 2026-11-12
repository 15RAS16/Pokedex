import 'package:flutter/material.dart';

class space extends StatelessWidget {
  double blankHeight;
  space(this.blankHeight, {super.key});

  @override
  Widget build(BuildContext Context) {
    return SizedBox(
      height: blankHeight,
    );
  }
}
