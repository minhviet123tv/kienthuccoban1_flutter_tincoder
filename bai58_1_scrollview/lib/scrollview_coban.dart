import 'package:flutter/material.dart';

class CustomScrollViewCoBan extends StatelessWidget{

  //1. Dữ liệu sử dụng
  static const String routeName = "custom_scroll_view_coban" ;

  //2. Tạo khung màn hình
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text("ScrollView Cơ bản"),
          backgroundColor: Colors.blue,
        ),
        body: Column(
          children: [
            CustomScrollViewCoBan1(),
            SizedBox(height: 10,),
            CustomScrollViewCoBan2(),
          ],
        ),
      ),
    );
  }

  var textStyle2 = const TextStyle(fontSize: 15, color: Colors.black);

  //3.1 CustomScrollView cơ bản tự điền widget nội dung (Nếu chứa trong Expanded có thể chiếm hết màn hình nếu chỉ có 1 Container)
  Widget CustomScrollViewCoBan1() {
    return Container(
      color: Colors.green[100],
      height: 250,
      child: CustomScrollView(
        scrollDirection: Axis.vertical, //Hướng của ScrollView
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.all(8), //padding cả khối nội dung scroll
            sliver: SliverList(
              delegate: SliverChildListDelegate( //Nơi chứa các item hoặc List.generate (item có thể chứa trong Container, Expanded rồi tạo ListView, GridView ...)
                [
                  Text("Text ScrollViewTuTao 1", style: textStyle2,),
                  Text("Text ScrollViewTuTao 2", style: textStyle2,),
                  Text("Text ScrollViewTuTao 3", style: textStyle2,),
                  ElevatedButton(onPressed: (){}, child: const Text("Elevated Button 1"),),
                  Text("Text ScrollViewTuTao 4", style: textStyle2,),
                  Text("Text ScrollViewTuTao 5", style: textStyle2,),
                  Text("Text ScrollViewTuTao 6", style: textStyle2,),
                  ElevatedButton(onPressed: (){}, child: const Text("Elevated Button 2"),),
                ]
              ),
            ),
          ),
        ],
      ),
    );
  }

  //3.2 CustomScrollView cơ bản 2: Dùng Expanded bao ngoài Container chứa CustomScrollView để chiếm hết màn hình (tạo thẩm mỹ)
  Widget CustomScrollViewCoBan2() {
    return Expanded(
      child: Container(
        color: Colors.orange[100],
        child: CustomScrollView(
          scrollDirection: Axis.vertical,
          slivers: [
            SliverPadding(
              padding: EdgeInsets.all(8),
              sliver: SliverList(
                delegate: SliverChildListDelegate( //Nơi chứa các item hoặc List.generate (item có thể chứa trong Container, Expanded rồi tạo ListView, GridView ...)
                  [
                    Text("Text ScrollViewTuTao 7", style: textStyle2,),
                    Text("Text ScrollViewTuTao 8", style: textStyle2,),
                    Text("Text ScrollViewTuTao 9", style: textStyle2,),
                    ElevatedButton(onPressed: (){}, child: const Text("Elevated Button 3"),),
                    Text("Text ScrollViewTuTao 10", style: textStyle2,),
                    Text("Text ScrollViewTuTao 11", style: textStyle2,),
                    Text("Text ScrollViewTuTao 12", style: textStyle2,),
                    ElevatedButton(onPressed: (){}, child: const Text("Elevated Button 4"),),
                    Text("Text ScrollViewTuTao 13", style: textStyle2,),
                    Text("Text ScrollViewTuTao 14", style: textStyle2,),
                    Text("Text ScrollViewTuTao 15", style: textStyle2,),
                    ElevatedButton(onPressed: (){}, child: const Text("Elevated Button 5"),),
                    Text("Text ScrollViewTuTao 16", style: textStyle2,),
                    Text("Text ScrollViewTuTao 17", style: textStyle2,),
                    Text("Text ScrollViewTuTao 18", style: textStyle2,),
                    ElevatedButton(onPressed: (){}, child: const Text("Elevated Button 6"),),
                  ]
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

}