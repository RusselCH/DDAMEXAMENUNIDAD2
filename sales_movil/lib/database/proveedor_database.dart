import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/proveedor_model.dart';

class ProveedorDatabase {
  static final ProveedorDatabase instance = ProveedorDatabase._init();

  static Database? _database;

  ProveedorDatabase._init();

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDB('proveedores_local.db');
    return _database!;
  }

  Future<Database> _initDB(String fileName) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, fileName);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE proveedores (
        localId INTEGER PRIMARY KEY AUTOINCREMENT,
        id TEXT,
        nombre TEXT NOT NULL,
        ruc TEXT NOT NULL,
        telefono TEXT NOT NULL,
        isActive INTEGER,
        estado TEXT NOT NULL
      )
    ''');
  }

  Future<int> insertarProveedor(Proveedor proveedor) async {
    final db = await instance.database;
    return await db.insert('proveedores', proveedor.toMap());
  }

  Future<List<Proveedor>> obtenerProveedoresLocales() async {
    final db = await instance.database;
    final result = await db.query('proveedores');

    return result.map((map) => Proveedor.fromMap(map)).toList();
  }

  Future<List<Proveedor>> obtenerPendientes() async {
    final db = await instance.database;
    final result = await db.query(
      'proveedores',
      where: 'estado = ?',
      whereArgs: ['pendiente'],
    );

    return result.map((map) => Proveedor.fromMap(map)).toList();
  }

  Future<void> actualizarProveedorLocal(Proveedor proveedor) async {
    final db = await instance.database;

    await db.update(
      'proveedores',
      proveedor.toMap(),
      where: 'localId = ?',
      whereArgs: [proveedor.localId],
    );
  }

  Future<void> marcarComoSincronizado(int localId, String apiId) async {
    final db = await instance.database;

    await db.update(
      'proveedores',
      {
        'id': apiId,
        'estado': 'sincronizado',
      },
      where: 'localId = ?',
      whereArgs: [localId],
    );
  }

  Future<void> eliminarProveedorLocal(int localId) async {
    final db = await instance.database;

    await db.delete(
      'proveedores',
      where: 'localId = ?',
      whereArgs: [localId],
    );
  }
}