// funciones globales, se pueden usar en cualquier archivo donde importe esta clase:
// import 'dart:ui';

import 'package:flutter/material.dart';

TextStyle vEncabezados({double sizeTex = 24.0, Color colorTex = Colors.black})
  {
    return TextStyle(
      fontWeight: FontWeight.bold, // letra negrita
      color: colorTex,
      fontSize: sizeTex,
      shadows: [
        Shadow(
          color: Colors.grey, // color de la sombra
          offset: Offset(2.2, 2.2), // desplazamiento de la sombra
          blurRadius: 2.0
        )
      ]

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
  const Color colorPrincipal = const Color.fromARGB(255, 4, 91, 7);
  const Color colorFondo = const Color.fromARGB(255, 179, 243, 181);

void snackbarNot({String contenido = "Error", Color colorBar = const Color.fromARGB(255, 56, 97, 48), required BuildContext contextM})
  {
    try
    {
      ScaffoldMessenger.of(contextM).showSnackBar(
        SnackBar(
          content: Text(contenido),
          backgroundColor: colorBar,
          behavior: SnackBarBehavior.floating,
          )
      );
    }
    catch (e)
    {
      print("Error en notificaciones: $e");
    }
    
  }