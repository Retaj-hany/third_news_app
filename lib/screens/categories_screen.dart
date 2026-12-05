import 'package:flutter/material.dart';
import 'package:third_news_app/widgets/custom_category.dart';

class CategoriesScreen extends StatelessWidget {
   CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Categories",
          style: TextStyle(
            fontWeight: .bold,
            fontSize: 35,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 2, 38, 68),
      ),
      body: Column(
        crossAxisAlignment: .center,
        mainAxisAlignment: .center,
        children: [
          Row(
            crossAxisAlignment: .center,
            children: [
              Expanded(
                child: CustomCategory(color: Colors.indigo, text: "sports"),
              ),
              SizedBox(width: 10),
              Expanded(
                child: CustomCategory(
                  color: const Color.fromARGB(255, 125, 142, 240),
                  text: "politics",
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          Row(
            crossAxisAlignment: .center,
            children: [
              Expanded(
                child: CustomCategory(
                  color: const Color.fromARGB(255, 42, 139, 178),
                  text: "business",
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: CustomCategory(
                  color: const Color.fromARGB(255, 24, 0, 112),
                  text: "science",
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
