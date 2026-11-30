class WordDot {

  String word;
  color pinkish;      // a dot has a colour
  float xPos;         // a dot has an x-position
  float yPos;         // a dot has an y-position
  float halfW;
  float halfH;            // instead of a radius;/ width and height
  float xSpeed;           // the dot moves with some speed in x direction
  float ySpeed;           // the dot moves with some speed in y direction

  //constructor: gives values to the variables
  WordDot(String word) {
    this.word = word;
    //random pinkish colour
    pinkish = color(int(random(180, 255)), int(random(0, 150)), int(random(100, 200)));  //pinkish

    //random width and height
    textSize(TEXT_SIZE);
    halfW = textWidth(word) / 2;
    halfH = (textAscent() + textDescent()) / 2;

    //random pos
    xPos = int(random(halfW, width - halfW));
    yPos = int(random(halfH, height - halfH));

    // random speed
    xSpeed = int(random(-4, 4));               // speed in x-direction
    ySpeed = int(random(-4, 4));               // speed in y-direction

    // avoid a zero or nearly zero speed
    if (abs(xSpeed) < 1) xSpeed = (random(1) < 0.5) ? -1 : 1;
    if (abs(ySpeed) < 1) ySpeed = (random(1) < 0.5) ? -1 : 1;
  }

  void render() {
    //noStroke();
    fill(pinkish);
    text(word, xPos, yPos);
  }

  void update() {
    xPos = xPos + xSpeed;
    yPos = yPos + ySpeed;
    // bounce on the walls. The position is also clamped, so a word can never
    // end up (partly) outside the canvas or stuck in a wall.
    if (xPos < halfW) {
      xPos = halfW;
      xSpeed = -xSpeed;
    }
    if (xPos > width - halfW) {
      xPos = width - halfW;
      xSpeed = -xSpeed;
    }
    if (yPos < halfH) {
      yPos = halfH;
      ySpeed = -ySpeed;
    }
    if (yPos > height - halfH) {
      yPos = height - halfH;
      ySpeed = -ySpeed;
    }
  }

  void setSpeed(float xSpeed, float ySpeed) {
    this.xSpeed = xSpeed;
    this.ySpeed = ySpeed;
  }
}
