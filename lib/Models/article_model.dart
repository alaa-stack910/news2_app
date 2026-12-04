class ArticleModel {
  final String author;
  final String title; 
    final String description; 
  final String url; 
  final String urlToImage; 
  final String publishedAt; 
  final String content;

  new({required this.author, required this.title, required this.description, required this.url, required this.urlToImage, required this.publishedAt, required this.content}); 

}
class Article{
  final List<ArticleModel> article;

  new({required this.article});

factory Article.formJson(Map<String,dynamic>json){
  final temp=json["articles"].map<ArticleModel>((model)=>ArticleModel(
    author: model["author"]??"", 
    title: model["title"]??"",
     description: model["description"]??"", 
     url: model["url"]??"",
      urlToImage: model["urlToImage"]??"",
       publishedAt: model["publishedAt"]??"",
        content: model["content"]??"")).toList();
        return Article(article: temp);
}
}







//  "articles": [
//         {
//             "source": {
//                 "id": null,
//                 "name": "CNBC"
//             },
//             "author": "Jenni Reid, Jenny Lee, Ananya Chetia",
//             "title": "Stock futures decline on Nvidia drop, encryption security concerns: Live updates - CNBC",
//             "description": "Stock futures were lower Thursday, weighed by a decline in Nvidia as well as concerns that artificial intelligence could threaten current cybersecurity infrastructure.",
//             "url": "https://www.cnbc.com/2026/12/02/stock-market-today-live-updates.html",
//             "urlToImage": "https://image.cnbcfm.com/api/v1/image/108560750-1796051228015-gettyimages-2307058832-AFP_D9373ZM.jpeg?v=1796051861&w=1920&h=1080",
//             "publishedAt": "2026-12-03T12:33:45Z",
//             "content": "Stock futures were lower on Thursday, weighed by a decline in Nvidia as well as concerns that artificial intelligence could threaten current cybersecurity infrastructure. \r\nS&amp;P 500 futures fell 1… [+2537 chars]"
//         },