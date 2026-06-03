import 'dart:convert' as convert;
import 'package:http/http.dart' as http;
import 'package:sales/config/app_config.dart';
import 'package:sales/models/product.dart';

class ProductService {
  final String baseUrl = '${AppConfig.apiUrl}/products';

  Future<List<Product>> all() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final data = convert.jsonDecode(response.body);

      final List content = data is Map<String, dynamic>
          ? data['content'] ?? []
          : data as List;

      return content.map((item) => Product.fromJson(item)).toList();
    } else {
      throw Exception('Error al cargar productos: ${response.body}');
    }
  }

  Future<Product> getById(dynamic id) async {
    final response = await http.get(Uri.parse('$baseUrl/$id'));

    if (response.statusCode == 200) {
      final data = convert.jsonDecode(response.body);
      return Product.fromJson(data);
    } else {
      throw Exception('Error al cargar producto: ${response.body}');
    }
  }

  Future<void> save(Product product) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {'Content-Type': 'application/json'},
      body: convert.jsonEncode(product.toJson()),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return;
    } else {
      throw Exception('Error al guardar producto: ${response.body}');
    }
  }

  Future<void> edit(dynamic id, Product product) async {
    final response = await http.put(
      Uri.parse('$baseUrl/$id'),
      headers: {'Content-Type': 'application/json'},
      body: convert.jsonEncode(product.toJson()),
    );

    if (response.statusCode == 200) {
      return;
    } else {
      throw Exception('Error al editar producto: ${response.body}');
    }
  }

  Future<void> delete(dynamic id) async {
    final response = await http.delete(Uri.parse('$baseUrl/$id'));

    if (response.statusCode == 200 || response.statusCode == 204) {
      return;
    } else {
      throw Exception('Error al eliminar producto: ${response.body}');
    }
  }
}