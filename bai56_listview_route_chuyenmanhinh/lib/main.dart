import 'package:bai56_listview/listview_chua_listview.dart';
import 'package:bai56_listview/listview_screen.dart';
import 'package:flutter/material.dart';

/*
Kiến thức mới, widget (thuộc tính), bên trong là child chứa widget cần dùng thuộc tính đó:
1. Visibility: Ẩn hiện một đối tượng bất kỳ
2. Opacity: Độ trong suốt
VD: const Visibility(
  visible: true,
  child: Text("Add item", style: TextStyle(fontSize: 16, color: Colors.red),),
),

Chú ý:
+ Widget nào có thể thêm const ở đầu thì nên thêm, để khi dùng dữ liệu động (StatefulWidget) thì nó sẽ không phải tạo lại
=> Nhẹ app, tốc độ xử lý nhanh
+ Dữ liệu chung cho app có thể đặt ở file dart riêng (các const)
 */

void main() {
  runApp(MaterialApp(
    home: SafeArea(
      child: MyWidget(),
    ),
    debugShowCheckedModeBanner: false,
    //Có thể tạo đường line chung (mặc định) cho các Divider | Dữ liệu chung cho app có thể đặt ở file dart riêng (các const)
    theme: ThemeData(
        dividerTheme: const DividerThemeData(
          thickness: 2,
          color: Colors.blue,
          indent: 0,
          endIndent: 0,
        ),
    ),
  ));
}

class MyWidget extends StatefulWidget{
  @override
  State<StatefulWidget> createState() {
    return MyHomePage();
  }
}

//I. MaterialPageRoute (route, Chuyển màn hình): Dùng Navigator (Đặt động trong button) chuyển sang màn hình khác bằng MaterialPageRoute
class MyHomePage extends State<MyWidget>{

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text("Home Page", style: TextStyle(color: Colors.white),),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                //Chuyển đến trang ListView
                Navigator.push(context, MaterialPageRoute(builder: (context){
                      return const ListViewScreen(); //Gọi class chứa widget sẽ chuyển đến
                    }
                  ),
                );
              },
              child: const Text("Open ListView"),
            ),
            ElevatedButton(
              onPressed: () {
                //Chuyển đến trang ListView
                Navigator.push(context, MaterialPageRoute(builder: (context){
                  return ListViewChuaListView(); //Gọi class chứa màn hình (widget) sẽ chuyển đến
                }
                ),
                );
              },
              child: const Text("ListView chứa ListView"),
            ),
          ],
        ),
      ),
    );
  }
}
