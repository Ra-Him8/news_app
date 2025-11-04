import 'package:flutter/material.dart';
import 'package:news_app/models/news_response.dart';

import '../app_theme.dart';
import 'package:timeago/timeago.dart' as timeago;

class NewsItem extends StatelessWidget {
  News news;

  NewsItem({required this.news});

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Container(
      margin: EdgeInsets.only(top: 10),
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.white),
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              news.urlToImage ??
                  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRcAtu_MJr5s8ZPqarl-I9M06w1RTwHOP0iHw&s',
              height: MediaQuery.sizeOf(context).height * 0.25,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(height: 10),
          Text(
            news.title!,
            style: textTheme.titleMedium,
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "By : ${news.source!.name}",
                style: textTheme.labelSmall!.copyWith(color: AppTheme.grey),
              ),
              Text(
                timeago.format(DateTime.parse(news.publishedAt!)),
                style: textTheme.labelSmall!.copyWith(color: AppTheme.grey),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
