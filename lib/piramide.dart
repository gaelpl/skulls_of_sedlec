import 'carta.dart';

class Piramide {
  final List<List<Carta?>> niveles;

  Piramide() : niveles = [
    List.filled(2, null), 
    List.filled(2, null), 
    List.filled(3, null), 
    List.filled(3, null), 
    List.filled(4, null), 
    List.filled(4, null), 
  ];

  void colocarCarta(int nivel, int columna, Carta carta) {
    niveles[nivel][columna] = carta;
  }

  Carta? obtenerCarta(int nivel, int columna) {
    return niveles[nivel][columna];
  }
}
