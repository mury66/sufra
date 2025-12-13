import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomText extends StatelessWidget {
  final String text;
  final Color color;
  final FontWeight fontWeight;
  final double size;
  const CustomText({super.key, required this.text, this.color = Colors.white, this.fontWeight = FontWeight.bold, this.size = 16});

  @override
  Widget build(BuildContext context) {
    return Text(
      maxLines: 1,
        overflow: TextOverflow.ellipsis,
        text ,style: GoogleFonts.reemKufi(
        fontSize: size,
        color: color,
        fontWeight: fontWeight
    ));
  }
}
