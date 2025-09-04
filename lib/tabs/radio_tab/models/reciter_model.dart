class ReciterModel {
  final int id;
  final String name;
  final List<Moshaf> moshaf;

  ReciterModel({
    required this.id,
    required this.name,
    required this.moshaf,
  });

  factory ReciterModel.fromJson(Map<String, dynamic> json) {
    return ReciterModel(
      id: json['id'],
      name: json['name'],
      moshaf: (json['moshaf'] as List)
          .map((e) => Moshaf.fromJson(e))
          .toList(),
    );
  }
}

class Moshaf {
  final int id;
  final String name;
  final String server;

  Moshaf({
    required this.id,
    required this.name,
    required this.server,
  });

  factory Moshaf.fromJson(Map<String, dynamic> json) {
    return Moshaf(
      id: json['id'],
      name: json['name'],
      server: json['server'],
    );
  }
}
