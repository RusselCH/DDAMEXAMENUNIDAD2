import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/app_config.dart';
import '../models/proveedor_model.dart';

class ProveedorService {
  final String baseUrl = '${AppConfig.apiUrl}/providers';

  Future<List<Proveedor>> getProveedores() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      final List content = data['content'] ?? [];

      return content.map((item) => Proveedor.fromJson(item)).toList();
    } else {
      throw Exception('Error al cargar proveedores');
    }
  }

  Future<Proveedor> createProveedor(Proveedor proveedor) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(proveedor.toJson()),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return Proveedor.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Error al crear proveedor: ${response.body}');
    }
  }

  Future<Proveedor> updateProveedor(Proveedor proveedor) async {
    final response = await http.put(
      Uri.parse('$baseUrl/${proveedor.id}'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(proveedor.toJson()),
    );

    if (response.statusCode == 200) {
      return Proveedor.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Error al actualizar proveedor: ${response.body}');
    }
  }

  Future<void> deleteProveedor(String id) async {
    final response = await http.delete(Uri.parse('$baseUrl/$id'));

    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('Error al eliminar proveedor');
    }
  }
}