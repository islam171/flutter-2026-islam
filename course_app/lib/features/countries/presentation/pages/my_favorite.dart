import 'package:course_app/common/widgets/loading.dart';
import 'package:course_app/features/countries/domain/entities/country_model.dart';
import 'package:course_app/features/countries/presentation/widgets/CountryList.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MyFavorites extends StatefulWidget {
  const MyFavorites({super.key});

  @override
  State<MyFavorites> createState() => _MyFavoritesState();
}

class _MyFavoritesState extends State<MyFavorites> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(children: [
          // Expanded(child: _countriesLoad(context))
        ]),
      ),
    );
  }

  Widget _countriesLoad(BuildContext context) {
    final countryModel = context.watch<CountryModel>();
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Countries", style: Theme.of(context).textTheme.titleLarge),
            Text(
              "${countryModel.items.length} courses",
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
        countryModel.loading || countryModel.items.isEmpty
            ? Loading(load: () => context.read<CountryModel>().load(null))
            : Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(0, 16, 0, 0),
                  child: CountryList(courses: countryModel.items),
                ),
              ),
      ],
    );
  }
}
