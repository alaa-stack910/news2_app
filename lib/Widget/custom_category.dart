import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:news2_app/Provider/article_provider.dart';
import 'package:news2_app/Screens/home_screen.dart';
import 'package:provider/provider.dart';

class CustomCategory extends StatelessWidget {
  final String category;
  final Color color;
  const new({super.key,required this.color, required this.category});

  @override
  Widget build(BuildContext context) {
   

    return GestureDetector(
      onTap: (){
        context.read<ArticleProvider>().article=null;
        Navigator.push(context, MaterialPageRoute(builder: (context)=>HomeScreen(cat: category,)));
      },
      child: Container(
        width:  400,
     height: 100,
     decoration: BoxDecoration(borderRadius: BorderRadius.circular(20),
     color: color),
     child: Center(child: Text(category, style: TextStyle(color: Colors.white, fontSize: 20),)),
      ),
    );
  }
}