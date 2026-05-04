import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // Titulo de la app
        title: const Text('Home'),
      ),
      // Padding para que el elevaedbutton de abajo no esté tocando el suelo
      body: Padding(
        padding: const EdgeInsets.only(bottom: 20),
        // Center para poner la imagen de usuario y container con los textos en el centro
        child: Center(
            child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Row con la imagen del usuario y el container con los textos
            Row(
              spacing: 5,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Imagen del usuario
                Image(
                  image: AssetImage('justinpage.com/usericon.png'),
                  width: 40,
                  height: 40,
                ),
                // Container con textos
                Container(
                    padding: EdgeInsets.all(5),
                    decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 99, 98, 98)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text('Texto 1',
                            style:
                                TextStyle(fontSize: 10, color: Colors.black12)),
                        Text('Texto 2',
                            style:
                                TextStyle(fontSize: 10, color: Colors.black12))
                      ],
                    ))
              ],
            ),
            // Spacer para mandar el botón de listado de tareas abajo del todo
            Spacer(
              flex: 2,
            ),
            ElevatedButton(
                onPressed: () {},
                child: Text('Listado de tareas',
                    style:
                        TextStyle(fontSize: 20, fontWeight: FontWeight.w700)))
          ],
        )),
      ),
    );
  }
}
