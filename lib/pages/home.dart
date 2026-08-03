// ignore_for_file: prefer_const_constructors, avoid_print

//import 'dart:nativewrappers/_internal/vm/lib/ffi_allocation_patch.dart';

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:lista_spesa/util/alert.dart';
import 'package:lista_spesa/util/confirm_alert.dart';
import 'package:lista_spesa/util/confirm_deleteSave.dart';
import 'package:lista_spesa/util/confirm_save.dart';
import 'package:lista_spesa/util/object.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  //Favorite icon variables

  bool _listSaved = false;

  //controller test
  final _controllerObj = TextEditingController();
  final _controllerQty = TextEditingController();
  final _controllerFavName = TextEditingController();

  //lista di oggetti
  List objects = [];
  List bought = [];

  //init favcolor
  

  //checkbox tocco
  void checkBoxChanged(bool? value, int index, bool isBought) {
    setState(() {
      if(!isBought){
        if(value == true){
        bought.add(objects[index]);
        bought[bought.length - 1][2] = !bought[bought.length - 1][2];
        objects.removeAt(index);
        }
      }else{
        if(value == false){
        objects.add(bought[index]);
        objects[objects.length - 1][2] = !objects[objects.length - 1][2];
        bought.removeAt(index);
        }
      }
    });
  }

  void saveObject() {
    setState(() {
      objects.add([_controllerObj.text, _controllerQty.text, false]);
      _controllerObj.clear();
      _controllerQty.clear();
    });
    Navigator.of(context).pop();
  }

  void cancelCreation() {
    setState(() {
      _controllerObj.clear();
      _controllerQty.clear();
    });
    Navigator.of(context).pop();
  }

  void createNewObject() {
    showDialog(
        context: context,
        builder: (context) {
          return DialogBox(
            controllerObj: _controllerObj,
            controllerQty: _controllerQty,
            onSave: saveObject,
            onCancel: cancelCreation,
          );
        });
  }

  void deleteObject(int index) {
    setState(() {
      objects.removeAt(index);
    });
  }

  void saveFavorite(){
    print(_controllerFavName.text);
    setState(() {
      _listSaved = true;
      _controllerFavName.clear();
    });
    Navigator.of(context).pop();
  }

  Icon buildIconFav(bool _listSaved){
    return Icon(
      _listSaved ? Icons.favorite : Icons.favorite_border,
      color: _listSaved ? Colors.red : Theme.of(context).iconTheme.color,
    );
  }

  void saveDeleteFavorite(){
    print("Deleted");
    setState(() {
      _listSaved = false;
    });
    Navigator.of(context).pop();
  }

  void cancelSave(){
    setState(() {
      _controllerFavName.clear();
    });
    Navigator.of(context).pop();
  }

  void confirmSave(){
    if(_listSaved == false){
      showDialog(
      context: context, 
      builder: (context){
        return SaveBox(
          controllerFavName: _controllerFavName,
          onSave: saveFavorite,
          onCancel: cancelSave,
        );
      }
      );
    }else{
      showDialog(
      context: context, 
      builder: (context){
        return DeleteSaveBox(
          onSave: saveDeleteFavorite,
          onCancel: () => Navigator.of(context).pop(),
        );
      }
      );
    }
  }

  void confirmElimination() {
    showDialog(
        context: context,
        builder: (context) {
          return ConfirmBox(
            onConfirm: deleteList,
            onCancel: () => Navigator.of(context).pop(),
          );
        });
  }

  void deleteList() {
    setState(() {
      objects.clear();
      bought.clear();
    });
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Lista della Spesa"),
        leading: Builder(
          builder: (context) => Padding(
            padding: const EdgeInsets.all(10.0),
            child: IconButton(
              onPressed: () {
                Scaffold.of(context).openDrawer();
              }, 
              icon: Icon(Icons.menu, size: 27,),
              ),
          )
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: IconButton(
                onPressed: confirmSave,
                icon: buildIconFav(_listSaved)),
          )
        ],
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
      body: Stack(
        children: [
          ListView(children: [
            Padding(
              padding: const EdgeInsets.only(top: 20, right: 20, left: 20),
              child: Text(
                "Articoli da Acquistare",
                style: TextStyle(fontSize: 20),
                textAlign: TextAlign.center,
              ),
            ),
            ListView.builder(
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: objects.length,
              itemBuilder: (context, index) {
                return ObjectTitle(
                  objName: objects[index][0],
                  objQuantity: objects[index][1],
                  objSelected: objects[index][2],
                  onChanged: (value) => checkBoxChanged(value, index, false),
                  deleteFunction: (context) => deleteObject(index),
                );
              },
            ),
            Padding(
              padding: const EdgeInsets.only(top: 20, right: 20, left: 20),
              child: Text(
                "Articoli Acquistati",
                style: TextStyle(fontSize: 20),
                textAlign: TextAlign.center,
              ),
            ),
            ListView.builder(
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: bought.length,
              itemBuilder: (context, index) {
                return ObjectTitle(
                  objName: bought[index][0],
                  objQuantity: bought[index][1],
                  objSelected: bought[index][2],
                  onChanged: (value) => checkBoxChanged(value, index, true),
                  deleteFunction: (context) => deleteObject(index),
                );
              },
            ),
          ]),
          // FloatingActionButton in basso a sinistra
          Align(
            alignment: Alignment.bottomLeft,
            child: Padding(
              padding: const EdgeInsets.all(40.0),
              child: FloatingActionButton(
                backgroundColor: Colors.red[600],
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(100)),
                elevation: 0,
                onPressed: confirmElimination,
                child: Icon(Icons.delete, color: Colors.white),
              ),
            ),
          ),
          // FloatingActionButton in basso a destra
          Align(
            alignment: Alignment.bottomRight,
            child: Padding(
              padding: const EdgeInsets.all(40.0),
              child: FloatingActionButton(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(100)),
                elevation: 0,
                onPressed: createNewObject,
                child: Icon(Icons.add,),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
