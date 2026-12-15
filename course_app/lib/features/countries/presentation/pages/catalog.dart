import 'package:course_app/common/widgets/loading.dart';
import 'package:course_app/core/network/api_exception.dart';
import 'package:course_app/features/countries/domain/entities/country_model.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../auth/presentation/pages/signup_or_signin.dart';
import '../../data/models/county.dart';
import '../widgets/CountryList.dart';

class CatalogPage extends StatefulWidget {
  const CatalogPage({super.key});

  @override
  State<CatalogPage> createState() => _CatalogPageState();
}

class _CatalogPageState extends State<CatalogPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: _courses(context));
  }

  Widget _courses(BuildContext context) {
    final courseModel = context.watch<CountryModel>();
    final searchController = TextEditingController();

    void submit(String value) {
      courseModel.load(value);
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        children: [
          TextField(controller: searchController, onSubmitted: submit),
          SizedBox(height: 30),
          Flexible(child: _courseViewList(context, courseModel)),
          SizedBox(height: 30),
          ElevatedButton(
            onPressed: () => courseModel.load(null),
            child: Text("Load"),
          ),
        ],
      ),
    );
  }

  Widget _courseViewList(BuildContext context, CountryModel model) {
    if (model.loading) return Loading(load: () {});
    switch (model.error) {
      case null:
        return CountryList(courses: model.items);
      case NoConnectionException():
        return Column(
          children: [
            Text("Offline"),
            ElevatedButton(
              onPressed: () => model.load(null),
              child: Text("Go to login"),
            ),
          ],
        );
      case ServerException():
        return Text("Server error");
      case NotFoundException():
        return Text("Not Found");
      case UnauthorizedException():
        return ElevatedButton(
          onPressed: () => Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (context) => SignupOrSignInPage()),
          ),
          child: Text("Go to login"),
        );
      case BadResponseException():
        return Text("BadResponse");
    }
  }
}
