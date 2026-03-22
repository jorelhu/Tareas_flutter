import 'dart:async';

import 'package:floreria_app/fuente/modelos/modelo_productos.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite/sqlite_api.dart';

class SqliteManejador {
  Future<Database> getDb() async {
    String basededatosRuta = await getDatabasesPath();
    String ruta = join(basededatosRuta, 'floreria.db');

    return await openDatabase(ruta, version: 1, onCreate: _onCreate);
  }

  void _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE productos(
        idx TEXT PRIMARY KEY,
        nombre_producto TEXT,
        descripcion TEXT,
        precio REAL NOT NULL,
        img TEXT,
        fecha_creacion TEXT,
        fecha_actualizacion TEXT
      )
    ''');
  }

  Future<int> insertarProducto(Producto producto) async {
    final db = await getDb();

    return await db.insert(
      'productos',
      producto.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Producto>> obtenerProductos() async {
    final db = await getDb();

    final List<Map<String, dynamic>> maps = await db.query('productos');

    return List.generate(maps.length, (i) {
      return Producto.fromJsonMap(maps[i]);
    });
  }

  Future<int> actualizarProducto(Producto producto) async {
    final db = await getDb();

    return await db.update(
      'productos',
      producto.toMap(),
      where: 'idx = ?',
      whereArgs: [producto.mIdx],
    );
  }

  Future<int> eliminarProducto(String id) async {
    final db = await getDb();

    return await db.delete('productos', where: 'idx = ?', whereArgs: [id]);
  }
}
