import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:travelapp/home.dart';
import 'package:travelapp/message.dart';
import 'package:travelapp/schedule.dart';
import 'package:travelapp/search.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(255, 255, 255, 1),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [
            const SizedBox(
              height: 40,
            ),
            Row(
              children: [
                const SizedBox(
                  width: 170,
                ),
                Text(
                  "Profile",
                  style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: const Color.fromRGBO(27, 30, 40, 1)),
                ),
                const SizedBox(
                  width: 110,
                ),
                Image.asset("assets/images/Arrow(2).png")
              ],
            ),
            const SizedBox(
              height: 40,
            ),
            Image.asset("assets/images/Group30.png"),
            const SizedBox(
              height: 20,
            ),
            Text(
              "Leonardo",
              style: GoogleFonts.poppins(
                  fontSize: 24,
                  fontWeight: FontWeight.w500,
                  color: const Color.fromRGBO(27, 30, 40, 1)),
            ),
            const SizedBox(
              height: 5,
            ),
            Text(
              "Leonardo@gmail.com",
              style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: const Color.fromRGBO(125, 132, 141, 1)),
            ),
            const SizedBox(
              height: 18,
            ),
            Container(
              padding: const EdgeInsets.only(
                top: 20,
                left: 10,
                right: 10,
                bottom: 10
              ),
              height: 80,
              width: 350,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  //rgba(247, 247, 249, 1)
                  color: const Color.fromRGBO(247, 247, 249, 1)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      Text(
                        "Reward Points",
                        style: GoogleFonts.poppins(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: const Color.fromRGBO(27, 30, 40, 1)),
                      ),
                      const SizedBox(
                        height: 6,
                      ),
                      Text(
                        "360",
                        style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: const Color.fromRGBO(13, 110, 253, 1)),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Text(
                        "Travel Trips",
                        style: GoogleFonts.poppins(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: const Color.fromRGBO(27, 30, 40, 1)),
                      ),
                      const SizedBox(
                        height: 6,
                      ),
                      Text(
                        "238",
                        style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: const Color.fromRGBO(13, 110, 253, 1)),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Text(
                        "Bucket List",
                        style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: const Color.fromRGBO(27, 30, 40, 1)),
                      ),
                      const SizedBox(
                        height: 6,
                      ),
                      Text(
                        "473",
                        style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: const Color.fromRGBO(13, 110, 253, 1)),
                      ),
                    ],
                  )
                ],
              ),
            ),
            const SizedBox(
              height : 30
            ),
            Container(
              height: 280,
              width: 340,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: const Color.fromRGBO(255, 255, 255, 1),
                boxShadow: const [
                   BoxShadow(
                    //rgba(189, 198, 211, 0.12)
                    color:  Color.fromRGBO(189, 198, 211, 0.44),
                    offset: Offset(0, 8),
                    blurRadius: 16,
                    spreadRadius: 0
                  )
                ]
              ),
              child:  Column(
                children: [
                  const SizedBox(
                    height: 20,
                  ),
                  Row(
                    children: [
                      const SizedBox(
                        width: 20,
                      ),
                      Image.asset("assets/images/bookmark.png"),
                      const SizedBox(
                        width: 14,
                      ),
                      Text(
                        "Bookmarked",
                        style: GoogleFonts.poppins( 
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: const Color.fromRGBO(27, 30, 40, 1)
                        ),
                      ),
                      const SizedBox(
                        width: 150,
                      ),
                      const Icon(Icons.arrow_forward_ios_outlined,size: 16,
                                      color: Color.fromRGBO(125, 132, 141, 1)),
                    ],
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Image.asset("assets/images/Vector2526.png"),
                  const SizedBox(
                    height: 20,
                  ),
                  Row(
                    children: [
                      const SizedBox(
                        width: 20,
                      ),
                      Image.asset("assets/images/Group1.png"),
                      const SizedBox(
                        width: 14,
                      ),
                      Text(
                        "Previous Trips",
                        style: GoogleFonts.poppins( 
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: const Color.fromRGBO(27, 30, 40, 1)
                        ),
                      ),
                      const SizedBox(
                        width: 140,
                      ),
                      const Icon(Icons.arrow_forward_ios_outlined,size: 16,
                                      color: Color.fromRGBO(125, 132, 141, 1)),
                    ],
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Image.asset("assets/images/Vector2526.png"),
                  const SizedBox(
                    height: 20,
                  ),
                  Row(
                    children: [
                      const SizedBox(
                        width: 20,
                      ),
                      Image.asset("assets/images/Settings.png"),
                      const SizedBox(
                        width: 14,
                      ),
                      Text(
                        "Settings",
                        style: GoogleFonts.poppins( 
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: const Color.fromRGBO(27, 30, 40, 1)
                        ),
                      ),
                      const SizedBox(
                        width: 187,
                      ),
                      const Icon(Icons.arrow_forward_ios_outlined,size: 16,
                                      color: Color.fromRGBO(125, 132, 141, 1)),
                    ],
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Image.asset("assets/images/Vector2526.png"),
                  const SizedBox(
                    height: 20,
                  ),
                  Row(
                    children: [
                      const SizedBox(
                        width: 20,
                      ),
                      Image.asset("assets/images/Version.png"),
                      const SizedBox(
                        width: 14,
                      ),
                      Text(
                        "Version",
                        style: GoogleFonts.poppins( 
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: const Color.fromRGBO(27, 30, 40, 1)
                        ),
                      ),
                      const SizedBox(
                        width: 192,
                      ),
                      const Icon(Icons.arrow_forward_ios_outlined,size: 16,
                                      color: Color.fromRGBO(125, 132, 141, 1)),
                    ],
                  ),
                  const SizedBox(
                    height: 16,
                  ),
                  
                ],
              ),
            ),
            const SizedBox(height: 40,),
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
                          GestureDetector(
                            onTap: () {

                              Navigator.push(context, MaterialPageRoute(builder: (context) {
                                  return const HomePage();
                                }));
                            },
                            child: Image.asset("assets/images/04.png",color: Color.fromRGBO(125, 132, 141, 1))),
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
                            child: Image.asset("assets/images/Icon.png")),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(context, MaterialPageRoute(builder: (context) {
                                  return const Message();
                                }));
                            },
                            child: Image.asset("assets/images/03.png")),
                          Image.asset("assets/images/02.png",color: Colors.blue),
                        ],
                      ),
                    ],
                  )
              ],
            )
          ],
        ),
      ),
    );
  }
}
