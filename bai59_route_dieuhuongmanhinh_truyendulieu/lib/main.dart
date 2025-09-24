import 'package:bai58_route_dieuhuongmanhinh_truyendulieu/all_page.dart';
import 'package:bai58_route_dieuhuongmanhinh_truyendulieu/model.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

/*
Điều hướng trang và truyền dữ liệu đến trang đó bằng routes và onGenerateRoute.
Cài đặt 1 lần ở MaterialApp và dùng ở bất kỳ trang nào (đặt trong Scaffold) hoặc tương đương đối với CupertinorApp
- routes: dùng map. Mở trang theo name và nhận dữ liệu bằng ModalRoute trong class được mở
- onGenerateRoute: Dùng if chia trường hợp cho name. Mở trang theo name và nhận dữ liệu tại ngay onGenerateRoute. Class được mở phải có tham số để nhận truyền vào
 */

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: SafeArea(
        child: Scaffold(
          appBar: AppBar(
            title: const Text("Home Page"),
            backgroundColor: Colors.blue,
          ),
          body: MyHomePage(), //Khi dùng home trong MaterialApp thì body phải gọi đến class khác (nếu đặt trực tiếp sẽ không mở được màn hình khác)
        ),
      ),
      routes:  {
        "/home" : (_) => const MyApp(),
        "page1": (_) => const Page1(), //Kiểu cơ bản
        Page2.nameRoute: (_) => Page2(), //Kiểu gọi tên đặt trong chính class đó
      },
      onGenerateRoute: (settings){
        if(settings.name == Page3.nameRoute){
          //Nhận dữ liệu truyền đến trang tại đây bằng: settings.arguments as model | arguments là truyền khi mở trang bằng Navigator
          final duLieu = settings.arguments as PageInfo;
          //Truyền dữ liệu trả về trang
          return MaterialPageRoute(
              builder: (context){
                return Page3(
                  title: duLieu.title,
                  message: duLieu.message,
                );
              },
          );
        }
      },
    );
  }
}

//Home page
class MyHomePage extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ElevatedButton(
            onPressed: (){
              // Navigator.push(context, MaterialPageRoute(builder: (context) {return Page1();})); //Kiểu gọi trực tiếp không qua routes hay onGenerateRoute
              Navigator.pushNamed(context, 'page1'); //chuyển hướng dùng routes của MaterialApp
            },
            child: const Text('Open page1 by routes'),
          ),
          ElevatedButton(
            onPressed: (){
              Navigator.pushNamed(
                  context,
                  Page2.nameRoute, //tên giống trong routes (là static ở class Page2)
                  arguments: PageInfo("Page 2 Title from MyHomePage", "message 2 from MyHomePage"), //Truyền dữ liệu bằng đối tượng PageInfo (Nhận bằng model ở class)
              );
            },
            child: const Text('Open page2 by routes'),
          ),
          ElevatedButton(
            onPressed: (){
              Navigator.pushNamed(
                context,
                Page3.nameRoute, //tên giống trong routes (là static ở class Page3)
                arguments: PageInfo("Page 3 Title from MyHomePage", "message 3 from MyHomePage"), //Truyền dữ liệu bằng đối tượng PageInfo (Nhận bằng model ở class)
              );
            },
            child: const Text('Open page3 by onGenerateRoute'),
          ),
        ],
      ),
    );
  }
}


