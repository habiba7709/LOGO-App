import 'package:flutter/material.dart';
import 'package:flutter_application_1/app_color.dart';
import 'package:flutter_application_1/widget/custom_text_button.dart';
import 'package:flutter_application_1/widget/textfield.dart';
import 'package:google_fonts/google_fonts.dart';

class Signup extends StatelessWidget {
  const Signup({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController email = TextEditingController();
    TextEditingController Passowrd = TextEditingController();
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //SizedBox(height: 50),
            Text(
              "Let’s Get Started!",
              style: GoogleFonts.inter(
                fontWeight: FontWeight.bold,
                fontSize: 24,
              ),
            ),
            SizedBox(height: 13),
            Text(
              "Create an account on MNZL to get all features",
              style: GoogleFonts.inter(
                fontWeight: FontWeight.normal,
                fontSize: 14,
                color: Colors.grey.shade400,
              ),
            ),

            SizedBox(height: 30),
            CustomTextField(
              controller: email,
              hint: "firstname",
              icon: Icons.person_outline_outlined,
            ),
            SizedBox(height: 30),
            CustomTextField(
              controller: email,
              hint: "lastname",
              icon: Icons.person_outline_outlined,
            ),
            SizedBox(height: 30),
            CustomTextField(
              controller: email,
              hint: "UserName",
              icon: Icons.person_outline_outlined,
            ),
            SizedBox(height: 30),
            CustomTextField(
              controller: email,
              hint: "email",
              icon: Icons.email_outlined,
            ),
            SizedBox(height: 30),
            CustomTextField(
              controller: email,
              hint: "password",
              icon: Icons.password_outlined,
            ),
            SizedBox(height: 30),
            CustomTextField(
              controller: email,
              hint: "confirm your password",
              icon: Icons.password_outlined,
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
                  "Create ",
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
                Text("Already have an account? "),
                CustomTextButton(
                  text: 'Login',
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
