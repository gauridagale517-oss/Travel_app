import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:travelapp/chat.dart';
import 'package:travelapp/profile.dart';
import 'package:travelapp/schedule.dart';
import 'package:travelapp/search.dart';

class Message extends StatefulWidget {
  const Message({super.key});

  @override
  State<Message> createState() => _MessageState();
}

class _MessageState extends State<Message> {

    final List<Map<String, dynamic>> chats = [
    {
      "name": "Sajib Rahm",
      "message": "Hi, John! 👋 How are you doing?",
      "image" : "assets/images/Group184.png",
      "time": "09:46",
      "status" : "offline"
    },
    {
      "name": "Adom Shafi",
      "message": "Typing...",
      "image" : "assets/images/Group186.png",
      "time": "08:42",
      "status" : "online"
    },
    {
      "name": "HR Rumen",
      "message": "You: Cool! ☺️ Let’s meet at 18:00\nnear the traveling!",
      "image" : "assets/images/Group185.png",
      "time": "Yesterday",
      "status" : "delivered"
    },
    {
      "name": "Anjelina",
      "message": "You: Hey, will you come to the\nparty on Saturday?",
      "image" :"assets/images/Group187.png",
      "time": "07:56",
       "status" : "offline"
    },
    {
      "name": "Alexa Shorna",
      "message": "Thank you for coming! Your or...",
      "image" : "assets/images/Group188.png",
      "time": "05:52",
       "status" : "online"
    },
  ];

  Widget getStatusIcon(String status) {
  if (status == 'online') {
    return Image.asset("assets/images/Group165.png");
  } else if (status == 'offline') {
    return Image.asset("assets/images/Vector2530.png");
  } else {
    return Image.asset("assets/images/Group164.png");
  }
}

  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(255, 255, 255, 1),
      appBar: AppBar(
        title: Text(
          "Messages",
          style: GoogleFonts.poppins( 
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: const Color.fromRGBO(27, 30, 40, 1)
          ),
        ),
        centerTitle: true,
        actions: const [
          Icon(Icons.more_vert_outlined)
        ],
      ),
      body: Column(
        children: [
          const SizedBox(
            height: 30,
          ),
          Row(
            children: [
              const SizedBox(
                width: 20,
              ),
              Text(
                "Messages",
                style: GoogleFonts.poppins( 
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  //rgba(27, 30, 40, 1)
                  color: const Color.fromRGBO(27, 30, 40, 1)
                ),
              ),
              const Spacer(),
              Image.asset("assets/images/Edit.png"),
              const SizedBox(
                width: 20,
              ),
            ],
          ),
          const SizedBox(height: 16,),
          Container(
            height: 50,
            width: 380,
            child: SearchBar(
              hintText: "Search for chats & messages",
              hintStyle: WidgetStatePropertyAll(
                GoogleFonts.poppins( 
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: const Color.fromRGBO(125, 132, 141, 1)
                )
              ),
              leading: const Icon(Icons.search_outlined,color: Colors.grey,),
              backgroundColor: const WidgetStatePropertyAll(
                Color.fromRGBO(255, 255, 255, 1)
              )
            ),
          ),
          const SizedBox(
            height: 26,
          ),
          SizedBox(
            height: 460,
            child: ListView.builder(
              itemCount: chats.length,
              itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.all(10),
                child: GestureDetector(
                  onTap: () {
                   Navigator.push(context, MaterialPageRoute(builder: (context) {
                                  return const Chats();
                                })); 
                  },
                  child: Container(
                    height: 80,
                    width: 335,
                    child: Row(
                      children: [
                        const SizedBox(width: 10,),
                        Image.asset(chats[index]['image'],height: 65,width: 65,),
                        const SizedBox(width: 10,),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const SizedBox(
                              height: 6,
                            ),
                            Row(
                              //mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Container(
                                  width: 123,
                                  child: Text(
                                    chats[index]['name'],
                                    style: GoogleFonts.poppins( 
                                      fontSize: 18,
                                      fontWeight: FontWeight.w500,
                                      //rgba(27, 30, 40, 1)
                                      color: const Color.fromRGBO(27, 30, 40, 1)
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 100,),
                                getStatusIcon(chats[index]['status']),
                                const SizedBox(width: 6,),
                                Text(
                                  chats[index]['time'],
                                  style: GoogleFonts.poppins( 
                                fontSize: 11,
                                fontWeight: FontWeight.w400,
                                //rgba(125, 132, 141, 1)
                                color: const Color.fromRGBO(125, 132, 141, 1)
                              ),
                                )
                              ],
                            ),
                            Text(
                              chats[index]['message'],
                              style: GoogleFonts.poppins( 
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                //rgba(125, 132, 141, 1)
                                color: const Color.fromRGBO(125, 132, 141, 1)
                              ),
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(
            height: 40,
          ),
          Stack(
              children: [
                Container(
                  height: 100,
                  width: 420,
                  alignment: Alignment.bottomCenter,
                  child: Image.asset("assets/images/Rectangle.png",fit: BoxFit.fill,)),
                  Column(
                    children: [
                      const SizedBox(
                        height: 30,
                      ),
                      Row(
                        children: [
                          Image.asset("assets/images/04.png",color: const Color.fromRGBO(125, 132, 141, 1)),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(context, MaterialPageRoute(builder: (context) {
                                  return const Schedule();
                                }));
                            },
                            child: Image.asset("assets/images/05.png")),
                          GestureDetector(
                             onTap: () {
                              Navigator.push(context, MaterialPageRoute(builder: (context) {
                                  return const Search();
                                }));
                            },
                            child: Image.asset("assets/images/Icon.png",)),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(context, MaterialPageRoute(builder: (context) {
                                  return const Message();
                                }));
                            },
                            child: Image.asset("assets/images/03.png",color: Colors.blue)),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(context, MaterialPageRoute(builder: (context) {
                                  return const Profile();
                                }));
                            },
                            child: Image.asset("assets/images/02.png")),
                        ],
                      ),
                    ],
                  )
              ],
            )
        ],
      ),
    );
  }
}