import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:loinlogoutsignu/firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(myapp());
}

class myapp extends StatelessWidget {
  const myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: registr(),
    );
  }
}

class registr extends StatefulWidget {
  const registr({super.key});

  @override
  State<registr> createState() => _registrState();
}

class _registrState extends State<registr> {
  final TextEditingController emailcontroller = TextEditingController();
  final TextEditingController passwordcontroller = TextEditingController();
  Future<void> rgistr() async {
    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: emailcontroller.text.trim(),
          password: passwordcontroller.text.trim());
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (context) => loin()));
    } catch (e) {
      print(e);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("rgistration faild")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          TextField(
            controller: emailcontroller,
            decoration: InputDecoration(
              labelText: 'Enter mail',
              border: OutlineInputBorder(),
            ),
          ),
          TextField(
            controller: passwordcontroller,
            decoration: InputDecoration(
              labelText: 'Enter passwordd',
              border: OutlineInputBorder(),
            ),
            obscureText: true,
          ),
          ElevatedButton(onPressed: rgistr, child: Text("rgistr"))
        ],
      ),
    );
  }
}

class loin extends StatefulWidget {
  const loin({super.key});

  @override
  State<loin> createState() => _loinState();
}

class _loinState extends State<loin> {
  final TextEditingController emailcontroller = TextEditingController();
  final TextEditingController passwordcontroller = TextEditingController();
  Future<void> login() async {
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: emailcontroller.text.trim(),
          password: passwordcontroller.text.trim());
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (context) => hom()));
    } catch (e) {
      print(e);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Loin faild")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          TextField(
            controller: emailcontroller,
            decoration: InputDecoration(
              labelText: 'Enter mail',
              border: OutlineInputBorder(),
            ),
          ),
          TextField(
            controller: passwordcontroller,
            decoration: InputDecoration(
              labelText: 'Enter passwordd',
              border: OutlineInputBorder(),
            ),
            obscureText: true,
          ),
          ElevatedButton(onPressed: login, child: Text("login"))
        ],
      ),
    );
  }
}

class hom extends StatefulWidget {
  const hom({super.key});

  @override
  State<hom> createState() => _homState();
}

class _homState extends State<hom> {
  void logout() async {
    await FirebaseAuth.instance.signOut();
    Navigator.pushReplacement(
        context, MaterialPageRoute(builder: (context) => loin()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Text("hom"),
          ElevatedButton(onPressed: logout, child: Text("logout"))
        ],
      ),
    );
  }
}
