class ProductModel {
  final String name;
  final String description;
  final String imageUrl;
  final int price;
  final int discount;
  final int stock;

  ProductModel(
      {required this.name,
      required this.description,
      required this.imageUrl,
      required this.price,
      this.discount = 0,
      required this.stock});
}
