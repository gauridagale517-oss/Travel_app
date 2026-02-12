import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Chats extends StatefulWidget {
  const Chats({super.key});

  @override
  State<Chats> createState() => _ChatsState();
}

class _ChatsState extends State<Chats> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //backgroundColor: Color.fromRGBO(255, 255, 255, 1),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(
              height: 60,
            ),
            Row(
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Image.asset(
                    "assets/images/Arrow.png",
                    height: 80,
                  ),
                ),
                const SizedBox(
                  width: 60,
                ),
                Column(
                  children: [
                    Text(
                      "Sajib Rahman",
                      style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          color: const Color.fromRGBO(27, 30, 40, 1)),
                    ),
                    Text(
                      "Active Now",
                      style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: const Color.fromRGBO(25, 176, 0, 1)),
                    )
                  ],
                ),
                const SizedBox(
                  width: 74,
                ),
                Image.asset("assets/images/Arrow(1).png"),
              ],
            ),
            const SizedBox(
              height: 60,
            ),
            Row(
              children: [
                const SizedBox(width: 160,),
                Container(
                  alignment: Alignment.center,
                  height: 32,
                  width: 60,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: const Color.fromRGBO(255, 255, 255, 1)),
                  child: Text(
                    "Today",
                    style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        color: const Color.fromRGBO(125, 132, 141, 1)),
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 140,
            ),
            Row(
              children: [
                const SizedBox(
                  width: 260,
                ),
                Container(
                  alignment: Alignment.topLeft,
                  height: 38,
                  width: 122,
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(8),
                        topLeft: Radius.circular(8),
                        topRight: Radius.circular(8)),
                    color: Color.fromRGBO(219, 233, 253, 1),
                  ),
                  child: Center(
                    child: Row(
                      children: [
                        const SizedBox(
                          width: 10,
                        ),
                        Text(
                          "Hello!      ",
                          style: GoogleFonts.poppins(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: const Color.fromRGBO(27, 30, 40, 1)),
                        ),
                        Text(
                          "9:24",
                          style: GoogleFonts.poppins(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: const Color.fromRGBO(125, 132, 141, 1)),
                        ),
                        Image.asset("assets/images/Group165.png")
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 4,
            ),
            Row(
              children: [
                const SizedBox(
                  width: 132,
                ),
                Container(
                  alignment: Alignment.topLeft,
                  height: 98,
                  width: 253,
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(8),
                        topLeft: Radius.circular(8),
                        topRight: Radius.circular(8)),
                    color: Color.fromRGBO(219, 233, 253, 1),
                  ),
                  child: Center(
                    child: Column(
                      children: [
                        const SizedBox(
                          height: 8,
                        ),
                        Row(
                          children: [
                            const SizedBox(
                              width: 10,
                            ),
                            Text(
                              "Thank you very mouch for your\ntraveling, we really like the\napartments. we will stay here",
                              style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: const Color.fromRGBO(27, 30, 40, 1)),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            const SizedBox(
                              width: 10,
                            ),
                            Text(
                              "For another 5 days...",
                              style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: const Color.fromRGBO(27, 30, 40, 1)),
                            ),
                            const SizedBox(
                              width: 40,
                            ),
                            Text(
                              "9:30",
                              style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  color: const Color.fromRGBO(125, 132, 141, 1)),
                            ),
                            Image.asset("assets/images/Group165.png")
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 14,
            ),
            Row(
              children: [
                const SizedBox(width: 80,),
                Container(
                      alignment: Alignment.topLeft,
                      height: 38,
                      width: 122,
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(8),
                          topLeft: Radius.circular(8),
                          topRight: Radius.circular(8)
                        ),
                        color: Color.fromRGBO(255, 255, 255, 1),
                      ),
                      child: Center(
                        child: Row(
                          children: [
                            const SizedBox(width: 10,),
                            Text(
                              "Hello!      ",
                              style: GoogleFonts.poppins( 
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: const Color.fromRGBO(27, 30, 40, 1)
                              ),
                            ),
                            Text(
                              "9:24",
                              style: GoogleFonts.poppins( 
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: const Color.fromRGBO(125, 132, 141, 1)
                              ),
                            ),
                            Image.asset("assets/images/Group165.png")
                          ],
                        ),
                      ),
                    ),
              ],
            ),
            Row(
              children: [
                const SizedBox(width: 10,),
                Image.asset("assets/images/Ellipse897.png"),
                const SizedBox(width: 20,),
                Container(
                      alignment: Alignment.topLeft,
                      height: 38,
                      width: 262,
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(8),
                          topLeft: Radius.circular(8),
                          topRight: Radius.circular(8)
                        ),
                        color: Color.fromRGBO(255, 255, 255, 1),
                      ),
                      child: Center(
                        child: Row(
                          children: [
                            const SizedBox(width: 10,),
                            Text(
                              "I’m very glab you like it👍      ",
                              style: GoogleFonts.poppins( 
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: const Color.fromRGBO(27, 30, 40, 1)
                              ),
                            ),
                            Text(
                              "9:35",
                              style: GoogleFonts.poppins( 
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: const Color.fromRGBO(125, 132, 141, 1)
                              ),
                            ),
                            Image.asset("assets/images/Group165.png")
                          ],
                        ),
                      ),
                    ),
              ],
            ),
            const SizedBox(
              height: 16,
            ),
            Row(
              children: [
                const SizedBox(width: 10,),
                Image.asset("assets/images/Ellipse899.png"),
                const SizedBox(width: 20,),
                Container(
                      //alignment: Alignment.topLeft,
                      height: 80,
                      width: 262,
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(8),
                          topLeft: Radius.circular(8),
                          topRight: Radius.circular(8)
                        ),
                        color: Color.fromRGBO(255, 255, 255, 1),
                      ),
                      child: Center(
                    child: Column(
                      children: [
                        const SizedBox(
                          height: 8,
                        ),
                        Row(
                          children: [
                            const SizedBox(
                              width: 10,
                            ),
                            Text(
                              "We are arriving today at 01:45,",
                              style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: const Color.fromRGBO(27, 30, 40, 1)),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            const SizedBox(
                              width: 10,
                            ),
                            Text(
                              "will someone be at home?",
                              style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: const Color.fromRGBO(27, 30, 40, 1)),
                            ),
                            const SizedBox(
                              width: 18,
                            ),
                            Text(
                              "9:37",
                              style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  color: const Color.fromRGBO(125, 132, 141, 1)),
                            ),
                            Image.asset("assets/images/Group165.png")
                          ],
                        ),
                      ],
                    ),
                  ),
                    ),
              ],
            ),
            const SizedBox(
              height: 10,
            ),
            Row(
              children: [
                const SizedBox(
                  width: 180,
                ),
                Container(
                  alignment: Alignment.topLeft,
                  height: 40,
                  width: 200,
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(8),
                        topLeft: Radius.circular(8),
                        topRight: Radius.circular(8)),
                    color: Color.fromRGBO(219, 233, 253, 1),
                  ),
                  child: Center(
                    child: Row(
                      children: [
                        const SizedBox(
                          width: 10,
                        ),
                        Text(
                          "I will be at home     ",
                          style: GoogleFonts.poppins(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: const Color.fromRGBO(27, 30, 40, 1)),
                        ),
                        Text(
                          "9:39",
                          style: GoogleFonts.poppins(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: const Color.fromRGBO(125, 132, 141, 1)),
                        ),
                        Image.asset("assets/images/Group164.png")
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 50,
            ),
            Row(
              children: [
                const SizedBox(
                  width: 20,
                ),
                Container(
                  width: 300,
                  height: 50,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: Color.fromRGBO(255, 255, 255, 1)
                  ),
                  child: Row(
                    children: [
                      const SizedBox(
                  width: 10,
                ),
                      Center(
                        child: Text(
                          "  Type your message",
                          style: GoogleFonts.poppins( 
                            fontWeight: FontWeight.w400,
                            fontSize: 16,
                            color: Color.fromRGBO(125, 132, 141, 1)
                          ),
                        ),
                      ),
                      const SizedBox(width: 70,),
                      Center(
                        child: Icon(Icons.attach_file_outlined,color: Color.fromRGBO(125, 132, 141, 1)),
                      ),
                      
                    ],
                  ),
                ),
                const SizedBox(width: 20,),
                      Image.asset("assets/images/Group199.png")
              ],
            )
          ],
        ),
      ),
    );
  }
}
