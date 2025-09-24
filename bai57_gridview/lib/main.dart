import 'package:bai57_gridview_sliverappbar_route/custom_scrollview.dart';
import 'package:bai57_gridview_sliverappbar_route/gridview.dart';
import 'package:bai57_gridview_sliverappbar_route/widget_truyendulieu.dart';
import 'package:flutter/material.dart';

/*
- routes (trong MaterialApp()): để thống kê số lượng màn hình sử dụng và lệnh viết tắt (chứa trong HashMap) để chuyển đến màn hình (Widget) đó
Khi dùng (gọi): Navigator.pushNamed(context, 'tendadat');
- onGenerateRoute: Cũng tương tự nhưng có thể truyền dữ liệu vào
- Trong project này chỉ đưa ra dạng route cơ bản
 */
void main() {
  runApp(MaterialApp(
    home: SafeArea(
      child: MyWidget(),
    ),
    routes: <String, WidgetBuilder>{
      '/home_page': (BuildContext context) => MyWidget(), //Dùng '/' phải kèm thêm ký tự
      'gridview': (_) => MyGridView(),
      'gridview_uselist': (_) => GridViewUseList(),
      'gridview_tuviet': (_) => GridViewUseListTuViet(),
      'customscrollview': (_) => MyCustomScrollView(), //Viết tắt (_) tương đương (BuildContext context)
      'scrollview_use_gridview': (_) => ScrollViewUseGridViewTuViet(),
      'list_chua_list': (_) => GridViewChuaList(),
    },
    onGenerateRoute: (setting){
      if(setting.name == 'truyendulieu'){
        //Khai báo dữ liệu
        const int value = 101; //final value = settings.arguments as int; // Nhận dữ liệu truyền khi dùng Navigator.pushNamed().
        return MaterialPageRoute(builder: (_) => const MyWidgetTruyenDuLieu(value: value));
      }
    },
    debugShowCheckedModeBanner: false,
    ),
  );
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
                Navigator.pushNamed(context, '/home_page');
              },
              child: const Text("Open Home Page"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, 'gridview');
              },
              child: const Text("GridView Cơ bản"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, 'gridview_uselist');
              },
              child: const Text("GridView Use List"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, 'gridview_tuviet');
              },
              child: const Text("GridView Use List Tự Viết"),
            ),
            ElevatedButton(
              onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (context){
                  return MyCustomScrollView();
                }));
              },
              child: const Text("CustomScrollView"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, 'scrollview_use_gridview');
              },
              child: const Text("ScrollView user GridView"),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
              onPressed: () {
                Navigator.pushNamed(context, 'list_chua_list');
              },
              child: const Text("List chứa list"),
            ),
            ElevatedButton(
              onPressed: (){
                Navigator.pushNamed(context, "truyendulieu");
              },
              child: const Text("Truyền dữ liệu khi mở"),
            ),
          ],
        ),
      ),
    );
  }
}
