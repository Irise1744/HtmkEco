import 'package:eco/widgets/supportWidget.dart';
import 'package:flutter/material.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  List categories = [
    "images/5.png",
    "images/1.png",
    "images/2.png",
    "images/7.png",
    "images/8.png",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff2f2f2),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Hey, Moe", style: AppWidget.boldTextFeildStyle()),
                      Text(
                        "Good Morning",
                        style: AppWidget.lightTextFeildStyle(),
                      ),
                    ],
                  ),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset(
                      "images/5.png",
                      height: 70,
                      width: 70,
                      fit: BoxFit.cover,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20.0),

              // Search Bar
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: TextField(
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: "Search Products",
                    hintStyle: AppWidget.lightTextFeildStyle(),
                    prefixIcon: const Icon(Icons.search, color: Colors.black),
                  ),
                ),
              ),
              const SizedBox(height: 20.0),

              // Expanded scrollable content
              Expanded(
                child: ListView(
                  children: [
                    // Categories Section
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Categories", style: AppWidget.semiboldFeildStyle()),
                        Text(
                          "see all",
                          style: const TextStyle(
                            color: Color(0xFFfd6f3e),
                            fontSize: 12.0,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10.0),

                    SizedBox(
                      height: 130,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: categories.length + 1,
                        itemBuilder: (context, index) {
                          if (index == 0) {
                            // "All" button
                            return Container(
                              height: 130,
                              padding: const EdgeInsets.all(20),
                              margin: const EdgeInsets.only(right: 20.0),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFD6F3E),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Center(
                                child: Text(
                                  "All",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 20.0,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            );
                          } else {
                            return CategoryTitle(image: categories[index - 1]);
                          }
                        },
                      ),
                    ),
                    const SizedBox(height: 20.0),

                    // All Products Section
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("All Products", style: AppWidget.semiboldFeildStyle()),
                        Text(
                          "see all",
                          style: const TextStyle(
                            color: Color(0xFFfd6f3e),
                            fontSize: 12.0,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10.0),

                    SizedBox(
                      height: 240,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          ProductCard(
                            image: "images/5.png",
                            name: "Dress",
                            price: 100,
                          ),
                          ProductCard(
                            image: "images/2.png",
                            name: "Shorts",
                            price: 300,
                          ),
                          ProductCard(
                            image: "images/7.png",
                            name: "Shirt",
                            price: 200,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Category Widget
class CategoryTitle extends StatelessWidget {
  final String image;
  const CategoryTitle({required this.image, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.only(right: 20.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Image.asset(image, height: 50, width: 50, fit: BoxFit.cover),
          const SizedBox(height: 20.0),
          const Icon(Icons.arrow_forward),
        ],
      ),
    );
  }
}

// Product Widget
class ProductCard extends StatelessWidget {
  final String image;
  final String name;
  final int price;
  const ProductCard({required this.image, required this.name, required this.price, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      margin: const EdgeInsets.only(right: 20.0),
      padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 10.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Image.asset(image, height: 150, width: 150, fit: BoxFit.cover),
          const SizedBox(height: 10.0),
          Text(name, style: AppWidget.semiboldFeildStyle()),
          const SizedBox(height: 10.0),
          Row(
            children: [
              Text(
                "\$$price",
                style: const TextStyle(
                  color: Color(0xFFfd6f3e),
                  fontSize: 22.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 10.0),
              Container(
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: const Color(0xFFfd6f3e),
                  borderRadius: BorderRadius.circular(7),
                ),
                child: const Icon(Icons.add, color: Colors.white),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
