import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

void main() {
  runApp(MaterialApp(
    home: SafeArea(
      child: Scaffold(
        body: MyStack2(),
      ),
    ),
  ));
}

/*
- Stack: Là bố cục dùng để sắp xếp giao diện mà các thành phần bên trong có thể xếp chồng lên nhau (Tương tự RelativeLayout của Android native)
- Cùng cấp so với Column() và Row(). Nhưng không xếp nối tiếp mà xếp chồng lên nhau
- Widget có trước thì ở dưới, widget có sau thì ở trên -> Có sau chồng lên có trước
 */

/*
Các điểm chính của Stack:
- width and height
- alignment: Căn vị trí các thành phần bên trong (top, center, bottom, bottom left ...)
Có thể kết hợp alignment của container để sắp xếp như ý. alignment của Container: Định vị 1 khối tất cả các widget trong Stack() | alignment của Stack: hướng cho tất cả các widget bên trong
Có thể căn chỉnh riêng cho từng widget bên trong dùng Align() bao bên ngoài
- fit: expand (container sau cùng sẽ mở rộng nhất có thể) | loose: mặc định, sắp xếp theo kích thước
- textDirection: Cũng là định hướng như alignment nhưng là một kiểu thể hiện khác
- clipBehavior: Xử lý cho phép hoặc không cho phép tràn khỏi widget bao nó nếu vượt kích thước
 */
class MyStack1 extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      // fit: StackFit.loose,
      // textDirection: TextDirection.rtl,
      children: [
        Container(color: Colors.blue, width: 300, height: 300,),
        Container(color: Colors.green, width: 200, height: 200,),
        Container(color: Colors.orange, width: 100, height: 100,),
      ],
    );
  }
}

/*
Căn chỉnh riêng cho từng widget bên trong Stack():
- Dùng Align() bao bên ngoài: Chọn vị trí căn sẵn theo top, right, bottom, left
- Chỉ định vị trí cụ thể bằng Positioned(): Chỉ định khoảng cách từ mép màn hình đến widget bằng top, right, bottom, left.
Nếu width, height của widget dài hơn widget bao nó thì nó sẽ vẫn cách top, right, left khoảng cho trước
Nếu dùng clipBehavior thì phải xử lý ở phía không đặt khoảng cách bằng Positioned
- Khi đã chỉnh riêng tại widget thì widget đó sẽ không theo bố cục chung nữa
 */
class MyStack2 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey, width: double.infinity, height: 500,
      // alignment: Alignment.topCenter,
      child: Stack(
        alignment: Alignment.center,
        // textDirection: TextDirection.rtl,
        // clipBehavior: Clip.none, //Tràn viền widget bao ngoài (khi kích thước bên trong lớn hơn)
        // fit: StackFit.expand, // Đối tượng widget sau cùng sẽ chiếm hết diện tích của stack
        children: [
          Container(color: Colors.blue, width: 300, height: 300,),
          Positioned(
            bottom: 10, left: 10, //set bên nào thì vị trí ăn theo bên đó | Phía không set thì giữ nguyên kích thước, chiếm hết hoặc tràn viền nếu cho clipBehavior
            child: Container(color: Colors.green, width: 200, height: 200,),
          ),
          Align(
            alignment: Alignment.topRight,
            child: Container(color: Colors.orange, width: 100, height: 100,), //Căn vị trí bằng Align bao bên ngoài
          ),
          Container(color: Colors.red, width: 50, height: 50,),
        ],
      ),
    );
  }
}
