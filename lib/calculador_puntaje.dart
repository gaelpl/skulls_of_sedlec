import 'carta.dart';
import 'tipo_personaje.dart';
import 'piramide.dart';

class CalculadorPuntaje {
  int calcularPuntaje(Piramide piramide) {
    final niveles = piramide.niveles;
    final totalCampesinos = _contarCampesinos(niveles);
    int total = 0;

    for (int n = 0; n < niveles.length; n++) {
      for (int c = 0; c < niveles[n].length; c++) {
        final carta = niveles[n][c];
        if (carta == null) continue;

        total += _puntajeCarta(carta.superior, n, c, niveles);
        total += _puntajeCarta(carta.inferior, n, c, niveles);
      }
    }

    total += totalCampesinos;

    return total;
  }

  int _puntajeCarta(TipoPersonaje tipo, int n, int c, List<List<Carta?>> niveles) {
    switch (tipo) {
      case TipoPersonaje.rey:
        return _puntajeRey(n, c, niveles);
      case TipoPersonaje.criminal:
        return _puntajeCriminal(n, c, niveles);
      case TipoPersonaje.enamorado:
        return _puntajeEnamorado(n, c, niveles);
      case TipoPersonaje.campesino:
        return 0; 
      case TipoPersonaje.verdugo:
        return _puntajeVerdugo(n, c, niveles);
      default:
        return 0;
    }
  }

  int _puntajeRey(int n, int c, List<List<Carta?>> niveles) {
    int puntos = 0;

    if (n + 1 < niveles.length) {
      for (final carta in niveles[n + 1]) {
        if (carta == null) continue;
        if (carta.superior == TipoPersonaje.rey || carta.superior == TipoPersonaje.campesino) puntos++;
        if (carta.inferior == TipoPersonaje.rey || carta.inferior == TipoPersonaje.campesino) puntos++;
      }
    }

    return puntos;
  }

  int _puntajeCriminal(int n, int c, List<List<Carta?>> niveles) {
    final dirs = [
      [-1, 0], 
      [1, 0],  
      [0, -1], 
      [0, 1],  
    ];

    for (var d in dirs) {
      int nn = n + d[0];
      int nc = c + d[1];

      if (nn >= 0 && nn < niveles.length && nc >= 0 && nc < niveles[nn].length) {
        final carta = niveles[nn][nc];
        if (carta == null) continue;
        if (carta.superior == TipoPersonaje.sacerdote || carta.inferior == TipoPersonaje.sacerdote) return 2;
      }
    }

    return 0;
  }

  int _puntajeEnamorado(int n, int c, List<List<Carta?>> niveles) {
    final dirs = [
      [-1, 0],
      [1, 0],
      [0, -1],
      [0, 1],
    ];

    for (var d in dirs) {
      int nn = n + d[0];
      int nc = c + d[1];

      if (nn >= 0 && nn < niveles.length && nc >= 0 && nc < niveles[nn].length) {
        final carta = niveles[nn][nc];
        if (carta == null) continue;
        if (carta.superior == TipoPersonaje.enamorado || carta.inferior == TipoPersonaje.enamorado) return 3;
      }
    }

    return 0;
  }

  int _contarCampesinos(List<List<Carta?>> niveles) {
    int total = 0;
    for (final fila in niveles) {
      for (final carta in fila) {
        if (carta == null) continue;
        if (carta.superior == TipoPersonaje.campesino) total++;
        if (carta.inferior == TipoPersonaje.campesino) total++;
      }
    }
    return total;
  }

  int _puntajeVerdugo(int n, int c, List<List<Carta?>> niveles) {
  final visitados = <String>{};

  int contarCriminalesConectados(int nn, int nc) {

    if (nn < 0 || nn >= niveles.length) return 0;
    if (nc < 0 || nc >= niveles[nn].length) return 0;

    final carta = niveles[nn][nc];
    if (carta == null) return 0;

    int puntos = 0;

    List<TipoPersonaje> personajes = [carta.superior, carta.inferior];

    if (!personajes.contains(TipoPersonaje.criminal)) {
      return 0; 
    }

    final id = "$nn,$nc";
    if (visitados.contains(id)) return 0;

    visitados.add(id);

    puntos += 1;

    final dirs = [
      [-1, 0],
      [1, 0],  
      [0, -1], 
      [0, 1], 
    ];

    for (var d in dirs) {
      puntos += contarCriminalesConectados(nn + d[0], nc + d[1]);
    }

    return puntos;
  }

  int total = 0;

  final dirs = [
    [-1, 0],
    [1, 0],
    [0, -1],
    [0, 1],
  ];

  for (var d in dirs) {
    total += contarCriminalesConectados(n + d[0], c + d[1]);
  }

  return total;
}
}
