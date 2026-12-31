import 'package:flutter_riverpod/flutter_riverpod.dart';

class RiverpodProvider extends Notifier<int>{
  @override
   build() {
    return 0;

  }

  void increment(){
    state = state + 1;

  }

  void decrement(){
    state = state - 1;

  }



}


final riverpodProvider = NotifierProvider.autoDispose<RiverpodProvider, int>(
  RiverpodProvider.new,
);

final helloProvider = Provider<int>((ref){
  return 0;
});