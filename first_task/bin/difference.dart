import 'dart:io';

void main() {
  stdout.write("Enter first number A ");
  double A = double.parse(stdin.readLineSync().toString());

  stdout.write("Enter second number B ");
  double B = double.parse(stdin.readLineSync().toString());

  stdout.write("Enter third number C ");
  double C = double.parse(stdin.readLineSync().toString());

  stdout.write("Enter fourth number D ");
  double D = double.parse(stdin.readLineSync().toString());

  double dif = (A * B) - (C * D);

  print(dif);
}
