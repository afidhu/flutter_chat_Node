import 'package:flutter/material.dart';

import '../customUi/countrypage.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}
final title ='enter your phone number';
class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(title.toUpperCase(),
          style: TextStyle(color: Colors.green, fontWeight: FontWeight.w500),),
      ),
      body: Container(
        child: Column(
          children: [
            SizedBox(
              height: 400,
              child: CountryPage(),
            )
          ],
        ),
      ),
    );
  }
}
