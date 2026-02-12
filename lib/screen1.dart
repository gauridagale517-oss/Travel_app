import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:travelapp/login.dart';

class ScreenOne extends StatefulWidget {
  const ScreenOne({super.key});

  @override
  State<ScreenOne> createState() => _ScreenOneState();
}

class _ScreenOneState extends State<ScreenOne> {
  final PageController _pageController = PageController();
  int currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(255, 255, 255, 1),
      body: Column(
        children: [
          SizedBox(
            height: 726,
            child: PageView(
              scrollDirection: Axis.horizontal,
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  currentPage = index;
                });
              },
              children: [
                Column(
                  children: [
                    SizedBox(
                        width: 420,
                        child: Image.asset(
                          "assets/images/image1.png",
                          fit: BoxFit.fill,
                        )),
                    const SizedBox(
                      height: 36,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 24),
                      child: Text.rich(
                        TextSpan(children: [
                          TextSpan(
                            text: "Life is short and the\n      world is ",
                            style: GoogleFonts.aclonica(
                                fontSize: 30,
                                fontWeight: FontWeight.w400,
                                color: const Color.fromRGBO(27, 30, 40, 1)),
                          ),
                          TextSpan(
                            text: "wide",
                            style: GoogleFonts.aclonica(
                                fontSize: 30,
                                fontWeight: FontWeight.w400,
                                color: const Color.fromRGBO(255, 112, 41, 1)),
                          )
                        ])
                      )
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 20, left: 24),
                      child: Text(
                          "     At Friends tours and travel, we\ncustomize reliable and trut worthy\n educational tours to destinations",
                          style: GoogleFonts.poppins(
                              fontSize: 18,
                              fontWeight: FontWeight.w400,
                              color: const Color.fromRGBO(125, 132, 141, 1))),
                    )
                  ],
                ),
                Column(
                  children: [
                    SizedBox(
                        width: 420,
                        child: Image.asset(
                          "assets/images/image2.png",
                          fit: BoxFit.fill,
                        )),
                    const SizedBox(
                      height: 36,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 24),
                      child: Text.rich(
                        TextSpan(children: [
                          TextSpan(
                            text: "It’s a big world out\n  there go ",
                            style: GoogleFonts.aclonica(
                                fontSize: 30,
                                fontWeight: FontWeight.w400,
                                color: const Color.fromRGBO(27, 30, 40, 1)),
                          ),
                          TextSpan(
                            text: "explore",
                            style: GoogleFonts.aclonica(
                                fontSize: 30,
                                fontWeight: FontWeight.w400,
                                color: const Color.fromRGBO(255, 112, 41, 1)),
                          )
                        ])
                      )
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 20, left: 24),
                      child: Text(
                          "  To get the best of your adventure\nyou just need to leave and go where\n    you like. we are waiting for you",
                          style: GoogleFonts.poppins(
                              fontSize: 18,
                              fontWeight: FontWeight.w400,
                              color: const Color.fromRGBO(125, 132, 141, 1))),
                    )
                  ],
                ),
                Column(
                  children: [
                    SizedBox(
                        width: 420,
                        child: Image.asset(
                          "assets/images/image3.png",
                          fit: BoxFit.fill,
                        )),
                    const SizedBox(
                      height: 36,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 24),
                      child: Text.rich(
                        TextSpan(children: [
                          TextSpan(
                            text: "People don’t take trips,\n    trips take ",
                            style: GoogleFonts.aclonica(
                                fontSize: 28,
                                fontWeight: FontWeight.w400,
                                color: const Color.fromRGBO(27, 30, 40, 1)),
                          ),
                          TextSpan(
                            text: "people",
                            style: GoogleFonts.aclonica(
                                fontSize: 30,
                                fontWeight: FontWeight.w400,
                                color: const Color.fromRGBO(255, 112, 41, 1)),
                          ),
                        ]),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 20, left: 24),
                      child: Text(
                          "  To get the best of your adventure\nyou just need to leave and go where\n    you like. we are waiting for you",
                          style: GoogleFonts.poppins(
                              fontSize: 18,
                              fontWeight: FontWeight.w400,
                              color: const Color.fromRGBO(125, 132, 141, 1))),
                    )
                  ],
                ),
              ],
            ),
          ),
          SmoothPageIndicator(
            controller: _pageController,
            count: 3,
            effect: const ExpandingDotsEffect(
                dotHeight: 8,
                dotWidth: 8,
                activeDotColor: Color.fromRGBO(13, 110, 253, 1),
                dotColor: Color.fromRGBO(202, 234, 255, 1)),
          ),
          const SizedBox(
            height: 36,
          ),
          Container(
            height: 66,
            width: 335,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: Color.fromRGBO(13, 110, 253, 1)),
            child: Center(
              child: GestureDetector(
                onTap: () {
                  if(currentPage == 0 || currentPage==2) {
                    Navigator.push(context, MaterialPageRoute(builder: (context) {
                      return const LoginPage();
                    }));
                  }
                },
                child: Text(
                  currentPage == 0 ? "Get Started" : "Next",
                  style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Colors.white),
                ),
              ),
            ),
          ),
          const SizedBox(
            height: 36,
          ),
          // Container(
          //   height: 5,
          //   width: 134,
          //   decoration: BoxDecoration(
          //       borderRadius: BorderRadius.circular(100),
          //       color: Color.fromRGBO(27, 30, 40, 1)),
          // )
        ],
      ),
    );
  }
}
