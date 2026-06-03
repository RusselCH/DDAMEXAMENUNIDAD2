import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/venta_provider.dart';
import 'venta_form_screen.dart';

class VentaListScreen extends StatefulWidget {
  const VentaListScreen({super.key});

  @override
  State<VentaListScreen> createState() => _VentaListScreenState();
}

class _VentaListScreenState extends State<VentaListScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<VentaProvider>().cargarVentas();
    });
  }

  String _fecha(String fecha) {
    if (fecha.isEmpty) return 'Sin fecha';

    final partes = fecha.split('T');
    if (partes.length >= 2) {
      return '${partes[0]} ${partes[1].substring(0, 5)}';
    }

    return fecha;
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<VentaProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ventas'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: provider.isLoading
                ? null
                : () {
              context.read<VentaProvider>().cargarVentas();
            },
          ),
        ],
      ),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : provider.error != null
          ? Center(child: Text(provider.error!))
          : provider.ventas.isEmpty
          ? const Center(child: Text('No hay ventas'))
          : ListView.builder(
        itemCount: provider.ventas.length,
        itemBuilder: (context, index) {
          final venta = provider.ventas[index];

          return Card(
            margin: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 6,
            ),
            child: ListTile(
              title: Text(
                'Cliente: ${venta.client.nombreCompleto}',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                'Fecha: ${_fecha(venta.saleDate)}\n'
                    'Producto: ${venta.productoNombre}\n'
                    'Total: S/ ${venta.total.toStringAsFixed(2)}',
              ),
              isThreeLine: true,
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const VentaFormScreen(),
            ),
          );

          if (mounted) {
            context.read<VentaProvider>().cargarVentas();
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}