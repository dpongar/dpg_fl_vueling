import 'package:flutter/material.dart';
import 'package:dpg_fl_vueling/screens/dpg_screens.dart';
import 'package:dpg_fl_vueling/routes/dpg_app_routes.dart';
import 'package:dpg_fl_vueling/theme/dpg_app_theme.dart';

class DpgHomeScreen extends StatelessWidget {
  const DpgHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: Column(
              children: [
                const SizedBox(height: 40),
                Image.network(
                  'https://upload.wikimedia.org/wikipedia/commons/thumb/b/b8/Logo_Vueling.svg/1200px-Logo_Vueling.svg.png',
                  height: 80,
                ),

                const SizedBox(height: 10),

                Padding(
                  padding: const EdgeInsets.all(8.0),

                  child: const Text(
                    '¡BIENVENIDO A VUELING!',
                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                  ),
                ),
                const Text(
                  'Date de alta ahora y ahorra tiempo en futuras reservas',
                  style: TextStyle(fontSize: 20),
                ),

                const SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                    height: 60,
                    child: ElevatedButton(
                      style: ButtonStyle(
                        backgroundColor: WidgetStatePropertyAll<Color>(
                          AppTheme.primaryColor,
                        ),
                      ),
                      onPressed: () {
                        Navigator.pushNamed(context, 'register');
                      },
                      child: const Text(
                        'REGISTRAME',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          color: Colors.black,
                        ),
                      ),
                    ),
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  child: Container(
                    height: 60,
                    child: ElevatedButton(
                      onPressed: null,
                      child: const Text(
                        'ACCEDER',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                TextButton(
                  onPressed: () {
                    Navigator.pushNamed(context, 'listview');
                  },
                  child: const Text(
                    'Seguir sin registro',
                    style: TextStyle(fontSize: 15, color: Colors.blue),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
