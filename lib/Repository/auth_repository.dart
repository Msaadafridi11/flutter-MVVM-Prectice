import 'package:flutter_mvvm/Data/Network/BaseApiService.dart';
import 'package:flutter_mvvm/Data/Network/NetworkApiService.dart';
import 'package:flutter_mvvm/Resourcess/app_url.dart';

class AuthRepository {
  Baseapiservice _apiServices= Networkapiservice();
  Future<dynamic> loginApi(dynamic data)async{
    try{
      dynamic response = await _apiServices.getPostApiResponse(AppUrl.loginApiEndPoint, data);
      return response;
    }catch(e){
      throw e;
    }
  }

  Future<dynamic> registerApi(dynamic data)async{
    try{
      dynamic response = await _apiServices.getPostApiResponse(AppUrl.loginApiEndPoint, data);
      return response;
    }catch(e){
      throw e;
    }
  }
}