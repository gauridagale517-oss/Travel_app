import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:travelapp/home.dart';
import 'package:travelapp/signup.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(255, 255, 255, 1),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
                padding: const EdgeInsets.only(
                    top: 200, left: 20, right: 20, bottom: 10),
                child: Column(
                  children: [
                    Container(
                      alignment: Alignment.center,
                      child: Text(
                        "Sign in now",
                        style: GoogleFonts.poppins(
                            fontSize: 28,
                            fontWeight: FontWeight.w600,
                            color: const Color.fromRGBO(27, 30, 40, 1)),
                      ),
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    Text(
                      "Please sign in to continue our app",
                      style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.w400,
                          color: const Color.fromRGBO(125, 132, 141, 1)),
                    ),
                    const SizedBox(
                      height: 24,
                    ),
                    Container(
                     
                      height: 56,
                      width: 335,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: const Color.fromRGBO(247, 247, 249, 1)
                      ),
                      child: TextField(
                        controller: emailController,
                        decoration: InputDecoration(
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: const BorderSide(color: Colors.transparent)
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: const BorderSide(color: Colors.grey)
                          ),
                          hintText: "Enter email",
                          hintStyle: GoogleFonts.poppins( 
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: Colors.grey
                          )
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 24,
                    ),
                    Container(
                     
                      height: 56,
                      width: 335,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: const Color.fromRGBO(247, 247, 249, 1)
                      ),
                      child: TextField(
                        controller: passController,
                        obscureText: true,
                        decoration: InputDecoration(
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: const BorderSide(color: Colors.transparent)
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: const BorderSide(color: Colors.grey)
                          ),
                          suffixIcon: const Icon(Icons.visibility_off_outlined,color: Colors.grey,),
                          hintText: "Enter password",
                          hintStyle: GoogleFonts.poppins( 
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: Colors.grey
                          )
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Container(
                      alignment: Alignment.bottomRight,
                      padding: const EdgeInsets.only(right: 26),
                      child: Text(
                        "Forget Password?",
                        style: GoogleFonts.poppins( 
                          fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: const Color.fromRGBO(13, 110, 253, 1)
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 26,
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) {
                          return const HomePage();
                        }));
                      },
                      child: Container(
                        height: 56,
                        width: 335,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          color: const Color.fromRGBO(13, 110, 253, 1)
                        ),
                        child: Center(
                          child: Text(
                            "Sign In",
                            style: GoogleFonts.poppins( 
                            fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: const Color.fromRGBO(255, 255, 255, 1)
                          ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 26,
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) {
                          return const SignupPage();
                        }));
                      },
                      child: Text.rich(
                        TextSpan(children: [
                          TextSpan(
                            text: "Don’t have an account?",
                            style: GoogleFonts.poppins( 
                            fontSize: 16,
                                fontWeight: FontWeight.w400,
                                color: const Color.fromRGBO(112, 123, 129, 1)
                          ),
                          ),
                          TextSpan(
                            text: " Sign up",
                            style: GoogleFonts.poppins( 
                            fontSize: 16,
                                fontWeight: FontWeight.w400,
                                color: const Color.fromRGBO(13,110,253, 1)
                          ),
                          ),
                        ])
                      ),
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    Text(
                      "Or connect",
                      style: GoogleFonts.poppins( 
                          fontSize: 16,
                              fontWeight: FontWeight.w400,
                              color: const Color.fromRGBO(112, 123, 129, 1)
                        ),
                    ),
                    const SizedBox(
                      height: 100,
                    ),
                    Image.asset("assets/images/loginwith.png")

                  ],
                ))
          ],
        ),
      ),
    );
  }
}
