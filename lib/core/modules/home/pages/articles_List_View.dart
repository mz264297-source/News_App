import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:news_app/gen/assets.gen.dart';
import 'package:news_app/models/article_data.dart';
import 'package:news_app/models/category_data.dart';
import 'package:news_app/models/source_data.dart';
import 'package:news_app/network/api_services.dart';


class ArticlesListView extends StatefulWidget {

  final CategoryData selectedCategory;
  const ArticlesListView({super.key, required this.selectedCategory});

  @override
  State<ArticlesListView> createState() => _ArticlesListViewState();
}

class _ArticlesListViewState extends State<ArticlesListView> {
  int selectedIndex=0;
  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: ApiServices.getAllSources(widget.selectedCategory.categoryID),
        builder: (context, snapshot) {
          if(snapshot.hasError){
            return Text(snapshot.error.toString());
          }
          if(snapshot.connectionState ==ConnectionState.waiting){
            return Center (child: CircularProgressIndicator());
          }
          List<SourceData> sourcesList =snapshot.data ??[];

          return Column(
            children: [
            SizedBox(height: 15),
              DefaultTabController(
                  length: sourcesList.length,
                  child: TabBar(
                    onTap: (value) {
                      setState(() {
                      selectedIndex =  value;
                      });
                    },

                    isScrollable: true,
                    labelPadding: EdgeInsets.symmetric(horizontal: 12),
                    indicatorColor: Colors.black,
                    tabAlignment: TabAlignment.start,
                    dividerColor: Colors.transparent,
                    padding: EdgeInsets.zero,
                    indicatorPadding: EdgeInsets.zero,
                    tabs:sourcesList.map((sourceData) {
                      return Text(
                        sourceData.sourceName,
                        style: TextStyle(

                        fontWeight:FontWeight.w500,
                        fontSize:
                        sourcesList.indexOf(sourceData)==selectedIndex
                            ?18
                            : 14,
                        color: Colors.black,
                      ),);

                    }).toList(),
                  )
              ),
              FutureBuilder(
                future: ApiServices.getAllArticles(sourcesList[selectedIndex].sourceId),
                builder:(context, snapshot) {
                if(snapshot.hasError){
                  return Text(snapshot.error.toString());
                }
                if(snapshot.connectionState ==ConnectionState.waiting){
                  return Center (child: CircularProgressIndicator());
                }
                List<ArticleData> articlesList = snapshot.data?? [];
                return Expanded(
                    child: ListView.builder(
                      physics: ClampingScrollPhysics(),
                      itemBuilder: (context, index) {
                        return Container(
                          margin: EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                          padding: EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16.0),
                            border:Border.all(color: Color(0xFF171717)
                            ),
                          ),
                          child: Column(
                            spacing: 10,
                            children: [
                              CachedNetworkImage(
                                imageUrl: articlesList[index].urlToImage,
                                imageBuilder: (context, imageProvider) => Container(
                                  height: 220,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(16),
                                    image: DecorationImage(
                                        image: imageProvider,
                                        fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                placeholder:
                                    (context, url) => SizedBox(
                                        height: 220,
                                        child: Center(
                                            child: CircularProgressIndicator())),
                                errorWidget:
                                    (context, url, error) => SizedBox(
                                        height: 220,
                                        child: Icon(Icons.error,size: 50),
                                    ),
                              ),
                              Text(
                                  articlesList[index].title,
                                style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF171717),
                                    height: 1.1
                                ),
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                        "By : ${ articlesList[index].source.sourceName}",
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                          color: Color(0xFFA0A0A0),
                                        )),
                                  ),
                                  Text(
                                    articlesList[index].publishedAt,
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      color: Color(0xFFA0A0A0),
                                    ),)
                                ],
                              )

                            ],
                          ),
                        );
                      },
                      itemCount: articlesList.length,
                    ),
                  );
                },
              ),
            ],
          );
        },
      );
    }
  }
