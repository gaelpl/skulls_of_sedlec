import 'package:test/test.dart';
import '../lib/carta.dart';
import '../lib/piramide.dart';
import '../lib/calculador_puntaje.dart';
import '../lib/tipo_personaje.dart';

String dibujarPiramideBonita(Piramide p) {
  final buffer = StringBuffer();

  final anchoMax = p.niveles.last.length;

  for (int n = 0; n < p.niveles.length; n++) {
    final nivel = p.niveles[n];
    final espacios = ((anchoMax - nivel.length) * 3);

    buffer.write(" " * espacios);

    for (int c = 0; c < nivel.length; c++) {
      final carta = nivel[c];
      if (carta == null) {
        buffer.write("[-] ");
      } else {
        buffer.write("[${_abre(carta.superior)}${_abre(carta.inferior)}] ");
      }
    }

    buffer.write("\n");
  }

  return buffer.toString();
}

String _abre(TipoPersonaje t) {
  switch (t) {
    case TipoPersonaje.rey:
      return "R<";
    case TipoPersonaje.criminal:
      return "CR";
    case TipoPersonaje.sacerdote:
      return "S";
    case TipoPersonaje.enamorado:
      return "E";
    case TipoPersonaje.campesino:
      return "C";
    case TipoPersonaje.verdugo:
      return "V";
    case TipoPersonaje.vacio:
      return "_";
  }
}

void main() {
  test('prueba de campesinos', () {
    final p = Piramide();

    p.colocarCarta(
      5,
      0,
      Carta(TipoPersonaje.campesino, TipoPersonaje.campesino),
    );
    p.colocarCarta(5, 1, Carta(TipoPersonaje.campesino, TipoPersonaje.vacio));

    print("=== Pirámide ===");
    print(dibujarPiramideBonita(p));

    final calc = CalculadorPuntaje();
    final puntaje = calc.calcularPuntaje(p);

    expect(puntaje, equals(3));
  });

  test('prueba criminal + sacerdote adyacente', () {
    final p = Piramide();

    p.colocarCarta(3, 1, Carta(TipoPersonaje.criminal, TipoPersonaje.vacio));
    p.colocarCarta(3, 2, Carta(TipoPersonaje.sacerdote, TipoPersonaje.vacio));

    print("=== Pirámide ===");
    print(dibujarPiramideBonita(p));

    final calc = CalculadorPuntaje();
    final puntaje = calc.calcularPuntaje(p);

    expect(puntaje, equals(2));
  });

  test('prueba enamorados', () {
    final p = Piramide();

    p.colocarCarta(4, 0, Carta(TipoPersonaje.enamorado, TipoPersonaje.vacio));
    p.colocarCarta(4, 1, Carta(TipoPersonaje.enamorado, TipoPersonaje.vacio));

    print("=== Pirámide ===");
    print(dibujarPiramideBonita(p));

    final calc = CalculadorPuntaje();
    final puntaje = calc.calcularPuntaje(p);

    expect(puntaje, equals(6));
  });

  test('verdugo con un criminal adyacente', () {
    final p = Piramide();

    p.colocarCarta(3, 1, Carta(TipoPersonaje.verdugo, TipoPersonaje.vacio));
    p.colocarCarta(3, 2, Carta(TipoPersonaje.criminal, TipoPersonaje.vacio));

    print("=== Pirámide ===");
    print(dibujarPiramideBonita(p));

    final calc = CalculadorPuntaje();
    final puntaje = calc.calcularPuntaje(p);

    expect(puntaje, equals(1));
  });

  test('verdugo con red de criminales ramificada', () {
    final p = Piramide();

    p.colocarCarta(4, 1, Carta(TipoPersonaje.verdugo, TipoPersonaje.vacio));
    p.colocarCarta(4, 2, Carta(TipoPersonaje.criminal, TipoPersonaje.vacio));
    p.colocarCarta(4, 3, Carta(TipoPersonaje.criminal, TipoPersonaje.vacio));
    p.colocarCarta(3, 2, Carta(TipoPersonaje.criminal, TipoPersonaje.vacio));

    print("=== Pirámide ===");
    print(dibujarPiramideBonita(p));

    final calc = CalculadorPuntaje();
    final puntaje = calc.calcularPuntaje(p);

    expect(puntaje, equals(3));
  });

  test('verdugo en nivel 0 inferior y criminales conectados en niveles superiores, total 3', () {
  final p = Piramide();

  p.colocarCarta(0,0,Carta(TipoPersonaje.vacio, TipoPersonaje.verdugo),);

  p.colocarCarta(1,0,Carta(TipoPersonaje.criminal, TipoPersonaje.criminal),);

  p.colocarCarta(2,1,Carta(TipoPersonaje.vacio, TipoPersonaje.criminal),);

  print("=== Pirámide ===");
  print(dibujarPiramideBonita(p));

  final calc = CalculadorPuntaje();
  final puntaje = calc.calcularPuntaje(p);

  expect(puntaje, equals(3));
});

}
