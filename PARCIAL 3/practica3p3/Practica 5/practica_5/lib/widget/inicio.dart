import 'package:flutter/material.dart';
import 'package:practica_5/partes/mostrar.dart';

import 'package:practica_5/partes/registro.dart';
import 'package:practica_5/recursos/styles.dart';


class Inicio extends StatefulWidget
{
  const Inicio({super.key});

  @override
  State<StatefulWidget> createState()
  {
    return Clase();
  }
}



class Clase extends State<Inicio>
{
  // final Color colorPrincipal = const Color.fromARGB(255, 4, 91, 7);
  // final Color colorFondo = const Color.fromARGB(255, 179, 243, 181);
  //  final Color colorFondo =  Color(0x9999);

  int _index = 0;
  final List<String> _titulos = ["Registro", "Mostrar"];

  @override
  Widget build(BuildContext context)
  {
    return Scaffold(
      appBar: AppBar(
        elevation: 8,
        centerTitle: false,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(_titulos[_index],
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text("Sistema movil con DB",
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            )
          ],
        ),
        leading: Padding(
          padding: EdgeInsets.all(20),
          child: Icon(Icons.storage_rounded, size: 20,),
        ),
        backgroundColor: colorPrincipal /*Colors.greenAccent*/,
        foregroundColor: Colors.white,
      ),
      body: _index == 0 ? Registro(): Mostrar(),
      bottomNavigationBar: BottomNavigationBar(
        items: 
        [
          BottomNavigationBarItem(icon: Icon(Icons.app_registration_rounded), label: "Registro"), // validar que el telefono empiece con +52
          BottomNavigationBarItem(icon: Icon(Icons.view_array_rounded), label: "Mostrar"),
          // BottomNavigationBarItem(icon: Icon(Icons.arrow_right), label: "Precios"), // numeros con desimales y si es posible signo de pesos
        ],
        currentIndex: _index,
        selectedItemColor: colorPrincipal,
        onTap: (index)
        {
          setState(() 
          {
            _index = index;
          });
        },
      ),
    );
  }

}