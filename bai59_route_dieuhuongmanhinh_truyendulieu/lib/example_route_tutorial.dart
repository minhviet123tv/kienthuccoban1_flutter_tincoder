import 'package:flutter/material.dart';
/*
- Điều hướng bằng routes và onGeneraeRoute của MaterialApp
- Dùng model (đối tượng) để truyền
- Khi dùng: Gọi Navigator.pushNamed() để chuyển đến màn hình và đặt dữ liệu model trong arguments
 */
void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        //ExtractArgumentsScreen.routeName: Là một String (làm tên điều hướng) đặt trong class này
        ExtractArgumentsScreen.routeName: (context) => const ExtractArgumentsScreen(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == PassArgumentsScreen.routeName) {
          final args = settings.arguments as ScreenArguments; // ScreenArguments: Đối tượng (model) nhận (dữ liệu) vào để truyền khi điều hướng
          //Điều hướng đến PassArgumentsScreen kèm dữ liệu truyền vào (bằng model)
          return MaterialPageRoute(
            builder: (context) {
              return PassArgumentsScreen(
                title: args.title,
                message: args.message,
              );
            },
          );
        }

        // Nhắc nhở khi không có tên điều hướng phù hợp
        assert(false, 'Need to implement ${settings.name}');
        return null;
      },
      title: 'Navigation with Arguments',
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Screen'),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //Dùng màn hình 1
            ElevatedButton(
              onPressed: () {
                // When the user taps the button,
                // navigate to a named route and
                // provide the arguments as an optional
                // parameter.
                Navigator.pushNamed(
                  context,
                  ExtractArgumentsScreen.routeName, //Tên điều hướng
                  //Truyền đối tượng ScreenArguments đến ExtractArgumentsScreen
                  arguments: ScreenArguments(
                    'Extract Arguments Screen',
                    '- Đối tượng (Model) được truyền trực tiếp đến Màn hình ExtractArgumentsScreen. \n(trong arguments của Navigator.pushNamed() - Lệnh điều hướng). \n- Nhận ở class bằng ModalRoute.of(context)!',
                  ),
                );
              },
              child: const Text('Điều hướng 1: đến ExtractArgumentsScreen \nDùng: routes'),
            ),
            // A button that navigates to a named route.
            // For this route, extract the arguments in
            // the onGenerateRoute function and pass them
            // to the screen.
            //Dùng màn hình 2
            ElevatedButton(
              onPressed: () {
                // When the user taps the button, navigate
                // to a named route and provide the arguments
                // as an optional parameter.
                Navigator.pushNamed(
                  context,
                  PassArgumentsScreen.routeName, //Tên điều hướng
                  arguments: ScreenArguments(
                    'Accept Arguments Screen',
                    '- Cũng được truyền bằng model trong arguments của Navigator.pushNamed() \n- Nhưng nhận model ở onGenerateRoute rồi truyền đến class (màn hình) bằng settings.arguments. \n- class màn hình nhận bằng tham số khởi tạo',
                  ),
                );
              },
              child: const Text('Điều hướng 2: Đến PassArgumentsScreen \nDùng: onGenerateRoute'),
            ),
          ],
        ),
      ),
    );
  }
}

//I. Màn hình 1
// A Widget that extracts the necessary arguments from
// the ModalRoute.
class ExtractArgumentsScreen extends StatelessWidget {
  const ExtractArgumentsScreen({super.key});

  //tên điều hướng route
  static const routeName = '/extractArguments';

  @override
  Widget build(BuildContext context) {
    // Nhận dữ liệu truyền đến class này là một model ScreenArguments (đối tượng sử dụng tự tạo)
    final args = ModalRoute.of(context)!.settings.arguments as ScreenArguments;

    return Scaffold(
      appBar: AppBar(
        title: Text(args.title),
        backgroundColor: Colors.green,
      ),
      body: Center(
        child: Text(args.message, style: TextStyle(fontSize: 20),),
      ),
    );
  }
}

//II. Màn hình 2
// A Widget that accepts the necessary arguments via the
// constructor.
class PassArgumentsScreen extends StatelessWidget {
  static const routeName = '/passArguments'; //Tên điều hướng

  //Tham số
  final String title;
  final String message;

  //Hàm khởi tạo
  const PassArgumentsScreen({
    super.key,
    required this.title,
    required this.message,
  });

  //Widget màn hình chứa các tham số khi khởi tạo
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.yellow,
      ),
      body: Center(
        child: Text(message),
      ),
    );
  }
}

//III. Đối tượng dùng để truyền dữ liệu
// You can pass any object to the arguments parameter.
// In this example, create a class that contains both
// a customizable title and message.
class ScreenArguments {
  final String title;
  final String message;

  ScreenArguments(this.title, this.message);

}
