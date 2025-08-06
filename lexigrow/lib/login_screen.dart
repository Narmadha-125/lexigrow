import 'package:flutter/material.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

enum Role { student, staff }

class _LoginScreenState extends State<LoginScreen> {
  Role _role = Role.student;
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final rollnoController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('LexiGrow Login')),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            ToggleButtons(
              isSelected: [_role == Role.student, _role == Role.staff],
              onPressed: (int index) {
                setState(() {
                  _role = index == 0 ? Role.student : Role.staff;
                });
              },
              children: [Text('Student'), Text('Staff')],
            ),
            if (_role == Role.student)
              TextField(controller: rollnoController, decoration: InputDecoration(labelText: "Roll No")),
            TextField(controller: emailController, decoration: InputDecoration(labelText: "Email")),
            TextField(controller: passwordController, obscureText: true, decoration: InputDecoration(labelText: "Password")),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text('Login'),
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreen(role: _role.name)));
              },
            )
          ],
        ),
      ),
    );
  }
}
