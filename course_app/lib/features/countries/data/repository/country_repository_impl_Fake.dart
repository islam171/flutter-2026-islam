import 'package:course_app/core/network/api_exception.dart';
import 'package:course_app/features/countries/data/models/Languages.dart';
import 'package:course_app/features/countries/domain/repository/course_repository.dart';

import '../models/county.dart';

class FakeCountryRepository implements CountryRepository {
  FakeCountryRepository({this.fail = false});

  final bool fail;

  @override
  Future<List<Country>> getAll() async =>
      fail ? throw NoConnectionException() : list;

  @override
  Future<Country> create(Country draft) {
    // TODO: implement create
    throw UnimplementedError();
  }

  @override
  void delete() {
    // TODO: implement delete
  }

  @override
  Future<Country> getById(int id) {
    // TODO: implement getById
    throw UnimplementedError();
  }

  @override
  void update() {
    // TODO: implement update
  }

  @override
  Future<List<Country>> getByCategory(String category) {
    // TODO: implement getByCategory
    throw UnimplementedError();
  }

  List<Country> list = [
    Country(
      id: "1",
      name: "Kazakhstan",
      description: "description",
      flagImage: "flagImage",
      region: "Asia",
      yearStart: DateTime(2024),
      population: 20000000,
      map: "",
      languages: [Language(name: "name", native: "", bcp: "bcp")],
    ),
  ];
}
