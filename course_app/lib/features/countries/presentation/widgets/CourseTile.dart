import 'package:course_app/core/configs/theme/app_colors.dart';
import 'package:course_app/features/countries/presentation/pages/course_detail.dart';
import 'package:flutter/material.dart';

import '../../data/models/county.dart';

class CountryTile extends StatelessWidget {
  const CountryTile({
    super.key,
    required this.country,
    required this.onTap,
    required this.onFavorite,
  });

  final Country country;
  final VoidCallback onTap;
  final VoidCallback onFavorite;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(country.name, style: Theme.of(context).textTheme.titleMedium),
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => CountryDetailPage(country: country)),
      ),
      leading: CircleAvatar(child: Image.network(country.flagImage)),
      subtitle: Text(country.description),
      trailing: Text("72%", style: Theme.of(context).textTheme.bodySmall),
      // contentPadding: EdgeInsets.all(10),

    );
  }
}
