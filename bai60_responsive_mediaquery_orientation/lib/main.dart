import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

//I. Class run app: Cực kỳ chú ý: Riêng phần body nếu muốn tạo nút mở trang mới thì phải để trong hàm, class khác, không thể để chung trong MaterialApp
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: SafeArea(
        child: Scaffold(
          appBar: AppBar(
            title: Text("Home Page"),
            backgroundColor: Colors.blue,
          ),
          body: HomePageControl(),
        ),
      ),
      routes: {
        "responsive": (_) => ResponsivePage(),
        "orientation": (_) => orientationPage(),
        "drawer_page": (_) => DrawerPage(),
      },
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePageControl extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ElevatedButton(
            onPressed: (){
              Navigator.pushNamed(context, "responsive");
            },
            child: Text("Responsive cơ bản: Width 600"),
          ),
          ElevatedButton(
            onPressed: (){
              Navigator.pushNamed(context, "orientation");
            },
            child: Text("Orientation mobile"),
          ),
          ElevatedButton(
            onPressed: (){
              Navigator.pushNamed(context, "drawer_page");
            },
            child: Text("Drawer Page"),
          ),
        ],
      ),
    );
  }
}

//II. Class khung màn hình home: Xác định kích thước của màn hình
class ResponsivePage extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    //Xác định chiều rộng, dài màn hình
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    //Xác định thiết bị sử dụng theo kích thước
    bool isDesktop (BuildContext context1){ return MediaQuery.of(context1).size.width >= 600;} //theo chiều rộng
    bool isMobile1 (BuildContext context2) => MediaQuery.of(context2).size.width < 600; //theo chiều rộng
    bool isMobile2 (BuildContext context3) => MediaQuery.of(context3).size.shortestSide < 600; //Theo chiều ngắn nhất

    var textStyle1 = const TextStyle(fontSize: 20, color: Colors.white, fontWeight: FontWeight.bold);

    return SafeArea(
        child: Scaffold(
          appBar: AppBar(
            title: Text("Responsive Page"),
            backgroundColor: Colors.blue,
          ),
          drawer: !isDesktop(context) ? Drawer() : null,
          body: Row(
            children: [
              //Có thể thêm điều kiện để có Widget trước Widget (Ở đây điều kiện là kích thước width >= 600)
              if(isDesktop(context))
              Container(
                color: Colors.purple,
                width: 150,
                child: Center(child: Text("SIDEBAR", style: textStyle1,)),
              ),
              Expanded(
                  child: Container(
                    alignment: Alignment.center,
                    height: double.infinity,
                    color: Colors.red,
                    child: Text("CONTENT", style: textStyle1,),
                  ),
              )
            ],
          ),
        ),
      );

  }
}

//III. Class khung màn hình xác định thiết bị xoay ngang hay dọc
class orientationPage extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text("Orientation Page"),
          backgroundColor: Colors.cyan,
        ),
        body: orientationWidget(context),
      ),
    );
  }

  Widget orientationWidget(BuildContext context) {

    //Viết gọn (khi dùng 1 điều kiện nói chung)
    return MediaQuery.of(context).orientation == Orientation.portrait ?
    Container(
      width: double.infinity,
      height: double.infinity,
      color: Colors.blue,
      child: const Center(child: Text("Portraint", style: TextStyle(fontSize: 20),)),
    )
    : Container(
      width: double.infinity,
      height: double.infinity,
      color: Colors.green,
      child: const Center(child: Text("Landscape", style: TextStyle(fontSize: 20),)),
    );
  }
}

//IV.1 Class khung màn hình có ngăn kéo (Drawer) responsive theo kích thước
class DrawerPage extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    bool isMobile2 (BuildContext context3) => MediaQuery.of(context3).size.shortestSide < 600;
    var textStyle1 = const TextStyle(fontSize: 20, color: Colors.white, fontWeight: FontWeight.bold);
    var textStyle2 = const TextStyle(fontSize: 20, color: Colors.black, fontWeight: FontWeight.bold);

    /*
    Nếu là mobile (shortestSide < 600) thì dùng Drawer,
    nếu không (width rộng hơn) thì tại drawer trả về null
    nhưng thay vào đó thì ở body lại có thể thêm điều kiện để tạo một cột (trong row) thay thế
     */
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text("Drawer in Appbar"),
          actions: [
            //Tạo hình icon mở endDrawer | actions: Những nút ở cuối AppBar
            Builder(
              builder: (context) => IconButton(
                icon: Icon(Icons.menu_book),
                onPressed: () => Scaffold.of(context).openEndDrawer(),
                tooltip: MaterialLocalizations.of(context).openAppDrawerTooltip,
              ),
            ),
            Builder(
              builder: (context) => IconButton(
                icon: Icon(Icons.access_alarm),
                onPressed: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("icon 2"))),
                tooltip: MaterialLocalizations.of(context).openAppDrawerTooltip,
              ),
            ),
          ],
          //Tạo hình icon mở drawer | leading: Những nút ở đầu AppBar
          leading: isMobile2(context) ?
          Builder(
            builder: (context) => IconButton(
              icon: Icon(Icons.home),
              onPressed: () => Scaffold.of(context).openDrawer(),
              tooltip: MaterialLocalizations.of(context).openAppDrawerTooltip,
            ),
          )
          : null,
        ),
        //drawer: Trang menu mở ra ở đầu AppBar | Có thể thiết kế tại leading của AppBar
        drawer: isMobile2(context) ?
        Drawer(
          child: Container(
            color: Colors.blue,
            width: 150,
            height: double.infinity,
            child: Center(child: Text("Drawer", style: textStyle1,)),
          ),
        )
        : null,
        //endDrawer: Trang menu mở ra ở cuối AppBar | Có thể thiết kế tại actions của AppBar
        endDrawer: Drawer(
          child: Container(
            color: Colors.blue,
            width: 150,
            height: double.infinity,
            child: Center(child: Text("End Drawer", style: textStyle1,)),
          ),
        ),
        body: DrawerPageWidget(),
      ),
    );
  }
}

//IV.2 Nội dung body. Vì chứa nút mở Drawer nên phải tạo class mới
class DrawerPageWidget extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    //Xác định mobile
    bool isMobile2 (BuildContext context3) => MediaQuery.of(context3).size.shortestSide < 600;
    var textStyle = const TextStyle(fontSize: 20, color: Colors.white, fontWeight: FontWeight.bold);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if(!isMobile2(context))
        Container(
          width: 150,
          height: double.infinity,
          color: Colors.green,
          child: Center(child: Text("Fix Drawer", style: textStyle,)),
        ),
        Expanded(
          child: Container(
            color: Colors.orange,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                    onPressed: (){
                      Scaffold.of(context).openDrawer(); //
                    },
                    child: Text("Open drawer"),
                ),
                SizedBox(height: 10,),
                ElevatedButton(
                  onPressed: (){
                    Scaffold.of(context).openEndDrawer(); //
                  },
                  child: Text("Open endDrawer"),
                ),
                SizedBox(height: 10,),
                Center(child: Text("Content", style: textStyle,)),
                SizedBox(height: 10,),
                ElevatedButton(
                  onPressed: (){
                    Navigator.of(context).pop(); //
                  },
                  child: Text("Back"),
                ),
                SizedBox(height: 10,),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
