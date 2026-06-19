
class CategoryModel {
  final int id;
  final String name;
  final String? image;

  CategoryModel({required this.id, required this.name, this.image});

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(id: json["id"], name: json["title"]);
  }
}

class ProductModel {
  final int id;
  final String title;
  final double price;
  final String descrioption;
  final CategoryModel category;
  final List<String> images;

  ProductModel({
    required this.id,
    required this.title,
    required this.price,
    required this.descrioption,
    required this.category,
    required this.images,
  });

  factory ProductModel.fromJsom(Map<String, dynamic> json) {
    List<String> cleanImages = [];

    if (json["images"] is List) {
      cleanImages = (json["images"] as List)
          .map((e) => e.toString().replaceAll(RegExp(r'["\[\]]'), '').trim())
          .where((url) => url.startsWith('http'))
          .toList();
    } 
    return ProductModel(
      id: json["id"],
      title: json["title"],
      price: json["price"],
      descrioption: json["description"],
      category: CategoryModel.fromJson(
          json['category'] as Map<String, dynamic>? ?? {'id': 0, 'name': ''}),
      images: cleanImages,
    );
  }
}
