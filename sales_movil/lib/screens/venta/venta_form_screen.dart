import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/venta_model.dart';
import '../../providers/venta_provider.dart';

class VentaFormScreen extends StatefulWidget {
  const VentaFormScreen({super.key});

  @override
  State<VentaFormScreen> createState() => _VentaFormScreenState();
}

class _VentaFormScreenState extends State<VentaFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _cantidadController = TextEditingController(text: '1');

  String? _clienteId;
  String? _productoId;
  bool _guardando = false;

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<VentaProvider>().cargarDatosFormulario();
    });
  }

  @override
  void dispose() {
    _cantidadController.dispose();
    super.dispose();
  }

  ProductoVenta? _productoSeleccionado(List<ProductoVenta> productos) {
    for (final producto in productos) {
      if (producto.id == _productoId) {
        return producto;
      }
    }

    return null;
  }

  double _totalEstimado(List<ProductoVenta> productos) {
    final producto = _productoSeleccionado(productos);
    final cantidad = int.tryParse(_cantidadController.text) ?? 1;

    if (producto == null) return 0.0;

    return producto.price * cantidad;
  }

  Future<void> _guardar() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_clienteId == null || _productoId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Seleccione cliente y producto'),
        ),
      );
      return;
    }

    setState(() {
      _guardando = true;
    });

    try {
      await context.read<VentaProvider>().crearVenta(
        clientId: _clienteId!,
        productId: _productoId!,
        quantity: int.parse(_cantidadController.text),
      );

      if (mounted) {
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: $e'),
          ),
        );
      }
    }

    if (mounted) {
      setState(() {
        _guardando = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<VentaProvider>();
    final total = _totalEstimado(provider.productos);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Nueva venta'),
      ),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : provider.error != null
          ? Center(child: Text(provider.error!))
          : Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              DropdownButtonFormField<String>(
                value: _clienteId,
                decoration: const InputDecoration(
                  labelText: 'Cliente',
                  border: OutlineInputBorder(),
                ),
                items: provider.clientes.map((cliente) {
                  return DropdownMenuItem<String>(
                    value: cliente.id,
                    child: Text(cliente.nombreCompleto),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _clienteId = value;
                  });
                },
                validator: (value) {
                  if (value == null) {
                    return 'Seleccione un cliente';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: _productoId,
                decoration: const InputDecoration(
                  labelText: 'Producto',
                  border: OutlineInputBorder(),
                ),
                items: provider.productos.map((producto) {
                  return DropdownMenuItem<String>(
                    value: producto.id,
                    child: Text(
                      '${producto.name} - S/ ${producto.price.toStringAsFixed(2)}',
                    ),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _productoId = value;
                  });
                },
                validator: (value) {
                  if (value == null) {
                    return 'Seleccione un producto';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _cantidadController,
                decoration: const InputDecoration(
                  labelText: 'Cantidad',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  setState(() {});
                },
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Ingrese la cantidad';
                  }

                  final cantidad = int.tryParse(value);

                  if (cantidad == null || cantidad < 1) {
                    return 'La cantidad debe ser mayor a 0';
                  }

                  return null;
                },
              ),
              const SizedBox(height: 16),
              Card(
                child: ListTile(
                  title: const Text('Total estimado'),
                  trailing: Text(
                    'S/ ${total.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _guardando ? null : _guardar,
                  icon: const Icon(Icons.save),
                  label: Text(
                    _guardando ? 'Guardando...' : 'Guardar venta',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}