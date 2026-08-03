// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class ObjectTitle extends StatelessWidget {
  String objName;
  String objQuantity;
  bool objSelected;
  Function (bool?)? onChanged;
  Function (BuildContext?)? deleteFunction;


  ObjectTitle({
    super.key, 
    required this.objName,
    required this.objQuantity, 
    required this.objSelected,
    required this.onChanged,
    required this.deleteFunction,
    });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 25, left: 25, top: 25),
      child: Slidable(
        endActionPane: ActionPane(
          motion: BehindMotion(),
          children: [
            SlidableAction(
              borderRadius: BorderRadius.circular(17),
              onPressed: deleteFunction,
              icon: Icons.delete,
              backgroundColor: Colors.red.shade600,
              ),
          ],
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(17), 
          ),
          child: Padding(
            padding: const EdgeInsets.all(25.0),
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 5),
                  child: Checkbox(
                    value: objSelected, 
                    onChanged: onChanged,
                    activeColor: Colors.black,
                    checkColor: Colors.white,),
                ),
                Text(
                  objName, 
                  style: TextStyle(
                    color: Colors.black, 
                    fontSize: 18,
                    decoration: objSelected ? TextDecoration.lineThrough : TextDecoration.none),
                  ),
                Expanded(
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      objQuantity, 
                      style: TextStyle(
                        color: Colors.black, 
                        fontSize: 18,
                        decoration: objSelected ? TextDecoration.lineThrough : TextDecoration.none),
                        ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}