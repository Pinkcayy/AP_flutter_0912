import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'viewmodels/pelicula.viewmodel.dart';
import 'views/pelicula.view.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => PeliculaViewModel()..fetchPeliculas(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Películas MVVM',
      theme: ThemeData(primarySwatch: Colors.purple),
      home: const PeliculaView(), // <- AQUI VA TU VISTA
    );
  }
}
