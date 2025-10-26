import 'package:flutter/material.dart';

import '../models/product_model.dart';
import '../services/api_service.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  late Future<List<Product>> productFuture;

  @override
  void initState() {
    super.initState();
    productFuture = ApiService.fetchProducts();
  }

  Future<void> _refreshProducts() async {
    setState(() {
      productFuture = ApiService.fetchProducts();
    });
    await productFuture;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Product List"),
        centerTitle: true,
        actions: [IconButton(icon: const Icon(Icons.refresh), onPressed: _refreshProducts)],
      ),
      body: FutureBuilder<List<Product>>(
        future: productFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No products found."));
          }

          final products = snapshot.data!;

          return RefreshIndicator(
            onRefresh: _refreshProducts,
            child: ListView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              itemCount: products.length,
              itemBuilder: (context, index) {
                final p = products[index];
                final isValidImg = Uri.tryParse(p.img)?.hasAbsolutePath == true;

                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  elevation: 3,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                  child: ListTile(
                    leading:
                        isValidImg
                            ? Image.network(
                              p.img,
                              width: 60,
                              height: 60,
                              fit: BoxFit.cover,
                              errorBuilder:
                                  (context, error, stackTrace) =>
                                      const Icon(Icons.image_not_supported, size: 60, color: Colors.grey),
                            )
                            : const Icon(Icons.image, size: 60, color: Colors.grey),
                    title: Text(p.productName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Code: ${p.productCode}"),
                          Text("Quantity: ${p.qty}"),
                          Text("Unit Price: ${p.unitPrice}"),
                          Text("Total Price: ${p.totalPrice}"),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
