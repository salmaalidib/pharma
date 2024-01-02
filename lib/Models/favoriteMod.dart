class FavoriteModel {
  final int id;
  final String scientificName;
  final String commercialName;
  final String category;
  final String company;
  final int quantity;
  final String date;
  final int price;
  final String imagePath;

  FavoriteModel({
    required this.id,
    required this.scientificName,
    required this.commercialName,
    required this.category,
    required this.company,
    required this.quantity,
    required this.date,
    required this.price,
    required this.imagePath,
  });

  factory FavoriteModel.fromJson(Map<String, dynamic> json) {
    return FavoriteModel(
      id: json['id'],
      scientificName: json['scientific_name'],
      commercialName: json['commercial_name'],
      category: json['category'],
      company: json['company'],
      quantity: json['quantity'],
      date: json['date'],
      price: json['price'],
      imagePath: json['image_path'],
    );
  }
}
