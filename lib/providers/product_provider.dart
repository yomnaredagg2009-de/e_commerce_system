import 'package:e_commerce_system/models/product_model.dart';
import 'package:e_commerce_system/services/product_servic.dart';
import 'package:flutter/foundation.dart';

class ProductProvider extends ChangeNotifier {
  ProductsModel? products;

  Future<void> getAllProducts() async {
    products = await ProductServic.getAll();
    notifyListeners();
  }
}
