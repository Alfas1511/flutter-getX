import 'package:flutter/material.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            flex: 1,
            child: Container(width: double.infinity, color: Colors.red[300]),
          ),
          Expanded(
            flex: 1,

            child: Container(
              width: double.infinity,
              color: Colors.green[300],
              child: Container(
                padding: EdgeInsets.all(12),
                margin: EdgeInsets.all(12),
                color: Colors.white,
                child: Column(
                  children: [
                    TextField(
                      decoration: InputDecoration(
                        hint: Text('Enter email'),
                        labelText: 'Email',
                      ),
                      keyboardType: TextInputType.emailAddress,
                    ),
                    TextField(),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            flex: 1,

            child: Container(width: double.infinity, color: Colors.blue[300]),
          ),
        ],
      ),
    );
  }
}
