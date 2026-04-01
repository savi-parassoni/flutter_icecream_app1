import 'dart:convert';

class IcecreamData {
  final List<IceCreams> icecreams;

  IcecreamData({required this.icecreams});

  factory IcecreamData.fromRawJson(String str) {
    return IcecreamData.fromJson(json.decode(str));
  }

  factory IcecreamData.fromJson(Map<String, dynamic>? json) {
    return IcecreamData(
      icecreams: (json?['iceCreams'] as List? ?? [])
          .map((e) => IceCreams.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {'iceCreams': icecreams.map((e) => e.toJson()).toList()};
  }
}

class IceCreams {
  final String flavour;
  final String description;
  final List<String> toppings;
  final String price;
  final String image;
  final List<Ingredients> ingredients;

  IceCreams({
    required this.flavour,
    required this.description,
    required this.toppings,
    required this.price,
    required this.image,
    required this.ingredients,
  });

  factory IceCreams.fromJson(Map<String, dynamic> json) {
    return IceCreams(
      flavour: json['flavour'] ?? '',
      description: json['description'] ?? '',
      toppings: List<String>.from(json['toppings'] ?? []),
      price: json['price'] ?? '',
      image: json['image'] ?? '',
      ingredients: (json['ingredients'] as List? ?? [])
          .map((v) => Ingredients.fromJson(v))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'flavour': flavour,
      'description': description,
      'toppings': toppings,
      'price': price,
      'image': image,
      'ingredients': ingredients.map((v) => v.toJson()).toList(),
    };
  }
}

class Ingredients {
  final String name;
  final String quantity;

  Ingredients({required this.name, required this.quantity});

  factory Ingredients.fromJson(Map<String, dynamic> json) {
    return Ingredients(
      name: json['name'] ?? '',
      quantity: json['quantity'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'name': name, 'quantity': quantity};
  }
}
