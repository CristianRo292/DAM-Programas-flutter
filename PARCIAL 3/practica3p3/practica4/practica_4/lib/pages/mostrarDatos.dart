
import 'package:flutter/material.dart';
import 'package:practica_4/dataBase/dataBaseHelper.dart';
import 'package:practica_4/libs/validaciones.dart';
import 'package:practica_4/widget/pagina1.dart';


class Mostrardatos extends StatefulWidget
{
  const Mostrardatos({super.key});
  @override
  State<StatefulWidget> createState()
  {
    return ContVentana();
  }
}

class ContVentana extends State<Mostrardatos>
{
  @override
  void initState()
  {
    super.initState();
    _cargarDatos();
  }
  var _usuarios = [];
  bool _cargando = true;

  Future<void> _cargarDatos() async
  {
    final dato = await Databasehelper().obtenerUsuario();
    setState(() {
      _usuarios = dato;
      _cargando = false;
    });
  }
  void _snackbarNot({String contenido = "Error", Color colorBar = const Color.fromARGB(255, 56, 97, 48)})
  {
    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(contenido),
          backgroundColor: colorBar,
          behavior: SnackBarBehavior.floating,
          )
      );
  }

  Future<void> _eliminarUsuario(int id, String usuario) async
  {
    final confirmacion = await showDialog<bool>(
      context: context, 
      builder: (context) => AlertDialog(
        title: Text("Confirmar Eliminación", style: vEncabezados(),),
        content: Text("¿Deseas eliminarlo $usuario?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, true), 
            child: Text("Eliminar")
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, false), 
            child: Text("Cancelar")
          ),
        ],
      )
    );
    if (confirmacion == true)
    {
      await Databasehelper().eliminarUsuario(id);
      _cargarDatos();
      _snackbarNot(contenido: "Usuario Eliminado");
    }
  }
   Future<void> _modificarUsuario(int id, String usuario, String password, String correo) async
  {
    final keyForm = GlobalKey<FormState>();
    TextEditingController correoCtrEd = TextEditingController();
    TextEditingController usuarioCtrEd = TextEditingController();
    TextEditingController passwordCtrEd = TextEditingController();

    showDialog(
      context: context, 
      builder: (context) => AlertDialog(
        title: Text("Usuario a Modificar \n ¿Deseas Modificar: $usuario?", style: vEncabezados(sizeTex: 20),),
        content: SingleChildScrollView(
          child: Form(
            key: keyForm,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  // String dato = null ?? usuario,
                  validator: (value) => Validaciones.validacion((value == null || value.isEmpty) ? usuario : value, 'user'), // si value es nulo, entonces evaluamos el usuario
                  controller: usuarioCtrEd,
                  decoration: InputDecoration(
                    labelText: usuario,
            
                  ),
                ),
                TextFormField(
                  validator: (value) => Validaciones.validacion((value == null || value.isEmpty) ? correo : value, 'cor'),
                  controller: correoCtrEd,
                  decoration: InputDecoration(
                    labelText: correo,
            
                  ),
                ),
                TextFormField(
                  validator: (value) => Validaciones.validacion((value == null || value.isEmpty) ? password : value, 'pas'),
                  controller: passwordCtrEd,
                  decoration: InputDecoration(
                    labelText: password,
            
                  ),
                )
              ],
            
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () async
            {
              if (keyForm.currentState?.validate() ?? false)
              {
                // _guardarVm();
                await Databasehelper().modificarUsuario(
                  id, 
                  correoCtrEd.text.isNotEmpty ? correoCtrEd.text : correo , 
                  usuarioCtrEd.text.isNotEmpty ? usuarioCtrEd.text : usuario, 
                  passwordCtrEd.text.isNotEmpty ? passwordCtrEd.text : password
                );
                // Databasehelper().modificarUsuario(id, correo, usuario, password)
                _cargarDatos();
                _snackbarNot(contenido: "Usuario Modificado");
                Navigator.pop(context, true);
              }
              else
              {
                _snackbarNot(contenido: "Ingrese los datos");
              }
              
            }, 
            child: Text("Modificar")
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, false), 
            child: Text("Cancelar")
          ),
        ],
      )
    );
    // if (confirmacion == true)
    // {
    //   await Databasehelper().eliminarUsuario(id);
    //   _cargarDatos();
    //   _snackbarNot(contenido: "Usuario Eliminado");
    // }
  }
  
  
  
  @override
  Widget build(BuildContext contex)
  {
    return Scaffold(
      backgroundColor: Colors.white60,
      body: ListView.separated(
        itemCount: _usuarios.length,
        separatorBuilder: (context, index) => SizedBox(
          height: 10,
        ), 
        itemBuilder: (context, index) 
        {
          final usuarioCon = _usuarios[index];
          return Card(
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(5)
            ),
            child: ListTile(
              contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
              leading: Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.lightGreenAccent,
                  borderRadius: BorderRadius.circular(3),
                ),
                child: Icon(Icons.person, color: const Color.fromARGB(255, 2, 22, 2), size: 25,),
              ),
              title: Text(
                usuarioCon['usuario'],
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 25,
                  color: const Color.fromARGB(255, 2, 22, 2)
                ),
              ),
              subtitle: Text(
                usuarioCon['correo'],
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: const Color.fromARGB(255, 42, 61, 42)
                ),
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon:Icon(Icons.edit, color:const Color.fromARGB(255, 2, 22, 2) ,),
                    onPressed: () => _modificarUsuario(
                      _usuarios[index]['id'] as int ,
                      _usuarios[index]['usuario'] as String,
                      _usuarios[index]['password'] as String,
                      _usuarios[index]['correo'] as String,

                    ),  
                  ),
                  IconButton(
                    icon:Icon(Icons.delete, color: const Color.fromARGB(255, 127, 25, 17),),
                    onPressed: () => _eliminarUsuario(
                      _usuarios[index]['id'],
                      _usuarios[index]['usuario']
                    ),  
                  ),
                  
                ],
              ),
            ),
          );
        } 
        
      )
      
    );
  }
}