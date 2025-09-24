import 'dart:math';
import 'package:flutter/material.dart';

/*
Khi dùng GridView có thể tạo tiếp tại item của nó là ListView
Lưu ý khi sử dụng phân biệt hàm widget và class
- Class thì sẽ tạo, mở ra màn hình mới
- Hàm chứa widget thì chỉ nằm trong class
- Các thành phần child nói chung đều có thể chứa các thành phần widget lớn
- Có thể tạo màn hình mới trong MaterialApp (nhưng có vẻ chỉ cần 1 cái ở home)
 */

class MyGridView extends StatefulWidget {
  @override
  State<MyGridView> createState() => _MyGridViewState();
}

//I. GridView cơ bản, tự điền item (Tự động scroll khi dài quá phần chứa)
class _MyGridViewState extends State<MyGridView> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
            appBar: AppBar(
              title: Text('GridView Cơ bản'),
              backgroundColor: Colors.yellow[400],
            ),
            body: GridView.count(
              primary: true, //Động khi scroll hết item
              padding: const EdgeInsets.all(20), //Padding cả khối GridView so với bên ngoài
              crossAxisSpacing: 10, //Khoảng cách ngang giữa các item
              mainAxisSpacing: 10, //Khoảng cách dọc giữa các item
              crossAxisCount: 2, //Số lượng cột
              children: <Widget>[
                InkWell(
                  onTap: (){},
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    color: Colors.teal[100],
                    child: const Text("He'd have you all unravel at the"),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(8),
                  color: Colors.teal[200],
                  child: const Text('Heed not the rabble'),
                ),
                Container(
                  padding: const EdgeInsets.all(8),
                  color: Colors.teal[300],
                  child: const Text('Sound of screams but the'),
                ),
                Container(
                  padding: const EdgeInsets.all(8),
                  color: Colors.teal[400],
                  child: const Text('Who scream'),
                ),
                Container(
                  padding: const EdgeInsets.all(8),
                  color: Colors.teal[500],
                  child: const Text('Revolution is coming...'),
                ),
                Container(
                  padding: const EdgeInsets.all(8),
                  color: Colors.teal[600],
                  child: const Text('Revolution, they...'),
                ),
                Container(
                  padding: const EdgeInsets.all(8),
                  color: Colors.teal[500],
                  child: const Text('Revolution is coming...'),
                ),
                Container(
                  padding: const EdgeInsets.all(8),
                  color: Colors.teal[600],
                  child: const Text('Revolution, they...'),
                ),
              ],
            ),
        ),
    );
  }
}

//II.1 GridView dùng list dữ liệu và tạo item: Tạo item trong List.generate(length, (index){ })
class GridViewUseList extends StatelessWidget{

  List<String> listDuLieu = ['A', 'B', 'C', 'D', 'E', 'F'];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
          appBar: AppBar(
            title: const Text('GridView sử dụng List'),
            backgroundColor: Colors.deepPurpleAccent,
          ),
          body: GridView.count(
            padding: const EdgeInsets.all(8), //padding cho cả khối
            crossAxisCount: 3, //Số lượng cột
            children: List.generate(listDuLieu.length, (index) {
              return InkWell(
                onTap: (){},
                child: Container(
                  color: Color.fromARGB(Random().nextInt(255), Random().nextInt(255), Random().nextInt(255), Random().nextInt(255)),
                  child: Center(
                      child: Text('Item $index \n${listDuLieu[index]}', style: Theme.of(context).textTheme.bodyLarge,),
                  ),
                ),
              );
            }),
          ),
        ),
    );
  }
}

//II.2 GridView dùng list (tự code). (Class nào dùng setState((){}) mới cần dùng StatefulWidget)
class GridViewUseListTuViet extends StatelessWidget {

  //1. Khai báo dữ liệu
  List<String> listName = ['Bắc', 'Trung', 'Nam', 'Thôn', 'Xã', 'Huyện'];

  //2. Tạo khung màn hình
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
          appBar: AppBar(
            title: Text('GridView user list tự viết'),
            backgroundColor: Colors.lightBlueAccent,
          ),
          body: GridViewUseListWidget(),
    ));
  }

  //3. Widget body: chứa GridView dùng list
  Widget GridViewUseListWidget() {
    return GridView.count(
      crossAxisCount: 3,
      padding: EdgeInsets.all(8),
      children: List.generate(listName.length, (index) {
        return InkWell(
          onTap: (){},
          child: Container(
            color: Color.fromARGB(Random().nextInt(255), Random().nextInt(255), Random().nextInt(255), Random().nextInt(255)),
            child: Center(child: Text('item $index: ${listName[index]}')),
          ),
        );
      }),
    );
  }

}