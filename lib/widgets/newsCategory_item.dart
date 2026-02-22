import 'package:flutter/material.dart';

import '../data/data.dart';
import '../model/newsCategory.dart';
import '../screens/categoryNewsScreen.dart';
class CategoryItem extends StatelessWidget {
  List<NewsCategory> newsCategory;

  CategoryItem({super.key, required this.newsCategory});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 110,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: newsCategory!.length,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemBuilder: (context, index) {
          final category = newsCategory[index];
          return Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Column(
              children: [
                InkWell( onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => CategoryNewsScreen(category: category.name.toLowerCase()),
                    ),
                  );
                },
                  child: CircleAvatar(
                    radius: 40,
                    backgroundImage: AssetImage(newsCategory[index].imagePath),
                  ),
                ),
                 SizedBox(height: 6),
                Text(newsCategory[index].name),
              ],
            ),
          );
        },
      ),
    );
  }
}