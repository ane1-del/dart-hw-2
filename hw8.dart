class Lighting {
  String zone = 'Гостиная';
  bool isOn = true;
  int brightness = 80;
  int colorTemp = 3000;

  void turnOn() {
    isOn = true;
    print('Освещение ($zone): свет включён.');
  }

  void turnOff() {
    isOn = false;
    brightness = 0;
    print('Освещение ($zone): свет выключен.');
  }

  void setBrightness(int value) {
    brightness = value;
    print('Освещение ($zone): яркость установлена на $brightness.');
  }
}

class Thermostat {
  String room = 'Квартира';
  double currentTemp = 22.5;
  double targetTemp = 21.0;
  bool ecoMode = false;

  void setTargetTemp(double temp) {
    targetTemp = temp;
    print('Термостат ($room): целевая температура $targetTemp °C.');
  }

  void enableEcoMode() {
    ecoMode = true;
    targetTemp = 18.0;
    print('Термостат ($room): включён эко-режим, цель $targetTemp °C.');
  }

  void showCurrentTemp() {
    print('Термостат ($room): текущая температура $currentTemp °C.');
  }
}

class DoorLock {
  String doorName = 'Входная дверь';
  bool isLocked = false;
  int battery = 90;
  bool autoLock = true;

  void lock() {
    isLocked = true;
    print('Замок ($doorName): дверь заблокирована.');
  }

  void unlock() {
    isLocked = false;
    print('Замок ($doorName): дверь разблокирована.');
  }

  void checkStatus() {
    print('Замок ($doorName): закрыт = $isLocked, заряд = $battery%.');
  }
}

class MotionSensor {
  String zone = 'Прихожая';
  bool motionDetected = true;
  int secondsWithoutMotion = 5;
  bool isArmed = false;

  void checkMotion() {
    print('Датчик ($zone): движение обнаружено = $motionDetected.');
  }

  void armSecurity() {
    isArmed = true;
    motionDetected = false;
    print('Датчик ($zone): переведён в режим охраны.');
  }

  void resetTimer() {
    secondsWithoutMotion = 0;
    print('Датчик ($zone): счётчик тишины сброшен.');
  }
}

class ControlPanel {
  String name = 'Главный хаб';
  String mode = 'Дома';
  int connectedDevices = 4;
  bool isOnline = true;

  void runLeaveHomeScenario(
    Lighting light,
    Thermostat thermostat,
    DoorLock lock,
    MotionSensor sensor,
  ) {
    print('Пульт ($name): запуск сценария «Я ушёл из дома».');
    mode = 'Вне дома';
    light.turnOff();
    thermostat.enableEcoMode();
    lock.lock();
    sensor.armSecurity();
    checkSystem();
  }

  void sendCommand(String command) {
    print('Пульт ($name): отправлена команда «$command».');
  }

  void checkSystem() {
    print('Пульт ($name): режим «$mode», устройств: $connectedDevices, онлайн: $isOnline.');
  }
}

void main() {
  var light = Lighting();
  var thermostat = Thermostat();
  var lock = DoorLock();
  var sensor = MotionSensor();
  var panel = ControlPanel();

  
  sensor.checkMotion();
  panel.runLeaveHomeScenario(light, thermostat, lock, sensor);
}