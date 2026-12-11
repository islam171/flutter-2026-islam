import 'package:flutter/material.dart';

enum Category {
  programming('Programming', Icons.code),
  design("Design", Icons.brush),
  dataScience("Data science", Icons.analytics),
  business("Business", Icons.business_center),
  language("language", Icons.language),
  unt('unt', Icons.book);

  const Category(this.label, this.icon);

  final String label;
  final IconData icon;

  Color getColor(ColorScheme scheme) {
    return switch (this) {
      Category.programming => scheme.primary,
      Category.design => scheme.secondary,
      Category.dataScience => scheme.tertiary,
      Category.business => scheme.outline,
      Category.language => scheme.error,
      Category.unt => scheme.outlineVariant
    };
  }


}
