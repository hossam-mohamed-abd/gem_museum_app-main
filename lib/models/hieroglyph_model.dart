class HieroglyphModel {
  final String gardinerCode;
  final String symbol;
  final String name;
  final String meaning;
  final String category;

  HieroglyphModel({
    required this.gardinerCode,
    required this.symbol,
    required this.name,
    required this.meaning,
    required this.category,
  });

  factory HieroglyphModel.fromJson(Map<String, dynamic> json) {
    final code = json["id"]?.toString() ?? "";

    final symbol = json["hieroglyph"]?.toString() ?? "";

    final description = json["description"]?.toString() ?? "Unknown Symbol";

    final keywords = json["keywords"] is List
        ? (json["keywords"] as List).map((e) => e.toString()).join(", ")
        : "";

    final categoryLetter = json["category"]?.toString() ?? "";

    return HieroglyphModel(
      gardinerCode: code,
      symbol: symbol,
      name: _capitalize(description),
      meaning: keywords,
      category: _mapCategory(categoryLetter),
    );
  }

  static String _capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1);
  }

  static String _mapCategory(String letter) {
    const map = {
      "A": "Human",
      "B": "Woman",
      "C": "God",
      "D": "Body",
      "E": "Animal",
      "F": "Animal Parts",
      "G": "Bird",
      "H": "Bird Parts",
      "I": "Reptile",
      "K": "Fish",
      "L": "Insect",
      "M": "Plant",
      "N": "Sky",
      "O": "Building",
      "P": "Boat",
      "Q": "Furniture",
      "R": "Temple",
      "S": "Crown",
      "T": "Weapon",
      "U": "Tool",
      "V": "Rope",
      "W": "Vessel",
      "X": "Bread",
      "Y": "Writing",
      "Z": "Symbol",
    };

    return map[letter] ?? "Symbol";
  }
}
