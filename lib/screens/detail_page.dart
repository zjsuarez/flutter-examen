import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  final int index;
  final String text;

  const DetailPage(this.index, this.text);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
          child: Column(
        children: [
          Text('Nombre tarea: ' + text),
          Text('Index:' + index.toString()),
        ],
      )),
    );
  }
}
