import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:travelapp/view.dart';

class DetailPage extends StatefulWidget {
  const DetailPage({super.key});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(255, 255, 255, 1),
      body: Column(
        children: [
          SizedBox(
            height: 890,
            child: Stack(
              children: [
                SizedBox(
                    height: 400,
                    width: 412,
                    child: Image.asset(
                      "assets/images/im5.jpg",
                      fit: BoxFit.fill,
                    )),
                Positioned(
                    top: 60,
                    left: 20,
                    child: GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Image.asset("assets/images/detail.png"))),
                Positioned(
                    top: 380,
                    child: Container(
                      height: 520,
                      width: 412,
                      decoration: const BoxDecoration(
                          borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(32),
                              topRight: Radius.circular(32)),
                          color: Color.fromRGBO(255, 255, 255, 1)),
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Column(
                          children: [
                            const SizedBox(
                              height: 5,
                            ),
                            Container(
                              height: 5,
                              width: 36,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  color:
                                      const Color.fromRGBO(202, 203, 205, 1)),
                            ),
                            const SizedBox(
                              height: 20,
                            ),
                            Row(
                              children: [
                                const SizedBox(
                                  width: 8,
                                ),
                                Column(
                                  children: [
                                    Text(
                                      "Niladri Reservoir",
                                      style: GoogleFonts.poppins(
                                          fontSize: 24,
                                          fontWeight: FontWeight.w600,
                                          color: const Color.fromRGBO(
                                              27, 30, 40, 1)),
                                    ),
                                    Text(
                                      "Tekergat, Sunamgnj        ",
                                      style: GoogleFonts.poppins(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w400,
                                          color: const Color.fromRGBO(
                                              125, 132, 141, 1)),
                                    ),
                                  ],
                                ),
                                const Spacer(),
                                Image.asset("assets/images/Ellipse.png"),
                                const SizedBox(
                                  width: 8,
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 28,
                            ),
                            SizedBox(
                                height: 20,
                                width: 370,
                                child: Image.asset(
                                  "assets/images/Group.png",
                                  fit: BoxFit.fill,
                                )),
                            const SizedBox(
                              height: 34,
                            ),
                            SizedBox(
                                height: 42,
                                width: 360,
                                child: Image.asset(
                                  "assets/images/Group2.png",
                                  fit: BoxFit.fill,
                                )),
                            const SizedBox(
                              height: 30,
                            ),
                            Text(
                              "About Destination                                ",
                              style: GoogleFonts.poppins(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w500,
                                  color: Color.fromRGBO(27, 30, 40, 1)),
                            ),
                            Container(
                              padding: EdgeInsets.all(16),
                              child: Text.rich(TextSpan(children: [
                                TextSpan(
                                  text:
                                      "You will get a complete travel package on the beaches. Packages in the form of airline tickets, recommended Hotel rooms, Have you ever been \non holiday to the Greek ETC... ",
                                  style: GoogleFonts.poppins(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400,
                                      color: Color.fromRGBO(125, 132, 141, 1)),
                                ),
                                TextSpan(
                                    text: "Read more",
                                    style: GoogleFonts.poppins(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w400,
                                        color: Color.fromRGBO(255, 112, 41, 1)))
                              ])),
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            Container(
                              height: 58,
                              width: 350,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  color: Color.fromRGBO(13, 110, 253, 1)),
                              child: Center(
                                child: GestureDetector(
                                  onTap: () {
                                    Navigator.push(context,
                                        MaterialPageRoute(builder: (context) {
                                      return const ViewPage();
                                    }));
                                  },
                                  child: Text("Book now",
                                      style: GoogleFonts.poppins(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                          color: Color.fromRGBO(
                                              255, 255, 255, 1))),
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ))
              ],
            ),
          )
        ],
      ),
    );
  }
}
