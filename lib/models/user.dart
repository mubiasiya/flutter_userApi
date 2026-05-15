//  {
//     "id": 1,
//     "name": "Leanne Graham",
//     "username": "Bret",
//     "email": "Sincere@april.biz",
//     "address": {
//       "street": "Kulas Light",
//       "suite": "Apt. 556",
//       "city": "Gwenborough",
//       "zipcode": "92998-3874",
//       "geo": {
//         "lat": "-37.3159",
//         "lng": "81.1496"
//       }
//     },
//     "phone": "1-770-736-8031 x56442",
//     "website": "hildegard.org",
//     "company": {
//       "name": "Romaguera-Crona",
//       "catchPhrase": "Multi-layered client-server neural-net",
//       "bs": "harness real-time e-markets"
//     }
//   },

import 'package:user_list/models/address.dart';
import 'package:user_list/models/company.dart';

class User {
  final int id;
  final String name;
  final String username;
  final String email;
  final Address address;
  final String phone;
  final String website;
  final company comp;

  User({
    required this.id,
    required this.name,
    required this.username,
    required this.email,
    required this.address,
    required this.phone,
    required this.website,
    required this.comp,
  });

  factory User.fromjson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? 'unknown',
      name: json['name'] ?? 'unknown',
      username: json['username'] ?? 'unknown',
      email: json['email'] ?? 'unknown',
      address: Address.fromjson(json['address']),
      phone: json['phone'] ?? 'unknown',
      website: json['website'] ?? 'unknown',
      comp: company.fromjson(json['company']),
    );
  }

  Map<String, dynamic> tojson() {
    return {
      "id": id,

      "name": name,
      "username": username,
      "email": email,
      "address": {
        "street": address.street,
        "suite": address.suite,
        "city": address.city,
        "zipcode": address.zipcode,
        "geo": address.geo.tojson(),
      },
      "phone": phone,
      "website": website,
      "company": comp.tojson()
    };
  }
}
