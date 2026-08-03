// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors, prefer_typing_uninitialized_variables, sized_box_for_whitespace, must_be_immutable

import 'package:flutter/material.dart';

class DialogBox extends StatelessWidget {
  final controllerObj;
  final controllerQty;
  VoidCallback onSave;
  VoidCallback onCancel;

  DialogBox({
    super.key, 
    required this.controllerObj,
    required this.controllerQty,
    required this.onSave,
    required this.onCancel,
    });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      content: Container(
        color: Theme.of(context).colorScheme.secondary,
        height: 300,
        width: 300,
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 15.0),
                child: Text(
                  "Aggiungi Prodotto",
                  style: TextStyle(fontSize: 18),
                ),
              ),
              //user input
              Padding(
                padding: const EdgeInsets.only(bottom: 15.0),
                child: TextField(
                  controller: controllerObj,
                  decoration: InputDecoration(
                    hintText: "Nome del prodotto",
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15)),
                  ),
                ),
              ),
              TextField(
                controller: controllerQty,
                decoration: InputDecoration(
                hintText: "Quantità",
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15)),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 10, bottom: 5),
                child: Divider(
                  color: Colors.grey[400],
                ),
              ),
              //buttons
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
                        "Cancella", 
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
