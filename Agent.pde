/**
 * AG6_GroupCustom.pde
 */
 
class GroupCustom extends Agent {

  final float WAVE_SHIFT = 12.0;

  float waveOffset = 0;

  GroupCustom(PVector pos, int size, color c) {
    super(pos, size, c);
  }

  void behaviour() {
    colorMode(HSB, 360, 100, 100);

    // R1 voltar a colorir celula atual com matiz baseado no brilho e onda
    float bright = checkBrightness();
    float hue    = (bright * 2.4 + waveOffset) % 360;
    float sat    = 90;
    float bri    = map(bright, 0, 255, 20, 100);

    mark(color(hue, sat, bri));

    // R2 R3 R4 Raster scan
    if (checkBoundsEast()) {
      // R2 avanca para este
      goEast();
    } else if (checkBoundsSouth()) {
      // R3 fim de linha — desce, volta a coluna 0, avanca onda
      goSouth();
      pos.x        = 0;
      waveOffset   = (waveOffset + WAVE_SHIFT) % 360;
    }
    // R4 grelha totalmente percorrida - nao faz nada

    colorMode(RGB, 255, 255, 255);
  }
}
