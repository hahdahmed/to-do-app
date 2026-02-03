// // Simple Calculator

// import 'dart:io';

// void main() {
//   stdout.write("Enter first number X ");
//   double num1 = double.parse(stdin.readLineSync().toString());

//   stdout.write("Enter second number Y ");
//   double num2 = double.parse(stdin.readLineSync().toString());

//   double sum = num1 + num2;
//   double sub = num1 - num2;
//   double mul = num1 * num2;

//   print(sum);
//   print(sub);
//   print(mul);
// }

/* ******************************* */

// //Difference

// import 'dart:io';

// void main() {
//   stdout.write("Enter first number A ");
//   double A = double.parse(stdin.readLineSync().toString());

//   stdout.write("Enter second number B ");
//   double B = double.parse(stdin.readLineSync().toString());

//   stdout.write("Enter third number C ");
//   double C = double.parse(stdin.readLineSync().toString());

//   stdout.write("Enter fourth number D ");
//   double D = double.parse(stdin.readLineSync().toString());

//   double dif = (A * B) - (C * D);

//   print(dif);
// }

/* ******************************* */

// // Area of a Circle

// import 'dart:io';

// void main() {
// stdout.write("Enter R ");
// double R = double.parse(stdin.readLineSync().toString());

//   const double piValue = 3.141592653;

//   double Area = (piValue * R * R);

//   print(Area.toStringAsFixed(5));
// }

/* **************************** */

// // مش راضيه تظبط  معايا

// // Summation from 1 to N
// import 'dart:io';

// void main() {
//   stdout.write("Enter N ");
//   int N = int.parse(stdin.readLineSync()!);

//   int sum = N * (N + 1) ~/ 2;

//   print(sum);
// }

/*  ************************** */

// // Age in Days

// import 'dart:io';

// void main() {
//   stdout.write("Enter Age in Days ");
//   int N = int.parse(stdin.readLineSync().toString());

//   int years = N ~/ 365;
//   N = N % 365;

//   int months = N ~/ 30;
//   N = N % 365;

//   int days = N;

//   print("$years");
//   print("$months");
//   print("$days");
// }

/* **************************** */

// // The last 2 digits

// import 'dart:io';

// void main() {
//   stdout.write("Enter frist num A ");
//   int A = int.parse(stdin.readLineSync().toString());

//   stdout.write("Enter frist num B ");
//   int B = int.parse(stdin.readLineSync().toString());

//   stdout.write("Enter frist num C ");
//   int C = int.parse(stdin.readLineSync().toString());

//   stdout.write("Enter frist num D ");
//   int D = int.parse(stdin.readLineSync().toString());

//   int result = (A * B * C * D) % 100;

//   print(result.toString().padLeft(2, '0'));
// }

/* ******************************* */
