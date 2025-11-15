import 'package:eco/pages/login.dart';
import 'package:eco/widgets/supportWidget.dart';
import 'package:flutter/material.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  // String? image, name, email;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfff2f2f2),
      appBar: AppBar(
        backgroundColor: Color(0xfff2f2f2),
        title: Center(
          child: Text("Profile", style: AppWidget.boldTextFeildStyle()),
        ),
      ),
      body:
          // name == null
          // ? Center(child: CircularProgressIndicator(),):
          Container(
            child: Column(
              children: [
                Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(60),
                    child: Image.asset(
                      "images/9.png",
                      height: 120.0,
                      width: 120.0,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SizedBox(height: 50.0,),
                Container(
                  margin: EdgeInsets.only(left: 20.0, right: 20.0),
                  child: Material(
                    elevation: 3.0,
                    borderRadius: BorderRadius.circular(10.0),
                    child: Container(
                      padding: EdgeInsets.only(left: 10.0,right: 10.0,top: 10.0,bottom: 10.0),
                      width: MediaQuery.of(context).size.width,
                      decoration: BoxDecoration(color:Colors.white,borderRadius: BorderRadius.circular(20) ),
                      child: Row(children:[
                        Icon(Icons.person_outline, size: 35.0,),
                        SizedBox(width: 10.0,),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                        children:
                         [Text("Name",style: AppWidget.lightTextFeildStyle(),),
                          Text("Moe",style: AppWidget.semiboldFeildStyle(),),
                         ],
                      )],),
                    ),
                  ),
                ),

                SizedBox(height: 20.0,),
                Container(
                  margin: EdgeInsets.only(left: 20.0, right: 20.0),
                  child: Material(
                    elevation: 3.0,
                    borderRadius: BorderRadius.circular(10.0),
                    child: Container(
                      padding: EdgeInsets.only(left: 10.0,right: 10.0,top: 10.0,bottom: 10.0),
                      width: MediaQuery.of(context).size.width,
                      decoration: BoxDecoration(color:Colors.white,borderRadius: BorderRadius.circular(20) ),
                      child: Row(children:[
                        Icon(Icons.person_outline, size: 35.0,),
                        SizedBox(width: 10.0,),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                        children:
                         [Text("Email",style: AppWidget.lightTextFeildStyle(),),
                          Text("moe@gmail.com",style: AppWidget.semiboldFeildStyle(),),
                         ],
                      )],),
                    ),
                  ),
                ),
                SizedBox(height: 20.0,),
                GestureDetector(
                  onTap: (){
                     Navigator.push(context, MaterialPageRoute(builder: (context)=> Login()));
                  },
                  child: Container(
                    margin: EdgeInsets.only(left: 20.0, right: 20.0),
                    child: Material(
                      elevation: 3.0,
                      borderRadius: BorderRadius.circular(10.0),
                      child: Container(
                        padding: EdgeInsets.only(left: 10.0,right: 10.0,top: 10.0,bottom: 10.0),
                        width: MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(color:Colors.white,borderRadius: BorderRadius.circular(20) ),
                        child: Row(children:[
                          Icon(Icons.logout_outlined, size: 35.0,),
                          SizedBox(width: 10.0,),
                          Text("Log Out", style: AppWidget.semiboldFeildStyle(),),
                          Spacer(),
                          Icon(Icons.arrow_forward_ios_outlined)
                        ],
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20.0,),
                Container(
                  margin: EdgeInsets.only(left: 20.0, right: 20.0),
                  child: Material(
                    elevation: 3.0,
                    borderRadius: BorderRadius.circular(10.0),
                    child: Container(
                      padding: EdgeInsets.only(left: 10.0,right: 10.0,top: 10.0,bottom: 10.0),
                      width: MediaQuery.of(context).size.width,
                      decoration: BoxDecoration(color:Colors.white,borderRadius: BorderRadius.circular(20) ),
                      child: Row(children:[
                        Icon(Icons.delete_outline, size: 35.0,),
                        SizedBox(width: 10.0,),
                        Text("Delete Account", style: AppWidget.semiboldFeildStyle(),),
                        Spacer(),
                        Icon(Icons.arrow_forward_ios_outlined)
                      ],
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
    );
  }
}
