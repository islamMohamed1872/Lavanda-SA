class CountryModel {
  final String code;
  final String name;
  final List<StateModel> states;
  final CountryLinks links;

  CountryModel({
    required this.code,
    required this.name,
    required this.states,
    required this.links,
  });

  factory CountryModel.fromJson(Map<String, dynamic> json) {
    return CountryModel(
      code: json['code']?.toString() ?? '',
      name: json['name'] ?? '',
      states: _parseStates(json['states']),
      links: CountryLinks.fromJson(json['_links'] ?? {}),
    );
  }

  static List<StateModel> _parseStates(dynamic statesJson) {
    if (statesJson == null) return [];

    // ✅ CASE 1: Map { "CA": "California" }
    if (statesJson is Map) {
      return statesJson.entries
          .map(
            (e) => StateModel(
          code: e.key.toString(),
          name: e.value.toString(),
        ),
      )
          .toList();
    }

    // ✅ CASE 2: List of objects [{code: "", name: ""}]
    if (statesJson is List) {
      return statesJson
          .whereType<Map>()
          .map(
            (e) => StateModel(
          code: e['code']?.toString() ?? '',
          name: e['name']?.toString() ?? '',
        ),
      )
          .toList();
    }

    return [];
  }

  Map<String, dynamic> toJson() {
    return {
      "code": code,
      "name": name,
      "states": {
        for (final s in states) s.code: s.name,
      },
      "_links": links.toJson(),
    };
  }
}

class StateModel {
  final String code;
  final String name;

  StateModel({
    required this.code,
    required this.name,
  });
}

class CountryLinks {
  final List<LinkModel> self;
  final List<LinkModel> collection;

  CountryLinks({
    required this.self,
    required this.collection,
  });

  factory CountryLinks.fromJson(Map<String, dynamic> json) {
    return CountryLinks(
      self: (json['self'] as List? ?? [])
          .map((e) => LinkModel.fromJson(e))
          .toList(),
      collection: (json['collection'] as List? ?? [])
          .map((e) => LinkModel.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "self": self.map((e) => e.toJson()).toList(),
      "collection": collection.map((e) => e.toJson()).toList(),
    };
  }
}

class LinkModel {
  final String href;
  final List<String> allow;

  LinkModel({
    required this.href,
    required this.allow,
  });

  factory LinkModel.fromJson(Map<String, dynamic> json) {
    return LinkModel(
      href: json['href'] ?? '',
      allow: List<String>.from(
        json['targetHints']?['allow'] ?? [],
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "href": href,
      "targetHints": {
        "allow": allow,
      },
    };
  }
}
