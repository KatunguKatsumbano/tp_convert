import 'dart:io';

void main() {
  print("1. Romain vers Arabe");
  print("2. Arabe vers Romain");
  stdout.write("Choisissez une option (1 ou 2): ");
  String? choix = stdin.readLineSync();

  if (choix == "1") {
    stdout.write("Entrez un chiffre romain: ");
    String romain = stdin.readLineSync()!.toUpperCase();
    print("Résultat: ${romainVersArabe(romain)}");
  } 
  else if (choix == "2") {
    stdout.write("Entrez un chiffre arabe: ");
    int arabe = int.parse(stdin.readLineSync()!);
    print("Résultat: ${arabeVersRomain(arabe)}");
  } 
  else {
    print("Option invalide !");
  }
}

//  Conversion Romain → Arabe
int romainVersArabe(String romain) {
  Map<String, int> valeurs = {
    'I': 1,
    'V': 5,
    'X': 10,
    'L': 50,
    'C': 100,
    'D': 500,
    'M': 1000
  };

  int total = 0;

  for (int i = 0; i < romain.length; i++) {
    int valeur = valeurs[romain[i]]!;
    if (i + 1 < romain.length &&
        valeur < valeurs[romain[i + 1]]!) {
      total -= valeur;
    } else {
      total += valeur;
    }
  }

  return total;
}

// Conversion Arabe → Romain
String arabeVersRomain(int nombre) {
  List<int> valeurs = [
    1000, 900, 500, 400,
    100, 90, 50, 40,
    10, 9, 5, 4, 1
  ];

  List<String> symboles = [
    "M", "CM", "D", "CD",
    "C", "XC", "L", "XL",
    "X", "IX", "V", "IV", "I"
  ];

  String resultat = "";

  for (int i = 0; i < valeurs.length; i++) {
    while (nombre >= valeurs[i]) {
      resultat += symboles[i];
      nombre -= valeurs[i];
    }
  }

  return resultat;
}