import 'dart:math';

import 'package:flutter/material.dart';

class Validaciones 
{
  static String ? validacion(String ? cadena, String ? mod )
  {
    print("Cadena que llega: $cadena modo de llegada: $mod");
    if (cadena == null || cadena.isEmpty) return "Rellene el campo";

    RegExp condicion = RegExp(r'^$');
    String mensaje = "";

    switch (mod)
    {
      case "cor":
      // validamos correo
      condicion = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
      mensaje = "correo";
      break;
      case "user":
      // valida usuario
      condicion = RegExp(r'^\w+$');
      mensaje = "usuario";
      break;
      case "tel":
      // valida usuario
      condicion = RegExp(r"^\+52\d{10}$");
      mensaje = "telefono";
      break;
      case "nom":
      // valida usuario
      condicion = RegExp(r"^[a-zA-Z]+[a-zA-Z ]+$");
      mensaje = "nombre";
      break;
      case "pas":
      // validamos password
      condicion = RegExp(r'^[\w\d]+$');
      mensaje = "password";
      break;
      default:
      print('ERROR, VALIDACIONES: No se proporciono parametro');
      return "Error";
    }
    
    

    return !condicion.hasMatch(cadena) ? 'Ingrese $mensaje valido': null;
  }
}




