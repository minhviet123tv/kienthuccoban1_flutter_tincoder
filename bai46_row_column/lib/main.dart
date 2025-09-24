import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: SafeArea(
      child: Scaffold(
        body: MyColumn(),
      ),
    ),
    debugShowCheckedModeBanner: false,
  ));
}

/*
I. row: Sắp xếp thành phần bên trong theo chiều ngang (Tương tự LinearLayout theo chiều ngang của Android)
Bên trong chứa các thành phần widget để sắp xếp trong children (số lượng nhiều gọi là children)
Các thuộc tính căn chỉnh:
- mainAxisSize (Kích thước trục chính của row): min: chỉ bao quanh thành phần bên trong, max: rộng nhất có thể
- mainAxisAlignment (căn chỉnh vị trí các thành phần bên trong):
+ Theo vị trí start, center, end
+ Chia đều toàn bộ khoảng trống cho các thành phần (tính cả đến lề): spaceEvenly
+ Không cách lề, còn lại thì chia đều khoảng cách: spaceBetween
+ Chia đều khoảng cách cho riêng mỗi thành phần (nếu 2 cái gần nhau sẽ cộng gộp): spaceAround
- crossAxisAlignment: căn theo chiều dọc (mặc định nếu không ghi thì là center)
 */
class MyRow extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.blue,
      child: Row(
        mainAxisSize: MainAxisSize.max, //Kích thước của row (min: chỉ bao quanh thành phần bên trong, max: rộng nhất có thể)
        mainAxisAlignment: MainAxisAlignment.spaceEvenly, //dàn vị trí các thành phần bên trong
        crossAxisAlignment: CrossAxisAlignment.center, //Căn các vị trí theo chiều dọc của row (mặc định nếu không ghi thì là center)
        children: [
          TextButton(
              onPressed: (){},
              style: TextButton.styleFrom(
                backgroundColor: Colors.lightGreen,
                foregroundColor: Colors.yellow,
              ),
              child: const Text("Button 1", style: TextStyle(fontSize:  20),)
          ),
          Container(
            height: 100,
            child: ElevatedButton(
                onPressed: (){},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.yellow,
                  foregroundColor: Colors.red,
                ),
                child: const Text("Button 2", style: TextStyle(fontSize: 20,),),
            ),
          ),
          OutlinedButton(
              onPressed: (){},
              style: OutlinedButton.styleFrom(
                backgroundColor: Colors.deepPurpleAccent,
                foregroundColor: Colors.white,
              ),
              child: const Text("Button 3", style: TextStyle(fontSize: 20,),),
          ),
        ],
      ),
    );
  }
}

/*
II. Column
Dàn các thành phần bên trong như LinearLayout theo chiều dọc
Các thuộc tính tương tự row:
- mainAxisSize (Kích thước trục chính): min - chỉ bao quanh thành phần bên trong, max - dài nhất có thể
- mainAxisAlignment (căn chỉnh vị trí các thành phần bên trong):
+ Theo vị trí start, center, end
+ spaceEvenly: Chia đều toàn bộ khoảng trống cho các thành phần (tính cả đến lề):
+ spaceBetween: Không cách lề, còn lại thì chia đều khoảng cách:
+ spaceAround: Chia đều khoảng cách cho riêng mỗi thành phần (nếu 2 cái gần nhau sẽ cộng gộp)
- crossAxisAlignment: căn theo chiều ngang (mặc định nếu không ghi thì là center)
 */
class MyColumn extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.lightGreen,
      child: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ElevatedButton(
              onPressed: (){},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pinkAccent,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text("Button 1", style: TextStyle(fontSize: 20),)
          ),
          Container(
            width: 250,
            child: ElevatedButton(
                onPressed: (){},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pinkAccent,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text("Button 2", style: TextStyle(fontSize: 20),)
            ),
          ),
          ElevatedButton(
              onPressed: (){},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pinkAccent,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text("Button 3", style: TextStyle(fontSize: 20),)
          ),
        ],
      ),
    );
  }

}

