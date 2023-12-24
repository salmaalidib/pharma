///Note : هذا المودل بدك تساوي متل المعلومت لي بيبعتلك ياها الباك

class productModel {
  final String id;
  final String scientific_name;
  final String commercial_name;
  final String category;
  final String company;
  final String quantity;
  final String date;
  final String price;
  
  productModel({
    required this.id,
    required this.scientific_name,
    required this.commercial_name,
    required this.category,
    required this.company,
    required this.quantity,
    required this.date,
    required this.price,
    
  });

  factory productModel.fromJson(jsonData) {
    return productModel(
        id: jsonData['id'],
        scientific_name: jsonData['scientific_name'],
        commercial_name: jsonData['commercial_name'],
        category: jsonData['category'],
        company: jsonData['company'],
        quantity: jsonData['quantity'],
        date: jsonData['date'],
        price: jsonData['price'],
        );
  }
}
