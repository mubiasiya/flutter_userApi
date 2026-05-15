class company {
  final String name;
  final String catchphrase;
  final String bs;

  company({required this.name, required this.catchphrase, required this.bs});

  factory company.fromjson(Map<String, dynamic> json) {
    return company(
      name: json['name'] ?? 'unknown',
      catchphrase: json['catchPhrase'] ?? 'unknown',
      bs: json['bs'] ?? '',
    );
  }

  Map<String, dynamic> tojson() {
    return {'name': name, 'catchPhrase': catchphrase, 'bs': bs};
  }
}
