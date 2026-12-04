import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:news2_app/Widget/custom_category.dart';

class CategoryScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Daily News", style: TextStyle(color: Colors.white, fontWeight: .bold, fontSize: 30),),
        centerTitle: true,
        backgroundColor:  Colors.teal,
      ),
      body: Center(
        child: Container(
          child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,

            children: [
              Row(
                            mainAxisAlignment: MainAxisAlignment.center,

                children: [
                CustomCategory(color: Colors.pinkAccent, category: "sports"),
                                          SizedBox(width: 20,),
        
                              CustomCategory(color: Colors.orangeAccent, category: "politics"),
        
              ],)
              ,
              SizedBox(height: 50,),
               Row(            mainAxisAlignment: MainAxisAlignment.center,

                children: [
                CustomCategory(color: const Color.fromARGB(255, 135, 130, 82), category: "science"),
                            SizedBox(width: 20,),
        
                              CustomCategory(color: Colors.brown, category: "business"),
        
              ],)
            ],
          ),
        ),
      ),
    );
  }
}