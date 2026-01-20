import 'package:dpg_fl_vueling/theme/dpg_app_theme.dart';
import 'package:flutter/material.dart';
import 'package:dpg_fl_vueling/widgets/dpg_custom_text_form_field.dart';

class DpgRegisterScreen extends StatefulWidget {
  const DpgRegisterScreen({super.key});

  @override
  State<DpgRegisterScreen> createState() => _DpgRegisterScreen();
}

class _DpgRegisterScreen extends State<DpgRegisterScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final Map<String, String> formValues = {
    'email': '',
    'contraseña': '',
    'nombre': '',
    'apellido': '',
  };

  bool _switch1 = false;
  bool _switch2 = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back),
        ),
        title: Image.network(
          'https://upload.wikimedia.org/wikipedia/commons/thumb/b/b8/Logo_Vueling.svg/1200px-Logo_Vueling.svg.png',
          height: 50,
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        child: Column(
          children: [
            Form(
              key: _formKey,
              child: Column(
                children: [
                  CustomTextFormField(
                    hintText: 'Nombre',
                    labelText: 'Nombre',
                    formProperty: 'nombre',
                    formValues: formValues,
                  ),

                  const SizedBox(height: 25),

                  CustomTextFormField(
                    hintText: 'Apellidos',
                    labelText: 'Apellidos',
                    formProperty: 'apellidos',
                    formValues: formValues,
                  ),

                  const SizedBox(height: 25),

                  CustomTextFormField(
                    hintText: 'Email',
                    labelText: 'Email',
                    keyboardType: TextInputType.emailAddress,
                    formProperty: 'email',
                    formValues: formValues,
                  ),

                  const SizedBox(height: 25),

                  CustomTextFormField(
                    hintText: 'Contraseña',
                    labelText: 'Contraseña',
                    formProperty: 'contraseña',
                    formValues: formValues,
                    obscureText: true,
                    suffixIcon: Icons.remove_red_eye,
                  ),

                  const SizedBox(height: 25),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Expanded(
                        child: Text(
                          'Acepto los Términos y condiciones y la política de privacidad de Vueling',
                        ),
                      ),
                      Switch(
                        value: _switch1,
                        onChanged: (value) {
                          _switch1 = value;
                          setState(() {});
                        },
                      ),
                    ],
                  ),

                  InkWell(
                    onTap: () {
                      if (!_formKey.currentState!.validate()) {
                        print('Formulario no valido');
                        return;
                      }
                      final registro = {
                        'formValues': formValues,
                        'switches': [_switch1, _switch2],
                      };

                      print(registro);

                      Navigator.pushNamed(context, 'listview');
                    },
                    child: Container(
                      padding: EdgeInsets.all(8),
                      margin: EdgeInsets.all(8),
                      width: double.infinity,
                      height: 50,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: AppTheme.primaryColor,
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: const Text(
                        'DARME DE ALTA',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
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
