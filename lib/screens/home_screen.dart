import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:third_news_app/providers/article_provider.dart';
import 'package:third_news_app/screens/search_screen.dart';
import 'package:third_news_app/widgets/custom_news.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key, required this.category});
  final String category;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SearchScreen()),
              );
            },
            icon: Icon(Icons.search, size: 30, color: Colors.white),
          ),
        ],
        centerTitle: true,
        title: Text(
          "Daily News",
          style: TextStyle(
            fontWeight: .bold,
            fontSize: 34,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 2, 38, 68),
      ),
      body: Consumer<ArticleProvider>(
        builder: (context, value, child) {
          final data = value.model?.articless;
          if (data == null) {
            value.fechData(category: category);
            return Center(child: CircularProgressIndicator());
          } else {
            return ListView.builder(
              itemBuilder: (context, index) => CustomNews(model: data[index]),
              itemCount: data.length,
            );
          }
        },
      ),
    );
  }
}
