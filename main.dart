import 'package:flutter/material.dart'; // Importa los widgets de Material Design

const String usuarioValido = "JONATHAN VILLACIS"; // Usuario del examen
const String claveValida = "2611"; // Contraseña del examen
const Color verde = Color(0xFF2E7D4F); // Color principal de la aplicación

void main() {
  runApp(const MyApp()); // Inicia la aplicación
}

class MyApp extends StatelessWidget {
  const MyApp({super.key}); // Constructor con su key

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AgroInsumo',
      debugShowCheckedModeBanner: false, // Oculta la etiqueta DEBUG
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: verde), // Paleta verde
        appBarTheme: const AppBarTheme(
          backgroundColor: verde, // Fondo verde en la barra
          foregroundColor: Colors.white, // Texto blanco en la barra
        ), // Fin del AppBarTheme
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: verde, // Fondo verde en botones
            foregroundColor: Colors.white, // Texto blanco en botones
            padding: const EdgeInsets.symmetric(vertical: 16), // Tamaño del botón
          ), // Fin del styleFrom
        ), // Fin del ElevatedButtonThemeData
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(), // Borde rectangular en los campos
        ), // Fin del inputDecorationTheme
      ), // Fin del ThemeData
      home: const LoginScreen(), // Primera pantalla al iniciar
    ); // Fin del MaterialApp
  } // Fin del build
} // Fin de MyApp

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key}); // Constructor con su key

  @override
  State<LoginScreen> createState() => _LoginScreenState(); // Crea el estado
} // Fin de LoginScreen

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController ctrlUsuario = TextEditingController(); // Controlador del usuario
  final TextEditingController ctrlClave = TextEditingController(); // Controlador de la contraseña
  bool hayError = false; // Bandera para pintar de rojo si hay error

  @override
  void dispose() {
    ctrlUsuario.dispose(); // Libera el controlador de usuario
    ctrlClave.dispose(); // Libera el controlador de contraseña
    super.dispose(); // Llama al dispose original
  } // Fin de dispose

  void ingresar() {
    final String usuario = ctrlUsuario.text.trim(); // Quita espacios sobrantes
    final bool correcto = usuario == usuarioValido && ctrlClave.text == claveValida; // Compara datos

    setState(() {
      hayError = !correcto; // Si es incorrecto, activa el borde rojo
    }); // Fin de setState

    ScaffoldMessenger.of(context).hideCurrentSnackBar(); // Cierra avisos anteriores

    if (correcto) {
      // Si las credenciales son correctas, navega a Registro
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => RegistroScreen(usuario: usuario), // Envía el usuario
        ),
      );
    } else {
      // Si son incorrectas, muestra el mensaje de error
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Usuario o contraseña incorrectos')),
      );
    } // Fin del if
  } // Fin de ingresar

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Acceso · AgroInsumos')), // Título de la barra
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24), // Margen de la pantalla
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch, // Ocupa todo el ancho
          children: [
            TextField(
              controller: ctrlUsuario, // Asocia el controlador
              textCapitalization: TextCapitalization.characters, // Teclado en mayúsculas
              decoration: const InputDecoration(labelText: 'Usuario'), // Etiqueta
            ), // Fin del campo usuario
            const SizedBox(height: 16), // Espacio
            TextField(
              controller: ctrlClave, // Asocia el controlador
              obscureText: true, // Oculta los caracteres (puntos)
              decoration: InputDecoration(
                labelText: 'Contraseña', // Etiqueta
                enabledBorder: hayError
                    ? const OutlineInputBorder(borderSide: BorderSide(color: Colors.red))
                    : null, // Borde rojo si hay error
                focusedBorder: hayError
                    ? const OutlineInputBorder(borderSide: BorderSide(color: Colors.red))
                    : null, // Borde rojo si hay error
              ), // Fin de la decoración
            ), // Fin del campo contraseña
            const SizedBox(height: 24), // Espacio
            ElevatedButton(
              onPressed: ingresar, // Llama a la función de validación
              child: const Text('Ingresar'), // Texto del botón
            ), // Fin del botón
            const SizedBox(height: 24), // Espacio
            const Text(
              'Usuario: JONATHAN VILLACIS · Clave: 2611', // Texto de ayuda
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ), // Fin del texto
          ], // Fin de la lista
        ), // Fin del Column
      ), // Fin del Scroll
    ); // Fin del Scaffold
  } // Fin del build
} // Fin del estado de Login

class RegistroScreen extends StatefulWidget {
  const RegistroScreen({super.key, required this.usuario}); // Recibe el usuario
  final String usuario; // Variable para guardar el usuario

  @override
  State<RegistroScreen> createState() => _RegistroScreenState(); // Crea el estado
} // Fin de RegistroScreen

class _RegistroScreenState extends State<RegistroScreen> {
  final TextEditingController ctrlNombre = TextEditingController(); // Controlador del nombre
  final TextEditingController ctrlCedula = TextEditingController(); // Controlador de la cédula
  final TextEditingController ctrlCiudad = TextEditingController(); // Controlador de la ciudad
  String datos = ''; // Variable para mostrar los datos

  @override
  void dispose() {
    ctrlNombre.dispose(); // Libera el controlador de nombre
    ctrlCedula.dispose(); // Libera el controlador de cédula
    ctrlCiudad.dispose(); // Libera el controlador de ciudad
    super.dispose(); // Llama al dispose original
  } // Fin del dispose

  void mostrarDatos() {
    setState(() {
      // Junta los datos de los controladores en un solo texto
      datos = 'Nombre: ${ctrlNombre.text}\n'
          'Cédula: ${ctrlCedula.text}\n'
          'Ciudad: ${ctrlCiudad.text}';
    }); // Fin del setState
  } // Fin de mostrarDatos

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registro de Cliente')), // Título de la barra
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24), // Margen de la pantalla
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Bienvenido, ${widget.usuario}', // Saludo usando el dato recibido
              style: const TextStyle(
                color: verde, // Color verde
                fontWeight: FontWeight.bold, // Negrita
                fontSize: 18,
              ),
            ), // Fin del saludo
            const SizedBox(height: 16), // Espacio
            TextField(
              controller: ctrlNombre, // Asocia el controlador
              decoration: const InputDecoration(labelText: 'Nombre completo'),
            ), // Fin del campo nombre
            const SizedBox(height: 16), // Espacio
            TextField(
              controller: ctrlCedula, // Asocia el controlador
              keyboardType: TextInputType.number, // Teclado numérico
              decoration: const InputDecoration(labelText: 'Cédula'),
            ), // Fin del campo cédula
            const SizedBox(height: 16), // Espacio
            TextField(
              controller: ctrlCiudad, // Asocia el controlador
              decoration: const InputDecoration(labelText: 'Ciudad'),
            ), // Fin del campo ciudad
            const SizedBox(height: 24), // Espacio
            ElevatedButton(
              onPressed: mostrarDatos, // Llama a la función que arma los datos
              child: const Text('Mostrar datos'), // Texto del botón
            ), // Fin del botón
            const SizedBox(height: 24), // Espacio
            if (datos.isNotEmpty) // Solo muestra la tarjeta si hay datos
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text('DATOS REGISTRADOS\n\n$datos'), // Muestra el resultado
                ), // Fin del Padding
              ), // Fin de la Card
          ], // Fin de la lista
        ), // Fin del Column
      ), // Fin del Scroll
    ); // Fin del Scaffold
  } // Fin del build
} // Fin del estado de Registro