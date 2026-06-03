import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/proveedor_model.dart';
import '../../providers/proveedor_provider.dart';
import 'proveedor_form_screen.dart';
import 'proveedor_detail_screen.dart';

class ProveedorListScreen extends StatefulWidget {
  const ProveedorListScreen({super.key});

  @override
  State<ProveedorListScreen> createState() => _ProveedorListScreenState();
}

class _ProveedorListScreenState extends State<ProveedorListScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<ProveedorProvider>().cargarProveedores();
    });
  }

  Future<void> _confirmarEliminar(Proveedor proveedor) async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Eliminar proveedor'),
          content: const Text('¿Seguro que deseas eliminar este proveedor?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Eliminar'),
            ),
          ],
        );
      },
    );

    if (confirmar == true) {
      await context.read<ProveedorProvider>().eliminarProveedor(proveedor);
    }
  }

  Future<void> _sincronizar() async {
    await context.read<ProveedorProvider>().sincronizarPendientes();

    if (mounted) {
      final error = context.read<ProveedorProvider>().error;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            error == null
                ? 'Sincronización completada'
                : error,
          ),
        ),
      );
    }
  }

  Color _colorEstado(String estado) {
    if (estado == 'pendiente') {
      return Colors.orange;
    }

    return Colors.green;
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProveedorProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Proveedores'),
        actions: [
          IconButton(
            icon: const Icon(Icons.sync),
            onPressed: provider.isLoading ? null : _sincronizar,
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: provider.isLoading
                ? null
                : () {
              context.read<ProveedorProvider>().cargarProveedores();
            },
          ),
        ],
      ),
      body: provider.isLoading
          ? const Center(
        child: CircularProgressIndicator(),
      )
          : Column(
        children: [
          if (provider.error != null)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              color: Colors.orange.shade100,
              child: Text(
                provider.error!,
                style: const TextStyle(
                  color: Colors.black87,
                ),
              ),
            ),
          Expanded(
            child: provider.proveedores.isEmpty
                ? const Center(
              child: Text('No hay proveedores'),
            )
                : ListView.builder(
              itemCount: provider.proveedores.length,
              itemBuilder: (context, index) {
                final proveedor = provider.proveedores[index];

                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  child: ListTile(
                    title: Text(
                      proveedor.nombre,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      'RUC: ${proveedor.ruc}\nTeléfono: ${proveedor.telefono}',
                    ),
                    isThreeLine: true,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ProveedorDetailScreen(
                            proveedor: proveedor,
                          ),
                        ),
                      );
                    },
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Chip(
                          label: Text(
                            proveedor.estado,
                            style: const TextStyle(
                              fontSize: 11,
                              color: Colors.white,
                            ),
                          ),
                          backgroundColor: _colorEstado(
                            proveedor.estado,
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.edit),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    ProveedorFormScreen(
                                      proveedor: proveedor,
                                    ),
                              ),
                            );
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () {
                            _confirmarEliminar(proveedor);
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const ProveedorFormScreen(),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}