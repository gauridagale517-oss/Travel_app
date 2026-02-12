import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:travelapp/home.dart';
import 'package:travelapp/message.dart';
import 'package:travelapp/search.dart';

class Schedule extends StatefulWidget {
  const Schedule({super.key});

  @override
  State<Schedule> createState() => _ScheduleState();
}

class _ScheduleState extends State<Schedule> {
  DateTime _focusedDay = DateTime.now();

  DateTime selectedDate = DateTime.now();

  final List<Map<String, dynamic>> products = [
    {
      "name": "Niladri Reservoir",
      "location": "Tekergat, Sunamgnj",
      "image": "assets/images/Rectangle29.png",
      "Date": "26 march 2025"
    },
    {
      "name": "High Rech Park",
      "location": "Zeero Point, Sylhet",
      "image": "assets/images/Rectangle29(1).png",
      "Date": "22 march 2025"
    },
    {
      "name": "Darma Reservoir",
      "location": "Darma, Kuningan",
      "image": "assets/images/Rectangle29(2).png",
      "Date": "25 march 2025"
    },
    {
      "name": "Lemon Garden",
      "location": "Sylhet, Airport Road",
      "image": "assets/images/Rectangle29.png",
      "Date": "26 march 2025"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(255, 255, 255, 1),
      body: Column(
        children: [
          const SizedBox(
            height: 70,
          ),
          Row(
            children: [
              const SizedBox(
                width: 164,
              ),
              Text(
                "Schedule",
                style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: const Color.fromRGBO(27, 30, 40, 1)),
              ),
              const Spacer(),
              const Icon(Icons.notification_add_outlined),
              const SizedBox(
                width: 20,
              )
            ],
          ),
          const SizedBox(
            height: 40,
          ),
          Container(
              height: 120,
              width: 360,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  color: const Color.fromRGBO(255, 255, 255, 1),
                  boxShadow: const [
                    BoxShadow(
                        //rgba(180, 188, 201, 0.16)
                        color: Color.fromRGBO(180, 188, 201, 0.40),
                        offset: Offset(0, 8),
                        blurRadius: 20,
                        spreadRadius: 0)
                  ]),
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: TableCalendar(
                  firstDay: DateTime(2020, 1, 1),
                  lastDay: DateTime(2030, 12, 31),
                  focusedDay: _focusedDay,
                  calendarFormat: CalendarFormat.week,
                  startingDayOfWeek: StartingDayOfWeek.sunday,
                  headerVisible: false,
                  daysOfWeekVisible: true,
                ),
              )),
          const SizedBox(
            height: 24,
          ),
          Row(
            children: [
              const SizedBox(
                width: 26,
              ),
              Text(
                "My Schedule",
                style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: const Color.fromRGBO(27, 30, 40, 1)),
              ),
              const Spacer(),
              Text(
                "View all",
                style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: const Color.fromRGBO(13, 110, 253, 1)),
              ),
              const SizedBox(
                width: 16,
              ),
            ],
          ),
          SizedBox(
            height: 400,
            child: ListView.builder(
                itemCount: products.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(
                      left: 20,
                      right: 20,
                      bottom: 14,
                    ),
                    child: Container(
                      padding: const EdgeInsets.only(
                        left: 10,
                        right: 10,
                      ),
                      height: 100,
                      width: 360,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(24),
                          color: const Color.fromRGBO(255, 255, 255, 1),
                          boxShadow: const [
                            BoxShadow(
                                //rgba(180, 188, 201, 0.16)
                                color: Color.fromRGBO(180, 188, 201, 0.40),
                                offset: Offset(0, 6),
                                blurRadius: 16,
                                spreadRadius: 0)
                          ]),
                      child: Row(
                        children: [
                          Image.asset(
                            products[index]['image'],
                          ),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(
                                height: 14,
                              ),
                              Row(
                                children: [
                                  const SizedBox(
                                    width: 14,
                                  ),
                                  const Icon(Icons.calendar_month_outlined,
                                      color: Color.fromRGBO(125, 132, 141, 1)),
                                  const SizedBox(
                                    width: 4,
                                  ),
                                  Text(
                                    products[index]['Date'],
                                    style: GoogleFonts.poppins(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w400,
                                        //rgba(125, 132, 141, 1)

                                        color: const Color.fromRGBO(
                                            125, 132, 141, 1)),
                                  )
                                ],
                              ),
                              const SizedBox(
                                height: 6,
                              ),
                              Row(
                                children: [
                                  const SizedBox(
                                    width: 16,
                                  ),
                                  Text(
                                    products[index]['name'],
                                    style: GoogleFonts.poppins(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                        //rgba(125, 132, 141, 1)

                                        color: const Color.fromRGBO(
                                            27, 30, 40, 1)),
                                  ),
                                  const SizedBox(
                                    width: 100,
                                  ),
                                  const Icon(Icons.arrow_forward_ios_outlined,
                                      size: 16,
                                      color: Color.fromRGBO(125, 132, 141, 1)),
                                ],
                              ),
                              const SizedBox(
                                height: 6,
                              ),
                              Row(
                                children: [
                                  const SizedBox(
                                    width: 14,
                                  ),
                                  const Icon(Icons.location_on_outlined,
                                      size: 16,
                                      color: Color.fromRGBO(125, 132, 141, 1)),
                                  const SizedBox(
                                    width: 4,
                                  ),
                                  Text(
                                    products[index]['location'],
                                    style: GoogleFonts.poppins(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w400,
                                        //rgba(125, 132, 141, 1)

                                        color: const Color.fromRGBO(
                                            125, 132, 141, 1)),
                                  )
                                ],
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  );
                }),
          ),
          Stack(
            children: [
              Container(
                  height: 100,
                  width: 420,
                  alignment: Alignment.bottomCenter,
                  child: Image.asset(
                    "assets/images/Rectangle.png",
                    fit: BoxFit.fill,
                  )),
              Column(
                children: [
                  const SizedBox(
                    height: 30,
                  ),
                  Row(
                    children: [
                      GestureDetector(
                          onTap: () {
                            Navigator.push(context,
                                MaterialPageRoute(builder: (context) {
                              return const HomePage();
                            }));
                          },
                          child: Image.asset("assets/images/04.png",
                              color: Color.fromRGBO(125, 132, 141, 1))),
                      GestureDetector(
                          onTap: () {
                            Navigator.push(context,
                                MaterialPageRoute(builder: (context) {
                              return const Schedule();
                            }));
                          },
                          child: Image.asset(
                            "assets/images/05.png",
                            color: Colors.blue,
                          )),
                      GestureDetector(
                          onTap: () {
                            Navigator.push(context,
                                MaterialPageRoute(builder: (context) {
                              return const Search();
                            }));
                          },
                          child: Image.asset("assets/images/Icon.png")),
                      GestureDetector(
                          onTap: () {
                            Navigator.push(context,
                                MaterialPageRoute(builder: (context) {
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
