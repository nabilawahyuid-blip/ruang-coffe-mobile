import 'package:flutter/material.dart';
import 'kopi/MenuKopi.dart';
import 'oulet/Outlet.dart';
import 'LoginScreen.dart';

class SidebarNavigation extends StatefulWidget {
  final int index;
  const SidebarNavigation(this.index, {Key? key}) : super(key: key);

  @override
  _SidebarNavigationState createState() => _SidebarNavigationState();
}

class _SidebarNavigationState extends State<SidebarNavigation> {
  late int selectedindex = widget.index;

  final List<Widget> _pages = [
    MenuKopi(),
    MenuOutlet(),
    LoginScreen(),
  ];

  final List<String> _pagesTitles = [
    "Menu Kopi",
    "Outlet",
    "Login"
  ];

  final List<Color> gradientGreenStarbucks = [
    const Color(0xFF00704A),
    const Color(0xFF00A86B),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: gradientGreenStarbucks,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        elevation: 4,
        title: Text(_pagesTitles[selectedindex]),
        titleTextStyle: const TextStyle(
          color: Color.fromARGB(255, 255, 255, 255),
          fontWeight: FontWeight.bold,
          fontSize: 30
        ),
        centerTitle: true,
        backgroundColor: const  Color.fromARGB(255, 34, 212, 43),
        iconTheme: const IconThemeData(
          color: Colors.white,
        ),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            Container(
              height: 60,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: gradientGreenStarbucks,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: const Center(
                child: Text(
                  "Menu",
                  style: TextStyle(
                    color: Color.fromARGB(255, 255, 255, 255),
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.local_cafe),
              title: const Text("Menu Kopi",  style: TextStyle(fontSize: 20),),
              onTap: () {
                setState(() {
                  selectedindex = 0;
                });
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.storefront),
              title: const Text("Outlet",  style: TextStyle(fontSize: 20),),
              onTap: () {
                setState(() {
                  selectedindex = 1;
                });
                Navigator.pop(context);
              },
            ),
            const SizedBox(height: 410),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text("Logout",  style: TextStyle(fontSize: 20),),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => LoginScreen()),
                );
              },
            ),
            // ListTile(
            //   leading: Icon(CupertinoIcons.tickets_fill),
            //   title: Text("Coupon",  style: TextStyle(fontSize: 20),),
            //   onTap: () {
            //     setState(() {
            //       _selectedindex = 1;
            //     });
            //     Navigator.pop(context);
            //   },
            // ),
            // ListTile(
            //   leading: Icon(Icons.delivery_dining),
            //   title: Text("Driver",  style: TextStyle(fontSize: 20),),
            //   onTap: () {
            //     setState(() {
            //       _selectedindex = 2;
            //     });
            //     Navigator.pop(context);
            //   },
            // ),
                        // ListTile(
            //   leading: Icon(Icons.inventory_outlined),
            //   title: Text("Bahan Baku",  style: TextStyle(fontSize: 20),),
            //   onTap: () {
            //     setState(() {
            //       _selectedindex = 3;
            //     });
            //     Navigator.pop(context);
            //   },
            // ),
            // ListTile(
            //   leading: Icon(Icons.bar_chart),
            //   title: Text("Keuangan",  style: TextStyle(fontSize: 20),),
            //   onTap: () {
            //     setState(() {
            //       _selectedindex = 5;
            //     });
            //     Navigator.pop(context);
            //   },
            // ),
          ],
        ),
      ),
      body: _pages[selectedindex],
    );
  }
}