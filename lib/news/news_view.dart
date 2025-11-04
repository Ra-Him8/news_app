import 'package:flutter/material.dart';
import 'package:news_app/api/api_service.dart';
import 'package:news_app/app_theme.dart';
import 'package:news_app/models/news_response.dart';
import 'package:news_app/models/sources_response.dart';
import 'package:news_app/news/news_item.dart';
import 'package:news_app/news/tab_item.dart';
import 'package:news_app/widgets/error_indicator.dart';
import 'package:news_app/widgets/loading_indicator.dart';

class NewsView extends StatefulWidget {
  String categoryId;

  NewsView({required this.categoryId});

  @override
  State<NewsView> createState() => _NewsViewState();
}

class _NewsViewState extends State<NewsView> {
  int currentIndex = 0;
  late Future<SourcesResponse> getSourcesFuture = APIService.getSources(widget.categoryId);
  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: getSourcesFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return LoadingIndicator();
        } else if (snapshot.hasError || snapshot.data?.status != 'ok') {
          return ErrorIndicator();
        } else {
          List<Sources> sources = snapshot.data?.sources ?? [];
          return Column(
            children: [
              DefaultTabController(
                length: sources.length,
                child: TabBar(
                  labelPadding: EdgeInsetsDirectional.only(start: 16),
                  dividerColor: Colors.transparent,
                  indicatorColor: AppTheme.white,
                  tabAlignment: TabAlignment.start,
                  isScrollable: true,
                  tabs: sources
                      .map(
                        (source) => TabItem(
                          source: source,
                          isSelected: currentIndex == sources.indexOf(source),
                        ),
                      )
                      .toList(),
                  onTap: (index) {
                    if (currentIndex == index) return;
                    currentIndex = index;
                    setState(() {});
                  },
                ),
              ),
              Expanded(
                child: FutureBuilder(
              future: APIService.getNews(sources[currentIndex].id!),
              builder: (context, snapshot) {
                if(snapshot.connectionState == ConnectionState.waiting){
                  return LoadingIndicator();
                }else if(snapshot.hasError || snapshot.data?.status != 'ok'){
                  return ErrorIndicator();
                }else{
                  List<News> newsList = snapshot.data?.articles ?? [];
                  return ListView.separated(
                    padding: EdgeInsets.only(top: 16, right: 16, left: 16),
                    itemBuilder: (_, index) => NewsItem(news: newsList[index]),
                    separatorBuilder: (_, _) => SizedBox(height: 16),
                    itemCount: newsList.length,
                  );
                }
              },
        ),


              ),
            ],
          );
        }
      },
    );
  }
}
