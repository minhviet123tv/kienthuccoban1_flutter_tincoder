import 'package:bai58_scrollview/scrollview_use_gridview.dart';
import 'package:bai58_scrollview/scrollview_use_listview.dart';
import 'package:bai58_scrollview/scrollview_coban.dart';
import 'package:bai58_scrollview/scrollview_gridview_chua_listview.dart';
import 'package:flutter/material.dart';

/*
CustomScrollView: Giống như một bố cục, layout chứa toàn bộ các thành phần bên trong, có thể toàn màn hình hoặc một phần
- CustomScrollView có ListView riêng là SliverList
- Có GridView riêng là SliverGrid
- Bên trong các SliverList, SliverGrid vẫn có thể chứa các ListView, GridView bình thường
Cách tạo mã màu theo index của list hay dùng: Colors.blue[200 + list[index] % 4 * 100],
 */
void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: SafeArea(
        child: Scaffold(
          appBar: AppBar(
            title: Text("ScrollView HomePage"),
            backgroundColor: Colors.blue,
          ),
          body: HomePage(),
        ),
      ),
      routes: {
        CustomScrollViewCoBan.routeName: (_) => CustomScrollViewCoBan(),
        CustomScrollViewCoListView.routeName : (_) => CustomScrollViewCoListView(),
        ScrollViewUseGridViewTuViet.routeName: (_) => ScrollViewUseGridViewTuViet(),
        GridViewContainListView.routeName: (_) => GridViewContainListView(),
      },
    );
  }
}

class HomePage extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ElevatedButton(
              onPressed: (){
                Navigator.pushNamed(context, CustomScrollViewCoBan.routeName);
              },
              child: Text("ScrollView Cơ bản"),
          ),
          ElevatedButton(
            onPressed: (){
               Navigator.pushNamed(context, CustomScrollViewCoListView.routeName);
            },
            child: Text("ScrollView Có ListView"),
          ),
          ElevatedButton(
            onPressed: (){
              Navigator.pushNamed(context, ScrollViewUseGridViewTuViet.routeName);
            },
            child: Text("ScrollView Có GridView"),
          ),
          ElevatedButton(
            onPressed: (){
              Navigator.pushNamed(context, GridViewContainListView.routeName);
            },
            child: Text("GridView Contain ListView"),
          ),
        ],
      ),
    );
  }
}

