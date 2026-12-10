int waterMl = 500;
int beansGrams = 100;
int cupsMade = 0;

void addWater(int amountMl) {
  waterMl += amountMl;
  print('Добавлено воды: $amountMl мл. Вода: $waterMl мл, зёрна: $beansGrams г, чашек: $cupsMade.');
}

void addBeans(int amountGrams) {
  beansGrams += amountGrams;
  print('Добавлено зёрен: $amountGrams г. Вода: $waterMl мл, зёрна: $beansGrams г, чашек: $cupsMade.');
}

void makeEspresso() {
  const int needWater = 40;
  const int needBeans = 8;

  if (waterMl >= needWater && beansGrams >= needBeans) {
    waterMl -= needWater;
    beansGrams -= needBeans;
    cupsMade += 1;
    print('Эспрессо готов. Вода: $waterMl мл, зёрна: $beansGrams г, чашек: $cupsMade.');
  } else {
    print('Недостаточно ресурсов для приготовления эспрессо! Вода: $waterMl мл, зёрна: $beansGrams г.');
  }
}

void showStatus() {
  print('Состояние: Вода: $waterMl мл, зёрна: $beansGrams г, чашек: $cupsMade.');
}

void main() {
  showStatus();
  makeEspresso();
  addWater(200);
  addBeans(50);
  makeEspresso();
  showStatus();
}