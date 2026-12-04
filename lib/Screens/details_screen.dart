import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:news2_app/Models/article_model.dart';

class DetailsScreen extends StatelessWidget {
  final ArticleModel articleModel;
  const new({super.key,required this.articleModel});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
 appBar: AppBar(
       
        title: Text("Story", style: TextStyle(color: Colors.white, fontWeight: .bold, fontSize: 30),),
        centerTitle: true,
        backgroundColor:  Colors.teal,
      ),
      body:  
     Container(
        
        child: Column(
          children: [

    
Image.network(fit: BoxFit.cover ,width: double.infinity,height: 300,articleModel.urlToImage, errorBuilder: (context, error, stackTrace) {
        return Container(height:  300, color: Colors.white,);
      },),
      Text(articleModel.title,style: TextStyle(color: Colors.black,fontWeight: .bold,fontSize:25),),
      Text(articleModel.description,style: TextStyle(color: Colors.grey,fontSize:15),),
      Row(
        children: [
          Row(children: [
            Icon(Icons.person,size: 15, color:  Colors.blue,),
            Text(articleModel.author,style: TextStyle(color: Colors.blue,fontWeight: .bold,fontSize:15),),
          
          ],),
SizedBox(width:  500,),
          Row(children: [
        Icon(Icons.schedule,size: 25, color:  Colors.blue,),
        Text(articleModel.publishedAt,style: TextStyle(color: Colors.blue,fontWeight: .bold,fontSize:15),),
      
      ],),
        ],
      ),


SizedBox(height:  40,),

Container( height: 4, color: Colors.blueGrey,)
,
SizedBox(height:  40,)
       , Text(articleModel.content,style: TextStyle(fontWeight: .bold,fontSize:20),),

          ],
        ),
      
    )
    );
  }
}