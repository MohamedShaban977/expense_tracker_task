import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

extension UiExt on num {
  SizedBox get hBox => SizedBox(width: toDouble().w);

  SizedBox get vBox => SizedBox(height: toDouble().h);

  SizedBox get box => SizedBox(width: toDouble().w, height: toDouble().h);
}
