import 'package:flutter/material.dart';

class AdminPanel extends StatefulWidget {
  const AdminPanel({super.key});

  @override
  State<AdminPanel> createState() => _AdminPanelState();
}

class _AdminPanelState extends State<AdminPanel> {
  final TextEditingController productController = TextEditingController();
  final TextEditingController priceController = TextEditingController();

  List<Map<String, dynamic>> products = [];

  void addProduct() {
    if (productController.text.isEmpty) return;

    setState(() {
      products.add({
        "product": productController.text,
        "price": double.tryParse(priceController.text) ?? 0,
      });
    });

    productController.clear();
    priceController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Admin Panel"),
        backgroundColor: const Color(0xff1E3C72),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: productController,
              decoration: const InputDecoration(
                labelText: "Product Name",
              ),
            ),
            TextField(
              controller: priceController,
              decoration: const InputDecoration(
                labelText: "Price",
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: addProduct,
              child: const Text("Add Product"),
            ),
            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: products.length,
                itemBuilder: (context, index) {
                  final item = products[index];
                  return ListTile(
                    title: Text(item["product"]),
                    trailing: Text("₹${item["price"]}"),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}