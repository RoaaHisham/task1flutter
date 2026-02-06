import 'package:flutter/material.dart';

class Food extends StatefulWidget {
  const Food({super.key});

  @override
  State<Food> createState() => _FoodState();
}

class _FoodState extends State<Food> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: ListView(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: ListTile(
                  title: Text("Hello,Ahmed 👋",style: TextStyle(fontWeight: .bold),),
                  subtitle: Row(
                    spacing: 7,
                    children: [
                      Icon(Icons.location_on,color: Colors.yellow[800],size: 15,),
                      Text("Cairo,Egypt",style: TextStyle(fontSize: 12,color: Colors.grey),)
                    ],
                  ),
                  trailing: CircleAvatar(
                    backgroundImage: AssetImage("assets/images/man.jpg"),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text("Categories",style: TextStyle(fontSize: 18,fontWeight: .bold),),
              ),

              SingleChildScrollView(
                scrollDirection: .horizontal,
                child:
                Row(
                  spacing: 15,
                  children: [
                    CustomColumn(txt1: "🍔", txt2: "Burger",backgroundColor: Color(0xFFFFEBCC),),
                    CustomColumn(txt1: "🍕", txt2: "Pizza",backgroundColor: Color(0xFFFFD1DC),),
                    CustomColumn(txt1: "🥤", txt2: "Drinks",backgroundColor: Color(0xFFD1F2FF),),
                    CustomColumn(txt1: "🍩", txt2: "Dessert",backgroundColor: Color(0xFFFFD1DC),),
                    CustomColumn(txt1: "🍖", txt2: "BBQ",backgroundColor: Color(0xFFEFEBE9),),
                    CustomColumn(txt1: "☕", txt2: "Hot",backgroundColor: Color(0xFFEFEBE9),),

                  ],
                ),
              ),
              SizedBox(height: 30),
              Column(

                children: [
                  Align(
                      alignment: .centerLeft,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text("Popular Deals 🔥" ,style: TextStyle(fontSize:17,fontWeight: .bold ),),
                      )),
                  Column(
                    children: [
                      Row(
                        children: [
                          Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Stack(
                                alignment: .bottomLeft,
                                children: [
                                  Container(
                                    clipBehavior: Clip.antiAlias,
                                    width: 190,
                                    height: 230,
                                    child: Image.asset("assets/images/1.jpg",fit: BoxFit.cover,),
                                    decoration: BoxDecoration(
                                        borderRadius: .circular(30)
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text("Lunch Deal" ,style: TextStyle(color: Colors.white),),
                                  ),

                                ],
                              )
                          ),
                          Stack(
                            alignment: .bottomLeft,
                            children: [
                              Container(
                                clipBehavior: Clip.antiAlias,
                                width: 190,
                                height: 230,
                                child: Image.asset("assets/images/2.jpg",fit: BoxFit.cover,),
                                decoration: BoxDecoration(
                                    borderRadius: .circular(30)
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text("Lunch Deal" ,style: TextStyle(color: Colors.white),),
                              ),

                            ],
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Stack(
                                alignment: .bottomLeft,
                                children: [
                                  Container(
                                    clipBehavior: Clip.antiAlias,
                                    width: 190,
                                    height: 230,
                                    child: Image.asset("assets/images/3.jpg",fit: BoxFit.cover,),
                                    decoration: BoxDecoration(
                                        borderRadius: .circular(30)
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text("50% OFF" ,style: TextStyle(color: Colors.white),),
                                  ),

                                ],
                              )
                          ),
                          Stack(
                            alignment: .bottomLeft,
                            children: [
                              Container(
                                clipBehavior: Clip.antiAlias,
                                width: 190,
                                height: 230,
                                child: Image.asset("assets/images/4.jpg",fit: BoxFit.cover,),
                                decoration: BoxDecoration(
                                    borderRadius: .circular(30)
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text("Morning Breakfast" ,style: TextStyle(color: Colors.white),),
                              ),

                            ],
                          ),
                        ],
                      ),
                      Align(
                          alignment: .centerLeft,
                          child: Padding(
                            padding: const EdgeInsets.only(
                              left: 10,
                              top: 10,
                            ),
                            child: Text("Nearby Resturants" ,style: TextStyle(fontSize:17,fontWeight: .bold ),),
                          )
                      ),
                      CustomRow(number: 1),
                      CustomRow(number: 2),
                      CustomRow(number: 3),
                      Align(
                          alignment: .centerLeft,
                          child: Padding(
                            padding: const EdgeInsets.only(
                              left: 10,
                              top: 10,
                            ),
                            child: Text("Recent Orders" ,style: TextStyle(fontSize:17,fontWeight: .bold ),),
                          )),
                      SingleChildScrollView(
                        scrollDirection: .horizontal,
                        child:
                        Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: .circular(20),
                                  color: Color(0xFFFFF5F5),
                                ),
                                width: 220,
                                height: 150,
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Row(
                                    children: [
                                      Icon(Icons.history , color: Colors.yellow[900],),
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Column(
                                          crossAxisAlignment: .start,
                                          children: [
                                            Text("Margherita",style: TextStyle(fontWeight: .bold,),),
                                            Text("Pizza",style: TextStyle(fontWeight: .bold,),),
                                            Text("Delivered",style: TextStyle(color: Colors.grey,fontSize: 12),),
                                            Text("Yesterday",style: TextStyle(color: Colors.grey,fontSize: 12),)
                                          ],
                                        ),
                                      ),
                                      SizedBox(width: 20,),
                                      Text("Re_order",style: TextStyle(color: Colors.blue[900]),)
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 20,),
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: .circular(20),
                                color: Color(0xFFFFF5F5),
                              ),
                              width: 220,
                              height: 150,
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  children: [
                                    Icon(Icons.history , color: Colors.yellow[900],),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Column(
                                        crossAxisAlignment: .start,
                                        children: [
                                          Text("Chicken",style: TextStyle(fontWeight: .bold,),),
                                          Text("Shawarma",style: TextStyle(fontWeight: .bold,),),
                                          Text("Delivered",style: TextStyle(color: Colors.grey,fontSize: 12),),
                                          Text("Yesterday",style: TextStyle(color: Colors.grey,fontSize: 12),)
                                        ],
                                      ),
                                    ),
                                    SizedBox(width: 20,),
                                    Text("Re_order",style: TextStyle(color: Colors.blue[900]),)
                                  ],
                                ),
                              ),
                            ),

                          ],
                        ),
                      )


                    ],
                  )
                ],

              ),]

        )
    );
  }
}




















//custom widgets
class CustomColumn extends StatefulWidget {
  const CustomColumn({super.key, required this.txt1, required this.txt2, required this.backgroundColor});
  final String txt1;
  final String txt2;
  final Color backgroundColor;
  @override
  State<CustomColumn> createState() => _CustomColumnState();
}

class _CustomColumnState extends State<CustomColumn> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          child: Text(widget.txt1,style: TextStyle(fontSize: 30),),
          backgroundColor:widget.backgroundColor,
          radius: 30,
        ),
        Text(widget.txt2)
      ],
    );
  }
}


//2

class CustomRow extends StatefulWidget {
  const CustomRow({super.key, required this.number});
  final int number;
  @override
  State<CustomRow> createState() => _CustomRowState();
}

class _CustomRowState extends State<CustomRow> {
  @override
  Widget build(BuildContext context) {
    return   Row(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              image: DecorationImage(
                image: AssetImage("assets/images/5.jpg"),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
        Column(
          crossAxisAlignment: .start,
          children: [
            Text("Happy Restaurant ${widget.number}" , style: TextStyle(fontWeight: .bold),),
            Text("BBQ,Burger,Fast Food" ,style: TextStyle(fontSize: 12,color: Colors.grey),),
            Text("⭐ 4.5")
          ],
        )

      ],
    );
  }
}

