// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';

class Settings extends StatefulWidget {
  const Settings({super.key});

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  bool isDarkMode = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Impostazioni"),
        leading: Builder(
            builder: (context) => Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: IconButton(
                    onPressed: () {
                      Scaffold.of(context).openDrawer();
                    },
                    icon: Hero(
                        tag: UniqueKey(),
                        child: Icon(
                          Icons.menu,
                          size: 27,
                        )),
                  ),
                )),
      ),
      drawer: Drawer(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(15),
              child: DrawerHeader(
                child: Hero(
                  tag: 'draHea1',
                  child: Image.asset('lib/images/drawhead.png')
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 25),
              child: ListTile(
                leading: Icon(Icons.home, size: 30,),
                title: Text("Home", 
                ),
                onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/homepage');
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 25),
              child: ListTile(
                leading: Icon(Icons.list_alt, size: 30,),
                title: Text("Liste salvate", 
                ),
                onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/saved_list');},
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 25),
              child: ListTile(
                leading: Icon(Icons.settings, size: 30),
                title: Text("Impostazioni", 
                ),
                onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/settings');},
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 25),
              child: ListTile(
                leading: Icon(Icons.logout_outlined, size: 30, color: Colors.red[600],),
                title: Text("Log-out", 
                style: TextStyle(fontSize: 18, color: Colors.red[600]),
                ),
              ),
            ),
          ],
          ),
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(left: 20, top: 15),
            child: ListTile(
              leading: Icon(Icons.person, size: 30,),
              title: Text(
                "Account",
              ),
              //onTap: () {Navigator.pushNamed(context, '/account');},
            ),
          ),
          Padding(
            padding: EdgeInsets.only(left: 20, top: 10),
            child: ListTile(
              leading: Icon(Icons.dark_mode, size: 30,),
              title: Text(
                "Dark Mode",
              ),
              trailing: Switch(
                  value: isDarkMode,
                  onChanged: (value) {
                    setState(() {
                      isDarkMode = value;
                    });
                  }),
            ),
          ),
        ],
      ),
    );
  }
}
