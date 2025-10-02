import 'package:flutter/material.dart';

// Mapa con los iconos que usarás
final _icons = <String, IconData>{
  "person_outline": Icons.person_outline,
  "favorite_border": Icons.favorite_border,
  "family_restroom_outlined": Icons.family_restroom_outlined,
};

// Función que retorna el Icon según el nombre
Icon getIcon(String nombreIcono) {
  return Icon(
    _icons[nombreIcono] ?? Icons.help_outline, // ícono por defecto si no existe
    color: const Color(0xFF6D3BB4),
  );
}
