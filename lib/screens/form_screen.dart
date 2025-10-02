import 'package:flutter/material.dart';
import '../styles/input_styles.dart';

class FormScreen extends StatefulWidget {
  const FormScreen({super.key});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nombreController = TextEditingController();
  final _apellidoController = TextEditingController();
  final _emailController = TextEditingController();
  final _telefonoController = TextEditingController();
  final _edadController = TextEditingController();
  final _direccionController = TextEditingController();
  String? _generoSeleccionado;
  bool _aceptaTerminos = false;

  @override
  void dispose() {
    _nombreController.dispose();
    _apellidoController.dispose();
    _emailController.dispose();
    _telefonoController.dispose();
    _edadController.dispose();
    _direccionController.dispose();
    super.dispose();
  }

  String? _validarNombre(String? valor) {
    if (valor == null || valor.isEmpty) {
      return 'Este campo es requerido';
    }
    if (valor.length < 2) {
      return 'El nombre debe tener al menos 2 caracteres';
    }
    return null;
  }

  String? _validarEmail(String? valor) {
    if (valor == null || valor.isEmpty) {
      return 'El email es requerido';
    }
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(valor)) {
      return 'Ingrese un email válido';
    }
    return null;
  }

  String? _validarTelefono(String? valor) {
    if (valor == null || valor.isEmpty) {
      return 'El teléfono es requerido';
    }
    if (valor.length < 10) {
      return 'El teléfono debe tener al menos 10 dígitos';
    }
    return null;
  }

  String? _validarEdad(String? valor) {
    if (valor == null || valor.isEmpty) {
      return 'La edad es requerida';
    }
    final edad = int.tryParse(valor);
    if (edad == null) {
      return 'Ingrese un número válido';
    }
    if (edad < 18 || edad > 120) {
      return 'La edad debe estar entre 18 y 120 años';
    }
    return null;
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      if (!_aceptaTerminos) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Debe aceptar los términos y condiciones'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      if (_generoSeleccionado == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Debe seleccionar un género'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      // Mostrar datos del formulario
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Datos del Formulario'),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Nombre: ${_nombreController.text}'),
                Text('Apellido: ${_apellidoController.text}'),
                Text('Email: ${_emailController.text}'),
                Text('Teléfono: ${_telefonoController.text}'),
                Text('Edad: ${_edadController.text}'),
                Text('Género: $_generoSeleccionado'),
                Text('Dirección: ${_direccionController.text}'),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cerrar'),
            ),
          ],
        ),
      );
    }
  }

  void _limpiarFormulario() {
    _formKey.currentState!.reset();
    _nombreController.clear();
    _apellidoController.clear();
    _emailController.clear();
    _telefonoController.clear();
    _edadController.clear();
    _direccionController.clear();
    setState(() {
      _generoSeleccionado = null;
      _aceptaTerminos = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Formulario de Registro'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Nombre
              TextFormField(
                controller: _nombreController,
                decoration: AppInputStyles.getInputDecoration(
                  labelText: 'Nombre',
                  hintText: 'Ingrese su nombre',
                  prefixIcon: Icons.person,
                ),
                style: AppInputStyles.getTextStyle(),
                validator: _validarNombre,
              ),
              const SizedBox(height: 16),

              // Apellido
              TextFormField(
                controller: _apellidoController,
                decoration: AppInputStyles.getInputDecoration(
                  labelText: 'Apellido',
                  hintText: 'Ingrese su apellido',
                  prefixIcon: Icons.person_outline,
                ),
                style: AppInputStyles.getTextStyle(),
                validator: _validarNombre,
              ),
              const SizedBox(height: 16),

              // Email
              TextFormField(
                controller: _emailController,
                decoration: AppInputStyles.getInputDecoration(
                  labelText: 'Email',
                  hintText: 'correo@ejemplo.com',
                  prefixIcon: Icons.email,
                ),
                style: AppInputStyles.getTextStyle(),
                keyboardType: TextInputType.emailAddress,
                validator: _validarEmail,
              ),
              const SizedBox(height: 16),

              // Teléfono
              TextFormField(
                controller: _telefonoController,
                decoration: AppInputStyles.getInputDecoration(
                  labelText: 'Teléfono',
                  hintText: '1234567890',
                  prefixIcon: Icons.phone,
                ),
                style: AppInputStyles.getTextStyle(),
                keyboardType: TextInputType.phone,
                validator: _validarTelefono,
              ),
              const SizedBox(height: 16),

              // Edad
              TextFormField(
                controller: _edadController,
                decoration: AppInputStyles.getInputDecoration(
                  labelText: 'Edad',
                  hintText: 'Ingrese su edad',
                  prefixIcon: Icons.calendar_today,
                ),
                style: AppInputStyles.getTextStyle(),
                keyboardType: TextInputType.number,
                validator: _validarEdad,
              ),
              const SizedBox(height: 16),

              // Género (Dropdown)
              DropdownButtonFormField<String>(
                decoration: AppInputStyles.getInputDecoration(
                  labelText: 'Género',
                  hintText: 'Seleccione su género',
                  prefixIcon: Icons.wc,
                ),
                style: AppInputStyles.getTextStyle(),
                initialValue: _generoSeleccionado,
                items: const [
                  DropdownMenuItem(value: 'Masculino', child: Text('Masculino')),
                  DropdownMenuItem(value: 'Femenino', child: Text('Femenino')),
                  DropdownMenuItem(value: 'Otro', child: Text('Otro')),
                ],
                onChanged: (value) {
                  setState(() {
                    _generoSeleccionado = value;
                  });
                },
              ),
              const SizedBox(height: 16),

              // Dirección
              TextFormField(
                controller: _direccionController,
                decoration: AppInputStyles.getInputDecoration(
                  labelText: 'Dirección',
                  hintText: 'Ingrese su dirección',
                  prefixIcon: Icons.home,
                ),
                style: AppInputStyles.getTextStyle(),
                maxLines: 3,
                validator: (valor) {
                  if (valor == null || valor.isEmpty) {
                    return 'La dirección es requerida';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Checkbox de términos
              CheckboxListTile(
                title: const Text('Acepto los términos y condiciones'),
                value: _aceptaTerminos,
                onChanged: (value) {
                  setState(() {
                    _aceptaTerminos = value ?? false;
                  });
                },
                controlAffinity: ListTileControlAffinity.leading,
                activeColor: AppInputStyles.primaryColor,
              ),
              const SizedBox(height: 24),

              // Botón de enviar
              ElevatedButton(
                onPressed: _submitForm,
                style: AppInputStyles.getElevatedButtonStyle(),
                child: const Text('ENVIAR FORMULARIO'),
              ),
              const SizedBox(height: 12),

              // Botón de limpiar
              OutlinedButton(
                onPressed: _limpiarFormulario,
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                ),
                child: const Text('LIMPIAR FORMULARIO'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
