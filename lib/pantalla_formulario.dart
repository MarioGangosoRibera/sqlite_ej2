import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sqlite_ej2/personasProvider.dart';

class Formulario extends StatelessWidget {
  const Formulario({super.key});

  @override
  Widget build(BuildContext context) {
    final nombreController = TextEditingController();
    final edadController = TextEditingController();
    final provider = Provider.of<PersonasProvider>(context, listen: false);

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          TextFormField(
            decoration: const InputDecoration(labelText: 'Nombre'),
            controller: nombreController,
          ),
          TextFormField(
            decoration: const InputDecoration(labelText: 'Edad'),
            controller: edadController,
            keyboardType: TextInputType.number,
          ),
          Row(
            children: [
              ElevatedButton(
                onPressed: () {
                  provider.anadirPersona(nombreController.text, int.parse(edadController.text));
                  nombreController.clear();
                  edadController.clear();
                },
                child: const Text('Enviar'),
              ),
              ElevatedButton(
                onPressed: () {
                  provider.modificarPersona(nombreController.text, int.parse(edadController.text));
                  nombreController.clear();
                  edadController.clear();
                },
                child: const Text('Modificar edad'),
              ),
              ElevatedButton(
                onPressed: () {
                  provider.borrarPersona(nombreController.text, int.parse(edadController.text));
                  nombreController.clear();
                  edadController.clear();
                },
                child: const Text('Borrar'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
