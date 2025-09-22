import 'package:flutter/material.dart';
import 'package:jwt_ucompesar/data/repository.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const Login(),
    );
  }
}

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  String usuario = '';
  Repository repository = Repository();
  late TextEditingController _emailCtrl;
  late TextEditingController _passwordCtrl;

  @override
  void initState() {
    repository.save('');
    _emailCtrl = TextEditingController(text: '');
    _passwordCtrl = TextEditingController(text: '');

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Padding(padding: const EdgeInsets.all(8.0), child: _email()),
          Padding(padding: const EdgeInsets.all(8.0), child: _pass()),
          botonLogin(),
        ],
      ),
    );
  }

  Widget _pass() {
    final GlobalKey key = GlobalKey();
    return TextFormField(
      key: key,
      enabled: true,
      keyboardType: TextInputType.text,
      obscureText: true,
      controller: _passwordCtrl,
      style: TextStyle(
        fontSize: 14,
        color: Colors.black,
        fontWeight: FontWeight.bold,
      ),
      decoration: InputDecoration(
        fillColor: Colors.transparent,
        focusColor: Colors.transparent,
        prefixIconColor: Colors.black,
        prefixIcon: Icon(Icons.password_rounded, color: Colors.black),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: BorderSide(color: Colors.black),
        ),
        // hintStyle: TextStyle(color: lightColorScheme.secondary),
        hintText: 'Ingresa tu contraseña',
        filled: true,
      ),
      onChanged: (value) {},
    );
  }

  Widget _email() {
    final GlobalKey key = GlobalKey();
    return TextFormField(
      key: key,
      enabled: true,
      keyboardType: TextInputType.emailAddress,
      controller: _emailCtrl,
      style: TextStyle(
        fontSize: 14,
        color: Colors.black,
        fontWeight: FontWeight.bold,
      ),
      decoration: InputDecoration(
        fillColor: Colors.transparent,
        focusColor: Colors.transparent,
        prefixIconColor: Colors.black,
        prefixIcon: Icon(Icons.email, color: Colors.black),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: BorderSide(color: Colors.black),
        ),
        // hintStyle: TextStyle(color: lightColorScheme.secondary),
        hintText: 'Ingresa tu email',
        filled: true,
      ),
      onChanged: (value) {},
    );
  }

  botonLogin() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: OutlinedButton(
        onPressed: () {
          getToken();
        },
        style: OutlinedButton.styleFrom(
          side: const BorderSide(),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        child: SizedBox(
          //width: context.getSize().width * 0.25,
          child: const Center(child: Text('Login')),
        ),
      ),
    );
  }

  void getToken() async {
    final q = await repository.serviceLogin();
    repository.save(q.accessToken);
    repository.serviceUser();
  }
}
