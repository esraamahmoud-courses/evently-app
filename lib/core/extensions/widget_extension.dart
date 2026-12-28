import 'package:flutter/cupertino.dart';

extension WidgetExtension on num {
  Widget get verticalSpacing => SizedBox(height: toDouble());

  Widget get horizontalSpacing => SizedBox(width: toDouble());
}

extension PaddingExtension on Widget {
  Widget paddingAll(double padding) =>
      Padding(padding: EdgeInsets.all(padding), child: this);

  Widget paddingSymmetric(double horizontal, double vertical) => Padding(
    padding: EdgeInsets.symmetric(horizontal: horizontal, vertical: vertical),
    child: this,
  );

  Widget paddingOnly(double top, double right, double bottom, double left) =>
      Padding(
        padding: EdgeInsets.only(
          top: top,
          right: right,
          bottom: bottom,
          left: left,
        ),
        child: this,
      );
}
