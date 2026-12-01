import 'package:e_commerce_system/models/product_model.dart';
import 'package:e_commerce_system/providers/cart_provider.dart';
import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

//test
class CustomProducts extends StatelessWidget {
  final ProductModel products;
  CustomProducts({super.key, required this.products});
  @override
  Widget build(BuildContext context) {
    final objProvider = context.read<CartProvider>();

    return Card(
      elevation: 6,
      color: Colors.white,
      shadowColor: Colors.grey.shade100,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(16),
      ),

      child: Padding(
        padding: const EdgeInsetsGeometry.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(12),
              child: Image.network(
                products.image,
                width: double.infinity,
                height: 130,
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
            const SizedBox(height: 12),

            Text(
              products.name,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Color(0xFF252B33),
              ),
            ),
            const SizedBox(height: 4),
            Expanded(
              child: Text(
                products.description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12,
                  height: 1.3,
                  color: Colors.grey.shade600,
                ),
              ),
            ),

            const SizedBox(height: 10),
            Row(
              children: [
                Text(
                  "\$${products.price}",
                  style: const TextStyle(
                    color: Color(0xFF123B63),
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),

                FilledButton.icon(
                  onPressed: () async {
                    await objProvider.addCart(id: products.id, quantity: 1);
                    ScaffoldMessenger.of(context)
                        .showSnackBar(SnackBar(content: Text("Added")));
                  },
                  icon: Icon(Icons.add_shopping_cart, size: 16),

                  label: Text("Add"),
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
