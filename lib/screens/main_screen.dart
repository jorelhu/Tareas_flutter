import 'package:floreria_app/core/app_colors.dart';
import 'package:floreria_app/widgets/product_card.dart';
import 'package:flutter/material.dart';

class MainScreen extends StatefulWidget {
  final String name;

  const MainScreen({super.key, required this.name});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {

  bool isDarkMode = false;

  @override
  Widget build(BuildContext context) {

    Color background = isDarkMode ? Colors.black : AppColors.background;
    Color textColor = isDarkMode ? Colors.white : AppColors.textPrimary;
    Color cardColor = isDarkMode ? Colors.grey.shade900 : AppColors.primary;

    return Scaffold(
      backgroundColor: background,

      appBar: AppBar(
        title:  Text("Olivia Flower Shop", style: TextStyle(color: textColor),),
        backgroundColor: isDarkMode ? Colors.grey.shade900 : AppColors.backgroundSecondary,
        iconTheme: IconThemeData(color: isDarkMode ? Colors.white: Colors.black),
        
      ),

      
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [

          Text(
            "Hola ${widget.name} ",
            style: TextStyle(
              fontSize: 22,
              color: textColor,
              fontWeight: FontWeight.w500,
            ),
          ),

          const SizedBox(height: 20),

          ProductCard(title: "Rosas", description: "Arreglo de rosas", price: "150 Bs",cardColor:  cardColor,textColor:  textColor,img: "assets/images/1.jpg"),

          const SizedBox(height: 15),

          ProductCard(title: "Tulipanes", description: "Arreglo de Tulipanes", price: "120 Bs", cardColor: cardColor,textColor: textColor,img: "assets/images/2.jpg"),

          const SizedBox(height: 15),

          ProductCard(title: "Orquídeas", description: "Arreglo de Orquídeas", price: "200 Bs", cardColor: cardColor,textColor: textColor,img: "assets/images/3.jpg"),
        ],
      ),

      
      drawer: Drawer(
        backgroundColor: background,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [

            DrawerHeader(
              decoration: BoxDecoration(
                color: isDarkMode
                    ? Colors.grey.shade900
                    : AppColors.backgroundSecondary,
              ),
              child: Text(
                'Menú',
                style: TextStyle(
                  color: textColor,
                  fontSize: 24,
                ),
              ),
            ),

            ListTile(
              leading: Icon(Icons.home, color: textColor),
              title: Text('Inicio', style: TextStyle(color: textColor)),
              onTap: () {
                Navigator.pop(context);
              },
            ),

            
            SwitchListTile(
              secondary: Icon(Icons.nightlight, color: textColor),
              title: Text(
                "Modo noche",
                style: TextStyle(color: textColor),
              ),
              value: isDarkMode,
              onChanged: (value) {
                setState(() {
                  isDarkMode = value;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}