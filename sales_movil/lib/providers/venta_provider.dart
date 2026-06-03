import 'package:flutter/material.dart';
import '../models/venta_model.dart';
import '../services/venta_service.dart';

class VentaProvider extends ChangeNotifier {
  final VentaService _service = VentaService();

  List<Venta> ventas = [];
  List<ClienteVenta> clientes = [];
  List<ProductoVenta> productos = [];

  bool isLoading = false;
  String? error;

  Future<void> cargarVentas() async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      ventas = await _service.getVentas();
    } catch (e) {
      error = e.toString();
    }

    isLoading = false;
    notifyListeners();
  }

  Future<void> cargarDatosFormulario() async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      clientes = await _service.getClientes();
      productos = await _service.getProductos();
    } catch (e) {
      error = e.toString();
    }

    isLoading = false;
    notifyListeners();
  }

  Future<void> crearVenta({
    required String clientId,
    required String productId,
    required int quantity,
  }) async {
    await _service.createVenta(
      clientId: clientId,
      productId: productId,
      quantity: quantity,
    );

    await cargarVentas();
  }
}