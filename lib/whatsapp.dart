import 'package:flutter/material.dart';

class ChatModel {
  String name;
  String message;
  String imagePath;
  String time;

  ChatModel({required this.name, required this.message, required this.imagePath ,  required this.time});
}


class WhatsApp extends StatefulWidget {
  const WhatsApp({super.key});

  @override
  State<WhatsApp> createState() => _WhatsAppState();
}

class _WhatsAppState extends State<WhatsApp> {
  List<ChatModel> chats = [
    ChatModel(
        name: "Roaa",
        message: "بالتوفيق في التاسك!",
        imagePath: "assets/images/1.jpeg",
        time: "10:30 PM"
    ),
    ChatModel(
        name: "Ahmed Mohamed",
        message: "خلصت الـ UI؟",
        imagePath: "assets/images/2.jpeg" ,
        time: "9:30 PM"
    ),
    ChatModel(
        name: "Nour Wael",
        message: "hello",
        imagePath: "assets/images/3.jpeg" ,
        time: "8:00 PM"
    ),
    ChatModel(
        name: "Amr Sharawy",
        message: "هتيجي امتى؟",
        imagePath: "assets/images/4.jpeg" ,
        time: "7:59 PM"
    ),
    ChatModel(
        name: "mama",
        message: "متنسيش تفطري",
        imagePath: "assets/images/5.jpeg" ,
        time: "7:45 PM"
    ),
    ChatModel(
        name: "baba",
        message: "مستنيكي تحت علشان أوصلك",
        imagePath: "assets/images/6.jpeg" ,
        time: "7:30 PM"
    ),
    ChatModel(
        name: "Ghaidaa",
        message: "لما تيجي عرفيني",
        imagePath: "assets/images/7.jpeg" ,
        time: "7:25 PM"
    ),
    ChatModel(
        name: "Weam",
        message: "رسيل نامت؟",
        imagePath: "assets/images/8.jpeg" ,
        time: "7:20 PM"
    ),
    ChatModel(
        name: "Rawan",
        message: "هجيلكو انهاردة",
        imagePath: "assets/images/9.jpeg" ,
        time: "6:30 PM"
    ),
    ChatModel(
        name: "Ghadeer",
        message: "don't worry",
        imagePath: "assets/images/10.jpeg" ,
        time: "5:15 PM"
    ),
    ChatModel(
        name: "Tasneem",
        message: "أجيب ايه وأنا حاية؟",
        imagePath: "assets/images/11.jpeg" ,
        time: "5:07 PM"
    ),
    ChatModel(
        name: "teta",
        message: "تعالي باتي معايا",
        imagePath: "assets/images/12.jpeg" ,
        time: "5:00 PM"
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
      AppBar(
        backgroundColor: Colors.teal[800],
        title: Text("WhatsApp"),
        actions: [
          Row(
            spacing: 15,
            children: [
              Icon(Icons.search),
              Icon(Icons.more_vert)
            ],
          ),

        ],
      ),
      body: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: .horizontal,
            child: Row(
              spacing: 5,
              children: [
                CustomChoiceChip(txt: "All"),
                CustomChoiceChip(txt: "Unread"),
                CustomChoiceChip(txt: "Groups"),
                CustomChoiceChip(txt: "Friends"),
                CustomChoiceChip(txt: "Collage"),
                CustomChoiceChip(txt: "Family"),
                CustomChoiceChip(txt: "Common"),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(itemCount: chats.length,itemBuilder:(context,index)
            {
              return ListTile(
                leading: CircleAvatar(
                  radius: 25,
                  backgroundImage: AssetImage(chats[index].imagePath),
                ),
                title: Text(chats[index].name),
                subtitle: Text(chats[index].message),
                trailing: Text(chats[index].time),
              );
            }),
          )
        ],

      ),

    );
  }
}


//custom widget

class CustomChoiceChip extends StatefulWidget {
  const CustomChoiceChip({super.key, required this.txt});
  final String txt;
  @override
  State<CustomChoiceChip> createState() => _CustomChoiceChipState();
}

class _CustomChoiceChipState extends State<CustomChoiceChip> {
  @override
  Widget build(BuildContext context) {
    return  ChoiceChip(label: Text( widget.txt, style: TextStyle(color: Colors.black),), selected: false, shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(30),

    ),
      side: BorderSide(
          color: Colors.black
      ),
    );
  }
}




