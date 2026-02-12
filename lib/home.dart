import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:travelapp/details.dart';
import 'package:travelapp/schedule.dart';
import 'package:travelapp/search.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Map<String, dynamic>> cards = [
    {
      "name": "Nildari Reservoir",
      "location": "Tekergat, Sunamgnj",
      "rating": 4.7,
      "image": "assets/images/image4.png",
      "image2": "assets/images/rating.png"
    },
    {
      "name": "Darma Reservoir",
      "location": "Darma, Kuningan",
      "rating": 4.6,
      "image": "assets/images/holiday.jpg",
      "image2": "assets/images/rating.png"
    },
    {
      "name": "Vacation Reservoir",
      "location": "wetland, SUnamgnj",
      "rating": 4.8,
      "image": "assets/images/vacation.jpg",
      "image2": "assets/images/rating.png"
    },
    {
      "name": "Holiday Reservoir",
      "location": "patiyala, SUnamgnj",
      "rating": 4.7,
      "image": "assets/images/image4.png",
      "image2": "assets/images/rating.png"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(255, 255, 255, 1),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [
            const SizedBox(
              height: 60,
            ),
            Row(
              children: [
                const SizedBox(
                  width: 18,
                ),
                Container(
                    height: 37,
                    width: 37,
                    decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color.fromRGBO(255, 234, 223, 1)),
                    clipBehavior: Clip.antiAlias,
                    child: Image.asset("assets/images/Mask.png")),
                const Spacer(),
                Image.asset("assets/images/Icon1.png"),
                const SizedBox(
                  width: 18,
                ),
              ],
            ),
            const SizedBox(
              height: 26,
            ),
            Text(
              "Explore the             ",
              style: GoogleFonts.poppins(
                  fontSize: 40,
                  fontWeight: FontWeight.w400,
                  color: const Color.fromRGBO(27, 30, 40, 1)),
            ),
            Text.rich(TextSpan(children: [
              TextSpan(
                text: "Beautiful",
                style: GoogleFonts.poppins(
                    fontSize: 40,
                    fontWeight: FontWeight.w600,
                    color: const Color.fromRGBO(27, 30, 40, 1)),
              ),
              TextSpan(
                text: " world!    ",
                style: GoogleFonts.poppins(
                    fontSize: 40,
                    fontWeight: FontWeight.w600,
                    color: const Color.fromRGBO(255, 112, 41, 1)),
              )
            ])),
            const SizedBox(
              height: 36,
            ),
            Row(
              children: [
                const SizedBox(
                  width: 17,
                ),
                Text(
                  "Best Destination",
                  style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: const Color.fromRGBO(27, 30, 40, 1)),
                ),
                const Spacer(),
                Text(
                  "View all",
                  style: GoogleFonts.poppins(
                      fontSize: 15,
                      fontWeight: FontWeight.w400,
                      color: const Color.fromRGBO(13, 110, 253, 1)),
                ),
                const SizedBox(
                  width: 10,
                ),
              ],
            ),
            const SizedBox(
              height: 16,
            ),
            SizedBox(
              height: 400,
              child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: cards.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(left: 10, right: 10),
                      child: Container(
                        height: 384,
                        width: 268,
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(24),
                            color: const Color.fromRGBO(255, 255, 255, 1),
                            boxShadow: const [
                              BoxShadow(
                                color: Color.fromRGBO(180, 188, 201, 0.40),
                                offset: Offset(0, 6),
                                blurRadius: 16,
                                spreadRadius: 0,
                              )
                            ]),
                        child: Column(
                          children: [
                            GestureDetector(
                              onTap: () {
                                Navigator.push(context, MaterialPageRoute(builder: (context) {
                                  return const DetailPage();
                                }));
                              },
                              child: Container(
                                height: 286,
                                width: 240,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20)),
                                clipBehavior: Clip.antiAlias,
                                child: Image.asset(
                                  cards[index]['image'],
                                  fit: BoxFit.fill,
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            Row(
                              children: [
                                const SizedBox(
                                  width: 10,
                                ),
                                Text(
                                  cards[index]['name'],
                                  style: GoogleFonts.poppins(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      color:
                                          const Color.fromRGBO(27, 30, 40, 1)),
                                ),
                                const Spacer(),
                                const Icon(
                                  Icons.star,
                                  color: Color.fromRGBO(255, 211, 54, 1),
                                ),
                                const SizedBox(
                                  width: 3,
                                ),
                                Text(
                                  "${cards[index]['rating']}",
                                  style: GoogleFonts.poppins(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w400,
                                      color:
                                          const Color.fromRGBO(27, 30, 40, 1)),
                                ),
                                const SizedBox(
                                  width: 5,
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            Row(
                              children: [
                                const SizedBox(
                                  width: 10,
                                ),
                                const Icon(
                                  Icons.location_on_outlined,
                                  color: Color.fromRGBO(125, 132, 141, 1),
                                  size: 18,
                                ),
                                const SizedBox(
                                  width: 3,
                                ),
                                Text(
                                  cards[index]['location'],
                                  style: GoogleFonts.poppins(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w400,
                                      color: const Color.fromRGBO(
                                          125, 132, 141, 1)),
                                ),
                                const SizedBox(
                                  width: 12,
                                ),
                                Image.asset(cards[index]['image2'],)
                              ],
                            )
                          ],
                        ),
                      ),
                    );
                  }),
            ),
            const SizedBox(
              height: 20,
            ),
            Stack(
              children: [
                Container(
                  height: 120,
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
                          Image.asset("assets/images/04.png"),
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
                          Image.asset("assets/images/03.png"),
                          Image.asset("assets/images/02.png"),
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
