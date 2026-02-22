import 'package:flutter/material.dart';
import '../network/api_service.dart';
import '../model/generalNews.dart';
import '../widgets/generalNews_item.dart';

class CategoryNewsScreen extends StatelessWidget {
  final String category;
  final ApiService apiService = ApiService();

  CategoryNewsScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(category.toUpperCase())),
      body: FutureBuilder<List<GeneralNews>>(
        future: apiService.getNews(category: category),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          }

          final news = snapshot.data!;

          return ListView.builder(
            itemCount: news.length,
            itemBuilder: (context, index) {
              final item = news[index];
              return GeneralItem(
                id: item.id,
                imagePath: item.urlToImage,
                description: item.description,
              );
            },
          );
        },
      ),
    );
  }
}