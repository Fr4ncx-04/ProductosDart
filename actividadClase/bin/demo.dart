import 'dart:io';

void main() {
  Map<String, Map<String, dynamic>> productos = {};

  // Inserción de productos
  int contador = 0;
  while (contador < 3) {
    print("\nRegistro de producto ${contador + 1}");
    stdout.write("Nombre del producto: ");
    String? nombre = stdin.readLineSync();

    stdout.write("Existencia: ");
    int existencia = int.parse(stdin.readLineSync()!);

    stdout.write("Precio: ");
    double precio = double.parse(stdin.readLineSync()!);

    productos[nombre ?? "Producto $contador"] = {
      "existencia": existencia,
      "precio": precio,
    };

    print("Producto agregado exitosamente.");
    contador++;
  }

  print("\n=== Inventario guardado ===");

  //CICLO FOR para mostrar datos de cada producto
  var claves = productos.keys.toList();
  for (int i = 0; i < claves.length; i++) {
    var nombre = claves[i];
    var datos = productos[nombre]!;
    print("Producto: $nombre, Existencia: ${datos['existencia']}, Precio: \$${datos['precio']}");
  }

  //CICLO WHILE para calcular promedio de precios
  int index = 0;
  double sumaPrecios = 0;
  while (index < claves.length) {
    sumaPrecios += productos[claves[index]]!['precio'];
    index++;
  }
  double promedio = (claves.isNotEmpty) ? sumaPrecios / claves.length : 0;
  print("\nPromedio de precios: \$${promedio.toStringAsFixed(2)}");

  //CICLO FOR-IN para encontrar el producto más caro
  String productoMasCaro = "";
  double precioMax = 0;

  for (var nombre in productos.keys) {
    double precio = productos[nombre]!['precio'];
    if (precio > precioMax) {
      precioMax = precio;
      productoMasCaro = nombre;
    }
  }

  print("\nProducto más caro: $productoMasCaro con precio de \$${precioMax}");
}



