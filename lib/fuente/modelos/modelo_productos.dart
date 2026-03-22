class Producto {
  String? mIdx;
  String? mNombreProducto;
  String? mDescripcion;
  double? mPrecio;
  String? mImg;
  DateTime? mFechaCracion;
  DateTime? mFechaActualizacion;

  Producto({
    this.mIdx,
    this.mNombreProducto,
    this.mDescripcion,
    this.mPrecio,
    this.mImg,
    this.mFechaCracion,
    this.mFechaActualizacion,
  });

  Producto.fromJsonMap(Map<String, dynamic> json) {
    mIdx = json['idx'];
    mNombreProducto = json['nombre_producto'];
    mDescripcion = json['descripcion'];
    mPrecio = json['precio'];
    mImg = json['img'];
    mFechaCracion = json['fecha_creacion'] == null
        ? null
        : DateTime.parse(json['fecha_creacion']);
    mFechaActualizacion = json['fecha_actualizacion'] == null
        ? null
        : DateTime.parse(json['fecha_actualizacion']);
  }

  Map<String, dynamic> toMap() {
    return {
      'idx': mIdx,
      'nombre_producto': mNombreProducto,
      'descripcion': mDescripcion,
      'precio': mPrecio,
      'img': mImg,
      'fecha_creacion': mFechaCracion?.toIso8601String(),
      'fecha_actualizacion': mFechaActualizacion?.toIso8601String(),
    };
  }
}