import 'package:flutter/material.dart';
import 'package:practica_5/dataBase/dataBaseHelper.dart';
import 'package:practica_5/recursos/styles.dart';
import 'package:practica_5/recursos/validaciones.dart';
// import 'package:practica_5/widget/inicio.dart';


class Mostrar extends StatefulWidget
{
  const Mostrar({super.key});

  @override
  State<StatefulWidget> createState()
  {
    return Parte();
  }
}

class Parte extends State<Mostrar>
{
  @override
  void initState()
  {
    super.initState();
    _cargarDatos();
  }
  List<Map<String, Object?>> _usuarios = [];
  bool _cargando = true;

  Future<void> _cargarDatos() async
  {
    final dato = await Databasehelper().obtenerUsuario();
    setState(() {
      _usuarios = List<Map<String, Object? >>.from(dato);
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

   Future<void> _modificarUsuario(int id, String usuario, String password, String correo, String nombre, String telefono) async
  {
    final keyForm = GlobalKey<FormState>();
    TextEditingController correoCtrEd = TextEditingController();
    TextEditingController usuarioCtrEd = TextEditingController();
    TextEditingController passwordCtrEd = TextEditingController();
    TextEditingController nombreCtrEd = TextEditingController();
    TextEditingController telefonoCtrEd = TextEditingController();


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
                ),
                TextFormField(
                  validator: (value) => Validaciones.validacion((value == null || value.isEmpty) ? nombre : value, 'nom'),
                  controller: nombreCtrEd,
                  decoration: InputDecoration(
                    labelText: nombre,
            
                  ),
                ),
                TextFormField(
                  validator: (value) => Validaciones.validacion((value == null || value.isEmpty) ? telefono : value, 'tel'),
                  controller: telefonoCtrEd,
                  decoration: InputDecoration(
                    labelText: telefono,
            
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
                  passwordCtrEd.text.isNotEmpty ? passwordCtrEd.text : password,
                  nombreCtrEd.text.isNotEmpty ? nombreCtrEd.text : nombre,
                  telefonoCtrEd.text.isNotEmpty ? telefonoCtrEd.text : telefono,
                );
                // Databasehelper().modificarUsuario(id, correo, usuario, password, nombre, telefono);
                _cargarDatos();
                snackbarNot(contenido: "Usuario Modificado", contextM: context);
                Navigator.pop(context, true);
              }
              else
              {
                snackbarNot(contenido: "Ingrese los datos", contextM: context);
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

  void _mostrarDialog(String usuario, String correo, String nombre, String telefono)
  {
     showDialog(
      context: context, 
      builder: (context) => AlertDialog(
        title: Center(child: Text("Datos generales", style: vEncabezados(sizeTex: 20),)),
        content: SingleChildScrollView(
          child: Form(
            // key: keyForm,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Usuario: $usuario'),
                Text('El nombre es: $nombre'),
                Text("El correo es: $correo"),
                Text("Numero de telefono: $telefono")
                
              ],
            
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false), 
            child: Text("Salir")
          ),
        ],
      )
    );
  }
  
  

  @override
  Widget build(BuildContext contex)
  {
    return Scaffold(
      body: _usuarios.isEmpty ? Column(
        children: [
          Expanded(flex: 2, child: SizedBox()),
          Expanded(
            flex: 1,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Card(
                color: colorFondo,  
                child: Center(
                  child: Text(
                    "Base de Datos Basia", 
                    style: vEncabezados(sizeTex: 28, colorTex: colorPrincipal)
                  )
                )
              ),
            ),
          ),
          Expanded( flex: 2, child: SizedBox()),
        ],
      ):
      ListView.separated(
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
              title: Column(
                // mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    usuarioCon['usuario'].toString(),
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 25,
                      color: const Color.fromARGB(255, 2, 22, 2)
                    ),
                  ),
                ],
              ),
              subtitle: Column(
                children: [
                  Text(
                    usuarioCon['nombre'].toString(),
                    style: TextStyle(
                      fontWeight: FontWeight.normal,
                      fontSize: 10,
                      color: colorPrincipal,
                    ),
                  ),
                  
                ],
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
                      _usuarios[index]['nombre'] as String,
                      _usuarios[index]['telefono'] as String
                    ),  
                  ),
                  IconButton(
                    icon:Icon(Icons.delete, color: const Color.fromARGB(255, 127, 25, 17),),
                    onPressed: () => _eliminarUsuario(
                      _usuarios[index]['id'] as int,
                      _usuarios[index]['usuario'] as String
                    ),  
                  ),
                  
                ],
              ),
              
              onTap: (){
                _mostrarDialog(
                usuarioCon['usuario'].toString(),
                usuarioCon['correo'].toString(),
                usuarioCon['nombre'].toString(),
                usuarioCon['telefono'].toString());
              },
            ),
          );
        } 
        
      )
    );
  }
}