import 'package:flutter/material.dart';
import 'package:sales/models/category.dart';
import 'package:sales/services/category_service.dart';

class CategoryProvider extends ChangeNotifier {
  final CategoryService _service = CategoryService();

  List<Category> categories = [];
  bool isLoading = false;
  String? error;

  Future<void> loadAll() async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      categories = await _service.all();
    } catch (e) {
      error = e.toString();
    }

    isLoading = false;
    notifyListeners();
  }

  Future<void> save(Category category) async {
    await _service.save(category);
    await loadAll();
  }

  Future<void> edit(dynamic id, Category category) async {
    await _service.edit(id, category);
    await loadAll();
  }

  Future<void> delete(dynamic id) async {
    await _service.delete(id);
    await loadAll();
  }
}