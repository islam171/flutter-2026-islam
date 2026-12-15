import '../../data/models/county.dart';

abstract class CountryRepository {
  Future<List<Country>> getAll();

  Future<Country> getById(int id);

  Future<Country> create(Country draft);

  void delete();

  void update();
}

