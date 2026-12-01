import 'package:e_commerce_system/models/cart_model.dart';
import 'package:e_commerce_system/services/cart_service.dart';
import 'package:flutter/foundation.dart';

class CartProvider extends ChangeNotifier {
  CartModel? cartitem;

  Future<void> getAllCartItems() async {
    cartitem = await CartService.getCart();
    notifyListeners();
  }

  Future<void> addCart({required int id, required int quantity}) async {
    await CartService.addProductToCart(id: id, quantity: quantity);
    await getAllCartItems();
  }

  Future<void> updateCart({
    required int cartItemid,
    required int quantity,
  }) async {
    await CartService.updateProductofCart(
      cartItemid: cartItemid,
      quantity: quantity,
    );
    await getAllCartItems();
  }

  Future<void> deleteCart({required int cartItemid}) async {
    await CartService.deleteProductofCart(cartitemid: cartItemid);

    await getAllCartItems();
  }
}
