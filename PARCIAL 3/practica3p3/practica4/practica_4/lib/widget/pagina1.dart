// import 'dart:nativewrappers/_internal/vm/lib/ffi_native_type_patch.dart';

import 'package:flutter/material.dart';
import 'package:practica_4/pages/mostrarDatos.dart';
import 'package:practica_4/pages/agregar.dart';
// import 'package:practica_4/pages/pagina3.dart';

class Pagina1 extends StatefulWidget
{
  const Pagina1({super.key});
  @override
  State<StatefulWidget> createState()
  {
    return ContVentana();
  }
}

// funciones globales, se pueden usar en cualquier archivo donde importe esta clase:
TextStyle vEncabezados({double sizeTex = 24.0, Color colorTex = Colors.black})
  {
    return TextStyle(
      fontWeight: FontWeight.bold, // letra negrita
      color: colorTex,
      fontSize: sizeTex,
      // shadows: [
      //   Shadow(
      //     color: Colors.grey, // color de la sombra
      //     offset: Offset(2.2, 2.2), // desplazamiento de la sombra
      //     blurRadius: 2.0
      //   )
      // ]

    );
  }

  TextStyle vTxtNormal({double sizeTex = 20, Color colorTex = Colors.black87})
  {
    return TextStyle(
      fontSize: sizeTex,                 
      fontWeight: FontWeight.normal, //estilo de la letra  
      color: colorTex,           
      letterSpacing: 0.5, // espacio entre caracteres             
      height: 1.5, // interlineado
    );
  }

class ContVentana extends State<Pagina1>
{
  int _indexP = 0;

  final List<String> _titulos = ["Mostrar Datos", "Agregar"];
 
  final List<Widget> _paginas = [
    Mostrardatos(),
    Agregar(),
    // Pagina3()
  ];

  void _HacerClick(int index)
  {
    setState(() {
      _indexP = index;
    });
  }

  



  @override
  Widget build(BuildContext contex)
  {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titulos[_indexP], style: vEncabezados(sizeTex: 25),
          // style: TextStyle(
          //   fontWeight: FontWeight.bold
          // ) ,
        ),
        backgroundColor: Colors.lightGreen,
        centerTitle: true,
        elevation: 0,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.all(5),
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 197, 226, 210)
              ),
              child: Column(
                children: [
                  Expanded(child: Image.asset("assets/centroideLogo-claro.jpg")),
                  SizedBox(width: 20, height: 20,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Text("Centroide", style: vEncabezados(sizeTex: 20),),
                      Text("Tu Gestor Personal", style: vEncabezados(sizeTex: 15, colorTex: const Color.fromARGB(255, 15, 73, 17)))
                    ],
                  ),
                  SizedBox(height: 5),
                  Text("Desarrollado por CriSoftware", style: vTxtNormal(sizeTex: 12),)
                ],
              )
            ),
            ListTile(
              leading: Icon(Icons.list),
              title: Text("Mostrar Datos"),
              onTap: ()
              {
                _HacerClick(0);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.ballot_outlined),
              title: Text("Agregar"),
              onTap: ()
              {
                _HacerClick(1);
                Navigator.pop(context);
              },
            ),
            Divider(), // linea divisora
            ListTile(
              leading: Icon(Icons.exit_to_app, color: const Color.fromARGB(255, 127, 25, 17),),
              title: Text("Cerrar menu"),
              onTap: () => Navigator.pop(context),
            )
          ],
        ),
      ),
      body: _paginas[_indexP],
    );
  }
}