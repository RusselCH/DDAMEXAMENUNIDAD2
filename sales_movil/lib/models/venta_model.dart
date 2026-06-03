class ClienteVenta {
  final String id;
  final String firstName;
  final String lastName;
  final String email;
  final String phone;

  ClienteVenta({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
  });

  String get nombreCompleto {
    final nombre = '$firstName $lastName'.trim();
    return nombre.isEmpty ? 'Sin nombre' : nombre;
  }

  factory ClienteVenta.fromJson(Map<String, dynamic> json) {
    return ClienteVenta(
      id: json['id']?.toString() ?? '',
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
    );
  }
}

class ProductoVenta {
  final String id;
  final String name;
  final String code;
  final double price;
  final int stock;

  ProductoVenta({
    required this.id,
    required this.name,
    required this.code,
    required this.price,
    required this.stock,
  });

  factory ProductoVenta.fromJson(Map<String, dynamic> json) {
    return ProductoVenta(
      id: json['id']?.toString() ?? '',
      name: json['name'] ?? '',
      code: json['code'] ?? '',
      price: double.tryParse(json['price'].toString()) ?? 0.0,
      stock: int.tryParse(json['stock'].toString()) ?? 0,
    );
  }
}

class VentaCliente {
  final String id;
  final String firstName;
  final String lastName;

  VentaCliente({
    required this.id,
    required this.firstName,
    required this.lastName,
  });

  String get nombreCompleto {
    final nombre = '$firstName $lastName'.trim();
    return nombre.isEmpty ? 'Sin cliente' : nombre;
  }

  factory VentaCliente.fromJson(Map<String, dynamic> json) {
    return VentaCliente(
      id: json['id']?.toString() ?? '',
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'] ?? '',
    );
  }
}

class VentaProducto {
  final String id;
  final String name;
  final String code;

  VentaProducto({
    required this.id,
    required this.name,
    required this.code,
  });

  factory VentaProducto.fromJson(Map<String, dynamic> json) {
    return VentaProducto(
      id: json['id']?.toString() ?? '',
      name: json['name'] ?? '',
      code: json['code'] ?? '',
    );
  }
}

class VentaLinea {
  final String id;
  final int quantity;
  final double unitPrice;
  final double subTotal;
  final VentaProducto product;

  VentaLinea({
    required this.id,
    required this.quantity,
    required this.unitPrice,
    required this.subTotal,
    required this.product,
  });

  factory VentaLinea.fromJson(Map<String, dynamic> json) {
    return VentaLinea(
      id: json['id']?.toString() ?? '',
      quantity: int.tryParse(json['quantity'].toString()) ?? 0,
      unitPrice: double.tryParse(json['unitPrice'].toString()) ?? 0.0,
      subTotal: double.tryParse(json['subTotal'].toString()) ?? 0.0,
      product: VentaProducto.fromJson(json['product'] ?? {}),
    );
  }
}

class Venta {
  final String id;
  final String saleDate;
  final double total;
  final VentaCliente client;
  final List<VentaLinea> lines;

  Venta({
    required this.id,
    required this.saleDate,
    required this.total,
    required this.client,
    required this.lines,
  });

  String get productoNombre {
    if (lines.isEmpty) return 'Sin producto';
    return lines.first.product.name;
  }

  factory Venta.fromJson(Map<String, dynamic> json) {
    final List lineas = json['lines'] ?? [];

    return Venta(
      id: json['id']?.toString() ?? '',
      saleDate: json['saleDate']?.toString() ?? '',
      total: double.tryParse(json['total'].toString()) ?? 0.0,
      client: VentaCliente.fromJson(json['client'] ?? {}),
      lines: lineas.map((item) => VentaLinea.fromJson(item)).toList(),
    );
  }
}