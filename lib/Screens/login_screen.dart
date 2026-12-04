import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:news2_app/Provider/auth_provider.dart';
import 'package:news2_app/Screens/category_screen.dart';
import 'package:news2_app/Screens/register_screen.dart';
import 'package:news2_app/Widget/custom_textfield.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatelessWidget {
  final emailController=TextEditingController(); 
   final passwordController=TextEditingController();
final formKey=GlobalKey<FormState>();
   new({super.key});

  @override
  Widget build(BuildContext context) {
    final provider=context.read<AuthProvider>();
    return Scaffold(
      body: Container(
        child: Column(
          children: [
            Image.asset(width: 150,height: 150,"lib/assetss/OIP.webp"),
            SizedBox(height: 15,)

          ,Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Login", style: TextStyle(color: Colors.teal, fontWeight:.bold,fontSize: 30 ),),
              SizedBox(height: 5,),

        Text("Enter your data", style: TextStyle(color: Colors.grey, fontWeight:.bold,fontSize: 20 ),),
              SizedBox(height: 15,),

              Form(
                key: formKey,
                child: Column(
                  children: [
CustomTextfield(controller: emailController, icon: Icons.email, label: "Email"),
SizedBox(height: 15,),
CustomTextfield(controller: passwordController, icon: Icons.lock, label: "Password", obscure: true,icon2: Icons.visibility_off,),
              SizedBox(height: 20,),
ElevatedButton(onPressed: ()async{
  if(formKey.currentState!.validate()){
    final success=await provider.loginRequest(email: emailController.text, password: passwordController.text);
ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(provider.auth?.message?? "error Message")
,backgroundColor: success?Colors.green:Colors.red,));
    if(success){
      Navigator.push(context, MaterialPageRoute(builder: (context)=>CategoryScreen()));
    }
  }
}, child: Text("Login"))

                  ],
                ))
                ,

              SizedBox(height: 15,),
Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
                Text("Don't have account ?",),
                              GestureDetector(
                                onTap: (){
                                        Navigator.push(context, MaterialPageRoute(builder: (context)=>RegisterScreen()));

                                }
                                ,child: Text("Login", style: TextStyle(color: Colors.teal, fontWeight:.bold),)),


],)
            ],
            
          )
          ],
        ),
      ),
    );
  }
}