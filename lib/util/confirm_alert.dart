// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors, prefer_typing_uninitialized_variables, sized_box_for_whitespace, must_be_immutable

import 'package:flutter/material.dart';

class ConfirmBox extends StatelessWidget {
  VoidCallback onConfirm;
  VoidCallback onCancel;

  ConfirmBox({
    super.key, 
    required this.onConfirm,
    required this.onCancel,
    });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      content: SizedBox(
        height: 200,
        width: 300,
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            children: [
              Text("Elimina tutti i prodotti", style: TextStyle(fontSize: 18),),
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: Text("Sei sicuro di voler eliminare tutti i prodotti di questa lista?", textAlign: TextAlign.center,style: TextStyle(fontSize: 14),),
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
                        onPressed: onConfirm,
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
