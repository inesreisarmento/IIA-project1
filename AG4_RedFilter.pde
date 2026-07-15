/**
 * AG3_ColorFlattener.pde
 */
 
final float COLOR_FLATTENER_THRESHOLD = 127.0;

// Scan direction states
public static enum ColorFlattenerState {
  EAST,
  WEST
}

class ColorFlattener extends Agent {

  ColorFlattenerState direction; // Mem - direcao atual scan

  ColorFlattener(PVector pos, int size, color c) {
    super(pos, size, c);
    this.direction = ColorFlattenerState.EAST; // comeca scanning esq para dir
  }

  void behaviour() {

    // R1/R2 marca celula atual white ou black baseado em brightness
    if (checkBrightness() >= COLOR_FLATTENER_THRESHOLD) {
      mark(color(255, 255, 255)); // R1 brilhante Ent white
    } else {
      mark(color(0, 0, 0)); // R2 escuro Ent black
    }

    // R3 a R6 snake-scan
    if (direction == ColorFlattenerState.EAST) {
      if (checkBoundsEast()) {
        goEast(); // R3 continua para este
      } else if (checkBoundsSouth()) {
        goSouth(); // R4 final da linha Ent sul
        direction = ColorFlattenerState.WEST; // direcao oposta
      }
      // se nem este nem sul possivel Ent scan completo acabou parou
    } else { // direction == WEST
      if (checkBoundsWest()) {
        goWest(); // R5 continua oeste
      } else if (checkBoundsSouth()) {
        goSouth(); // R6 fim da linha vai para sul
        direction = ColorFlattenerState.EAST; // direcao oposta
      }
      // se nem oeste nem sul possivel Ent scan completo acabou parou
    }
  }
}
