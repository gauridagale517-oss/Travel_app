import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:travelapp/home.dart';
import 'package:travelapp/message.dart';
import 'package:travelapp/schedule.dart';

class Search extends StatefulWidget {
  const Search({super.key});

  @override
  State<Search> createState() => _SearchState();
}

class _SearchState extends State<Search> {

  final List<Map<String, dynamic>> products = [
    {
      "name": "Niladri Reservoir",
      "location": "Tekergat, Sunamgnj",
      "image" : "assets/images/Rectangle839.png",
      "price": "\$894/"
    },
    {
      "name": "Casalas Tirtugas",
      "location": "Av Damero, Mexico",
      "image" : "assets/images/Rectangle839(1).png",
      "price": "\$894/"
    },
    {
      "name": "Aonang Villa",
      "location": "Bastola, Islampur",
      "image" : "assets/images/Rectangle839(2).png",
      "price": "\$761/"
    },
    {
      "name": "Rangauti Resort",
      "location": "Sylhet, Airport Road",
      "image" :"assets/images/Rectangle838.png",
      "price": "\$857/"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(255, 255, 255, 1),
      body: Column(
        children: [
          const SizedBox(
            height:60,
          ),
          Row(
            children: [
              const SizedBox(
                width: 170,
              ),
              Text(
                "Search",
                style: GoogleFonts.poppins( 
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: const Color.fromRGBO(27, 30, 40, 1)
                ),
              ),
              const SizedBox(
                width: 90,
              ),
              Text(
                "Cancel",
                style: GoogleFonts.daysOne( 
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: const Color.fromRGBO(13, 110, 253, 1)
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 40,
          ),
          Container(
            height: 50,
            width: 370,
            child: SearchBar(
              hintText: "Search Places",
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
            height: 40,
          ),
          Text(
            "Search Places                                           ",
            style: GoogleFonts.poppins( 
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: const Color.fromRGBO(27, 30, 40, 1)
            ),
          ),
          Container(
                  padding: const EdgeInsets.only(
                    left: 20,
                  ),
                  height: 520,
                  child: GridView.custom(
                    gridDelegate: SliverWovenGridDelegate.count(
                      crossAxisCount: 2,
                      crossAxisSpacing: 6,
                      mainAxisSpacing: 15,
                      pattern: [
                        const WovenGridTile(3 / 4,
                            crossAxisRatio: 0.99,
                            alignment: AlignmentDirectional.centerEnd)
                      ],
                    ),
                    childrenDelegate: SliverChildBuilderDelegate(
                      (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(
                               bottom: 6, left: 12, right: 12),
                          child: Container(

                            padding: const EdgeInsets.only(
                              left: 10,
                              right: 10,
                              top: 10,
                              bottom: 10
                            ),
                             
                              decoration: const BoxDecoration(
                                // rgba(180, 188, 201, 0.12)
                              boxShadow: [
                                BoxShadow(
                                  color: Color.fromRGBO(180, 188, 201, 0.42),
                                  blurRadius: 60,
                                  spreadRadius: 0,
                                  offset: Offset(
                                    0,
                                    20,
                                  ),
                                ),
                              ],
                              borderRadius:
                                  BorderRadius.all(Radius.circular(16)),
                                  color: Color.fromRGBO(255, 255, 255, 1)
                              
                            ),
                              child: Column(
                                children: [
                                  Image.asset(products[index]['image'],height: 130,width: 142,),
                                  const SizedBox(
                                    height: 6,
                                  ),
                                  Container(
                                    alignment: Alignment.topLeft,
                                    padding: const EdgeInsets.only(left: 10),
                                    child: Text(
                                      
                                      products[index]['name'],
                                      style: GoogleFonts.poppins( 
                                        fontSize: 15,
                                        fontWeight: FontWeight.w600,
                                        color: const Color.fromRGBO(27, 30, 40 , 1)
                                      ),
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 6,
                                  ),
                                  Container(
                                    alignment: Alignment.topLeft,
                                    padding: const EdgeInsets.only(left: 10),
                                    child: Text(
                                      
                                      products[index]['location'],
                                      style: GoogleFonts.poppins( 
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                        color: const Color.fromRGBO(125, 132, 141, 1)
                                      ),
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 6,
                                  ),
                                  Row(
                                    children: [
                                      const SizedBox(
                                        width: 10,
                                      ),
                                      Text(
                                        products[index]['price'],
                                    style: GoogleFonts.dmSans( 
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                      color: const Color.fromRGBO(13, 110, 253, 1)
                                    ),
                                      ),
                                      Text(
                                        "Person",
                                        style: GoogleFonts.poppins( 
                                          fontSize: 12,
                                          fontWeight: FontWeight.w400,
                                          color: const Color.fromRGBO(125, 132, 141, 1)
                                        ),
                                      )
                                    ],
                                  )
                                ],
                              )
                              ),
                        );
                      },
                      childCount: products.length,
                    ),
                  ),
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
                          GestureDetector(
                            onTap: () {
                              Navigator.push(context, MaterialPageRoute(builder: (context) {
                                  return const HomePage();
                                }));},
                            child: Image.asset("assets/images/04.png",color: const Color.fromRGBO(125, 132, 141, 1))),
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
                          Image.asset("assets/images/02.png"),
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