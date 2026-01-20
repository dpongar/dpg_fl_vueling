import 'package:flutter/material.dart';
import 'package:dpg_fl_vueling/screens/dpg_screens.dart';
import 'package:dpg_fl_vueling/routes/dpg_app_routes.dart';
class DpgListviewScreen extends StatelessWidget {
  const DpgListviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        //Sin flecha de retroceso
        automaticallyImplyLeading: false,
        title: const Text('Mas opciones'),
        actions: [
          const Padding(
            padding: EdgeInsets.only(right: 16),
            child: CircleAvatar(child: Icon(Icons.person)),
          ),
        ],
      ),

      body: ListView(
        children: [
          ListTile( 
            leading: Icon(Icons.local_hotel_rounded),
            trailing: const Icon(Icons.arrow_forward),
            title: const Text(
              'RESERVAS',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            onTap: () => _showReservasDialog(context),
          ),

          const Divider(),

          ListTile(
            leading: Icon(Icons.bus_alert_rounded),
            trailing: const Icon(Icons.arrow_forward),
            title: const Text(
              'ATRACCIONES TURISTICAS',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            onTap: () {
              Navigator.pushNamed(context, 'atracciones');
            },
          ),
          const Divider(),
          ListTile(
            leading: Icon(Icons.museum_rounded),
            trailing: const Icon(Icons.arrow_forward),
            title: const Text(
              'ESPACIOS CULTURALES',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            onTap: () {
              Navigator.pushNamed(context, 'espacios');
            },
          ),
          const Divider(),
        ],
      ),
    );
  }


  void _showReservasDialog(BuildContext context){
    showDialog(
      context: context, 
      builder: (context) => AlertDialog(
        title: const Text('Aviso', style: TextStyle(fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('El sistema de reservas está deshabilitado en estos momentos'),
            const SizedBox(height: 20),
            Image.network(
                      'https://www.aireuropa.com/.imaging/mte/aireuropa-theme/700/dam/Imagenes/737-8_2.jpg/jcr:content/737-8_2.jpg',
                      height: 200,
                    ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context), 
            child: const Text('Cancelar')
            ),
        ],
      )
      );
  }
}
