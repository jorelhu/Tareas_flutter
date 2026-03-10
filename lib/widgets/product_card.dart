import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProductCard extends StatelessWidget {
  final String title;
  final String description;
  final String price;
  final Color cardColor;
  final Color textColor;
  final String img;
  const ProductCard({super.key, required this.title, required this.description, required this.price, required this.cardColor, required this.textColor, required this.img});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [

          Image.asset(img, width: 100, height: 100,),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  title,
                  style: GoogleFonts.roboto(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),

                Text(
                  description,
                  style: GoogleFonts.roboto(
                    color: textColor,
                  ),
                ),
              ],
            ),
          ),

          Text(
            price,
            style: GoogleFonts.roboto(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
          ),
        ],
      ),
    );
  }
}