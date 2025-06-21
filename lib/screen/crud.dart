import 'package:flutter/material.dart';

import '../controller/product_controller.dart';
import '../widget/product_card.dart';

class CRUD extends StatefulWidget {
  const CRUD({super.key});

  @override
  State<CRUD> createState() => _CRUDState();
}

class _CRUDState extends State<CRUD> {
  final ProductController productController = ProductController();

  Future<void> fetchData() async {
    await productController.fetchProducts();
    print(productController.products.length);
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  @override
  Widget build(BuildContext context) {
    void productDialog({
      String? id,
      String? name,
      String? img,
      int? qty,
      int? unitPrice,
      int? totalPrice,
      required bool isUpdate,
    }) {
      TextEditingController productNameController = TextEditingController();
      TextEditingController productImageController = TextEditingController();
      TextEditingController productQTYController = TextEditingController();
      TextEditingController productUnitPriceController =
          TextEditingController();
      TextEditingController productTotalPriceController =
          TextEditingController();

      productNameController.text = name ?? '';
      productImageController.text = img ?? '';
      productQTYController.text = qty != null ? qty.toString() : '0';
      productUnitPriceController.text =
          unitPrice != null ? unitPrice.toString() : '0';
      productTotalPriceController.text =
          totalPrice != null ? totalPrice.toString() : '0';

      showDialog(
        context: context,
        builder:
            (context) => AlertDialog(
              title: Text(isUpdate ? 'Edit Product' : 'Add Product'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: productNameController,
                    decoration: InputDecoration(labelText: 'Product Name'),
                  ),
                  TextField(
                    controller: productImageController,
                    decoration: InputDecoration(labelText: 'Product Image'),
                  ),
                  TextField(
                    controller: productQTYController,
                    decoration: InputDecoration(labelText: 'Product QTY'),
                  ),
                  TextField(
                    controller: productUnitPriceController,
                    decoration: InputDecoration(
                      labelText: 'Product Unit Price',
                    ),
                  ),
                  TextField(
                    controller: productTotalPriceController,
                    decoration: InputDecoration(labelText: ' Total Price'),
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text('Close'),
                      ),
                      SizedBox(width: 5),
                      ElevatedButton(
                        onPressed: () async {
                          productController
                              .createUpdateProducts(
                                productNameController.text,
                                productImageController.text,
                                int.parse(productQTYController.text.trim()),
                                int.parse(
                                  productUnitPriceController.text.trim(),
                                ),
                                int.parse(
                                  productTotalPriceController.text.trim(),
                                ),
                                id,
                                isUpdate,
                              )
                              .then((value) async {
                                if (value) {
                                  await productController.fetchProducts();
                                  setState(() {});
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        isUpdate
                                            ? 'Product Updated '
                                            : 'Product Created',
                                      ),
                                      duration: Duration(seconds: 2),
                                    ),
                                  );
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('Something Wrong...!'),
                                      duration: Duration(seconds: 2),
                                    ),
                                  );
                                }
                              });

                          Navigator.pop(context);
                          await fetchData();
                          setState(() {});
                        },
                        child: Text(
                          isUpdate ? 'Update Product' : 'Add product',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Product CRUD'),
        backgroundColor: Colors.orange,
        centerTitle: true,
      ),
      body: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          childAspectRatio: 0.6,
        ),
        itemCount: productController.products.length,
        itemBuilder: (context, index) {
          var product = productController.products[index];
          return ProductCard(
            onEdit: () {
              productDialog(
                id: product.sId,
                name: product.productName,
                img: product.img,
                qty: product.qty,
                unitPrice: product.unitPrice,
                totalPrice: product.totalPrice,
                isUpdate: true,
              );
            },
            onDelete: () {
              productController.deleteProducts(product.sId.toString()).then((
                value,
              ) async {
                if (value) {
                  await productController.fetchProducts();
                  setState(() {});
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Product Deleted'),
                      duration: Duration(seconds: 2),
                    ),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Something Wrong...!'),
                      duration: Duration(seconds: 2),
                    ),
                  );
                }
              });
            },
            product: product,
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => productDialog(isUpdate: false),
        child: Icon(Icons.add),
      ),
    );
  }
}
