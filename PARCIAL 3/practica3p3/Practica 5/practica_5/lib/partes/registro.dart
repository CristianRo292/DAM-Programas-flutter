import 'package:flutter/material.dart';
import 'package:practica_5/dataBase/dataBaseHelper.dart';
import 'package:practica_5/recursos/styles.dart';
import 'package:practica_5/recursos/validaciones.dart';
// import 'package:practica_5/widget/inicio.dart';


class Registro extends StatefulWidget
{
  const Registro({super.key});

  @override
  State<StatefulWidget> createState()
  {
    return Parte();
  }
}

class Parte extends State<Registro>
{
  final _keyForm = GlobalKey<FormState>();
  TextEditingController correoCtr = TextEditingController();
  TextEditingController usuarioCtr = TextEditingController();
  TextEditingController nombreCompCtr = TextEditingController();
  TextEditingController telefonoCtr = TextEditingController();
  TextEditingController passworCtr = TextEditingController();
  
  int numero = 3;
  bool _ocultar = true;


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

  // metodo para guardar variables 📝
  Future<void> _guardarVm() async
  {
    final usuarioStr = usuarioCtr.text;
    final correoStr = correoCtr.text;
    final passwordStr = passworCtr.text;
    final telefonoStr = telefonoCtr.text;
    final nombreComStr = nombreCompCtr.text;
    await Databasehelper().insertarUsuario(correoStr, usuarioStr, passwordStr, nombreComStr, telefonoStr);
    _snackbarNot(contenido: "Usuario Registrado");
    _clearboxs();
  }

  // metodo para limpiar 🧹🫧
  void _clearboxs() {usuarioCtr.clear(); correoCtr.clear(); passworCtr.clear(); telefonoCtr.clear(); nombreCompCtr.clear();} 



  
  @override
  Widget build(BuildContext contex)
  {
    return Scaffold(
      
      body: SingleChildScrollView(
        child: Card(
          elevation: 12,
          color: colorFondo,
          child: Form(
            key: _keyForm,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [ 
                // Expanded(child: Center(child: Text("Validar Correo", style: vEncabezados(sizeTex: 40),))),
                Card(
                  color: colorPrincipal,
                  child: Column(
                    children: [
                      Padding(
                        padding: EdgeInsetsGeometry.all(5),
                        child: Row(
                          children: [
                            SizedBox(width: 15),
                            Icon(Icons.person_add_alt_1, size: 30, color: Colors.white,),
                            
                            Expanded(
                              child: Column(
                                children: [
                                  Text("Crar Registro en la DB", style: vTxtNormal(sizeTex: 14, colorTex: Colors.white),),
                                  Text("Ingresa los datos correctos", style: vTxtNormal(sizeTex: 15, colorTex: Colors.white),)
                                ],
                              ),
                            ),
                            
                          ],
                        ),
                      ),
                      
                    ],
                  ),
                ),
                SizedBox(height:  15),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextFormField(
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) => Validaciones.validacion(value, 'cor'),
                    controller: correoCtr,
                    decoration: InputDecoration(
                      labelText: "Escribe un correo",
                      prefixIcon: Icon(Icons.mail),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5),
                        borderSide: BorderSide.none
                      )
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextFormField(
                  controller: usuarioCtr,
                  validator: (value) => Validaciones.validacion(value, 'user'),
                  keyboardType: TextInputType.text,
                  decoration: InputDecoration(
                    labelText: "Escribe el Usuario",
                    prefixIcon: Icon(Icons.person),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5),
                      borderSide: BorderSide.none
                    )
                  ),
                                        ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextFormField(
                  controller: nombreCompCtr,
                  validator: (value) => Validaciones.validacion(value, 'nom'),
                  keyboardType: TextInputType.text,
                  decoration: InputDecoration(
                    labelText: "Escribe el Nombre Completo",
                    prefixIcon: Icon(Icons.person_pin),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5),
                      borderSide: BorderSide.none
                    )
                  ),
                                        ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextFormField(
                  controller: telefonoCtr,
                  validator: (value) => Validaciones.validacion(value, 'tel'),
                  keyboardType: TextInputType.text,
                  decoration: InputDecoration(
                    labelText: "Escribe el Numero de Telefono",
                    prefixIcon: Icon(Icons.phone),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5),
                      borderSide: BorderSide.none
                    )
                  ),
                                        ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextFormField(
                    obscureText: _ocultar,
                    validator: (value) => Validaciones.validacion(value, 'pas'),
                    controller: passworCtr,
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      labelText: "Escribe el Password",
                      prefixIcon: Icon(Icons.password),
                      filled: true,
                      suffixIcon: IconButton(
                        onPressed: ()
                        {
                          setState(() {
                              _ocultar = !_ocultar;
                          });
                          
                        }, 
                        icon: Icon(
                          _ocultar ? Icons.visibility_off : Icons.visibility
                        )
                      ),
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5),
                        borderSide: BorderSide.none
                      )
                    ),
                  ),
                ),
                SizedBox(height: 8,),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      
                      onPressed: ()
                      {
                        if (_keyForm.currentState?.validate() ?? false)
                        {
                          _guardarVm();
                        }
                        else
                        {
                          _snackbarNot(contenido: "Ingrese los datos");
                        }
                      }, 
                      child: Text("Aceptar")
                      ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}