import 'package:e_commerce_system/models/register_model.dart';
import 'package:e_commerce_system/services/register_service.dart';
import 'package:flutter/foundation.dart';

class RegisterProvider extends ChangeNotifier {
  RegisterModel? model;

  Future<bool> login({required String email, required String pass}) async {
    final result = await RegisterService.login(email: email, pass: pass);
    model = result;
    return result.status;
  }

  Future<bool> sign({
    required String name,
    required String phone,
    required String email,
    required String pass,
  }) async {
    final result = await RegisterService.signup(
      name: name,
      phone: phone,
      email: email,
      pass: pass,
    );
    model = result;
    return result.status;
  }
}
