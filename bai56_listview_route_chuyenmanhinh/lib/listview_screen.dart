import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'dart:math';

/*
Trang chứa các kiểu ListView. Chú ý khi sử dụng ListView:
- Phải chứa trong các khối, hộp như: Expanded, Container, SizedBox ...
+ Muốn chiếm hết diện tích còn dư hoặc chia theo tỷ lệ thì dùng Expanded, Flexible
+ Muốn có kích thước cụ thể thì dùng Container, SizedBox ...
+ Hiệu ứng click vào item có thể sử dụng: InkWell (khi sử dụng item đa dạng) hoặc ListTile (khi sử dụng item mình text, hoặc cả subtitle text)
Nhìn chung là nên sử dụng Expanded.
 */

class ListViewScreen extends StatefulWidget{
  const ListViewScreen({super.key});

  //Chuyển từ StateLessWidget sang StatefulWidget (Và ngược lại) -> Ấn gợi ý Alt + Enter -> Convert
  // @override
  // State<StatefulWidget> createState() {
  //   return _ListViewScreenState();
  // }

  //Tương đương
  // @override
  // State<StatefulWidget> createState() => _ListViewScreenState();

  //Tương đương (auto): Vì ListViewScreen đã extends StatefulWidget
  @override
  State<ListViewScreen> createState() => _ListViewScreenState();

}

class _ListViewScreenState extends State<ListViewScreen> {

  var textItem = const TextStyle(fontSize: 20, color: Colors.black);
  var khoangCach8 = const SizedBox(height: 8, width: 8,);

  //List dữ liệu sử dụng toàn cục (để có thể động thêm bớt)
  List<String> listDuLieu = ["A", 'B', 'C', 'D'];
  List<Color> colorRandom = [Colors.green, Colors.white, Colors.lightGreenAccent, Colors.white];
  // List<int> colorCode = [600, 400, 100];

  int countAddItem = 0;

  @override
  Widget build(BuildContext context) {

    //Màu random mỗi lần add (click button) vào list màu sẽ được màu mới do có số random | Muốn sử dụng Random() phải import 'dart:math'
    Color addColor = Color.fromARGB(Random().nextInt(255), Random().nextInt(255), Random().nextInt(255), Random().nextInt(255),);

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.green,
          title: const Text("ListView Page", style: TextStyle(color: Colors.white),),
        ),
        body: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            listViewCoBan(),
            // khoangCach8,
            listViewBuilderDungList(), //Tạo widget có ListView tạo thành từ các list cho trước (ListView.builder)
            // khoangCach8,
            listViewLineItem(), //widget là ListView
            khoangCach8,
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                    onPressed: (){
                      //Tương tác vào dữ liệu cho ListView
                      countAddItem++; //Tăng số đếm item (phần add thêm)
                      listDuLieu.add("add ${countAddItem}"); //thêm String vào list tên
                      colorRandom.add(addColor); //Thêm màu vào list màu

                      //Cập nhật trạng thái
                      setState(() {});
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.yellow,
                    ),
                    child: const Visibility(
                      visible: true,
                      child: Text("Add item", style: TextStyle(fontSize: 16, color: Colors.red),),
                    ),
                ),
                khoangCach8,
                ElevatedButton(
                  onPressed: (){
                    if(listDuLieu.length > 0){
                      listDuLieu.removeLast();
                      colorRandom.removeLast();
                      //Giảm số đếm item (phần add thêm)
                      if(countAddItem > 0){
                        countAddItem--;
                      }
                    } else {
                      return;
                    }
                    //Cập nhật trạng thái
                    setState(() {});
                  },
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey,
                  ),
                  child: const Text("Remove item", style: TextStyle(fontSize: 16, color: Colors.white),),
                ),
              ],
            ),
            khoangCach8,
            ElevatedButton(
              onPressed: (){
                Navigator.pop(context); //Back về màn hình đã gọi nó (class này)
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
              ),
              child: const Padding(
                padding: EdgeInsets.all(8.0),
                child: Text("Back", style: TextStyle(fontSize: 20, color: Colors.white),),
              ),
            ),
          ],
        ),
      ),
    );
  }

  //I. ListView cơ bản, tự điền item
  Widget listViewCoBan(){
    return Container( //Chứa ListView trong Column thì phải bao bởi Container với height phù hợp (do ListView cũng là theo chiều dọc như Column)
      height: 78, //Nếu chiều cao, rộng của Container < khối ListView thì sẽ sinh ra tính năng cuộn Scroll
      child: ListView(
        padding: const EdgeInsets.all(8), //Padding của cả khối ListView với bên ngoài
        scrollDirection: Axis.horizontal, //Hướng của các item (ngang, dọc)
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag, //Ẩn keyboard khi cuộn ListView
        children: [
          Container(
            color: Colors.orange,
            height: 20,
            padding: const EdgeInsets.all(10),
            child: Center(child: Text("Item 1", style: textItem,)),
          ),
          Container(
            color: Colors.amber,
            height: 20,
            padding: const EdgeInsets.all(10),
            child: Center(child: Text("Item 2", style: textItem,)),
          ),
          Container(
            color: Colors.amberAccent,
            height: 20,
            padding: const EdgeInsets.all(10),
            child: Center(child: Text("Item 3", style: textItem,)),
          ),
        ],
      ),
    );
  }

  /*
  II. ListView.builder: Dùng list dữ liệu và tạo item (itemBuilder) cho ListView | Click item: đặt cả item trong InkWell()
  - InkWell(): Tạo sự kiện click (nhiều kiểu) cho đối tượng bất kỳ
  Như vậy là khi dùng ListView.builder thì trong itemBuilder của nó sẽ lấy lần lượt index trong các list (không cần chạy hàm for) mà chỉ cần khai báo itemCount (length)
  Hàm tạo Widget (Đặt trong class)
   */
  Widget listViewBuilderDungList() {

      return Expanded(
        // height: 150, //70x3 + 8x2 (thêm padding). Nếu chiều cao, rộng của Container < khối ListView thì sẽ sinh ra tính năng cuộn Scroll
        child: ListView.builder(
          padding: const EdgeInsets.all(8), //padding cả khối ListView
          scrollDirection: Axis.vertical,
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag, //Ẩn keyboard khi cuộn ListView
          itemCount: listDuLieu.length, //Chiều dài list chứa dữ liệu
          itemBuilder: (BuildContext context, int index){
              return InkWell(
                onTap: (){ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Show ${index}")));},
                child: Container( //item sẽ dùng cho ListView
                  height: 70,
                  // color: colorRandom[index].withOpacity(0), //Chọn màu, có độ đậm nhạt theo số (trong list) hoặc theo list chứa các Color | Nếu để màu có thể sẽ không thấy hiệu ứng click
                  padding: const EdgeInsets.all(20), //padding bên trong Container (Không làm thay đô height của container)
                  child: Center(child: Text('Item: ${listDuLieu[index]}', style: textItem,)),
                ),
              );
          },
        ),
      );
  }

  /*
  III. ListView.separated: ListView có thể thêm phần tử cho item (như line, banner quảng cáo ... theo thứ tự như mong muốn)
       Nếu muốn thêm vào vị trí cụ thể thì ghi rõ vị trí: VD: if(index == 0){} | VD: if(index % 4 == 0) ...
       Còn lại thì có thể tuỳ chỉnh Container của item các thành phần như mong muốn (Vẫn có thể tuỳ chọn vị trí theo thứ tự)
   */
  Widget listViewLineItem(){
    //Dữ liệu sử dụng
    // final List<String> listDuLieuLine = ['X', 'Y', 'Z'];
    // final List<int> colorCodeLine = [500, 300, 100];

    return Expanded(
      // height: 200, // Có cả đường line. Nếu chiều cao, rộng của Container < khối ListView thì sẽ sinh ra tính năng cuộn Scroll
      // padding: const EdgeInsets.all(10),
      child: ListView.separated(
        padding: const EdgeInsets.all(8), //Padding cả khối ListView với bên ngoài
        scrollDirection: Axis.vertical, //Hướng item
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag, //Ẩn keyboard khi cuộn ListView
        itemCount: listDuLieu.length,
        itemBuilder: (BuildContext context, int index){
          return Container(
            height: 50,
            color: colorRandom[index],
            child: Center(child: Text("Item: ${listDuLieu[index]}", style: textItem,)),
          );
        },
        separatorBuilder: (BuildContext context, int index){ //line item

          //Chỉ định vị trí cho separator, tạo kiểu (Ở đây đang dùng Divider(), có thể dùng widget khác nếu muốn)
          if(index % 3 == 0 && index > 0){
            return const Divider(
              thickness: 3,
              color: Colors.red,
            );
          } else {
            return const Divider(); //Nếu để mặc định thì sẽ theo ở theme của MaterialApp()
          }
        },
      ),
    );
  }
}