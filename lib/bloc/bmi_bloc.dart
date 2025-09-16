import 'dart:math';

import 'package:bloc/bloc.dart';
import "package:flutter/src/material/colors.dart";
import 'package:meta/meta.dart';

part 'bmi_event.dart';
part 'bmi_state.dart';

class BmiBloc extends Bloc<BmiEvent, BmiState> {
  BmiBloc()
      : super(
            InitialBmiState(gender: "male", height: 150, weight: 60, age: 26)) {
    on<BmiEvent>((event, emit) {
      // TODO: implement event handler
      if (event is initEvent) {
        emit(event.initialBmiState);
      } else if (event is SetGender) {
        emit(event.setGender());
      } else if (event is SetHeight) {
        emit(event.setHeight());
      } else if (event is IncrementWeight) {
        emit(event.incrementWeight());
      } else if (event is DecrementWeight) {
        emit(event.decrementWeight());
      } else if (event is IncrementAge) {
        emit(event.incrementAge());
      } else if (event is DecrementAge) {
        emit(event.decrementAge());
      } else if (event is CalculateBmi) {
        emit(CalculatedBmi(weight: event.weight, height: event.height));
      }
    });
  }
}
