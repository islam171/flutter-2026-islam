import '../../../../core/network/api_exception.dart';

class Language {
  const Language({required this.name, required this.native, required this.bcp});

  final String name;
  final String native;
  final String bcp;

  factory Language.fromJson(Map<String, dynamic> json) {
    try {
      return Language(
        name: json['name'],
        native: json["native_name"],
        bcp: json['bcp47'],
      );
    } on Exception {
      throw BadResponseException("");
    }
  }

  Map<String, dynamic> toJson(){
    return {
      'name': name,
      "native": native,
      "bcp": bcp
    };
  }
}

// enum Category {
//   programming('Programming', Icons.code),
//   design("Design", Icons.brush),
//   dataScience("Data science", Icons.analytics),
//   business("Business", Icons.business_center),
//   language("language", Icons.language),
//   unt('unt', Icons.book);
//
//   const Category(this.label, this.icon);
//
//   final String label;
//   final IconData icon;
//
//   Color getColor(ColorScheme scheme) {
//     return switch (this) {
//       Category.programming => scheme.primary,
//       Category.design => scheme.secondary,
//       Category.dataScience => scheme.tertiary,
//       Category.business => scheme.outline,
//       Category.language => scheme.error,
//       Category.unt => scheme.outlineVariant
//     };
//   }
//
//
// }
