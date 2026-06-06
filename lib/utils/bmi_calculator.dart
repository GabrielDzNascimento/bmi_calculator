class BmiCalculator {
  final double weight;
  final double height;

  BmiCalculator({required this.weight, required this.height});

  double calculate() {
    double heightInMeters = height / 100;
    if (heightInMeters <= 0 || weight <= 0) return 0;
    return weight / (heightInMeters * heightInMeters);
  }

  String getCategory(double bmi) {
    if (bmi < 18.5) return 'Underweight';
    if (bmi < 25.0) return 'Normal';
    if (bmi < 30.0) return 'Overweight';
    return 'Obesity';
  }
}