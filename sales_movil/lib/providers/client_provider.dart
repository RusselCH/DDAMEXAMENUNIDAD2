import 'package:flutter/material.dart';
import 'package:sales/models/client.dart';
import 'package:sales/services/client_service.dart';

class ClientProvider extends ChangeNotifier {
  final ClientService _service = ClientService();

  List<Client> clients = [];
  bool isLoading = false;
  String? error;

  Future<void> loadAll() async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      clients = await _service.all();
    } catch (e) {
      error = e.toString();
    }

    isLoading = false;
    notifyListeners();
  }

  Future<void> save(Client client) async {
    await _service.save(client);
    await loadAll();
  }

  Future<void> edit(dynamic id, Client client) async {
    await _service.edit(id, client);
    await loadAll();
  }

  Future<void> delete(dynamic id) async {
    await _service.delete(id);
    await loadAll();
  }
}