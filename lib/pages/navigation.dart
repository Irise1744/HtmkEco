import 'package:eco/pages/home.dart';
import 'package:eco/pages/order.dart';
import 'package:eco/pages/profile.dart';
import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';

class NavBar extends StatefulWidget {
  const NavBar({super.key});

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {
  late List<Widget> pages;

  late Homescreen MyHomePage;
  late Order order;
  late Profile profile;
  int currentTableIndex = 0;

  @override
  void initState() {
    MyHomePage = Homescreen();
    order = Order();
    profile = Profile();
    pages = [MyHomePage, order, profile];
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CurvedNavigationBar(
        height: 65,
        backgroundColor: Color(0xfff2f2f2),
        color: Colors.black,
        animationDuration: Duration(milliseconds: 500),
        onTap: (int index){
          setState(() {
            currentTableIndex=index;
          });
        },
        items: [
          Icon(
            Icons.home_outlined,
            color: Colors.white
           ),

           Icon(
            Icons.shopping_bag_outlined,
            color: Colors.white
           ),

           Icon(
            Icons.person_outlined,
            color: Colors.white
           )
           ],
      ),
      body: pages[currentTableIndex],
    );
  }
}
