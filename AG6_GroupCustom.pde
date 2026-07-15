/**
 * AG5_DiagonalEdge.pde
 */

class DiagonalEdge extends Agent {

  final float THRESHOLD = 50.0;

  // 0 = faz scan à direita | 1 = acabou a linha e desce
  int state = 0;

  DiagonalEdge(PVector pos, int size, color c) {
    super(pos, size, c);
  }

  void behaviour() {
   if (state == 0) {
      float d1 = 0, d2 = 0;

      // Usar apenas vizinhos que NÃO foram marcados pelo agente
      if (checkBoundsNorthWest() && checkBoundsSouthEast() &&
          !isMarkedNorthWest() && !isMarkedSouthEast()) {
        d1 = abs(checkBrightnessNorthWest() - checkBrightnessSouthEast());
      }

      if (checkBoundsNorthEast() && checkBoundsSouthWest() &&
          !isMarkedNorthEast() && !isMarkedSouthWest()) {
        d2 = abs(checkBrightnessNorthEast() - checkBrightnessSouthWest());
      }

      if (d1 > THRESHOLD || d2 > THRESHOLD) {
        mark();
      }

      if (checkBoundsEast()) {
        goEast();
      } else if (checkBoundsSouth()) {
        goSouth();
        state = 1;
      }
    } else {
      this.pos.x = 0;
      state = 0;
    }
  }
}
