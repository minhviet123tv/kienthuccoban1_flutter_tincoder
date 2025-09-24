import 'dart:math';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class ListViewChuaListView extends StatelessWidget{

  //1. Khai báo dữ liệu
  List<String> listDuLieu1 = ["A", 'B', 'C', 'D'];
  List<String> listDuLieu2 = ["AAA1", 'BBB1', 'CCC1', 'DDD1'];

  //2. Khung màn hình
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
          appBar: AppBar(
            title: const Text("ListView có item là ListView"),
            backgroundColor: Colors.purpleAccent,
          ),
          body: BodyListViewChuaListView(),
        ),
    );
  }

  //3. Nội dung body: tạo ListView (lớn)
  Widget BodyListViewChuaListView() {

    return ListView.builder(
        itemCount: listDuLieu1.length,
        itemBuilder: (BuildContext context, int index){
          return Container(
            color: Color.fromARGB(Random().nextInt(255), Random().nextInt(255), Random().nextInt(255), Random().nextInt(255)),
            height: 200,
            child: itemCuaListView(index),
          );
        }
    );
  }

  /*
  4. Tạo item cho ListView (lớn): Gồm text và ListView của item đó
  - Lưu ý dùng Expanded cho phần chứa ListView con để có thể chiếm hết kích thước item cha
   */
  Widget itemCuaListView(int index) {
    return Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text('ListView của item $index: ${listDuLieu1[index]}'),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: listDuLieu2.length,
              itemBuilder: (BuildContext context, int index){
                return Container( //Có thể return trực tiếp đến Text nếu không chỉ định kích thước, padding, màu ...
                  color: Colors.grey,
                  height: 50,
                  padding: EdgeInsets.all(8),
                  // alignment: Alignment.center,
                  child: Text("item nhỏ địa phương: ${listDuLieu2[index]}"),
                );
              }
            ),
          ),
        ],
    );
  }

}