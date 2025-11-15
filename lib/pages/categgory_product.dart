import 'package:eco/pages/navigation.dart';
import 'package:eco/widgets/supportWidget.dart';
import 'package:flutter/material.dart';

class AllProductsPage extends StatelessWidget {
  final List<Map<String, String>> products = [
    {"image": "images/5.png", "name": "Dress", "price": "\$100"},
    {"image": "images/2.png", "name": "Shorts", "price": "\$300"},
    {"image": "images/7.png", "name": "Shirt", "price": "\$200"},
    {"image": "images/1.png", "name": "Jacket", "price": "\$400"},
    {"image": "images/8.png", "name": "Shoes", "price": "\$500"},
    {"image": "images/1.png", "name": "Jacket", "price": "\$400"},
    {"image": "images/8.png", "name": "Shoes", "price": "\$500"},
    {"image": "images/1.png", "name": "Jacket", "price": "\$400"},
    {"image": "images/8.png", "name": "Shoes", "price": "\$500"},
    {"image": "images/1.png", "name": "Jacket", "price": "\$400"},
    {"image": "images/8.png", "name": "Shoes", "price": "\$500"},
    {"image": "images/1.png", "name": "Jacket", "price": "\$400"},
    {"image": "images/8.png", "name": "Shoes", "price": "\$500"},
    {"image": "images/1.png", "name": "Jacket", "price": "\$400"},
    {"image": "images/8.png", "name": "Shoes", "price": "\$500"},
    {"image": "images/1.png", "name": "Jacket", "price": "\$400"},
    {"image": "images/8.png", "name": "Shoes", "price": "\$500"},
    {"image": "images/1.png", "name": "Jacket", "price": "\$400"},
    {"image": "images/8.png", "name": "Shoes", "price": "\$500"},
    {"image": "images/1.png", "name": "Jacket", "price": "\$400"},
    {"image": "images/8.png", "name": "Shoes", "price": "\$500"},
    // ... more products as needed
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff2f2f2),
      appBar: AppBar(
        title: const Text("All Products"),
        backgroundColor: const Color(0xFFfd6f3e),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 14,
            mainAxisSpacing: 16,
            childAspectRatio: 0.80,
          ),
          itemCount: products.length,
          itemBuilder: (context, index) {
            final product = products[index];
            return Card(
              elevation: 2,
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      product["image"]!,
                      height: 80,
                      width: 80,
                      fit: BoxFit.cover,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      product["name"]!,
                      style: AppWidget.semiboldFeildStyle(),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      product["price"]!,
                      style: const TextStyle(
                        color: Color(0xFFfd6f3e),
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    Align(
                      alignment: Alignment.bottomRight,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: const Color(0xFFfd6f3e),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(Icons.add, color: Colors.white, size: 18),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: const Color(0xFFfd6f3e),
        icon: const Icon(Icons.arrow_back),
        label: const Text("Back to Home"),
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context)=> NavBar())); // Returns to previous page, usually nav bar
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}

