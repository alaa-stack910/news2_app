import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:news2_app/Provider/auth_provider.dart';
import 'package:news2_app/Screens/login_screen.dart';
import 'package:news2_app/Widget/custom_textfield.dart';
import 'package:provider/provider.dart';

class RegisterScreen extends StatelessWidget {
  final emailController=TextEditingController(); 
   final passwordController=TextEditingController();
      final nameController=TextEditingController();
   final phoneController=TextEditingController();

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
              Text("Sign Up", style: TextStyle(color: Colors.teal, fontWeight:.bold,fontSize: 30 ),),
              SizedBox(height: 5,),

        Text("Enter your data", style: TextStyle(color: Colors.grey, fontWeight:.bold,fontSize: 20 ),),
              SizedBox(height: 15,),

              Form(
                key: formKey,
                child: Column(
                  children: [
CustomTextfield(controller: emailController, icon: Icons.email, label: "Email"),
SizedBox(height: 15,),
CustomTextfield(controller: phoneController, icon: Icons.phone, label: "Phone"),
SizedBox(height: 15,),
CustomTextfield(controller: nameController, icon: Icons.person, label: "Name"),
SizedBox(height: 15,),

CustomTextfield(controller: passwordController, icon: Icons.lock, label: "Password", obscure: true,icon2: Icons.visibility_off,),
              SizedBox(height: 20,),
ElevatedButton(onPressed: ()async{
  if(formKey.currentState!.validate()){
    final success=await provider.registerRequest(name: nameController.text,phone: phoneController.text,email: emailController.text, password: passwordController.text);
ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(provider.auth?.message?? "error Message")
,backgroundColor: success?Colors.green:Colors.red,));
    if(success){
      Navigator.push(context, MaterialPageRoute(builder: (context)=>LoginScreen()));
    }
  }
}, child: Text("Sign Up"))

                  ],
                ))
                ,

              SizedBox(height: 15,),
Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
                Text("Already have account ?",),
                              GestureDetector(
                                onTap: (){
                                        Navigator.push(context, MaterialPageRoute(builder: (context)=>LoginScreen()));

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