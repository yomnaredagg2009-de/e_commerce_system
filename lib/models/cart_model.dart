class CartItemModel {
  final int id;
  final int productId;
  final String name;
  final num price;
  final String image;
  final int quantity;
  //pullrequest
  CartItemModel({
    required this.id,
    required this.productId,
    required this.name,
    required this.price,
    required this.image,
    required this.quantity,
  });
}

class CartModel {
  final List<CartItemModel> card;

  CartModel({required this.card});
  //test2
  factory CartModel.fromJson(Map<String, dynamic> json) {
    final listCartItems = json["data"]
        .map<CartItemModel>(
          (cart) => CartItemModel(
            id: cart["id"],
            productId: cart["productId"],
            name: cart["name"],
            price: cart["price"],
            image: cart["image"],
            quantity: cart["quantity"],
          ),
        )
        .toList();
    return CartModel(card: listCartItems);
  }
}
