import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'login.dart';
import 'widget/logo.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // بعد 3 ثواني يروح على صفحة Login
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (c) => const Login()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const SizedBox(height: 115),
                const Logo(), // اللوجو
                const SizedBox(height: 20),
                    Image.asset(
                  "assets/images/bbbb.jpg",
                  width: 400,
                ),
                const SizedBox(height: 20),
                Text(
                  "Lorem Ipsum",
                  style: GoogleFonts.inter(
                    fontWeight: FontWeight.bold,
                    fontSize: 24,
                  ),
                ),
                Text(
                  "Lorem Ipsum is a dummy text\n     used as placeholder",
                  style: GoogleFonts.inter(
                    fontWeight: FontWeight.w500,
                    fontSize: 15,
                    color: Colors.grey.shade400,
                  ),
                ),
              ],
            ),
          ),

          // الزخارف بالـ SVG
          Positioned(
            top: 0,
            bottom: 580,
            left: 60,
            child: SvgPicture.asset("assets/images/Vector (1).svg"),
          ),
          Positioned(
            top: 0,
            bottom: 280,
            left: 34,
            child: SvgPicture.asset("assets/images/Group.svg"),
          ),
          Positioned(
            top: 0,
            bottom: 640,
            left: 110,
            child: SvgPicture.asset("assets/images/Vector (1).svg"),
          ),
          Positioned(
            top: 0,
            bottom: 310,
            left: 83,
            child: SvgPicture.asset("assets/images/Group.svg"),
          ),
        ],
      ),
    );
  }
}
