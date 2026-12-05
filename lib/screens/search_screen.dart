import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:third_news_app/models/article_model.dart';
import 'package:third_news_app/providers/article_provider.dart';
import 'package:third_news_app/widgets/custom_news.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final objectProvider = context.read<ArticleProvider>();
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Search News",
          style: TextStyle(
            fontWeight: .bold,
            fontSize: 35,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 2, 38, 68),
      ),

      body: Column(
        children: [
          SizedBox(height: 20),
          TextFormField(
            onChanged: (value) {
              final query = value.trim();
              if (query.isNotEmpty) {
                objectProvider.SearchData(title: query);
              }
            },
            //newsss
            decoration: InputDecoration(
              hintText: "enter title to search",
              border: OutlineInputBorder(borderRadius: .circular(20)),
            ),
          ),
          Consumer<ArticleProvider>(
            builder: (context, value, child) {
              final search = value.searchmodel?.articless;
              if (search == null || search.isEmpty) {
                return Text("No search result");
              } else {
                return Expanded(
                  child: ListView.builder(
                    itemCount: search.length,
                    itemBuilder: (context, index) =>
                        CustomNews(model: search[index]),
                  ),
                );
              }
            },
          ),
        ],
      ),
    );
  }
}
