import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sales/models/category.dart';
import 'package:sales/models/product.dart';
import 'package:sales/providers/category_provider.dart';
import 'package:sales/providers/product_provider.dart';

class ProductFormScreen extends StatefulWidget {
  final Product? product;

  const ProductFormScreen({super.key, this.product});

  @override
  State<ProductFormScreen> createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends State<ProductFormScreen> {
  final TextEditingController controllerName = TextEditingController();
  final TextEditingController controllerDescription = TextEditingController();
  final TextEditingController controllerPrice = TextEditingController();

  dynamic selectedCategoryId;

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<CategoryProvider>().loadAll();
    });

    final product = widget.product;

    if (product != null) {
      controllerName.text = product.name;
      controllerDescription.text = product.description;
      controllerPrice.text = product.price.toString();
      selectedCategoryId = product.category.id;
    }
  }

  @override
  void dispose() {
    controllerName.dispose();
    controllerDescription.dispose();
    controllerPrice.dispose();
    super.dispose();
  }

  Category? _buscarCategoriaSeleccionada(List<Category> categories) {
    if (selectedCategoryId == null) {
      return null;
    }

    for (final category in categories) {
      if (category.id == selectedCategoryId) {
        return category;
      }
    }

    return null;
  }

  Future<void> _guardar(BuildContext context, List<Category> categories) async {
    final category = _buscarCategoriaSeleccionada(categories);

    if (category == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Seleccione una categoría')),
      );
      return;
    }

    if (controllerName.text.trim().isEmpty ||
        controllerPrice.text.trim().isEmpty ||
        controllerDescription.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Complete todos los campos')),
      );
      return;
    }

    final price = double.tryParse(controllerPrice.text.trim());

    if (price == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Ingrese un precio válido')),
      );
      return;
    }

    if (widget.product == null) {
      await context.read<ProductProvider>().save(
        Product(
          0,
          controllerName.text.trim(),
          price,
          controllerDescription.text.trim(),
          category,
        ),
      );
    } else {
      await context.read<ProductProvider>().edit(
        widget.product!.id,
        Product(
          widget.product!.id,
          controllerName.text.trim(),
          price,
          controllerDescription.text.trim(),
          category,
        ),
      );
    }

    if (context.mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final categoryProvider = context.watch<CategoryProvider>();
    final categories = categoryProvider.categories;

    final existeCategoria = categories.any(
          (category) => category.id == selectedCategoryId,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.product == null ? 'Nuevo producto' : 'Editar producto'),
        backgroundColor: Colors.orange,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [
            if (categoryProvider.isLoading)
              const CircularProgressIndicator()
            else if (categories.isEmpty)
              const Text('No hay categorías disponibles')
            else
              DropdownButtonFormField<dynamic>(
                value: existeCategoria ? selectedCategoryId : null,
                decoration: const InputDecoration(
                  labelText: 'Categoría',
                  border: OutlineInputBorder(),
                ),
                items: categories.map((cat) {
                  return DropdownMenuItem<dynamic>(
                    value: cat.id,
                    child: Text(cat.name),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedCategoryId = value;
                  });
                },
              ),
            const SizedBox(height: 10),
            TextField(
              controller: controllerName,
              decoration: const InputDecoration(
                labelText: 'Nombre',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: controllerPrice,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Precio',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: controllerDescription,
              decoration: const InputDecoration(
                labelText: 'Descripción',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: categories.isEmpty
                  ? null
                  : () async {
                await _guardar(context, categories);
              },
              child: Text(widget.product == null ? 'Crear' : 'Editar'),
            ),
          ],
        ),
      ),
    );
  }
}