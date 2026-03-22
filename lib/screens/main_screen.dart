import 'package:floreria_app/core/app_colors.dart';
import 'package:floreria_app/fuente/manejadores/sqlite_manejador.dart';
import 'package:floreria_app/fuente/modelos/modelo_productos.dart';
import 'package:floreria_app/screens/pantalla_adicion.dart';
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
  SqliteManejador db = SqliteManejador();

  //obtenerProductos()async{
  //var bd=await mSqliteManejador.getDb();
  //var mResultado=await bd.query('productos');
  //mProductos = Productos.fromJsonList(mResultado);
  //}
  late Future<List<Producto>> productosFuture;

  @override
  void initState() {
    super.initState();
    productosFuture = db.obtenerProductos();
  }

  void cargarProductos() {
    setState(() {
      productosFuture = db.obtenerProductos();
    });
  }

  void mostrarDialogoEliminar(Producto producto) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Eliminar producto"),
          content: Text("¿Deseas eliminar ${producto.mNombreProducto}?"),

          actions: [
            TextButton(
              child: const Text("Cancelar"),
              onPressed: () {
                Navigator.pop(context);
              },
            ),

            TextButton(
              child: const Text("Eliminar"),
              onPressed: () async {
                await db.eliminarProducto(producto.mIdx!);

                Navigator.pop(context);

                cargarProductos();
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    Color background = isDarkMode ? Colors.black : AppColors.background;
    Color textColor = isDarkMode ? Colors.white : AppColors.textPrimary;
    Color cardColor = isDarkMode ? Colors.grey.shade900 : AppColors.primary;

    return Scaffold(
      backgroundColor: background,

      appBar: AppBar(
        title: Text("Floreria", style: TextStyle(color: textColor)),
        backgroundColor: isDarkMode
            ? Colors.grey.shade900
            : AppColors.backgroundSecondary,
        iconTheme: IconThemeData(
          color: isDarkMode ? Colors.white : Colors.black,
        ),
        actions: [
          IconButton(
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => PantallaAdicion()),
              );
              cargarProductos();
            },
            icon: Icon(Icons.add),
          ),
        ],
      ),

      body: FutureBuilder<List<Producto>>(
        future: productosFuture,

        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No hay productos registrados"));
          }

          final productos = snapshot.data!;

          return ListView.builder(
            padding: const EdgeInsets.all(20),
            itemCount: productos.length,

            itemBuilder: (context, index) {
              final producto = productos[index];

              return Column(
                children: [
                  ProductCard(
                    producto: producto,
                    title: producto.mNombreProducto ?? "",
                    description: producto.mDescripcion ?? "",
                    price: producto.mPrecio ?? 0,
                    cardColor: cardColor,
                    textColor: textColor,
                    img: producto.mImg ?? "",

                    onEdit: () async {
                      final resultado = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => PantallaAdicion(producto: producto),
                        ),
                      );

                      if (resultado == true) {
                        cargarProductos();
                      }
                    },

                    onDelete: () {
                      mostrarDialogoEliminar(producto);
                    },
                  ),

                  const SizedBox(height: 15),
                ],
              );
            },
          );
        },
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
                style: TextStyle(color: textColor, fontSize: 24),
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
              title: Text("Modo noche", style: TextStyle(color: textColor)),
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
