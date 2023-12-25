///Note : هذا المودل بدك تساوي متل المعلومت لي بيبعتلك ياها الباك

class productModel {
  final int id;
  final String scientificName;
  final String commercialName;
  final String category;
  final String company;
  final int quantity;
  final String date;
  final int price;
  final String image;

  productModel({
    required this.id,
    required this.scientificName,
    required this.commercialName,
    required this.category,
    required this.company,
    required this.quantity,
    required this.date,
    required this.price,
    required this.image,
  });

  factory productModel.fromJson(Map<String, dynamic> jsonData) {
    return productModel(
      id: jsonData['id'] as int,
      scientificName: jsonData['scientific_name'] as String,
      commercialName: jsonData['commercial_name'] as String,
      category: jsonData['category'] as String,
      company: jsonData['company'] as String,
      quantity: jsonData['quantity'] as int,
      date: jsonData['date'] as String,
      price: jsonData['price'] as int,
      image: jsonData['image'] as String,
    );
  }
}
