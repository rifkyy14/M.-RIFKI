class Makanan {
  final String name;
  final String imageUrl;
  final String description;

  Makanan({
    required this.name,
    required this.imageUrl,
    required this.description,
  });

  // Helper method untuk validasi
  bool get isValid {
    return name.isNotEmpty && imageUrl.isNotEmpty && description.isNotEmpty;
  }
}