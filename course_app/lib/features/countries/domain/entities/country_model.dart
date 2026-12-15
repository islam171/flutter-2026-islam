import 'package:course_app/features/countries/data/repository/country_repository_impl.dart';
import 'package:flutter/widgets.dart';

import 'package:course_app/core/network/api_exception.dart';

import '../../data/models/county.dart';

class CountryModel extends ChangeNotifier {
  CountryModel(this._repo);

  final CountryRepositoryImpl _repo;

  List<Country> _items = [];
  ApiException? error;
  bool loading = false;

  List<Country> get items => _items;

  Future<void> load(String? name) async {
    loading = true;
    error = null;
    notifyListeners();

    try {
      if (name != null) {

        _items = await _repo.getAll(search: name);
      } else {
        _items = await _repo.getAll();
      }
    } on ApiException catch (e) {
      error = e;
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<void> create(Country draft) async {
    try {
      final res = await _repo.create(draft);
      notifyListeners();
    } on ApiException {
      rethrow;
    }
  }

  Future<void> search(String name) async {
    try {} catch (e) {
      return;
    }
  }
}
