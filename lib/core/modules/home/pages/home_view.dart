import 'package:flutter/material.dart';
import 'package:news_app/core/modules/home/pages/articles_List_View.dart';
import 'package:news_app/core/modules/home/pages/custom_drawer_view.dart';
import 'package:news_app/core/modules/home/widgets/category_item.dart';
import 'package:news_app/gen/assets.gen.dart';
import 'package:news_app/main.dart';
import 'package:news_app/models/category_data.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {

  CategoryData ? selectedCategory;

  List<CategoryData> categoryList =[
    CategoryData (
      categoryID :"general",
      categoryImage :Assets.images.generalImg.path,
      categoryName:"General",
    ),
    CategoryData (
      categoryID :"business",
      categoryImage :Assets.images.businessImg.path,
      categoryName:"Business",
    ),
    CategoryData (
      categoryID :"sports",
      categoryImage :Assets.images.sportsImg.path,
      categoryName:"Sports",
    ),
    CategoryData (
      categoryID :"health",
      categoryImage :Assets.images.healthImg.path,
      categoryName:"Health",
    ),
    CategoryData (
      categoryID :"science",
      categoryImage :Assets.images.scienceImg.path,
      categoryName:"Science",
    ),
    CategoryData (
      categoryID :"technology",
      categoryImage :Assets.images.technologyImg.path,
      categoryName:"Technology",
    ),
    CategoryData (
      categoryID :"entertainment",
      categoryImage :Assets.images.entertainmentImg.path,
      categoryName:"Entertainment",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Center(
          child: Text( selectedCategory== null
              ?"Home":selectedCategory!.categoryName),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Assets.icons.searchIcn.image(
              width: 22,
            ),
          ),
        ],
      ),
      drawer:  CustomDrawerView(
        onTap: () {
          setState(() {
            selectedCategory = null;
            navigatorKey.currentState!.pop();
          });
        },
      ),
      body:
      selectedCategory== null ?
      Padding(
        padding:const EdgeInsets.symmetric(horizontal: 20.0),
        child: SingleChildScrollView(
          physics:ClampingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(height: 20),
              Text("Good Morning \n Here is Some News For You",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF171717),
                  height: 1.2,
                ),
              ),
              ...categoryList.map((categoryData) {
                return CategoryItem(
                    categoryData: categoryData,
                    index:categoryList.indexOf(categoryData),
                  onTap:onSelectedCategory ,
                );
              }),
            ],
          ),
        ),
      ):
     ArticlesListView(selectedCategory:selectedCategory!),
    );
  }
  void onSelectedCategory (CategoryData categoryData){
    setState(() {
      selectedCategory = categoryData;
    });
  }
}
