import 'package:course_app/features/countries/presentation/widgets/CourseTile.dart';
import 'package:flutter/material.dart';

import '../../data/models/county.dart';

class CountryList extends StatelessWidget {
  const CountryList({super.key, required this.courses});

  final List<Country> courses;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
      itemCount: courses.length,
      itemBuilder: (context, index) {
        Country item = courses[index];
        return CountryTile(country: item, onTap: () {}, onFavorite: () {});
      },
      // separatorBuilder: (BuildContext context, int index) {
      //   return SizedBox(height: 10, width: double.infinity);
      // },
    );
  }
}
