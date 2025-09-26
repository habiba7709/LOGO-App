import 'package:flutter/material.dart';
import 'package:flutter_application_1/app_color.dart';
import 'package:flutter_application_1/signup.dart';
import 'package:flutter_application_1/widget/custom_text_button.dart';
import 'package:flutter_application_1/widget/logo.dart';
import 'package:flutter_application_1/widget/textfield.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController email = TextEditingController();
    TextEditingController Passowrd = TextEditingController();
    return Scaffold(
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(height: 160),
                Center(child: Logo()),
                Text(
                  "Welcome back !",
                  style: GoogleFonts.inter(
                    fontWeight: FontWeight.bold,
                    fontSize: 24,
                  ),
                ),
                SizedBox(height: 13),
                Text(
                  "Log in to existing LOGO account",
                  style: GoogleFonts.inter(
                    fontWeight: FontWeight.normal,
                    fontSize: 14,
                    color: Colors.grey.shade400,
                  ),
                ),
                SizedBox(height: 50),

                CustomTextField(
                  controller: email,
                  hint: "username",
                  icon: Icons.person_outline_outlined,
                ),
                SizedBox(height: 20),
                CustomTextField(
                  controller: Passowrd,
                  hint: "Passowrd",
                  icon: Icons.password_outlined,
                ),
                SizedBox(height: 50),
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    "forget password",
                    style: GoogleFonts.inter(
                      fontWeight: FontWeight.normal,
                      fontSize: 14,
                    ),
                  ),
                ),
                SizedBox(height: 70),
                Container(
                  width: 199,
                  height: 53,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    gradient: LinearGradient(
                      colors: [Appcolors.primary, Colors.black],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),

                  child: Center(
                    child: Text(
                      "LoGIN ",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Don’t have an account?"),
                    CustomTextButton(
                      text: 'Sign Up',
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => Signup()),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
          Positioned(
            top: 0,
            right: 50,
            //left: 150,
            child: SvgPicture.asset("assets/images/rrrrrrrrrr.svg"),
          ),
          Positioned(
            //left: 100,
            right: 150,

            child: SvgPicture.asset("assets/images/gggj.svg"),
          ),
        ],
      ),
    );
  }
}

