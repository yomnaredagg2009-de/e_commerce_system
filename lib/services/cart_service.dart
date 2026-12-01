import 'package:dio/dio.dart';
import 'package:e_commerce_system/models/cart_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CartService {
  static Dio dio = Dio();
  static const String baseUrl = "https://e-shoppingapi.runasp.net/api";

  static Future<CartModel> getCart() async {
    try {
      SharedPreferences refs = await SharedPreferences.getInstance();
      String? token = refs.getString("token");
      Response response = await dio.get(
        "$baseUrl/Cart",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );

      return CartModel.fromJson(response.data);
    } on DioException catch (dioError) {
      final details =
          dioError.response?.data ?? dioError.message ?? "Request field";
      throw Exception(details);
    }
  }

  static Future<void> addProductToCart({
    required int id,
    required int quantity,
  }) async {
    try {
      SharedPreferences refs = await SharedPreferences.getInstance();
      String? token = refs.getString("token");
      await dio.post(
        "$baseUrl/Cart",
        data: {"productId": id, "quantity": quantity},
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
    } on DioException catch (dioError) {
      final details =
          dioError.response?.data ?? dioError.message ?? "Request field";
      throw Exception(details);
    }
  }

  static Future<void> updateProductofCart({
    required int cartItemid,
    required int quantity,
  }) async {
    try {
      SharedPreferences refs = await SharedPreferences.getInstance();
      String? token = refs.getString("token");
      await dio.put(
        "$baseUrl/Cart/$cartItemid",
        data: {"quantity": quantity},
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
    } on DioException catch (dioError) {
      final details =
          dioError.response?.data ?? dioError.message ?? "Request field";
      throw Exception(details);
    }
  }

  static Future<void> deleteProductofCart({required int cartitemid}) async {
    try {
      SharedPreferences refs = await SharedPreferences.getInstance();
      String? token = refs.getString("token");
      await dio.delete(
        "$baseUrl/Cart/$cartitemid",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
    } on DioException catch (dioError) {
      final details =
          dioError.response?.data ?? dioError.message ?? "Request field";
      throw Exception(details);
    }
  }
}
