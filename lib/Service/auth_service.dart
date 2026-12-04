import 'package:dio/dio.dart';
import 'package:news2_app/Models/auth_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static Dio dio=Dio();
  static Future<AuthModel> loginService({required String email, required String password}) async{
    try {
      Response response=await dio.post("https://e-shoppingapi.runasp.net/api/auth/login",
      data: {"Email":email,"Password":password});
      AuthModel model=await AuthModel.formJson(response.data);

      if(model.status){
      SharedPreferences prefs=await SharedPreferences.getInstance();
      await prefs.setString("token", model.data!["token"]);

      }
      return model;
    }

    on DioException catch(error){
      throw Exception(error.message);

    }
    on Exception catch(error){
      throw Exception(error.toString());
      
    }
  }


  static Future<AuthModel> registerService({required String email, required String password,
  required String name,required String phone}) async{
    try {
      Response response=await dio.post("https://e-shoppingapi.runasp.net/api/auth/register",
      data: {"Email":email,"Password":password, "Name":name,"Phone":phone});
     
      return AuthModel.formJson(response.data);;
    }

    on DioException catch(error){
      throw Exception(error.message);

    }
    on Exception catch(error){
      throw Exception(error.toString());
      
    }
  }
}