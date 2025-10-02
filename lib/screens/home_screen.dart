import 'package:app_autobiografia/providers/menu_provider.dart';
import 'package:app_autobiografia/utilerias/icon_utiliria.dart';
import 'package:flutter/material.dart';
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("AUTOBIOGRAFIA"),
        backgroundColor: const Color(0xFF6D3BB4),
        foregroundColor: Colors.white,
      ),
      body: crearMenu(),
    );
  }

  //metodo para crear el memnu
  Widget crearMenu(){
    return FutureBuilder(
      future: menuProvider.cargaOpciones(),
      initialData: [],
      builder: (context, AsyncSnapshot<List<dynamic>> snapshot){
        return ListView(
          children: _crearItems(context, snapshot.data),
        );
      },
    );
  }

  // Método para crear los items del menú
  List<Widget> _crearItems(BuildContext context,  List<dynamic>? data){
    final List<Widget> opciones = [];

    // Verificamos que la data no sea nula
    if(data == null){
      return[
        Text('Lista vacía')
      ];
    }

    // Recorremos la data con un ciclo for
    for (var opcion in data) {
      final tempTile = ListTile(
        title: Text(opcion['texto']),
        leading: getIcon(opcion["icon"]),
        trailing: Icon(Icons.keyboard_arrow_right, color: const Color(0xFF6D3BB4),),
        onTap: (){
          Navigator.pushNamed(context, opcion["ruta"]);
        },
      );
      opciones.add(tempTile);
      opciones.add(Divider());
    }
    return opciones;
  }

}
