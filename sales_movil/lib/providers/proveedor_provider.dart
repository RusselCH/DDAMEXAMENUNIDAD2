import 'package:flutter/material.dart';
import '../database/proveedor_database.dart';
import '../models/proveedor_model.dart';
import '../services/proveedor_service.dart';

class ProveedorProvider extends ChangeNotifier {
  final ProveedorService _service = ProveedorService();
  final ProveedorDatabase _db = ProveedorDatabase.instance;

  List<Proveedor> proveedores = [];
  bool isLoading = false;
  String? error;

  Future<void> cargarProveedores() async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      final locales = await _db.obtenerProveedoresLocales();
      final api = await _service.getProveedores();

      final idsLocales = locales
          .where((p) => p.id != null)
          .map((p) => p.id)
          .toSet();

      final apiSinDuplicados = api
          .where((p) => !idsLocales.contains(p.id))
          .toList();

      proveedores = [
        ...locales,
        ...apiSinDuplicados,
      ];
    } catch (e) {
      proveedores = await _db.obtenerProveedoresLocales();
      error = 'Modo offline: mostrando proveedores locales';
    }

    isLoading = false;
    notifyListeners();
  }

  Future<void> crearProveedor(Proveedor proveedor) async {
    try {
      final creado = await _service.createProveedor(proveedor);

      final local = creado.copyWith(
        estado: 'sincronizado',
      );

      await _db.insertarProveedor(local);
    } catch (e) {
      final local = proveedor.copyWith(
        estado: 'pendiente',
      );

      await _db.insertarProveedor(local);
    }

    await cargarProveedores();
  }

  Future<void> actualizarProveedor(Proveedor proveedor) async {
    try {
      if (proveedor.id != null) {
        await _service.updateProveedor(proveedor);
      }

      if (proveedor.localId != null) {
        await _db.actualizarProveedorLocal(
          proveedor.copyWith(estado: 'sincronizado'),
        );
      }
    } catch (e) {
      if (proveedor.localId != null) {
        await _db.actualizarProveedorLocal(
          proveedor.copyWith(estado: 'pendiente'),
        );
      }
    }

    await cargarProveedores();
  }

  Future<void> eliminarProveedor(Proveedor proveedor) async {
    try {
      if (proveedor.id != null) {
        await _service.deleteProveedor(proveedor.id!);
      }

      if (proveedor.localId != null) {
        await _db.eliminarProveedorLocal(proveedor.localId!);
      }
    } catch (e) {
      if (proveedor.localId != null) {
        await _db.eliminarProveedorLocal(proveedor.localId!);
      }
    }

    await cargarProveedores();
  }

  Future<void> sincronizarPendientes() async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      final pendientes = await _db.obtenerPendientes();

      for (final proveedor in pendientes) {
        final creado = await _service.createProveedor(proveedor);

        if (proveedor.localId != null && creado.id != null) {
          await _db.marcarComoSincronizado(
            proveedor.localId!,
            creado.id!,
          );
        }
      }

      await cargarProveedores();
    } catch (e) {
      error = 'No se pudo sincronizar. Enciende el backend.';
    }

    isLoading = false;
    notifyListeners();
  }
}