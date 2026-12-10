Map<String, int> machine1 = {
  'water': 500,
  'beans': 100,
  'cups': 0,
};

Map<String, int> machine2 = {
  'water': 80,
  'beans': 20,
  'cups': 2,
};

void addWater(Map<String, int> machine, int amountMl) {
  machine['water'] = (machine['water'] ?? 0) + amountMl;
  print('В машину добавлено $amountMl мл воды. Вода: ${machine['water']} мл.');
}

void addBeans(Map<String, int> machine, int amountGrams) {
  machine['beans'] = (machine['beans'] ?? 0) + amountGrams;
  print('В машину добавлено $amountGrams г зёрен. Зёрна: ${machine['beans']} г.');
}

void makeEspresso(Map<String, int> machine) {
  const int needWater = 40;
  const int needBeans = 8;

  int currentWater = machine['water'] ?? 0;
  int currentBeans = machine['beans'] ?? 0;
  int currentCups = machine['cups'] ?? 0;

  if (currentWater >= needWater && currentBeans >= needBeans) {
    machine['water'] = currentWater - needWater;
    machine['beans'] = currentBeans - needBeans;
    machine['cups'] = currentCups + 1;
    print('Эспрессо готов. Вода: ${machine['water']} мл, зёрна: ${machine['beans']} г, чашек: ${machine['cups']}.');
  } else {
    print('Недостаточно ресурсов! Вода: $currentWater мл, зёрна: $currentBeans г.');
  }
}

void showStatus(String name, Map<String, int> machine) {
  print('$name -> Вода: ${machine['water']} мл, зёрна: ${machine['beans']} г, чашек: ${machine['cups']}.');
}

void main() {
  showStatus('Кофемашина 1', machine1);
  showStatus('Кофемашина 2', machine2);

  makeEspresso(machine1);
  makeEspresso(machine2); // здесь хватит только на 1 чашку

  addWater(machine2, 100);
  addBeans(machine2, 30);
  makeEspresso(machine2);

  showStatus('Кофемашина 1', machine1);
  showStatus('Кофемашина 2', machine2);
}
