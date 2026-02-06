import 'package:flutter/material.dart';

class CardScreen extends StatelessWidget {
  const CardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: Text("Profile Card Challenge"),
        centerTitle:true,
        backgroundColor: Colors.blue,

      ),
      body: Center(
        child:Container(

          width: 250,
          height: 400,
          decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                    color: Colors.grey,
                    blurRadius: 5,
                    spreadRadius: 0.5
                )
              ],
              color: Colors.white,
              borderRadius: BorderRadius.circular(15)
          ),
          child: Column(
            spacing:5 ,
            mainAxisAlignment: .center,
            children: [
              Stack(
                alignment: Alignment.bottomRight,
                children: [
                  Container(
                    width: 80,
                    height: 60,
                    decoration: BoxDecoration(
                        color: Colors.blue,
                        shape: BoxShape.circle

                    ),
                    child: Icon(Icons.person,size: 40,color: Colors.white,),
                  ),
                  Container(

                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                        color: Colors.greenAccent,
                        shape: BoxShape.circle

                    ),
                  )
                ],
              ),
              SizedBox(height: 5,),
              Text("Flutter devoloper" , style: TextStyle(fontSize: 20 , fontWeight: .bold),)
              ,Text("Writing Codes&building apps" , style: TextStyle(fontSize: 15,color: Colors.grey),),
              SizedBox(height: 20,),
              Row(
                mainAxisAlignment: .center,
                spacing: 30,
                children: [
                  CircleAvatar
                    (
                      backgroundColor: Colors.blue[100],
                      child: Icon(Icons.facebook,color: Colors.blue,)),

                  CircleAvatar(
                      backgroundColor: Colors.green[100],
                      child: Icon(Icons.phone,color: Colors.green,)),

                  CircleAvatar(
                      backgroundColor: Colors.red[100],
                      child: Icon(Icons.mail,color: Colors.red,)),
                ],
              )
            ],
          ),


        ),
      ),
    );
  }
}

