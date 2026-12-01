import 'package:dio/dio.dart';
import 'package:e_commerce_system/models/product_model.dart';

class ProductServic {
  static Dio dio = Dio();
  static const String baseUrl = "https://e-shoppingapi.runasp.net/api";

  static Future<ProductsModel> getAll() async {
    try {
      Response response = await dio.get("$baseUrl/products");
      return ProductsModel.fromJson(response.data);
    } on DioException catch (dioError) {
      final details =
          dioError.response?.data ?? dioError.message ?? "Request field";
      throw Exception(details);
    }
  }
}
