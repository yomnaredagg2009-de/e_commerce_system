import 'package:dio/dio.dart';
import 'package:e_commerce_system/models/register_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class RegisterService {
  static Dio dio = Dio();
  static const baseUrl = "https://e-shoppingapi.runasp.net/api";
  static Future<RegisterModel> login({
    required String email,
    required String pass,
  }) async {
    try {
      Response logResponse = await dio.post(
        "$baseUrl/auth/login",
        data: {"email": email, "password": pass},
      );
      RegisterModel model = RegisterModel.fromJson(logResponse.data);
      SharedPreferences refs = await SharedPreferences.getInstance();

      await refs.setString("token", model.data!["token"]);
      return model;
    } on DioException catch (dioError) {
      final details =
          dioError.response?.data ?? dioError.message ?? "Request field";
      throw Exception(details);
    }
  }

  static Future<RegisterModel> signup({
    required String name,
    required String phone,
    required String email,
    required String pass,
  }) async {
    try {
      Response signResponse = await dio.post(
        "$baseUrl/auth/register",
        data: {"name": name, "phone": phone, "email": email, "password": pass},
      );
      return RegisterModel.fromJson(signResponse.data);
    } on DioException catch (dioError) {
      final details =
          dioError.response?.data ?? dioError.message ?? "Request field";
      throw Exception(details);
    }
  }
}
