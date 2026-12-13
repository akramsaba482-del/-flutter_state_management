
import 'package:flutter/cupertino.dart';

class PasswordProvider extends ChangeNotifier{

  bool isHidden = true;

  void togglePassword(){
    isHidden = !isHidden;
    notifyListeners();
    
  }
}