import 'dart:io';

// Class & Encapsulation
class Person {
  final String _name;
  final int _age;

  Person(this._name, this._age);

  String get name => _name;
  int get age => _age;

  // Base method to override later
  String getInfo() {
    return "Name: $name, Age: $age";
  }
}

// Inheritance & Method Overriding
class Driver extends Person {
  final String vehicle;

  Driver(String name, int age, this.vehicle) : super(name, age);

  @override
  String getInfo() {
    return "Name: $name, Age: $age, Vehicle: $vehicle";
  }
}

// Abstraction & Polymorphism
abstract class Ride {
  double calculateFare(double distance);
}

class BikeRide extends Ride {
  @override
  double calculateFare(double distance) {
    return distance * 20; // 20 BDT per km
  }
}

void printFare(Ride ride, double distance) {
  print("Fare for $distance km: ${ride.calculateFare(distance)} BDT");
}

// Main Function
void main() {
  // Taking input from user
  stdout.write("Enter Driver Name: ");
  String name = stdin.readLineSync()!;

  stdout.write("Enter Driver Age: ");
  int age = int.parse(stdin.readLineSync()!);

  stdout.write("Enter Vehicle Type: ");
  String vehicle = stdin.readLineSync()!;

  stdout.write("Enter Ride Distance (km): ");
  double distance = double.parse(stdin.readLineSync()!);

  // Create Driver object
  Driver driver = Driver(name, age, vehicle);
  print(driver.getInfo());

  // Create Ride object
  Ride ride = BikeRide();
  printFare(ride, distance);
}
