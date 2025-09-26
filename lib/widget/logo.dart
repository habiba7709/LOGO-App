import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:flutter_application_1/app_color.dart';
class Logo extends StatelessWidget {
  const Logo({super.key});

  @override
  Widget build(BuildContext context) {
    return            ShaderMask(shaderCallback: (bounds) =>LinearGradient(colors: [
Appcolors.primary,
Appcolors.secondary,
            ],
              
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            
            ).createShader(Rect.fromLTWH(0, 0, bounds.height, bounds.height))
              
            ,
              child:  Text("LOGO", style: TextStyle(
            fontSize: 85,
            fontWeight: FontWeight.w500,
            fontFamily: 'prime',
            color: Colors.white
              ),),);}
        
}