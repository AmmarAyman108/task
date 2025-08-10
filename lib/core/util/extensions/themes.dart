import 'package:flutter/material.dart';

extension ThemesHelper on BuildContext {
  ThemeData get theme => Theme.of(this);

  TextTheme get style => Theme.of(this).textTheme;

  ColorScheme get color => Theme.of(this).colorScheme;
}
