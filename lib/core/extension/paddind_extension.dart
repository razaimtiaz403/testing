import 'package:flutter/material.dart';

extension SpacingExtension on num {
  SizedBox get ph => SizedBox(height: toDouble());

  SizedBox get pw => SizedBox(width: toDouble());
}

extension PaddingExtension on Widget {
  Padding padAll(double value) =>
      Padding(padding: EdgeInsets.all(value), child: this);

  Padding padSymmetric({double h = 0, double v = 0}) => Padding(
    padding: EdgeInsets.symmetric(horizontal: h, vertical: v),
    child: this,
  );

  Padding padOnly({
    double left = 0,
    double right = 0,
    double top = 0,
    double bottom = 0,
  }) => Padding(
    padding: EdgeInsets.only(
      left: left,
      right: right,
      top: top,
      bottom: bottom,
    ),
    child: this,
  );

  Padding get padDefault =>
      Padding(padding: const EdgeInsets.all(16), child: this);

  Padding get padHorizontal =>
      Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: this);

  Padding get padVertical =>
      Padding(padding: const EdgeInsets.symmetric(vertical: 16), child: this);

  Padding get padTop =>
      Padding(padding: const EdgeInsets.only(top: 16), child: this);

  Padding get padBottom =>
      Padding(padding: const EdgeInsets.only(bottom: 16), child: this);

  Padding get padLeft =>
      Padding(padding: const EdgeInsets.only(left: 16), child: this);

  Padding get padRight =>
      Padding(padding: const EdgeInsets.only(right: 16), child: this);
}
