import 'package:flutter/material.dart';

class DataClass<T> {
  final T? data;

  DataClass(this.data);

  DataClass<T> update(T? newData){
    return DataClass(newData);
  }
}





