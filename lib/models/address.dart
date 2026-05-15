// "address": {
//       "street": "Kulas Light",
//       "suite": "Apt. 556",
//       "city": "Gwenborough",
//       "zipcode": "92998-3874",
//       "geo": {
//         "lat": "-37.3159",
//         "lng": "81.1496"
//       }
//     },

import 'package:user_list/models/geo.dart';

class Address {
  final String street;
  final String suite;
  final String city;
  final String zipcode;
  final Geo geo;

  Address({
    required this.street,
    required this.suite,
    required this.city,
    required this.zipcode,
    required this.geo,
  });

  factory Address.fromjson(Map<String, dynamic> json) {
    return Address(
      street: json['street'] ?? 'unknown',
      suite: json['suite'] ?? 'unknown',
      city: json['city'] ?? 'unknown',
      zipcode: json['zipcode'] ?? 'unknown',
      geo: Geo.fromjson(json['geo']),
    );
  }

  Map<String, dynamic> tojson() {
    return {
      "street": street,
      "suite": suite,
      "city": city,
      "zipcode": zipcode,
      'geo': geo.tojson(),
    };
  }
}
