import 'dart:convert';

import 'package:course_app/core/network/api_client.dart';
import 'package:course_app/core/network/api_exception.dart';
import 'package:course_app/features/countries/domain/repository/course_repository.dart';

import '../models/county.dart';

class CountryRepositoryImpl extends CountryRepository {
  CountryRepositoryImpl(this._client);

  final ApiClient _client;

  @override
  Future<List<Country>> getAll({String? search}) async {
    final res = search != null
        ? await _client.get('/countries/v5', query: {"q": search})
        : await _client.get('/countries/v5');

    final map = _client.decode(res)['data']['objects'] as List;
    return [for (final e in map) Country.fromJson(e as Map<String, dynamic>)];
  }

  @override
  Future<Country> create(Country draft) async {
    final res = await _client.post('', body: jsonEncode(draft.toJson()));
    if (res.statusCode != 200) {
      throw BadResponseException('course: expected 201, got ${res.statusCode}');
    }
    return Country.fromJson(_client.decode(res) as Map<String, dynamic>);
  }

  @override
  Future<Country> getById(int id) async {
    final res = await _client.get('Course/$id');
    if (res.statusCode != 200) {
      throw BadResponseException('course: expected 201, got ${res.statusCode}');
    }
    return Country.fromJson(_client.decode(res) as Map<String, dynamic>);
  }

  @override
  void delete() {
    // TODO: implement delete
  }

  @override
  void update() {
    // TODO: implement update
  }
}
