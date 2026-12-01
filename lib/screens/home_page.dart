import 'package:e_commerce_system/providers/product_provider.dart';
import 'package:e_commerce_system/screens/cart_page.dart';
import 'package:e_commerce_system/widgets/custom_products.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    var objprovider = context.read<ProductProvider>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 26, 7, 119),
        title: Text(
          "Shopping",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 25,
          ),
        ),

        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => CartPage()),
              );
            },
            child: Icon(Icons.shopping_cart, color: Colors.white),
          ),
        ],
      ),

      body: Consumer<ProductProvider>(
        builder: (context, product, child) {
          final products = product.products?.products;

          if (products == null) {
            objprovider.getAllProducts();

            return Center(child: CircularProgressIndicator());
          }
          return GridView.builder(
            padding: const EdgeInsets.all(10),
            itemCount: products.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 5,
              mainAxisSpacing: 5,
              childAspectRatio: 0.65,
            ),
            itemBuilder: (context, index) {
              return CustomProducts(products: products[index]);
            },
          );
        },
      ),
    );
  }
}
