// ignore_for_file: unused_import, prefer_const_constructors, sized_box_for_whitespace, prefer_typing_uninitialized_variables, must_be_immutable

import 'package:flutter/material.dart';

class DeleteSaveBox extends StatelessWidget {
  VoidCallback onSave;
  VoidCallback onCancel;


  DeleteSaveBox({
    super.key,
    required this.onSave,
    required this.onCancel,
    });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      content: Container(
        height: 200,
        width: 300,
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            children: [
              Text("Togli la lista dai salvati", style: TextStyle(fontSize: 18),),
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Text("Sei sicuro di voler rimuovere questa lista dai salvati?", style: TextStyle(fontSize: 14), textAlign: TextAlign.center),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 10, bottom: 5),
                child: Divider(
                  color: Colors.grey[400],
                ),
              ),
              Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: MaterialButton(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                        elevation: 0,
                        color: Colors.red[600],
                        onPressed: onCancel,
                        child: Text(
                          "Annulla", 
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                    MaterialButton(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                        elevation: 0,
                        onPressed: onSave,
                        child: Text(
                          "Conferma",
                          ),
                      ),
                  ],
                )
            ],
          ),
        ),
      ),
    );
  }
}