import 'package:flutter/material.dart';

enum FontWeights {
  light(FontWeight.w300),
  regular(FontWeight.w400),
  medium(FontWeight.w500),
  semiBold(FontWeight.w600),
  bold(FontWeight.w700);

  final FontWeight weight;

  const FontWeights(this.weight);
}
