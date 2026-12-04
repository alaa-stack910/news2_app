import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:news2_app/Models/article_model.dart';
import 'package:news2_app/Screens/details_screen.dart';

class CustomArticles extends StatelessWidget {
  final ArticleModel ariticle;
  const new({super.key, required this.ariticle});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>DetailsScreen(articleModel: ariticle)));
      },
      child: Card(
        elevation:  20,
        child: Container(
          width:  800,
          height:  400,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
          child: Column(
            children: [
      
      ClipRRect(borderRadius: BorderRadius.circular(20),child: 
      Image.network(fit:BoxFit.cover , width: 1400,height: 150,ariticle.urlToImage, errorBuilder: (context, error, stackTrace) {
          return Container(height:  150, color: Colors.white,);
        },),
      ),
        Text(ariticle.title,style: TextStyle(color: Colors.black,fontWeight: .bold,fontSize:25),),
        Text(ariticle.description,style: TextStyle(color: Colors.grey,fontSize:15),),
        Row(children: [
          Icon(Icons.arrow_right_alt_rounded,size: 25, color:  Colors.blue,),
          Text("Read more",style: TextStyle(color: Colors.blue,fontWeight: .bold,fontSize:15),),
        
        ],)
            ],
          ),
        ),
      ),
    );
  }
}