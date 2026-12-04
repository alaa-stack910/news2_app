import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:news2_app/Provider/article_provider.dart';
import 'package:news2_app/Screens/search_screen.dart';
import 'package:news2_app/Widget/custom_articles.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  final String cat;
  const new({super.key, required this.cat});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [IconButton(onPressed: (){
          Navigator.push(context, MaterialPageRoute(builder: (context)=>SearchScreen()));
        }, icon: Icon(Icons.search))],
        title: Text("Daily News", style: TextStyle(color: Colors.white, fontWeight: .bold, fontSize: 30),),
        centerTitle: true,
        backgroundColor:  Colors.teal,
      ),
      body: Consumer<ArticleProvider>(builder: (context, value, child) {
        final data=value.article?.article;
        if(data==null){
          value.getCategory(category: cat);
          return Center(child: CircularProgressIndicator());
        }
        else {
          return ListView.builder(itemCount: data.length,itemBuilder: (context,index){
            return CustomArticles(ariticle: data[index]);
          });
        }
      },),
    );
  }
}