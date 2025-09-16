part of 'bmi_bloc.dart';

@immutable
sealed class BmiEvent {}

class initEvent extends BmiEvent {
  final InitialBmiState bmiState;
  initEvent(this.bmiState);

  InitialBmiState get initialBmiState => bmiState.copyWith();
}

class SetGender extends BmiEvent {
  final InitialBmiState bmiState;
  final String newGender;
  SetGender(this.bmiState, this.newGender);

  InitialBmiState setGender() {
    return bmiState.copyWith(gender: newGender);
  }
}

class SetHeight extends BmiEvent {
  final InitialBmiState bmiState;
  final int newHeight;
  SetHeight(this.bmiState, this.newHeight);

  InitialBmiState setHeight() {
    return bmiState.copyWith(height: newHeight);
  }
}

class IncrementWeight extends BmiEvent {
  final InitialBmiState bmiState;
  IncrementWeight(this.bmiState);

  InitialBmiState incrementWeight() {
    return bmiState.copyWith(weight: bmiState.weight + 1);
  }
}

class DecrementWeight extends BmiEvent {
  final InitialBmiState bmiState;
  DecrementWeight(this.bmiState);

  InitialBmiState decrementWeight() {
    return bmiState.copyWith(weight: bmiState.weight - 1);
  }
}

class IncrementAge extends BmiEvent {
  final InitialBmiState bmiState;
  IncrementAge(this.bmiState);

  InitialBmiState incrementAge() {
    return bmiState.copyWith(age: bmiState.age + 1);
  }
}

class DecrementAge extends BmiEvent {
  final InitialBmiState bmiState;
  DecrementAge(this.bmiState);

  InitialBmiState decrementAge() {
    return bmiState.copyWith(age: bmiState.age - 1);
  }
}

class CalculateBmi extends BmiEvent {
  final int weight;
  final int height;
  CalculateBmi(this.weight, this.height);
}
