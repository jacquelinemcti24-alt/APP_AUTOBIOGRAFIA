import 'package:flutter/material.dart';

class QuienSoyScreen extends StatelessWidget {
  const QuienSoyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("¿Quién soy?"),
        backgroundColor: const Color(0xFF6D3BB4),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //Declaracion de card
            _crearCard(),

            const SizedBox(height: 30),

            // Boton de alerta
            ElevatedButton(
              child: Text("¿Quién soy?"),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6D3BB4),
                foregroundColor: Colors.white,
                textStyle: TextStyle(fontSize: 20),
              ),
              onPressed: () {
                _mostrarAlerta(context);
              },
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF6D3BB4),
        foregroundColor: Colors.white,
        child: Icon(Icons.west),
        onPressed: () {
          Navigator.pop(context);
        },
      ),
    );
  }

  //MÉTODO QUE MUESTRA LA ALERTA 
  void _mostrarAlerta(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15.0),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Soy Jacqueline, tengo 19 años y actualmente estoy cursando la universidad. Soy una persona que le gusta pasar tiempo con mi familia y amigos, como también disfruto pasar tiempo sola, encerrada en mi cuarto. ")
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
  Widget _crearCard() {
    final card = Column(
      children: [
        FadeInImage(
          image: AssetImage(
            'assets/img/yo.jpg'),
          placeholder:
              AssetImage('assets/img/yo.gif'), 
          height: 300.0,
          fit: BoxFit.cover,
        ),
        Padding(
          padding: const EdgeInsets.all(10.0),
        ),
      ],
    );

    return Container(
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
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10.0),
        child: card,
      ),
    );
  }
}
