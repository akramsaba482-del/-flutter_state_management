import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_state_management/provider/counter_provider.dart';
import 'package:flutter_state_management/provider/password_provider.dart';
import 'package:flutter_state_management/view/home.dart';
import 'package:flutter_state_management/view/login.dart';
import 'package:provider/provider.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
        MultiProvider(providers: [
          ChangeNotifierProvider(create:(context) => CounterProvider(),),
          ChangeNotifierProvider(create:(context) => PasswordProvider(),),
         
        ],
        child: MyApp(),)
    
    );
}

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginScreen(),
    );
  }
}