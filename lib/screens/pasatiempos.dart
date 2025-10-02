import 'package:flutter/material.dart';

//PARA ABRIR SE PONE stles
class PasatiemposScreen extends StatelessWidget {
  const PasatiemposScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Pasatiempos"),
        backgroundColor: const Color(0xFF6D3BB4),
        foregroundColor: Colors.white,
        actions: [
          Container(
            margin: EdgeInsets.only(right: 10.0),
            child: CircleAvatar(
              backgroundImage: AssetImage('assets/img/yo.jpg'),
            ),
          ),
          Container(
            margin: EdgeInsets.only(right: 10.0),
            child: CircleAvatar(
              child: Text('JMC'),
              backgroundColor: const Color.fromARGB(255, 184, 151, 231),
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          _crearCard(context),
          const SizedBox(height: 20),
          _crearCard2(context),
          const SizedBox(height: 20),
          _crearCard3(context),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

//MÉTODO QUE MUESTRA LA ALERTA PELICULAS
void _mostrarAlertaP(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: Text("Peliculas"),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15.0),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Uno de mis pasatiempos es ver peliculas, me gutran las pekiculas de accion y fantasia; pero la saga de Rapidos Y Furiosos es una de mis favoritas",
            ),
          ],
        ),
        actions: [
          TextButton(
            child: Text("Cerrar"),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
        ],
      );
    },
  );
}

//MÉTODO QUE CREA LA CARD
Widget _crearCard(BuildContext context) {
  final card = Column(
    children: [
      FadeInImage(
        image: NetworkImage('https://wallpapercave.com/wp/wp9305508.jpg'),
        placeholder: AssetImage('assets/img/yo.gif'),
        height: 200.0,
        fit: BoxFit.cover,
      ),
      const SizedBox(height: 10),
      ElevatedButton(
        child: Text("Películas"),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF6D3BB4),
          foregroundColor: Colors.white,
        ),
        onPressed: () {
          _mostrarAlertaP(context); // aquí abre solo la alerta de películas
        },
      ),
    ],
  );

  return Container(
    margin: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(10.0),
      boxShadow: [
        BoxShadow(
          color: Colors.black26,
          blurRadius: 10.0,
          spreadRadius: 2.0,
          offset: Offset(2.0, 5.0),
        ),
      ],
    ),
    child: ClipRRect(borderRadius: BorderRadius.circular(10.0), child: card),
  );
}


//LEER
//MÉTODO QUE MUESTRA LA ALERTA
void _mostrarAlertaL(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: Text("Lectura"),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15.0),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Otro de mis pasatiempos es leer libros juveniles, mi libro favorito es Boulevard de Flor M. Salvador y el que actualmente estoy leyendo se llama Nada Nunca Termina, Pero Hay Que Decir Adiós de Alberto Villarreal",
            ),
          ],
        ),
        actions: [
          TextButton(
            child: Text("Cerrar"),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
        ],
      );
    },
  );
}

//MÉTODO QUE CREA LA CARD
Widget _crearCard2(BuildContext context) {
  final card = Column(
    children: [
      FadeInImage(
        image: NetworkImage('https://imag.lecturalia.com/blog/images/libros/los-protagonistas-de-boulevard-hasley-y-luke-cogiendose-de-la-mano.jpg'),
        placeholder: AssetImage('assets/img/yo.gif'),
        height: 200.0,
        fit: BoxFit.cover,
      ),
      const SizedBox(height: 10),
      ElevatedButton(
        child: Text("Lectura"),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF6D3BB4),
          foregroundColor: Colors.white,
        ),
        onPressed: () {
          _mostrarAlertaL(context); // alerta de lectura
        },
      ),
    ],
  );

  return Container(
    margin: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(10.0),
      boxShadow: [
        BoxShadow(
          color: Colors.black26,
          blurRadius: 10.0,
          spreadRadius: 2.0,
          offset: Offset(2.0, 5.0),
        ),
      ],
    ),
    child: ClipRRect(borderRadius: BorderRadius.circular(10.0), child: card),
  );
}

//Escuela
//MÉTODO QUE MUESTRA LA ALERTA
void _mostrarAlertaE(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: Text("Lectura"),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15.0),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Ahora un nuevo pasatiempo es ir a la escuela, me gusta ir y aprender aunque hay veces que se ne dificultan los temas pero trato de entenderlos y a veces con mis compañeros nos quedamos a estudiar para los examenes",
            ),
          ],
        ),
        actions: [
          TextButton(
            child: Text("Cerrar"),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
        ],
      );
    },
  );
}

//MÉTODO QUE CREA LA CARD
Widget _crearCard3(BuildContext context) {
  final card = Column(
    children: [
      FadeInImage(
        image: NetworkImage('https://cideteq.mx/wp-content/uploads/2023/02/UTSJR-1024x640.jpg'),
        placeholder: AssetImage('assets/img/yo.gif'),
        height: 200.0,
        fit: BoxFit.cover,
      ),
      const SizedBox(height: 10),
      ElevatedButton(
        child: Text("Escuela"),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF6D3BB4),
          foregroundColor: Colors.white,
        ),
        onPressed: () {
          _mostrarAlertaE(context); // alerta de lectura
        },
      ),
    ],
  );

  return Container(
    margin: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(10.0),
      boxShadow: [
        BoxShadow(
          color: Colors.black26,
          blurRadius: 10.0,
          spreadRadius: 2.0,
          offset: Offset(2.0, 5.0),
        ),
      ],
    ),
    child: ClipRRect(borderRadius: BorderRadius.circular(10.0), child: card),
  );
}
