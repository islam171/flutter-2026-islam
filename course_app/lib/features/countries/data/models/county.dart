import 'dart:convert';

import 'package:course_app/core/network/api_exception.dart';
import 'package:course_app/features/countries/data/models/Languages.dart';

class Country {
  const Country({
    required this.id,
    required this.name,
    required this.description,
    required this.flagImage,
    required this.region,
    required this.yearStart,
    required this.population,
    required this.map,
    required this.languages,
  });

  final String id;
  final String name;
  final String description;
  final DateTime yearStart;
  final String flagImage;
  final String region;
  final String map;
  final int population;
  final List<Language> languages;

  factory Country.fromJson(Map<String, dynamic> json) {
    final date = DateTime.utc(
      2004,
      json['date']['fiscal_year_start']['government']['month'],
      json['date']['fiscal_year_start']['government']['day'],
    );

    try {
      return Country(
        id: json['uuid'] as String,
        name: json['names']['common'] as String,
        description: json['descriptions']['long'] as String,
        flagImage: json['flag']['url_png'] as String,
        yearStart: date,
        region: json['region'],
        map: json['links']['google_maps'],
        population: json['population'] as int,
        languages: List<Language>.from(json['languages'].map((model) => Language.fromJson(model))),
      );
    } on Exception {
      throw BadResponseException("");
    }
  }

  Country toEntity() {
    return Country(
      id: id,
      name: name,
      description: description,
      flagImage: flagImage,
      languages: languages,
      map: map,
      population: population,
      region: region,
      yearStart: yearStart,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'flagImage': flagImage,
      'region': region,
      'map': map,
      'languages': languages,
      'population': population,
      'yearStart': yearStart
    };
  }

  Country copyWith({
    String? id,
    String? name,
    String? description,
    DateTime? yearStart,
    String? flagImage,
    String? region,
    String? map,
    int? population,
    List<Language>? languages
  }) => Country(
    id: id ?? this.id,
    name: name ?? this.name,
    description: description ?? this.description,
    flagImage: flagImage ?? this.flagImage,
    yearStart: yearStart ?? this.yearStart,
    region: region ?? this.region,
    map: map ?? this.map,
    population: population ?? this.population,
    languages: languages ?? this.languages,
  );

}
