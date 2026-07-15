/**
 * AG2_BrightnessSmoother.pde
 */

// raster scan esq para direita top para bottom
final float BRIGHTNESS_SMOOTHER_THRESHOLD = 5.0;

class BrightnessSmoother extends Agent {

  // num de subtracoes na celula atual
  int subtractionsLeft;

  BrightnessSmoother(PVector pos, int size, color c) {
    super(pos, size, c);
    this.subtractionsLeft = 0;
  }

  void behaviour() {

    // R0 acaba correcao na celula atual antes de se mover
    if (subtractionsLeft > 0) {
      subtractBrightness();
      subtractionsLeft--;
      return;
    }

    // R1 media brilho dos vizinhos
    float sum   = 0;
    int   count = 0;

    if (checkBoundsNorth()) {
      sum += checkBrightnessNorth();
      count++;
    }
    if (checkBoundsSouth()) {
      sum += checkBrightnessSouth();
      count++;
    }
    if (checkBoundsEast()) {
      sum += checkBrightnessEast();
      count++;
    }
    if (checkBoundsWest()) {
      sum += checkBrightnessWest();
      count++;
    }
    if (checkBoundsNorthEast()) {
      sum += checkBrightnessNorthEast();
      count++;
    }
    if (checkBoundsNorthWest()) {
      sum += checkBrightnessNorthWest();
      count++;
    }
    if (checkBoundsSouthEast()) {
      sum += checkBrightnessSouthEast();
      count++;
    }
    if (checkBoundsSouthWest()) {
      sum += checkBrightnessSouthWest();
      count++;
    }

    if (count > 0) {
      float avg = sum / count;
      float ba  = checkBrightness();

      // R1 Se celula atual tem mais brilho que vizinhos Ent smooth
      // repete subtracao ate brilho estar proximo da media
      if (ba - avg > BRIGHTNESS_SMOOTHER_THRESHOLD) {
        float excess = ba - avg;
        // cada subtractBrightness reduz ~11 unidades de brilho
        subtractionsLeft = max(1, round((excess - BRIGHTNESS_SMOOTHER_THRESHOLD / 2.0) / 11.0));
        subtractBrightness();
        subtractionsLeft--;
        return; // nao mover antes de correcao
      }
    }

    // R2 raster scan
    if (checkBoundsEast()) {
      goEast(); // R2a mover para este em linha
    } else if (checkBoundsSouth()) {
      goSouth(); // R2b fim da fila
      this.pos.x = 0; // reset coluna mais a esquerda
    }
    // se o agente chegou ao canto inferior direito acabou parou
  }
}
