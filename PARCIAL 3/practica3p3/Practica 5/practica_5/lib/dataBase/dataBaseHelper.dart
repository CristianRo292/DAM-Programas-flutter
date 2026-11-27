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
    final path = join(dbpath,"agendaDB.db"); // ruta exacta de la base de datos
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
          await db.execute(
            '''
                CREATE TABLE datos(
                  id INTEGER PRIMARY KEY AUTOINCREMENT,
                  nombre TEXT NOT NULL,
                  telefono TEXT NOT NULL,
                  id_usuario INTEGER UNIQUE, 
                  FOREIGN KEY (id_usuario) 
                  REFERENCES usuarios(id)
                  ON DELETE CASCADE
                )
            '''
          );
        }
      )
    );

  }

  Future<int> insertarUsuario( String correo, String usuario, String password, String nombre, String telefono) async
  {
    final db = await database;
    return await db.transaction((txn) async{
      final idUsuario = await txn.insert(
          'usuarios', 
          {
            'correo': correo,
            'usuario' : usuario,
            'password' : password
          }
        );
        await txn.insert(
            'datos', 
            {
              'nombre' : nombre,
              'telefono' : telefono,
              'id_usuario' : idUsuario
            }
          );
        return idUsuario;
      }
    );
    // return await db.insert(
    //   'usuarios', 
    //   {
    //     'correo': correo,
    //     'usuario' : usuario,
    //     'password' : password
    //   }
    // );
    // await 
  }

  Future<int> eliminarUsuario(int id) async
  {
    final db = await database;
    return await db.delete('usuarios',where: 'id = ?', whereArgs: [id]);
  }

  Future<void> modificarUsuario(int id, String correo, String usuario, String password, String nombre, String telefono) async
  {
    final db = await database;
    await db.transaction((txn) async {
      await txn.update(
        'usuarios', 
        {
          'correo' : correo,
          'usuario' : usuario,
          'password' : password,

        },
        where: 'id = ?',
        whereArgs: [id]
      );
      final idAModificar = await txn.update(
        'datos', 
        {
          'nombre' : nombre,
          'telefono' : telefono,
        },
        where: 'id = ?',
        whereArgs: [id]
      );
      if (idAModificar == 0) print('El usuario no tiene nombre');
      
    });
    // return await db.update(
    //   'usuarios', 
    //   {
    //     'correo': correo,
    //     'usuario' : usuario,
    //     'password' : password
    //   },
    //   where: 'id = ?',
    //   whereArgs: [id],
    // );
  }

  Future<List<Map<String, Object? >>> obtenerUsuario() async
  {
    final db = await database;
    return await db.rawQuery('''
      SELECT u.id, u.correo, u.usuario, u.password, d.id AS id_dato, d.nombre, d.telefono, d.id_usuario
      FROM usuarios u
      INNER JOIN datos d ON u.id == d.id_usuario
      ORDER BY u.id DESC
      '''
    );
  }
}