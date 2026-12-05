import 'package:flutter/material.dart';
import 'package:third_news_app/models/article_model.dart';

class DetailsScreen extends StatelessWidget {
  DetailsScreen({super.key, required this.model});
  ArticleModel model;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Story",
          style: TextStyle(
            fontWeight: .bold,
            fontSize: 34,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 2, 38, 68),
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: .start,
          children: [
            Text(
              "Top Story",
              style: TextStyle(
                color: Colors.black,
                fontSize: 27,
                fontWeight: .bold,
              ),
            ),
            Image.network(
              
              model.imageUrl,
              errorBuilder: (context, error, stackTrace) =>
                  Icon(Icons.broken_image),
            ),
            SizedBox(height: 10),
            Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  model.title,
                  style: TextStyle(
                    fontWeight: .bold,
                    color: Colors.black,
                    fontSize: 19,
                  ),
                ),
                SizedBox(height: 12),
                Text(
                  model.description,
                  style: TextStyle(fontWeight: .w500, color: Colors.grey),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
