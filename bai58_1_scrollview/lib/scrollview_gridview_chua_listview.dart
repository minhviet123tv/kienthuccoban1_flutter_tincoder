import 'dart:math';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

//Tạo CustomScrollView chứa list, trong mỗi item của list đó lại gồm ListView khác (Có thể là chứa được cả GridView nhưng cần có diện tích phù hợp)
class GridViewContainListView extends StatelessWidget{

  static const String routeName = "gridview_contain_listview";

  List<String> listName1 = ['A1', 'B1', 'C1', 'D1', 'E1', 'F1'];
  List<String> listName2 = ['AAA1', 'BBB2', 'CCC3', 'DDD4', 'EEE5', 'FFF6'];
  var textItem = const TextStyle(fontSize: 20, color: Colors.black);

  //1. Khung
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text('My Custom Scroll View'),
          backgroundColor: Colors.orange[400],
        ),
        body: SliverGridChuaListViewWidget(),
      ),
    );
  }

  //2. Tạo CustomScrollView chứa SliverGrid. Mỗi item của SliverGrid lại chứa một ListView
  Widget SliverGridChuaListViewWidget() {
    return CustomScrollView(
      primary: true,
      slivers: <Widget>[
        SliverPadding(
          padding: const EdgeInsets.all(8), //Cách lề bên ngoài
          sliver: SliverGrid.count( //Bắt đầu phần nằm trong CustomScrollView tại sliver của SliverPadding
            crossAxisCount: 3,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            children: List.generate(listName1.length, (index){
              return Container(
                color: Color.fromARGB(Random().nextInt(255), Random().nextInt(255), Random().nextInt(255), Random().nextInt(255)),
                child: PhanTuCuaList1(index),
              );
            }),
          ),
        ),
      ],
    );
  }

  //3. item của một SliverGrid.count: Chứa 1 text và 1 list khác. Dùng Expanded bao lấy ListView để chiếm hết diện tích
  Widget PhanTuCuaList1(int index) {
    return Column(
      children: [
        Text('item1 $index: ${listName1[index]}'),
        Expanded(
          child: ListView.builder(
            scrollDirection: Axis.vertical,
            padding: const EdgeInsets.all(8),
            itemCount: listName2.length, //Chiều dài list chứa dữ liệu
            itemBuilder: (BuildContext context, int index){
              return InkWell(
                onTap: (){ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Show ${index}")));},
                child: Container(
                    color: Colors.grey,
                    child: Center(child: Text('Item: ${listName2[index]}'))),
              );
            },
          ),
        ),
      ],
    );
  }
}