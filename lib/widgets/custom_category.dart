import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:third_news_app/providers/article_provider.dart';
import 'package:third_news_app/screens/home_screen.dart';

class CustomCategory extends StatelessWidget 
{
  const CustomCategory({super.key, required this.color, required this.text});
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final objectProvider = context.read<ArticleProvider>();
    return InkWell(
      onTap: () {
        objectProvider.model = null;
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => HomeScreen(category: text)),
        );
      },
      child: Card(
        elevation: 20,
        shape: RoundedRectangleBorder(borderRadius: .circular(30)),
        child: Container(
          width: 300,
          height: 100,
          alignment: .center,
          decoration: BoxDecoration(color: color, borderRadius: .circular(30)),
          child: Text(
            text,
            style: TextStyle(
              fontWeight: .bold,
              fontSize: 23,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
