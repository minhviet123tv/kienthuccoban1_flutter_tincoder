import 'dart:math';
import 'package:flutter/material.dart';

void main() => runApp(const NestedScrollViewExampleApp());

//I. Hàm runApp
class NestedScrollViewExampleApp extends StatelessWidget {

  const NestedScrollViewExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: SafeArea(
          child: HomePage(),
      ),
      routes: {
        "sliver_appbar": (_) => SliverAppBarCoBan(),
        "simple": (_) => MySimPleNestedScrollView(),
        "co_tab": (_) => NestedScrollViewCoTab(),

      },
    );
  }
}

//II. Home Page
class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home Page"),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          children: [
            ElevatedButton(
              onPressed: (){Navigator.pushNamed(context, "sliver_appbar");},
              child: Text("SliverAppBar cơ bản"),
            ),
            ElevatedButton(
                onPressed: (){Navigator.pushNamed(context, "simple");},
                child: Text("NestedScrollView cơ bản"),
            ),
            ElevatedButton(
              onPressed: (){Navigator.pushNamed(context, "co_tab");},
              child: Text("NestedScrollView có Tab"),
            ),
          ],
        ),
      ),
    );
  }
}

//II.1 SliverAppBar cơ bản, tạo ở body
class SliverAppBarCoBan extends StatefulWidget{
  @override
  State<SliverAppBarCoBan> createState() => _SliverAppBarCoBanState();
}

class _SliverAppBarCoBanState extends State<SliverAppBarCoBan> {

  bool _pinned = true;
  bool _snap = false; //Hiện đột ngột chứ không mềm từ từ hiện lên
  bool _floating = false; //Hiện cả khung to AppBar khi cuộn lên

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          SliverAppBar(
            pinned: _pinned,
            snap: _snap,
            floating: _floating,
            expandedHeight: 120.0,
            backgroundColor: Colors.green,
            flexibleSpace: const FlexibleSpaceBar(
              title: Text('SliverAppBar'),
              background: FlutterLogo(),
            ),
          ),
          const SliverToBoxAdapter(
            child: SizedBox(
              height: 20,
              child: Center(
                child: Text('Text or widget header'),
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
                  (BuildContext context, int index) {
                return Container(
                  //Nếu item lẻ thì nền trắng, item chẵn màu xám
                  color: index.isOdd ? Colors.white : Colors.black12,
                  height: 100.0,
                  child: Center(
                    child:
                    Text('$index', textScaler: const TextScaler.linear(5)),
                  ),
                );
              },
              childCount: 30,
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomAppBar(
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: OverflowBar(
            overflowAlignment: OverflowBarAlignment.center,
            children: <Widget>[
              Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  const Text('pinned'),
                  Switch(
                    onChanged: (bool val) {
                      setState(() {
                        _pinned = val;
                      });
                    },
                    value: _pinned,
                  ),
                ],
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  const Text('snap'),
                  Switch(
                    onChanged: (bool val) {
                      setState(() {
                        _snap = val;
                        // Snapping only applies when the app bar is floating.
                        _floating = _floating || _snap;
                      });
                    },
                    value: _snap,
                  ),
                ],
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  const Text('floating'),
                  Switch(
                    onChanged: (bool val) {
                      setState(() {
                        _floating = val;
                        _snap = _snap && _floating;
                      });
                    },
                    value: _floating,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

//II.2. Màn hình NestedScrollView cơ bản
class MySimPleNestedScrollView extends StatefulWidget {
  const MySimPleNestedScrollView({super.key});

  @override
  State<MySimPleNestedScrollView> createState() => _MySimPleNestedScrollViewState();
}

class _MySimPleNestedScrollViewState extends State<MySimPleNestedScrollView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: const Text("AppBar"),
      //   backgroundColor: Colors.blue,
      // ),
      body: NestedScrollView(
          floatHeaderSlivers: true, //Cuộn lên là hiện AppBar đầy đủ
          //Cấu tạo phần header
          headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
            return <Widget>[
              SliverAppBar(
                title: const Text('Floating Nested SliverAppBar'),
                floating: true, //chưa rõ chức năng
                expandedHeight: 80.0, //Chiều cao SliverAppBar
                forceElevated: innerBoxIsScrolled,
                backgroundColor: Colors.lightGreen,
              ),
            ];
          },
        //Phần body của NestedScrollView
          body: ListView.builder(
              // padding: const EdgeInsets.all(8),
              itemCount: 30,
              itemBuilder: (BuildContext context, int index) {
                return Container(
                  height: 40,
                  color: index.isOdd ? Colors.black12 : Colors.black26,
                  child: Center(child: Text('Item $index')),
                );
              }),
      ),
    );
  }
}

//II.3. Màn hình NestedScrollView có tab
class NestedScrollViewCoTab extends StatelessWidget {
  const NestedScrollViewCoTab({super.key});

  @override
  Widget build(BuildContext context) {

    final List<String> tabs = <String>['Tab 1', 'Tab 2'];

    return DefaultTabController(
      length: tabs.length, // This is the number of tabs.
      child: Scaffold(
        body: NestedScrollView(
          headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
            return <Widget>[
              //Cấu tạo AppBar
              SliverOverlapAbsorber(
                handle: NestedScrollView.sliverOverlapAbsorberHandleFor(context),
                sliver: SliverAppBar(
                  title: const Text('Books'),
                  backgroundColor: Colors.greenAccent,
                  pinned: false, //Cố định phần AppBar khi cuộn
                  expandedHeight: 100.0, //Chiều cao AppBar
                  forceElevated: innerBoxIsScrolled,
                  //Danh sách tên tab
                  bottom: TabBar(
                    tabs: tabs.map((String name) => Tab(text: name)).toList(),
                  ),
                ),
              ),
            ];
          },
          //body chứa nội dung các tab
          body: TabBarView(
            children: tabs.map((String name) {
              return SafeArea(
                top: false, //chưa rõ chức năng
                bottom: false, //chưa rõ chức năng
                child: Builder(
                  builder: (BuildContext context) {
                    return CustomScrollView(
                      key: PageStorageKey<String>(name),
                      slivers: <Widget>[
                        SliverOverlapInjector(
                          handle:
                          NestedScrollView.sliverOverlapAbsorberHandleFor(
                              context),
                        ),
                        SliverPadding(
                          padding: const EdgeInsets.all(8.0),
                          sliver: SliverFixedExtentList(
                            itemExtent: 48.0, //Chiều cao item của list
                            delegate: SliverChildBuilderDelegate(
                              //item của list các tab
                              (BuildContext context, int index) {
                                return ListTile(
                                  title: Text('Item $index - $name'),
                                );
                              },
                              childCount: 30, //Số lượng phần tử của list (length)
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}
