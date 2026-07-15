/**
 * Grid.pde
 *
 * Represents the simulation environment as a 2D grid of color values.
 * Each cell stores the average color of the corresponding region of the
 * loaded image. Provides methods for rendering the grid and querying or
 * modifying individual cell colors.
 *
 * NOTE: Do not modify this file.
 */

class Grid {
  int[][] matrix;
  int gridSize;
  PImage img;
  int w;
  int h;
  int T; // brightness threshold used by the black-and-white filter

  Grid(int w, int h, int gridSize, String imgToLoad) {
    this.T = 128;
    this.w = w;
    this.h = h;
    this.gridSize = gridSize; // size of each grid cell in pixels
    this.img = processImg(imgToLoad, w, h);
    this.matrix = processGrid(this.img, gridSize);
  }

  // Returns the total number of rows (or columns) in the grid.
  int matrix_size() {
    return this.matrix.length;
  }

  // Draws the grid lines over the canvas.
  void drawGrid() {
    noFill();
    stroke(200);
    for (int y = 0; y < this.matrix.length; y++) {
      for (int x = 0; x < this.matrix[y].length; x++) {
        rect(x * this.gridSize, y * this.gridSize, this.gridSize, this.gridSize);
      }
    }
  }

  // Draws each cell using its stored color (normal color mode).
  void drawImage() {
    noStroke();
    for (int y = 0; y < this.matrix.length; y++) {
      for (int x = 0; x < this.matrix[y].length; x++) {
        fill(red(this.matrix[x][y]), green(this.matrix[x][y]), blue(this.matrix[x][y]));
        rect(x * this.gridSize, y * this.gridSize, this.gridSize, this.gridSize);
      }
    }
  }

  // Draws each cell using its brightness as a grayscale value.
  void drawImageGreyscale() {
    noStroke();
    for (int y = 0; y < this.matrix.length; y++) {
      for (int x = 0; x < this.matrix[y].length; x++) {
        fill(brightness(this.matrix[x][y]));
        rect(x * this.gridSize, y * this.gridSize, this.gridSize, this.gridSize);
      }
    }
  }

  // Draws each cell as either black or white based on the brightness threshold T.
  void drawImageBlackWhite() {
    noStroke();
    for (int y = 0; y < this.matrix.length; y++) {
      for (int x = 0; x < this.matrix[y].length; x++) {
        if (brightness(this.matrix[x][y]) > this.T) {
          fill(255);
        } else {
          fill(0);
        }
        rect(x * this.gridSize, y * this.gridSize, this.gridSize, this.gridSize);
      }
    }
  }

  // Returns the color stored in the cell at position pos.
  color getColor(PVector pos) {
    return this.matrix[(int) pos.x][(int) pos.y];
  }

  // Returns the brightness of the cell at position pos.
  float getBrightness(PVector pos) {
    return brightness(this.matrix[(int) pos.x][(int) pos.y]);
  }

  // Sets the color of the cell at position pos to c.
  void setColor(PVector pos, color c) {
    this.matrix[(int) pos.x][(int) pos.y] = c;
  }

  // Returns true if position pos is within the grid bounds.
  boolean isPossible(PVector pos) {
    return ((pos.x >= 0) && (pos.x < matrix.length) &&
            (pos.y >= 0) && (pos.y < matrix[0].length));
  }

  // Returns true if the cell at (x, y) is within the grid bounds.
  boolean checkBounds(int x, int y) {
    return ((x >= 0) && (x < matrix.length) &&
            (y >= 0) && (y < matrix[0].length));
  }
}
