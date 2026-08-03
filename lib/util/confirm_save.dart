// ignore_for_file: unused_import, prefer_const_constructors, sized_box_for_whitespace, prefer_typing_uninitialized_variables, must_be_immutable

import 'package:flutter/material.dart';

class SaveBox extends StatelessWidget {
  final controllerFavName;
  VoidCallback onSave;
  VoidCallback onCancel;


  SaveBox({
    super.key,
    required this.controllerFavName,
    required this.onSave,
    required this.onCancel,
    });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      content: Container(
        height: 280,
        width: 300,
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            children: [
              Text("Salva la lista", style: TextStyle(fontSize: 18),),
              Padding(
                padding: const EdgeInsets.only(top: 10, bottom: 10),
                child: TextField(
                  controller: controllerFavName,
                    decoration: InputDecoration(
                      hintText: "Nome della lista",
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15)),
                    ),
                ),
              ),
              Text("Sei sicuro di voler salvare questa lista per poterla riutilizzare in seguito?", 
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14),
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
                          "Salva",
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