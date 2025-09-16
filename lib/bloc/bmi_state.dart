part of 'bmi_bloc.dart';

sealed class BmiState {}

final class InitialBmiState extends BmiState {
  final String gender;
  final int height;
  final int weight;
  final int age;

  InitialBmiState({
    required this.gender,
    required this.height,
    required this.weight,
    required this.age,
  });

  /// Copy state baru dengan data yang dimodifikasi
  InitialBmiState copyWith({
    String? gender,
    int? height,
    int? weight,
    int? age,
  }) {
    return InitialBmiState(
      gender: gender ?? this.gender,
      height: height ?? this.height,
      weight: weight ?? this.weight,
      age: age ?? this.age,
    );
  }

  /// Mengembalikan state sebagai Map
  Map<String, dynamic> toMap() {
    return {
      'gender': gender,
      'height': height,
      'weight': weight,
      'age': age,
    };
  }
}

class CalculatedBmi extends BmiState {
  final weight;
  final height;
  CalculatedBmi({required this.weight, required this.height});

  String _getBmiCategory(double bmi) {
    if (bmi <= 18.5) return 'Underweight';
    if (bmi <= 24.9) return 'Normal weight';
    if (bmi <= 29.9) return 'Overweight';
    return 'Obese';
  }

  MaterialColor _getBmiCategoryColor(double bmi) {
    if (bmi <= 18.5) return Colors.red;
    if (bmi <= 24.9) return Colors.green;
    if (bmi <= 29.9) return Colors.yellow;
    return Colors.red;
  }

  Map<String, dynamic> get getBmiData {
    final double bmi = weight / pow(height / 100.0, 2);
    return {
      'bmi': bmi,
      'bmi_category': _getBmiCategory(bmi),
      'bmi_category_color': _getBmiCategoryColor(bmi),
    };
  }
}
