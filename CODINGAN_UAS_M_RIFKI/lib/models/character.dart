class Character {
  final int id;
  final String name;
  final String gender;
  final String imageUrl;

  Character({
    required this.id,
    required this.name,
    required this.gender,
    required this.imageUrl,
  });

  // json to model - untuk Pokemon API
  factory Character.fromJson(Map<String, dynamic> data) {
    return Character(
      id: data["id"],
      name: data["name"],
      gender: data["types"] != null && data["types"].isNotEmpty 
          ? data["types"][0]["type"]["name"] 
          : "unknown",
      imageUrl: data["sprites"]["other"]["official-artwork"]["front_default"] ?? 
                data["sprites"]["front_default"] ?? 
                "https://via.placeholder.com/150",
    );
  }
}
