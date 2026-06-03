import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/app_config.dart';
import '../models/venta_model.dart';

class VentaService {
  final String baseUrl = AppConfig.apiUrl;

  Future<List<ClienteVenta>> getClientes() async {
    final response = await http.get(Uri.parse('$baseUrl/clients'));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List content = data['content'] ?? [];

      return content.map((item) => ClienteVenta.fromJson(item)).toList();
    } else {
      throw Exception('Error al cargar clientes');
    }
  }

  Future<List<ProductoVenta>> getProductos() async {
    final response = await http.get(Uri.parse('$baseUrl/products'));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List content = data['content'] ?? [];

      return content.map((item) => ProductoVenta.fromJson(item)).toList();
    } else {
      throw Exception('Error al cargar productos');
    }
  }

  Future<List<Venta>> getVentas() async {
    final response = await http.get(Uri.parse('$baseUrl/sales'));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List content = data['content'] ?? [];

      return content.map((item) => Venta.fromJson(item)).toList();
    } else {
      throw Exception('Error al cargar ventas');
    }
  }

  Future<void> createVenta({
    required String clientId,
    required String productId,
    required int quantity,
  }) async {
    final body = {
      'clientId': clientId,
      'lines': [
        {
          'productId': productId,
          'quantity': quantity,
        }
      ],
    };

    final response = await http.post(
      Uri.parse('$baseUrl/sales'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(body),
    );

    if (response.statusCode != 200 && response.statusCode != 201) {
      throw Exception('Error al registrar venta: ${response.body}');
    }
  }
}