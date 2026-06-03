import 'dart:convert' as convert;
import 'package:http/http.dart' as http;
import 'package:sales/config/app_config.dart';
import 'package:sales/models/category.dart';

class CategoryService {
  final String baseUrl = '${AppConfig.apiUrl}/categories';

  Future<List<Category>> all() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final data = convert.jsonDecode(response.body);

      final List content = data is Map<String, dynamic>
          ? data['content'] ?? []
          : data as List;

      return content.map((item) => Category.fromJson(item)).toList();
    } else {
      throw Exception('Error al cargar categorías: ${response.body}');
    }
  }

  Future<Category> getById(dynamic id) async {
    final response = await http.get(Uri.parse('$baseUrl/$id'));

    if (response.statusCode == 200) {
      final data = convert.jsonDecode(response.body);
      return Category.fromJson(data);
    } else {
      throw Exception('Error al cargar categoría: ${response.body}');
    }
  }

  Future<void> save(Category category) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {'Content-Type': 'application/json'},
      body: convert.jsonEncode(category.toJson()),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return;
    } else {
      throw Exception('Error al guardar categoría: ${response.body}');
    }
  }

  Future<void> edit(dynamic id, Category category) async {
    final response = await http.put(
      Uri.parse('$baseUrl/$id'),
      headers: {'Content-Type': 'application/json'},
      body: convert.jsonEncode(category.toJson()),
    );

    if (response.statusCode == 200) {
      return;
    } else {
      throw Exception('Error al editar categoría: ${response.body}');
    }
  }

  Future<void> delete(dynamic id) async {
    final response = await http.delete(Uri.parse('$baseUrl/$id'));

    if (response.statusCode == 200 || response.statusCode == 204) {
      return;
    } else {
      throw Exception('Error al eliminar categoría: ${response.body}');
    }
  }
}