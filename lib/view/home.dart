import 'package:flutter/material.dart';
import 'package:flutter_state_management/provider/counter_provider.dart';
import 'package:provider/provider.dart';

class Home extends StatefulWidget {
  const new({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("State management"),
        backgroundColor: Colors.green,
      ),
      body: Center(
        child: Consumer<CounterProvider>(builder:(context, value, child) {
          return Text(
            value.count.toString(),

            style: TextStyle(fontSize: 30,
            fontWeight: FontWeight.bold),
          );
          
        },),
      ),

      floatingActionButton: OverflowBar(
        children: [
          IconButton(onPressed:() {
            context.read<CounterProvider>().increment();
            
          }, icon: Icon(Icons.add)),


           IconButton(onPressed:() {
            context.read<CounterProvider>().decrement();
            
          }, icon: Icon(Icons.cancel)),
        ],
      ),
    );
  }
}