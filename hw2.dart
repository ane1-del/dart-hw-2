class RobotVacuum {
  int batteryLevel = 85;
  String model = 'Xiaomi Robot Vacuum';
  double noiseLevel = 58.5;
  bool isCleaning = false;

  void startCleaning() {
    print('Робот-пылесос начал уборку.');
  }

  void returnToDock() {
    print('Робот-пылесос возвращается на базу.');
  }

  void stopCleaning() {
    print('Робот-пылесос остановил уборку.');
  }
}

class BankCard {
  double balance = 25400.5;
  String currency = 'KZT';
  int validityMonths = 36;
  bool isBlocked = false;

  void deposit() {
    print('Счёт пополнен.');
  }

  void pay() {
    print('Покупка оплачена.');
  }

  void blockCard() {
    print('Карта заблокирована.');
  }
}

class GameCharacter {
  String name = 'Лира';
  int health = 100;
  double speed = 6.5;
  bool isInCombat = false;

  void attack() {
    print('Персонаж атакует.');
  }

  void usePotion() {
    print('Персонаж использовал зелье.');
  }

  void jump() {
    print('Персонаж прыгнул.');
  }
}

void main() {
  var robot = RobotVacuum();
  print('${robot.model}, заряд: ${robot.batteryLevel}%, шум: ${robot.noiseLevel}, уборка: ${robot.isCleaning}');
  robot.startCleaning();
  robot.returnToDock();
  robot.stopCleaning();

  var card = BankCard();
  print('Баланс: ${card.balance} ${card.currency}, срок: ${card.validityMonths} мес., заблокирована: ${card.isBlocked}');
  card.deposit();
  card.pay();
  card.blockCard();

  var hero = GameCharacter();
  print('Имя: ${hero.name}, HP: ${hero.health}, скорость: ${hero.speed}, в бою: ${hero.isInCombat}');
  hero.attack();
  hero.usePotion();
  hero.jump();
}