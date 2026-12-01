import 'package:e_commerce_system/models/cart_model.dart';
import 'package:e_commerce_system/providers/cart_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CustomCart extends StatelessWidget {
  final CartItemModel cartItem;

  CustomCart({super.key, required this.cartItem});

  @override
  Widget build(BuildContext context) {
    var objprovider = context.read<CartProvider>();
    return Card(
      elevation: 6,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Row(
        children: [
          ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 8,
            ),
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                cartItem.image,
                width: double.infinity,
                height: 110,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  width: double.infinity,
                  height: 130,
                  color: Colors.grey.shade100,
                  child: const Icon(
                    Icons.image_outlined,
                    size: 40,
                    color: Colors.grey,
                  ),
                ),
              ),
            ),
            title: Text(
              cartItem.name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 15,
                color: Color(0xFF252B33),
              ),
            ),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(
                "\$${cartItem.price}",
                style: const TextStyle(
                  color: Color(0xFF123B63),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  visualDensity: VisualDensity.compact,
                  constraints: const BoxConstraints.tightFor(
                    width: 32,
                    height: 34,
                  ),
                  onPressed: () {
                    context.read<CartProvider>().updateCart(
                      cartItemid: cartItem.id,
                      quantity: cartItem.quantity + 1,
                    );
                  },
                  icon: const Icon(Icons.add, size: 16),
                ),

                Text(
                  "${cartItem.quantity}",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                IconButton(
                  onPressed: () {
                    objprovider.updateCart(
                      cartItemid: cartItem.id,
                      quantity: cartItem.quantity - 1,
                    );
                  },
                  icon: const Icon(Icons.remove, size: 16),
                ),
              ],
            ),
          ),
          const SizedBox(width: 4),
          IconButton(
            visualDensity: VisualDensity.compact,
            constraints: const BoxConstraints.tightFor(width: 34, height: 34),
            onPressed: () {
              objprovider.deleteCart(cartItemid: cartItem.id);
            },
            icon: const Icon(Icons.delete_outline, color: Colors.red, size: 20),
          ),
        ],
      ),
    );
  }
}
