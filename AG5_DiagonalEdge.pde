/**
 * AG4_RedFilter.pde
 */

class RedFilter extends Agent {

  RedFilter(PVector pos, int size, color c) {
    super(pos, size, c);
  }

  void behaviour() {
    // R1: marcar célula atual retendo só o canal vermelho
    color current = checkColor();
    mark(color(red(current), 0, 0));

    // Calcula Soma(dir) = Verde + Azul para cada vizinho cardinal
    // Só considera vizinhos dentro dos limites e não marcados
    float somaE = -1, somaN = -1, somaS = -1, somaO = -1;

    if (checkBoundsEast()  && !isMarkedEast()) {
      color c = checkColorEast();
      somaE = green(c) + blue(c);
    }
    if (checkBoundsNorth() && !isMarkedNorth()) {
      color c = checkColorNorth();
      somaN = green(c) + blue(c);
    }
    if (checkBoundsSouth() && !isMarkedSouth()) {
      color c = checkColorSouth();
      somaS = green(c) + blue(c);
    }
    if (checkBoundsWest()  && !isMarkedWest()) {
      color c = checkColorWest();
      somaO = green(c) + blue(c);
    }

    float maxSoma = max(somaE, max(somaN, max(somaS, somaO)));

    // R2: mover para vizinho não marcado com maior soma (desempate E>N>S>O)
    if (maxSoma > 0) {
      if      (somaE == maxSoma) goEast();
      else if (somaN == maxSoma) goNorth();
      else if (somaS == maxSoma) goSouth();
      else                       goWest();
    } else {
      // R3: movimento aleatório entre vizinhos dentro dos limites
      int[] dirs = {0, 1, 2, 3}; // 0=E, 1=N, 2=S, 3=O
      for (int i = 3; i > 0; i--) {
        int j = (int) random(i + 1);
        int tmp = dirs[i];
        dirs[i] = dirs[j];
        dirs[j] = tmp;
      }
      for (int i = 0; i < 4; i++) {
        if      (dirs[i] == 0 && checkBoundsEast()) {
          goEast();
          break;
        } else if (dirs[i] == 1 && checkBoundsNorth()) {
          goNorth();
          break;
        } else if (dirs[i] == 2 && checkBoundsSouth()) {
          goSouth();
          break;
        } else if (dirs[i] == 3 && checkBoundsWest()) {
          goWest();
          break;
        }
      }
    }
  }
}
