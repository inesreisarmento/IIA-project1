/**
 * Functions.pde
 *
 * Global utility functions used by the simulation.
 * Includes image loading and preprocessing, grid initialization,
 * and the HUD overlay drawn each frame.
 *
 * NOTE: Do not modify this file.
 */

// Builds a 2D color matrix from img by averaging pixel colors
// within each gridSize x gridSize cell.
color[][] processGrid(PImage img, int gridSize) {
  int n_grid = (int) img.width / gridSize;

  color[][] matrix = new color[n_grid][n_grid];
  for (int y = 0; y < n_grid * gridSize; y += gridSize) {
    for (int x = 0; x < n_grid * gridSize; x += gridSize) {
      color avgColor = calculateAverageColor(x, y, img, gridSize);
      int pos_x = x / gridSize;
      int pos_y = y / gridSize;
      matrix[pos_x][pos_y] = avgColor;
    }
  }
  return matrix;
}

// Returns the average color of a squareSize x squareSize region
// of img starting at pixel (startX, startY).
color calculateAverageColor(int startX, int startY, PImage img, int squareSize) {
  int r = 0, g = 0, b = 0, count = 0;
  for (int y = startY; y < startY + squareSize && y < img.height; y++) {
    for (int x = startX; x < startX + squareSize && x < img.width; x++) {
      int loc = x + y * img.width;
      color c = img.pixels[loc];
      r += int(red(c));
      g += int(green(c));
      b += int(blue(c));
      count++;
    }
  }
  return color(r / count, g / count, b / count);
}

// Loads the image at imgToLoad, scales it so that its shorter side
// fills the canvas (w x h), then crops it to a w x w square.
PImage processImg(String imgToLoad, int w, int h) {
  PImage img = loadImage(imgToLoad);

  int new_w;
  int new_h;

  // Scale so that the shorter side matches the canvas dimension,
  // ensuring the image fully covers the canvas area.
  if (img.width < img.height) {
    new_w = w;
    new_h = (new_w * img.height) / img.width;
  } else {
    new_h = h;
    new_w = (new_h * img.width) / img.height;
  }

  img.resize(new_w, new_h);       // resize image to fill the canvas
  img = img.get(0, 0, w, w);     // crop a w x w region starting at (0, 0)

  return img;
}

// Draws a HUD overlay showing the current display mode and keyboard shortcuts.
// When collapsed, shows a "MENU" button; when expanded, shows the full control panel.
void drawInfo() {
  textFont(font);
  fill(0);
  noStroke();

  if (showInfo) {
    stroke(200);
    rect(0, 0, 20, 20);
    rect(0, 20, 360, 140);
    noStroke();
    fill(255);
    text("X", 5, 15);

    text("IIA TP1 2025/26", 15, 46);
    text(drawGrid ? "Press 'G' to HIDE GRID" : "Press 'G' to SHOW GRID", 15, 92);
    text(drawVisited ? "Press 'V' to HIDE VISITED CELLS" : "Press 'V' to SHOW VISITED CELLS", 15, 110);
    text("Press 'S' to SAVE AN IMAGE OF THE FRAME", 15, 128);
    text("Hold mouse button to STOP AGENTS", 15, 146);

  } else {
    stroke(200);
    rect(0, 0, 60, 20);
    noStroke();
    fill(255);
    text("MENU", 5, 15);
  }
}
