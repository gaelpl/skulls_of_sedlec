import 'package:test/test.dart';
import '../lib/carta.dart';
import '../lib/piramide.dart';
import '../lib/calculador_puntaje.dart';
import '../lib/tipo_personaje.dart';

void main() {
  test('prueba de campesinos', () {
    final p = Piramide();
    p.colocarCarta(5, 0, Carta(TipoPersonaje.campesino, TipoPersonaje.campesino));
    p.colocarCarta(5, 1, Carta(TipoPersonaje.campesino, TipoPersonaje.vacio));

    final calc = CalculadorPuntaje();
    final puntaje = calc.calcularPuntaje(p);

    expect(puntaje, equals(3));
  });

  test('prueba criminal + sacerdote adyacente', () {
    final p = Piramide();
    p.colocarCarta(3, 1, Carta(TipoPersonaje.criminal, TipoPersonaje.vacio));
    p.colocarCarta(3, 2, Carta(TipoPersonaje.sacerdote, TipoPersonaje.vacio));

    final calc = CalculadorPuntaje();
    final puntaje = calc.calcularPuntaje(p);

    expect(puntaje, equals(2));
  });

  test('prueba enamorados', () {
    final p = Piramide();
    p.colocarCarta(4, 0, Carta(TipoPersonaje.enamorado, TipoPersonaje.vacio));
    p.colocarCarta(4, 1, Carta(TipoPersonaje.enamorado, TipoPersonaje.vacio));

    final calc = CalculadorPuntaje();
    final puntaje = calc.calcularPuntaje(p);

    expect(puntaje, equals(6)); 
  });
}
