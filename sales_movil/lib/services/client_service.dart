import 'dart:convert' as convert;
import 'package:http/http.dart' as http;
import 'package:sales/config/app_config.dart';
import 'package:sales/models/client.dart';

class ClientService {
  final String baseUrl = '${AppConfig.apiUrl}/clients';

  Future<List<Client>> all() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final data = convert.jsonDecode(response.body);

      final List content = data is Map<String, dynamic>
          ? data['content'] ?? []
          : data as List;

      return content.map((item) => Client.fromJson(item)).toList();
    } else {
      throw Exception('Error al cargar clientes: ${response.body}');
    }
  }

  Future<void> save(Client client) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {'Content-Type': 'application/json'},
      body: convert.jsonEncode(client.toJson()),
    );

    if (response.statusCode != 200 && response.statusCode != 201) {
      throw Exception('Error al guardar cliente: ${response.body}');
    }
  }

  Future<void> edit(dynamic id, Client client) async {
    final response = await http.put(
      Uri.parse('$baseUrl/$id'),
      headers: {'Content-Type': 'application/json'},
      body: convert.jsonEncode(client.toJson()),
    );

    if (response.statusCode != 200) {
      throw Exception('Error al editar cliente: ${response.body}');
    }
  }

  Future<void> delete(dynamic id) async {
    final response = await http.delete(Uri.parse('$baseUrl/$id'));

    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('Error al eliminar cliente: ${response.body}');
    }
  }
}