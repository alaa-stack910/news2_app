import 'package:flutter/material.dart';
import 'package:news2_app/Models/auth_model.dart';
import 'package:news2_app/Service/auth_service.dart';

class AuthProvider extends ChangeNotifier {
AuthModel? auth;
Future<bool> loginRequest({required String email, required String password}) async{
  final response=await AuthService.loginService(email: email, password: password);
  auth=response;
  return response.status;

}
Future<bool> registerRequest({required String email, required String password,
  required String name,required String phone}) async{
  final response=await AuthService.registerService(email: email, password: password, name: name, phone: phone);
  auth=response;
  return response.status;

}


}