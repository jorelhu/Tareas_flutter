import 'package:floreria_app/core/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../fuente/manejadores/sqlite_manejador.dart';
import '../fuente/modelos/modelo_productos.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class PantallaAdicion extends StatefulWidget {
  final Producto? producto;
  const PantallaAdicion({super.key, this.producto});

  @override
  State<PantallaAdicion> createState() => _PantallaAdicionState();
}

class _PantallaAdicionState extends State<PantallaAdicion> {
  final _formKey = GlobalKey<FormState>();
  File? imagenSeleccionada;
  final ImagePicker picker = ImagePicker();
  late TextEditingController mNombreProductoController;
  late TextEditingController mDescripcionController;
  late TextEditingController mPrecioController;

  final SqliteManejador db = SqliteManejador();

  @override
  void initState() {
    super.initState();

    mNombreProductoController = TextEditingController();
    mDescripcionController = TextEditingController();
    mPrecioController = TextEditingController();
    if (widget.producto != null) {
      mNombreProductoController.text = widget.producto!.mNombreProducto ?? "";

      mDescripcionController.text = widget.producto!.mDescripcion ?? "";

      mPrecioController.text = widget.producto!.mPrecio.toString();

      if (widget.producto!.mImg != null && widget.producto!.mImg!.isNotEmpty) {
        imagenSeleccionada = File(widget.producto!.mImg!);
      }
    }
  }

  @override
  void dispose() {
    mNombreProductoController.dispose();
    mDescripcionController.dispose();
    mPrecioController.dispose();

    super.dispose();
  }

  void guardarProducto() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final producto = Producto(
      mIdx: widget.producto?.mIdx ?? const Uuid().v4(),
      mNombreProducto: mNombreProductoController.text,
      mDescripcion: mDescripcionController.text,
      mPrecio: double.parse(mPrecioController.text),
      mImg: imagenSeleccionada?.path ?? widget.producto?.mImg,
      mFechaCracion: widget.producto?.mFechaCracion ?? DateTime.now(),
      mFechaActualizacion: DateTime.now(),
    );

    if (widget.producto == null) {
      await db.insertarProducto(producto);
    } else {
      await db.actualizarProducto(producto);
    }

    Navigator.pop(context, true);
  }

  void seleccionarImagen() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.photo_camera),
                title: const Text("Tomar foto"),
                onTap: () async {
                  Navigator.pop(context);

                  final XFile? foto = await picker.pickImage(
                    source: ImageSource.camera,
                    imageQuality: 80,
                  );

                  if (foto != null) {
                    setState(() {
                      imagenSeleccionada = File(foto.path);
                    });
                  }
                },
              ),

              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text("Elegir de galería"),
                onTap: () async {
                  Navigator.pop(context);

                  final XFile? imagen = await picker.pickImage(
                    source: ImageSource.gallery,
                    imageQuality: 80,
                  );

                  if (imagen != null) {
                    setState(() {
                      imagenSeleccionada = File(imagen.path);
                    });
                  }
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.producto == null ? "Nuevo Producto" : "Editar Producto",
        ),
        backgroundColor: AppColors.background,
      ),
      backgroundColor: AppColors.background,
      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: mNombreProductoController,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: AppColors.primary,
                  labelText: "Nombre del producto",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                    borderSide: BorderSide.none,
                  ),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Ingrese el nombre del producto";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: mDescripcionController,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: AppColors.primary,
                  labelText: "Descripción",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                    borderSide: BorderSide.none,
                  ),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Ingrese una descripción";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: mPrecioController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: AppColors.primary,
                  labelText: "Precio",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                    borderSide: BorderSide.none,
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Ingrese el precio";
                  }

                  final precio = double.tryParse(value);

                  if (precio == null) {
                    return "Ingrese un número válido";
                  }

                  if (precio <= 0) {
                    return "El precio debe ser mayor a 0";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 30),

              const SizedBox(height: 15),
              Column(
                children: [
                  imagenSeleccionada != null
                      ? Image.file(imagenSeleccionada!, height: 150)
                      : const Text("No hay imagen seleccionada"),

                  const SizedBox(height: 10),

                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.secondary,
                      foregroundColor: AppColors.textPrimary,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    onPressed: seleccionarImagen,
                    icon: const Icon(Icons.image),
                    label: const Text("Agregar imagen"),
                  ),
                ],
              ),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.secondary,
                      foregroundColor: AppColors.textPrimary,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                  onPressed: guardarProducto,
                  child: const Text("Guardar Producto"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
