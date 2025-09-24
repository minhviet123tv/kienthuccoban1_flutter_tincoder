import 'dart:math';
import 'package:flutter/material.dart';

/*
Dùng ListView cho CustomScrollView bằng SliverList
 */
class CustomScrollViewCoListView extends StatelessWidget{

  //1. Dữ liệu sử dụng
  static const String routeName = "custom_scroll_view_co_listview" ;

  //2. Tạo khung màn hình
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text("ScrollView Có ListView"),
          backgroundColor: Colors.green,
        ),
        body: Column(
          children: [
            CustomScrollViewCoListViewWidget(),
          ],
        ),
      ),
    );
  }

  var textItem = const TextStyle(fontSize: 15, color: Colors.black);

  //3. CustomScrollView cơ bản tự điền widget nội dung (Nếu chứa trong Expanded có thể chiếm hết màn hình nếu chỉ có 1 Container)
  Widget CustomScrollViewCoListViewWidget() {
    return Expanded(
      child: Container(
        color: Colors.blue[100],
        // height: 300, //Nếu dùng Expanded thì không cần tạo height nữa
        child: CustomScrollView(
          scrollDirection: Axis.vertical, //Hướng của ScrollView
          slivers: [
            SliverList(
              delegate: SliverChildListDelegate( //Bên trong chứa các item hoặc List.generate, ListView.builder, GridView ...
                  [
                    ListViewDungListDuLieu(),
                    const SizedBox(height: 10, width: 10,),
                    ElevatedButton(onPressed: (){}, child: Text("Button")),//Để ListView sang một widget mới cho gọn
                  ]
              ),
            )
          ],
        ),
      ),
    );
  }

  List<String> listDuLieu = ["A", 'B', 'C', 'D'];

  //4. Widget tạo ListView
  Widget ListViewDungListDuLieu() {
    return Container(
      height: 200, //Chiều cao cả khối ListView
      child: ListView.builder(
        // padding: const EdgeInsets.all(8), //padding cả khối ListView
        scrollDirection: Axis.vertical, //Hướng của ListView
        itemCount: listDuLieu.length, //Chiều dài list chứa dữ liệu
        itemBuilder: (BuildContext context, int index){
          return InkWell(
            onTap: (){ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Show ${index}: ${listDuLieu[index]}")));},
            child: Container( //item sẽ dùng cho ListView
              // height: 70, //Chiều cao item
              color: Color.fromARGB(Random().nextInt(255), Random().nextInt(255), Random().nextInt(255), Random().nextInt(255)),
              padding: const EdgeInsets.all(20), //padding bên trong item (Không làm thay đổi height của container)
              child: Center(child: Text('Item $index: ${listDuLieu[index]}', style: textItem,)),
            ),
          );
        },
      ),
    );
  }
}