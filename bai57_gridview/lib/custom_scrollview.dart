import 'dart:math';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

//I. CustomScrollView cơ bản: chứa các phần tử nằm trong SliverPadding -> Các phần tử SliverPadding nằm trong SliverGrid.count (Coi như SliverPadding là 1 khối)
class MyCustomScrollView extends StatefulWidget{
  @override
  State<MyCustomScrollView> createState() => _MyCustomScrollViewState();
}

class _MyCustomScrollViewState extends State<MyCustomScrollView> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text('My Custom Scroll View'),
          backgroundColor: Colors.orange[400],
        ),
        body: CustomScrollViewWidget(),
      ),
    );
  }

  Widget CustomScrollViewWidget() {
    return CustomScrollView(
      primary: true,
      slivers: <Widget>[
        SliverPadding (
          padding: const EdgeInsets.all(20),
          sliver: SliverGrid.count(
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            crossAxisCount: 2,
            children: <Widget>[
              Container(
                padding: const EdgeInsets.all(8),
                color: Colors.green[100],
                child: const Text("He'd have you all unravel at the"),
              ),
              Container(
                padding: const EdgeInsets.all(8),
                color: Colors.green[200],
                child: const Text('Heed not the rabble'),
              ),
              Container(
                padding: const EdgeInsets.all(8),
                color: Colors.green[300],
                child: const Text('Sound of screams but the'),
              ),
              Container(
                padding: const EdgeInsets.all(8),
                color: Colors.green[400],
                child: const Text('Who scream'),
              ),
              Container(
                padding: const EdgeInsets.all(8),
                color: Colors.green[500],
                child: const Text('Revolution is coming...'),
              ),
              Container(
                padding: const EdgeInsets.all(8),
                color: Colors.green[600],
                child: const Text('Revolution, they...'),
              ),
              Container(
                padding: const EdgeInsets.all(8),
                color: Colors.green[500],
                child: const Text('Revolution is coming...'),
              ),
              Container(
                padding: const EdgeInsets.all(8),
                color: Colors.green[600],
                child: const Text('Revolution, they...'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/*
II. Dùng List.generate cho SliverGrid.count
- B1: Các phần tử (slivers) của CustomScrollView nằm trong SliverPadding
- B2: Các phần tử (sliver) của SliverPadding nằm trong SliverGrid.count (sử dụng tương tự GridView)
- B3: Tạo List.generate làm các phần tử (children) của SliverGrid.count
 */
class ScrollViewUseGridViewTuViet extends StatefulWidget{
  ScrollViewUseGridViewTuViet({super.key});
  @override
  State<ScrollViewUseGridViewTuViet> createState() => _ScrollViewUseGridViewTuVietState();
}

class _ScrollViewUseGridViewTuVietState extends State<ScrollViewUseGridViewTuViet> {
  List<String> listName = ['A', 'B', 'C', 'D', 'E', 'F'];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text('Custom Scroll View use List'),
          backgroundColor: Colors.orange[400],
        ),
        body: ScrollViewUseListWidget(),
      ),
    );
  }

  Widget ScrollViewUseListWidget() {
    return CustomScrollView(
        primary: true,
        slivers: <Widget>[
          SliverPadding(
            padding: const EdgeInsets.all(8), //Cách lề bên ngoài
            sliver: SliverGrid.count( //Bắt đầu phần nằm trong CustomScrollView tại sliver của SliverPadding
              crossAxisCount: 3,
              children: List.generate(listName.length, (index){
                return Container(
                  color: Color.fromARGB(Random().nextInt(255), Random().nextInt(255), Random().nextInt(255), Random().nextInt(255)),
                  child: Text('item $index: ${listName[index]}'),
                );
              }),
            ),
          ),

          SliverPadding(
            padding: const EdgeInsets.all(8),
            sliver: SliverGrid.count(
              crossAxisCount: 1,
              children: [
                Container(
                  padding: const EdgeInsets.all(8), //Khoảng cách lề bên trong Container
                  color: Colors.green[600],
                  child: const Text('Revolution, they...'),
                ),
              ],
            ),
          ),

        ],
    );
  }
}

//III. Tạo CustomScrollView chứa list, trong mỗi item của list đó lại gồm ListView khác (Có thể là chứa được cả GridView nhưng cần có diện tích phù hợp)
class GridViewChuaList extends StatelessWidget{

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