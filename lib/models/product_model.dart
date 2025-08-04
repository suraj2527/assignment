class ProductModel {
  final String id;
  final String name;
  final double price;
  int quantity;
  final String description;
  final String imageUrl;
  

  ProductModel({
    required this.id,
    required this.name,
    required this.price,
    this.quantity = 1,
    required this.description,
    required this.imageUrl,
    
  });
}
