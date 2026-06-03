import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/proveedor_model.dart';
import '../../providers/proveedor_provider.dart';

class ProveedorFormScreen extends StatefulWidget {
  final Proveedor? proveedor;

  const ProveedorFormScreen({
    super.key,
    this.proveedor,
  });

  @override
  State<ProveedorFormScreen> createState() => _ProveedorFormScreenState();
}

class _ProveedorFormScreenState extends State<ProveedorFormScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nombreController = TextEditingController();
  final _rucController = TextEditingController();
  final _telefonoController = TextEditingController();

  bool _guardando = false;

  @override
  void initState() {
    super.initState();

    if (widget.proveedor != null) {
      _nombreController.text = widget.proveedor!.nombre;
      _rucController.text = widget.proveedor!.ruc;
      _telefonoController.text = widget.proveedor!.telefono;
    }
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _rucController.dispose();
    _telefonoController.dispose();
    super.dispose();
  }

  Future<void> _guardar() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _guardando = true;
    });

    final proveedor = Proveedor(
      id: widget.proveedor?.id,
      nombre: _nombreController.text.trim(),
      ruc: _rucController.text.trim(),
      telefono: _telefonoController.text.trim(),
    );

    try {
      if (widget.proveedor == null) {
        await context.read<ProveedorProvider>().crearProveedor(proveedor);
      } else {
        await context.read<ProveedorProvider>().actualizarProveedor(proveedor);
      }

      if (mounted) {
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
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
    final editando = widget.proveedor != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(editando ? 'Editar proveedor' : 'Nuevo proveedor'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nombreController,
                decoration: const InputDecoration(
                  labelText: 'Nombre',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Ingrese el nombre';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _rucController,
                decoration: const InputDecoration(
                  labelText: 'RUC',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Ingrese el RUC';
                  }
                  if (value.trim().length != 11) {
                    return 'El RUC debe tener 11 dígitos';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _telefonoController,
                decoration: const InputDecoration(
                  labelText: 'Teléfono',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.phone,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Ingrese el teléfono';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _guardando ? null : _guardar,
                  icon: const Icon(Icons.save),
                  label: Text(_guardando ? 'Guardando...' : 'Guardar'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}