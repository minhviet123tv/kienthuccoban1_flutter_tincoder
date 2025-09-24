import 'dart:math';
import 'package:flutter/material.dart';

/* CustomScrollView có Grid (SliverGrid.count): Dùng List.generate cho SliverGrid.count
- B1: Các phần tử (slivers) của CustomScrollView nằm trong SliverPadding
- B2: Các phần tử (sliver) của SliverPadding nằm trong SliverGrid.count (sử dụng tương tự GridView)
- B3: Tạo List.generate làm các phần tử (children) của SliverGrid.count
 */

class ScrollViewUseGridViewTuViet extends StatefulWidget{

  //Tên đặt dùng để chuyển hướng
  static const String routeName = 'scrollview_co_gridview';

  ScrollViewUseGridViewTuViet({super.key});
  @override
  State<ScrollViewUseGridViewTuViet> createState() => _ScrollViewUseGridViewTuVietState();
}

class _ScrollViewUseGridViewTuVietState extends State<ScrollViewUseGridViewTuViet> {

  //1. Dữ liệu
  List<String> listName = ['A', 'B', 'C', 'D', 'E', 'F'];

  //2. Khung màn hình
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

  //3. CustomScrollView dùng SliverGrid.count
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