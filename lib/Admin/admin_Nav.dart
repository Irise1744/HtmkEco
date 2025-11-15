import 'package:eco/Admin/add_product.dart';
import 'package:eco/Admin/allOrder.dart';
import 'package:eco/Admin/home_admin.dart';
import 'package:eco/Admin/pdf_page.dart';
import 'package:eco/pages/home.dart';
import 'package:eco/pages/order.dart';
import 'package:eco/pages/profile.dart';
import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';

class Admin_NavBr extends StatefulWidget {
  const Admin_NavBr({super.key});

  @override
  State<Admin_NavBr> createState() => _Admin_NavBrState();
}

class _Admin_NavBrState extends State<Admin_NavBr> {
  late List<Widget> pages;

  late HomeAdmin homeAdmin;
  late Allorders allorders;
  late AddProduct addProduct;
  late PdfPage pdfPage;
  int currentTableIndex = 0;

  @override
  void initState() {
    homeAdmin = HomeAdmin();
    allorders = Allorders();
    addProduct = AddProduct();
    pdfPage = PdfPage();
    pages = [homeAdmin, allorders, addProduct, pdfPage];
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
            Icons.add,
            color: Colors.white
           ),

          Icon(
            Icons.picture_as_pdf,
            color: Colors.white
           )
           ],

           
      ),
      body: pages[currentTableIndex],
    );
  }
}
