import 'package:flutter_tutorial/data/data.dart';
import 'package:get/get.dart';

import '../data/model/product_model.dart';

class ProductController extends GetxController {
  var allProducts = <ProductModel>[].obs;
  Future<List<ProductModel>> getProducts() async {
    await Future.delayed(const Duration(seconds: 5));
    allProducts.addAll(products);
    return allProducts;
  }
}
