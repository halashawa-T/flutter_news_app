import 'package:flutter/material.dart';
import 'package:flutter_news/model/generalNews.dart';
import '../data/data.dart';
import '../widgets/generalNews_item.dart';
import '../widgets/newsCategory_item.dart';
import '../network/api_service.dart';


class NewsScreen extends StatelessWidget {
  final ApiService apiService = ApiService();

   NewsScreen({super.key});

  @override
  Widget build(BuildContext context) {


    return Scaffold(
      appBar: AppBar(title: const Text("News App"),centerTitle: true,),

     body: FutureBuilder<List<GeneralNews>>(
         future: apiService.getNews(),
         builder: (context, snapshot) {
           if (snapshot.connectionState == ConnectionState.waiting) {
             return const Center(child: CircularProgressIndicator());
           }

           if (snapshot.hasError) {
             //return const Center(child: Text("Error fetching news"));
             return Center(
               child: Text(snapshot.error.toString()),
             );
           }

           final news = snapshot.data!;

           return CustomScrollView(
    slivers: [


    SliverToBoxAdapter(
    child: CategoryItem(
      newsCategory: newsCategory,
    ),
    ),


    SliverList(
    delegate: SliverChildBuilderDelegate(
    (context, index) {
    final item = news[index];

    return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 12),
    child: GeneralItem(
    id: item.id,

    imagePath: item.urlToImage,
    description: item.description,
    ),
    );
    },
    childCount: news.length,
    ),
    ),
    ],
    );
         },
     ),
    );
  }
}