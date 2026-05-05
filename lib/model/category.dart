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

  static List<ProductModel> product = [
    ProductModel(
      image: "assets/category/banana.png",
      name: "Banana",
      rate: "4.8",
      rateCount: "287",
      price: "\$ 3.9",
    ),
    ProductModel(
      image: "assets/category/paper.png",
      name: "Pepper",
      rate: "4.8",
      rateCount: "287",
      price: "\$ 2.9",
    ),
    ProductModel(
      image: "assets/category/orange.png",
      name: "Orange",
      rate: "4.8",
      rateCount: "287",
      price: "\$ 3.9",
    ),
  ];
}
