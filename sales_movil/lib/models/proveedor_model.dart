class Proveedor {
  final int? localId;
  final String? id;
  final String nombre;
  final String ruc;
  final String telefono;
  final bool? isActive;
  final String estado;

  Proveedor({
    this.localId,
    this.id,
    required this.nombre,
    required this.ruc,
    required this.telefono,
    this.isActive,
    this.estado = 'sincronizado',
  });

  factory Proveedor.fromJson(Map<String, dynamic> json) {
    return Proveedor(
      id: json['id']?.toString(),
      nombre: json['nombre'] ?? '',
      ruc: json['ruc'] ?? '',
      telefono: json['telefono'] ?? '',
      isActive: json['isActive'],
      estado: 'sincronizado',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nombre': nombre,
      'ruc': ruc,
      'telefono': telefono,
    };
  }

  Map<String, dynamic> toMap() {
    return {
      'localId': localId,
      'id': id,
      'nombre': nombre,
      'ruc': ruc,
      'telefono': telefono,
      'isActive': isActive == true ? 1 : 0,
      'estado': estado,
    };
  }

  factory Proveedor.fromMap(Map<String, dynamic> map) {
    return Proveedor(
      localId: map['localId'],
      id: map['id'],
      nombre: map['nombre'],
      ruc: map['ruc'],
      telefono: map['telefono'],
      isActive: map['isActive'] == 1,
      estado: map['estado'],
    );
  }

  Proveedor copyWith({
    int? localId,
    String? id,
    String? nombre,
    String? ruc,
    String? telefono,
    bool? isActive,
    String? estado,
  }) {
    return Proveedor(
      localId: localId ?? this.localId,
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      ruc: ruc ?? this.ruc,
      telefono: telefono ?? this.telefono,
      isActive: isActive ?? this.isActive,
      estado: estado ?? this.estado,
    );
  }
}