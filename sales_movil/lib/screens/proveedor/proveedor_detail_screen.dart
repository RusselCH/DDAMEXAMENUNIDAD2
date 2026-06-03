import 'package:flutter/material.dart';
import '../../models/proveedor_model.dart';

class ProveedorDetailScreen extends StatelessWidget {
  final Proveedor proveedor;

  const ProveedorDetailScreen({
    super.key,
    required this.proveedor,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle proveedor'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  proveedor.nombre,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Divider(),
                Text('ID: ${proveedor.id ?? 'Sin ID'}'),
                const SizedBox(height: 8),
                Text('RUC: ${proveedor.ruc}'),
                const SizedBox(height: 8),
                Text('Teléfono: ${proveedor.telefono}'),
                const SizedBox(height: 8),
                Text('Activo: ${proveedor.isActive == true ? 'Sí' : 'No'}'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}