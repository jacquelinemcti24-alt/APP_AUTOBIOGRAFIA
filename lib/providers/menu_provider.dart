import "dart:convert";
import 'package:flutter/services.dart' show rootBundle;

class _MenuProvider{
  //Lista de opciones del menu
  List<dynamic> opciones = [];
  //Declaramos el constructor privado

  _MenuProvider();
    //cargamos el json y lo decodifica en una lista de dart
    Future<List<dynamic>> cargaOpciones() async{
      final resp = 
      await rootBundle.loadString("assets/menu_opts.json");
      Map opcionesMapa = json.decode(resp);
      opciones = opcionesMapa["rutas"];
      return opciones;
    }
  }




final menuProvider = _MenuProvider();