import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: SafeArea(
      child: Scaffold(
        body: MyExpandedRow(),
      ),
    ),
  ));
}

/*
- Expanded: Chứa các thành phần bên trong mục đích sắp xếp bố cục. Dùng chia các thành phần trong Row(), Column()
- Xếp các Expanded nối liền nhau theo tỷ lệ (gần giống weight trong LinearLayout) trong cùng 1 Row() hoặc Column(). Có thể tạo đối tượng bên trong Expanded tuỳ ý
- flex: Tạo tỷ lệ cho từng Expanded. Khi dùng thì Row() không cần set width, Column() không cần set height
- Có thể dùng SizedBox() để tạo khoảng trống giữa các Expanded (Cũng có thể dùng padding, margin)
- Nếu không dùng Container bao ngoài để ghi rõ kích thước (width, height) thì sẽ tự động lấy hết kích thước ngang (row) và dọc (column)
 */

//I. Expanded trong Row: Sắp xếp các thành phần theo chiều ngang
class MyExpandedRow extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.fromLTRB(10, 0, 10, 0),
      child: Row(
        children: [
          Expanded(
              flex: 1,
              child: Container(
                color: Colors.green,
                height: 100,
              ),
          ),
          Expanded(
            flex: 2,
            child: Container(
              color: Colors.blue,
              height: 100,
              child: Center(child: Text("text")),
            ),
          ),
          Expanded(
            flex: 1,
            child: Container(
              color: Colors.orange,
              height: 100,
            ),
          ),
        ],
      ),
    );
  }
}

/*
Expanded trong Column: Chia theo chiều dọc
 */
class MyExpandedColumn extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity, //double.infinity
      child: Column(
        children: [
          Expanded(
            flex: 1,
            child: Container(
              color: Colors.blue,
            ),
          ),
          const SizedBox(height: 10,),
          Expanded(
            flex: 3,
            child: Container(
              color: Colors.green,
              // width: 300,
            ),
          ),
          Expanded(
            flex: 1,
            child: Container(
              color: Colors.orange,
              margin: const EdgeInsets.all(10),
            ),
          ),
        ],
      ),
    );
  }
}
