import 'package:flutter/material.dart';
import 'package:dpg_fl_vueling/screens/dpg_screens.dart';
import 'package:dpg_fl_vueling/routes/dpg_app_routes.dart';
class DpgEspaciosScreen extends StatelessWidget {
  const DpgEspaciosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Image.network(
          'https://upload.wikimedia.org/wikipedia/commons/thumb/b/b8/Logo_Vueling.svg/1200px-Logo_Vueling.svg.png',
          height: 50,
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Espacios culturales que no te puedes perder',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            Row(
              children: [
                _buildDestino('1. Parque Güell', '98 actividades', 'https://media.istockphoto.com/id/148543868/es/foto/parque-g%C3%BCell-en-barcelona-espa%C3%B1a.jpg?s=612x612&w=0&k=20&c=LY7qQ1KKk12GcYTNuTgGIucoX7BRQsNaHoevGiGfifU='), 
                _buildDestino('2. Museo del Louvre', '497 actividades', 'https://t4.ftcdn.net/jpg/03/03/50/09/360_F_303500976_NDJjj2c7RK7Q4tKtLs19h9yHEOKNcUpp.jpg'), 
              ],
            ),
            Row(
              children: [
                _buildDestino('3. Torre de Londres', '298 actividades', 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/82/London_Big_Ben_Phone_box.jpg/250px-London_Big_Ben_Phone_box.jpg'), 
                _buildDestino('4. Rijksmuseum', '99 actividades', 'https://media-cdn.tripadvisor.com/media/attractions-splice-spp-674x446/12/38/80/29.jpg'),
              ],
            ),
            _buildDestino('5. Palacio Ducal, Venecia', '227 actividades', 'https://cdn2.civitatis.com/italia/venecia/galeria/grand-canal-venise', isFullWidth: true), 
          ],
        ),
      ),
    );
  }


  Widget _buildDestino(String nombre, String actividades, String url, {bool isFullWidth = false}) {
    return Expanded(
      flex: isFullWidth ? 0 : 1, 
      child: Container(
        height: 180,
        margin: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          image: DecorationImage(
            image: NetworkImage(url),
            fit: BoxFit.cover,
          ),
        ),

        child: Stack(
          children: [
            Positioned(
              top: 10,
              left: 10,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    color: Colors.black,
                    child: Text(nombre, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),

                  
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    color: Colors.white,
                    child: Text(actividades, style: const TextStyle(fontSize: 10, color: Colors.black)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
