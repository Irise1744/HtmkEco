import 'package:flutter/material.dart';
import 'package:eco/widgets/supportWidget.dart';

class Allorders extends StatelessWidget {
  const Allorders({super.key});

  final List<Map<String, dynamic>> orders = const [
    {"name": "Alex", "email": "alex@gmail.com", "product": "Shirt + 2", "price": 100, "image": "images/1.png"},
    {"name": "Emily", "email": "emily@gmail.com", "product": "Jeans + 1", "price": 80, "image": "images/2.png"},
    {"name": "John", "email": "john@gmail.com", "product": "Shoes + 1", "price": 120, "image": "images/3.png"},
    {"name": "Sophia", "email": "sophia@gmail.com", "product": "Dress + 1", "price": 90, "image": "images/4.jpg"},
    {"name": "Michael", "email": "michael@gmail.com", "product": "Watch + 1", "price": 200, "image": "images/5.png"},
    {"name": "Olivia", "email": "olivia@gmail.com", "product": "Bag + 1", "price": 150, "image": "images/6.png"},
    {"name": "Daniel", "email": "daniel@gmail.com", "product": "Jacket + 1", "price": 130, "image": "images/7.png"},
    {"name": "Ava", "email": "ava@gmail.com", "product": "Hat + 3", "price": 60, "image": "images/8.png"},
    {"name": "James", "email": "james@gmail.com", "product": "Socks + 5", "price": 40, "image": "images/9.png"},
    {"name": "Isabella", "email": "isabella@gmail.com", "product": "Sweater + 2", "price": 110, "image": "images/10.png"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: Text("All Orders", style: AppWidget.boldTextFeildStyle()))),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: orders.length,
        itemBuilder: (context, index) {
          final order = orders[index];
          return Card(
            elevation: 3,
            margin: const EdgeInsets.symmetric(vertical: 10),
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(order["image"], width: 100, height: 100, fit: BoxFit.cover),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("User: ${order["name"]}", style: AppWidget.boldTextFeildStyle()),
                        Text("Email: ${order["email"]}", style: AppWidget.lightTextFeildStyle()),
                        Text("Products: ${order["product"]}", style: const TextStyle(fontWeight: FontWeight.bold)),
                        Text("\$${order["price"]}", style: const TextStyle(color: Color(0xFFfd6f3e), fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
