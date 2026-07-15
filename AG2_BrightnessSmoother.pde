/**
 * AG1_Thresholder.pde
 *
 * Agent that performs a traversal snake scan of the grid,
 * painting each cell black when its brightness is at or below a threshold T.
 * T is derived from the brightness of the agent's own color.
 *
 */

// Movement directions used by the Thresholder's scan pattern.
public static enum ThresholderState {
  MOVE_EAST,
  MOVE_WEST
}

class Thresholder extends Agent {
  ThresholderState direction;
  int T; // brightness threshold: cells at or below this value are painted black

  Thresholder(PVector pos, int size, color c) {
    super(pos, size, c);
    this.direction = ThresholderState.MOVE_EAST;
    this.T = (int) brightness(c);
  }

  void behaviour() {
    // Paint the current cell black if its brightness is at or below the threshold.
    if (checkBrightness() <= this.T) {
      mark(color(0, 0, 0));
    }

    // Advance the scan: move east or west across each row,
    // then step south and reverse direction at each boundary.
    if (this.direction == ThresholderState.MOVE_EAST) {
      if (checkBounds(east())) {
        goEast();
      } else {
        goSouth();
        this.direction = ThresholderState.MOVE_WEST;
      }
    } else {
      if (this.direction == ThresholderState.MOVE_WEST) {
        if (checkBounds(west())) {
          goWest();
        } else {
          goSouth();
          this.direction = ThresholderState.MOVE_EAST;
        }
      }
    }
  }
}
