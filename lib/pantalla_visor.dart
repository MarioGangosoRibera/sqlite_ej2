import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sqlite_ej2/personasProvider.dart';
class Visor extends StatelessWidget {
  const Visor({super.key});

  @override
  Widget build(BuildContext context) {
    final personas = Provider.of<PersonasProvider>(context).personas;

    return ListView.builder(
      itemCount: personas.length,
      itemBuilder: (context, index) {
        final persona = personas[index];
        return ListTile(
          leading: CircleAvatar(child: Text(persona['edad'].toString())),
          title: Text(persona['nombre']),
          subtitle: Text('ID: ${persona['id']}'),
        );
      },
    );
  }
}
