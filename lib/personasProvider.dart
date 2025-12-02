import 'package:flutter/material.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:path/path.dart';

class PersonasProvider extends ChangeNotifier {
  late Database _database;
  List<Map<String, dynamic>> _personas = [];

  List<Map<String, dynamic>> get personas => _personas;

  Future<void> initDb() async {
    sqfliteFfiInit();
    final databaseFactory = databaseFactoryFfi;
    final dbPath = join(await databaseFactory.getDatabasesPath(), 'personas.db');
    _database = await databaseFactory.openDatabase(dbPath);

    await _database.execute('''
      create table if not exists personas(
        id integer primary key autoincrement,
        nombre text not null,
        edad integer not null default 0
      )
    ''');

    await cargarPersonas();
  }

  Future<void> cargarPersonas() async {
    final personas = await _database.query('personas');
    _personas = personas;
    notifyListeners();
  }

  Future<void> anadirPersona(String nombre, int edad) async {
    await _database.insert('personas', {'nombre': nombre, 'edad': edad});
    await cargarPersonas();
  }

  Future<void> modificarPersona(String nombre, int edad) async {
    await _database.update('personas', {'edad': edad}, where: 'nombre = ?', whereArgs: [nombre]);
    await cargarPersonas();
  }

  Future<void> borrarPersona(String nombre, int edad) async {
    await _database.delete('personas', where: 'nombre = ? and edad = ?', whereArgs: [nombre, edad]);
    await cargarPersonas();
  }
}
