import 'dart:async';
import 'dart:io'; // compoentnes e almacenamiento 
import 'package:path/path.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

class Databasehelper {
  static final Databasehelper _instance = Databasehelper._internal();
  factory Databasehelper() => _instance;

  Databasehelper._internal();

  Database ? _database;

  Future<Database> get database async
  {
    if(_database != null) return _database!; // Para que es el signo "!"
    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async
  {
    if(Platform.isWindows || Platform.isMacOS || Platform.isLinux)
    {
      sqfliteFfiInit();
      databaseFactory = databaseFactoryFfi;
    }
    final dbpath = await databaseFactory.getDatabasesPath(); // hacemos una ruta relativa a nuestros dispositivo
    final path = join(dbpath,"usuariosDB.db"); // ruta exacta de la base de datos
    return await databaseFactory.openDatabase(
      path,
      options: OpenDatabaseOptions(
        version: 1,
        onCreate: (db, version) async
        {
          await db.execute(
            '''
                CREATE TABLE usuarios(
                  id INTEGER PRIMARY KEY AUTOINCREMENT,
                  correo TEXT NOT NULL,
                  usuario TEXT NOT NULL,
                  password TEXT NOT NULL
                )
            '''
          );
        }
      )
    );
  }

  Future<int> insertarUsuario( String correo, String usuario, String password) async
  {
    final db = await database;
    return await db.insert(
      'usuarios', 
      {
        'correo': correo,
        'usuario' : usuario,
        'password' : password
      }
    );
  }

  Future<int> eliminarUsuario(int id) async
  {
    final db = await database;
    return await db.delete('usuarios',where: 'id = ?', whereArgs: [id]);
  }

  Future<int> modificarUsuario(int id, String correo, String usuario, String password) async
  {
    final db = await database;
    return await db.update(
      'usuarios', 
      {
        'correo': correo,
        'usuario' : usuario,
        'password' : password
      },
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<List> obtenerUsuario() async
  {
    final db = await database;
    return await db.query('usuarios');
  }
}