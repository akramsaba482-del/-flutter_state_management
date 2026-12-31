import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_state_management/riverpod/provider/riverpod_provider.dart';

class Riverpodview extends ConsumerWidget {
  const Riverpodview({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: Consumer(
        builder: (context, ref, child) {
          final count = ref.watch(riverpodProvider);
          return Center(child: Text("$count"),);
        },
      ),

      floatingActionButton: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.end,

          children: [
            FloatingActionButton(onPressed:() {
              
              ref.read(riverpodProvider.notifier).increment();
            },child: Icon(Icons.add),),


            FloatingActionButton(onPressed:() {
              ref.read(riverpodProvider.notifier).decrement();

            },child: Icon(Icons.cancel),)
          ],
          
        ),
      ),
    );
  }
}