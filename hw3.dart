class SmartLamp {
  bool isOn = false; // включена: да (true) / нет (false)
  int brightness = 0; // яркость: 0–100
  String color = 'белый'; // цвет

  void turnOn() {
    isOn = true;
    print('Лампа включена. Состояние: вкл=$isOn, яркость=$brightness, цвет="$color"');
  }

  void turnOff() {
    isOn = false;
    print('Лампа выключена. Состояние: вкл=$isOn, яркость=$brightness, цвет="$color"');
  }

  void setBrightness(int value) {
    if (!isOn) {
      print('Нельзя установить яркость: лампа выключена. Состояние: вкл=$isOn, яркость=$brightness, цвет="$color"');
      return;
    }
    brightness = value;
    print('Яркость изменена на $brightness. Состояние: вкл=$isOn, яркость=$brightness, цвет="$color"');
  }

  void changeColor(String newColor) {
    color = newColor;
    print('Цвет сменён на "$color". Состояние: вкл=$isOn, яркость=$brightness, цвет="$color"');
  }
}

void main() {
  var lamp = SmartLamp();
  print('Начальное состояние: вкл=${lamp.isOn}, яркость=${lamp.brightness}, цвет="${lamp.color}"');

  lamp.turnOn();
  lamp.setBrightness(70);
  lamp.changeColor('жёлтый');
  lamp.turnOff();
  lamp.setBrightness(40); 
  lamp.turnOn();
}