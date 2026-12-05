import 'package:flutter/material.dart';
import 'package:third_news_app/models/article_model.dart';
import 'package:third_news_app/screens/details_screen.dart';

class CustomNews extends StatelessWidget {
  CustomNews({super.key, required this.model});
  ArticleModel model;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => DetailsScreen(model: model)),
        );
      },
      child: Card(
        elevation: 10,
        shape: RoundedRectangleBorder(borderRadius: .circular(10)),
        child: Column(
          mainAxisAlignment: .center,
          crossAxisAlignment: .center,
          children: [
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
            SizedBox(height: 9),
            Row(
              crossAxisAlignment: .start,
              children: [
                Icon(Icons.arrow_forward, color: Colors.black),
                SizedBox(width: 5),
                Text(
                  "Read Story",
                  style: TextStyle(
                    fontWeight: .bold,
                    color: const Color.fromARGB(255, 3, 76, 201),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
