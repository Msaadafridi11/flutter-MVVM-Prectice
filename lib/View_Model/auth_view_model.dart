import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_mvvm/Repository/auth_repository.dart';
import 'package:flutter_mvvm/Utils/Routes/routes_name.dart';
import 'package:flutter_mvvm/Utils/ulits.dart';

class AuthViewModel with ChangeNotifier {

  bool _loading = false;

  bool get loading => _loading;

  void setLoadig(bool value){
    _loading = value;
    notifyListeners();
  }

  final _myRepo = AuthRepository();

  Future<void> loginApi(dynamic data, BuildContext context)async{
    setLoadig(true);
    _myRepo.loginApi(data).then((value) {
      setLoadig(false);
      Utils.flushBarErrorMessage('Login Successfully', context);
      Navigator.pushNamed(context, RoutesName.home);
      if(kDebugMode){
        setLoadig(false);
        print(value.toString());
      }
    },).onError((error, stackTrace) {
      if(kDebugMode){
        setLoadig(false);
        Utils.flushBarErrorMessage(error.toString(), context);
        print(error.toString());
      }
    },);

  }
}