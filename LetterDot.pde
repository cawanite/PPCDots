// One single character that moves and bounces inside the canvas.
class LetterDot {
  char  letter;
  color col;
  float xPos, yPos;          // top-left corner of the letter
  float xSpeed, ySpeed;
  float w, h;                // size of the letter, used for the bounds

  LetterDot(char letter) {
    this.letter = letter;
    col = color(int(random(180, 255)), int(random(0, 150)), int(random(100, 200)));

    // measure the letter with the current text size
    textSize(TEXT_SIZE);
    w = textWidth(letter);
    h = textAscent() + textDescent();

    // random start position fully inside the canvas
    xPos = random(0, max(0, width  - w));
    yPos = random(0, max(0, height - h));

    // random speed that is never close to zero
    xSpeed = random(1, 3) * (random(1) < 0.5 ? -1 : 1);
    ySpeed = random(1, 3) * (random(1) < 0.5 ? -1 : 1);
  }

  void render() {
    fill(col);
    text(letter, xPos, yPos);            // alignment gets set
  }

  void update() {
    xPos += xSpeed;
    yPos += ySpeed;

    // bounce: clamp back inside the canvas and flip the speed.
    // Clamping prevents the letter from getting stuck in a wall.
    if (xPos < 0)              { xPos = 0;              xSpeed = -xSpeed; }
    if (xPos > width  - w)     { xPos = width  - w;     xSpeed = -xSpeed; }
    if (yPos < 0)              { yPos = 0;              ySpeed = -ySpeed; }
    if (yPos > height - h)     { yPos = height - h;     ySpeed = -ySpeed; }
  }
}
