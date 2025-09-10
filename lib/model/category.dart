class CategoryModel {
  final String name;
  final String image;

  CategoryModel({required this.name, required this.image});
}

class ProductModel {
  final String image;
  final String name;
  final String rate;
  final String rateCount;
  final String price;

  ProductModel({
    required this.image,
    required this.name,
    required this.rate,
    required this.rateCount,
    required this.price,
  });
}
