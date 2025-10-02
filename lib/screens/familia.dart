import 'package:flutter/material.dart';

class FamiliaScreen extends StatelessWidget {
  const FamiliaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Mi familia"),
        backgroundColor: const Color(0xFF6D3BB4),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: EdgeInsets.all(10.0),
        children: [
          _crearCard1(),
          SizedBox(height: 20.0),
          _crearCard2(),
          SizedBox(height: 20.0),
          _crearCard3(),
          SizedBox(height: 20.0),
          _crearCard4(),
        ],
      ),
    );
  }

  //metodo que genera una card sencilla
  Widget _crearCard1() {
    return Card(
      elevation: 10.0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
      child: Column(
        children: [
          ListTile(
            //leading: Icon(Icons.photo_album, color: const Color(0xFF6D3BB4)),
            title: Text("Mi familia"),
            subtitle: Text(
              "En mi famila somos 5 personas, mis papas, mis 2 hermanas y yo.",
            ),
          ),
        ],
      ),
    );
  }

  //metodo otra tarjeta
  Widget _crearCard2() {
    final card = Container(
      child: Column(
        children: [
          FadeInImage(
            image: AssetImage('assets/img/familia.jpg'),
            placeholder: AssetImage('assets/img/yo.gif'),
            height: 200.0,
            fit: BoxFit.cover,
          ),
          Container(
            padding: EdgeInsets.all(10.0),
            child: Text(
              "Ellos son mis papas. Mi mama se llama Anayeli y mi papa Benito. Ellos son muy importantes para mi, gracias a ellos he logrado mis metas por el apoyo que me han brindado.",
              style: TextStyle(fontSize: 14.0),
            ),
          ),
        ],
      ),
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
            offset: Offset(2.0, 10.0),
          ),
        ],
      ),
      child: ClipRRect(borderRadius: BorderRadius.circular(10.0), child: card),
    );
  }

  //metodo otra tarjeta
  Widget _crearCard3() {
    final card = Container(
      child: Column(
        children: [
          FadeInImage(
            image: AssetImage('assets/img/herm1.jpg'),
            placeholder: AssetImage('assets/img/yo.gif'),
            height: 200.0,
            fit: BoxFit.cover,
          ),
          Container(
            padding: EdgeInsets.all(10.0),
            child: Text(
              "Ella es mi hermana menor, su nombre es Camila y ella se encuenytra cursando el 3er grado de secundaria. Tambien es una persona importnte ya que puedo hablar con ella e incluso salir juntas.",
              style: TextStyle(fontSize: 14.0),
            ),
          ),
        ],
      ),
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
            offset: Offset(2.0, 10.0),
          ),
        ],
      ),
      child: ClipRRect(borderRadius: BorderRadius.circular(10.0), child: card),
    );
  }

  //metodo otra tarjeta
  Widget _crearCard4() {
    final card = Container(
      child: Column(
        children: [
          FadeInImage(
            image: AssetImage('assets/img/herm2.jpg'),
            placeholder: AssetImage('assets/img/yo.gif'),
            height: 200.0,
            fit: BoxFit.cover,
          ),
          Container(
            padding: EdgeInsets.all(10.0),
            child: Text(
              "Ella es mi hermana la mas pequeña, su nombre es Valeria y actualmente apenas tiene 2 meses de nacida",
              style: TextStyle(fontSize: 14.0),
            ),
          ),
        ],
      ),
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
            offset: Offset(2.0, 10.0),
          ),
        ],
      ),
      child: ClipRRect(borderRadius: BorderRadius.circular(10.0), child: card),
    );
  }
}
