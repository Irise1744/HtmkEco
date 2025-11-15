import 'package:eco/Admin/add_product.dart';
import 'package:eco/Admin/allOrder.dart';
import 'package:eco/widgets/supportWidget.dart';
import 'package:flutter/material.dart';

class HomeAdmin extends StatefulWidget {
  const HomeAdmin({super.key});

  @override
  State<HomeAdmin> createState() => _HomeAdminState();
}

class _HomeAdminState extends State<HomeAdmin> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfff2f2f2),
      appBar: AppBar(
        backgroundColor: Color(0xfff2f2f2),
        title: Center(
          child: Text("Admin Home", style: AppWidget.boldTextFeildStyle()),
        ),
      ),

      body: Container(
        margin: EdgeInsets.only(left: 20.0,right: 20.0),
        child: Column(
          children: [
            SizedBox(height: 50.0,),
            GestureDetector(
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=> AddProduct()));
              },
              child: Material(
                elevation: 3.0,
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  padding: EdgeInsets.only(top: 10.0,bottom: 10.0),
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.circular(10)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [Icon(Icons.add, size: 50.0,), 
                    SizedBox(width: 40.0,),
                    Text("Add Product", style: AppWidget.semiboldFeildStyle(),)],
                  ),
                ),
              ),
            ),

            SizedBox(height: 80.0,),
            GestureDetector(
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=> Allorders()));
              },
              child: Material(
                elevation: 3.0,
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  padding: EdgeInsets.only(top: 10.0,bottom: 10.0),
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.circular(10)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [Icon(Icons.shopping_bag_outlined, size: 45.0,), 
                    SizedBox(width: 40.0,),
                    Text("All Orders", style: AppWidget.semiboldFeildStyle(),)],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}