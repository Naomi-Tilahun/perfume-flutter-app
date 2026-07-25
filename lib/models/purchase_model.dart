class PurchaseModel {
  final String name;
  final double price;
  final String image;
  final String date;

  PurchaseModel({
    required this.name,
    required this.price,
    required this.image,
    required this.date,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'price': price,
      'image': image,
      'date': date,
    };
  }

  factory PurchaseModel.fromJson(Map<String, dynamic> json) {
    return PurchaseModel(
      name: json['name'],
      price: json['price'],
      image: json['image'],
      date: json['date'],
    );
  }
}