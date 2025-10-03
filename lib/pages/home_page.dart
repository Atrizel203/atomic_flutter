import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import '../widgets/info_card.dart';
import '../widgets/action_button.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Demo de Atomic Design en flutter'),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const UserInfoCard(
              imageUrl: 'https://randomuser.me/api/portraits/man/75.jpg',
              name: 'Angel Mauricio Ramirez Sanchez',
              detail: 'angel.ramirez@gmail.com',
            ),

            const SizedBox(height: 32.0),

            const Text(
              'Acciones Disponibles',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const Divider(height: 24),

            ActionButton(
              icon: Icons.edit,
              label: 'Editar Perfil',
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Botón "Editar Perfil" presionado!'),
                    duration: Duration(seconds: 2),
                    backgroundColor: Colors.deepPurple,
                  ),
                );
              },
            ),

            const SizedBox(height: 12.0),

            ActionButton(
              icon: Icons.logout,
              label: 'Cerrar Sesión',
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Botón "Cerrar Sesión" presionado!'),
                    duration: Duration(seconds: 2),
                    backgroundColor: Colors.deepPurple,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
