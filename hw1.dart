class CoffeeMachine {
  double waterLevelLiters; 
  CoffeeMachine(this.waterLevelLiters);
  void makeEspresso() {
    if (waterLevelLiters >= 0.05) {
      waterLevelLiters -= 0.05;
      print(
        'Эспрессо приготовлен! Остаток воды в баке: ${waterLevelLiters.toStringAsFixed(2)} л.',
      );
    } else {
      print('Недостаточно воды в баке для приготовления эспрессо.');
    }
  }
}
class Smartphone {
  int batteryLevel; 
  Smartphone(this.batteryLevel);

  void makeCall(String contact) {
    // действие: позвонить
    if (batteryLevel > 0) {
      print('Звоним контакту "$contact"... (заряд батареи: $batteryLevel%)');
    } else {
      print('Смартфон разряжен, звонок невозможен.');
    }
  }
}
class BankCard {
  double balance; 
  BankCard(this.balance);
}
class Student {
  double averageGrade; 
  Student(this.averageGrade);
}
class RobotVacuum {
  void startCleaning() {
    // действие: начать уборку
    print('Робот-пылесос начал уборку.');
  }
}
void main() {
  final coffeeMachine = CoffeeMachine(1.5);
  print('Уровень воды в баке: ${coffeeMachine.waterLevelLiters} л');
  coffeeMachine.makeEspresso();
  final smartphone = Smartphone(84);
  print('Заряд батареи: ${smartphone.batteryLevel}%');
  smartphone.makeCall('Анель');
  final bankCard = BankCard(45200.0);
  print('Баланс карты: ${bankCard.balance} ₸');
  final student = Student(4.8);
  print('Средний балл студента: ${student.averageGrade}');
  final robotVacuum = RobotVacuum();
  robotVacuum.startCleaning();
}