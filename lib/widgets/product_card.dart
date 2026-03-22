import 'dart:io';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:floreria_app/fuente/modelos/modelo_productos.dart';

class ProductCard extends StatelessWidget {
  final Producto producto;
  final String title;
  final String description;
  final double price;
  final Color cardColor;
  final Color textColor;
  final String img;

  final VoidCallback onEdit;
  final VoidCallback onDelete;
  const ProductCard({
    super.key,
    required this.producto,
    required this.title,
    required this.description,
    required this.price,
    required this.cardColor,
    required this.textColor,
    required this.img,
    required this.onDelete,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      padding: const EdgeInsets.only(left: 22, top: 8, bottom: 8,right: 16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(32),
      ),
      child: Row(
        children: [
          Image.file(File(img), width: 80, height: 80,fit: BoxFit.cover,),

          const SizedBox(width: 16),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.roboto(
                    color: textColor,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),

                Text(
                  description,
                  style: GoogleFonts.roboto(
                    color: textColor,
                    fontStyle: FontStyle.italic,
                  ),

                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Text(
            "${price.toString().replaceAll(RegExp(r'\.0$'), '')} Bs",
            style: GoogleFonts.roboto(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: onEdit,
          ),

          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: onDelete,
          ),
        ],
      ),
    );
  }
}
