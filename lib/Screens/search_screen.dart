import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:news2_app/Provider/article_provider.dart';
import 'package:news2_app/Widget/custom_articles.dart';
import 'package:provider/provider.dart';

class SearchScreen extends StatelessWidget {
  const new({super.key, });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Search", style: TextStyle(color: Colors.white, fontWeight: .bold, fontSize: 30),),
        centerTitle: true,
        backgroundColor:  Colors.teal,
      ),
      body:Column(
        children: [
          SearchBar(
            hintText: "Search....",
            leading : Icon(Icons.search),
            onChanged: (value) {
              context.read<ArticleProvider>().searchNow(title: value);
            },
          ),
Consumer<ArticleProvider>(builder: (context, value, child) {
        final data=value.searchResults?.article;
        if(data==null ||data.isEmpty){
          return Center(
            
            
            
            child: Text("No results"));
        }
        else {
          return Expanded(
            child: ListView.builder(itemCount: data.length,itemBuilder: (context,index){
              return CustomArticles(ariticle: data[index]);
            }),
          );
        }
      },),

        ],
      )
      
      
      
      
       
    );
  }
}