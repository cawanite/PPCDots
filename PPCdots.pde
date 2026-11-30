// the pink Dot example from module 1 for Algorithms topic 1
// Angelika Mader - April 2020

// Words from input.txt bounce around and collide.
// Edit input.txt, then press R to reload it.

final String INPUT_FILE = "input.txt";   // text file beside this sketch
final float  TEXT_SIZE  = 20;
boolean wordMode = true;

WordDotManager dots;

void setup() {
  size(500, 500);
  textSize(TEXT_SIZE);
  loadWords();
}

void loadWords() {
  String[] lines = loadStrings(INPUT_FILE);
  if (lines == null || lines.length == 0) {
    lines = new String[] { "Add words to input.txt" };
  }
  wordDots = new WordDotManager(lines);
}

void loadLetters(){
  String[] lines = loadStrings(INPUT_FILE);
  if (lines == null || lines.length == 0) {
    lines = new String[] { "Add words to input.txt" };
  }
  letterDots = new LetterDotManager(lines);
}

void draw() {
  background(0);
  if (wordMode == true) {
    dots.update();
    dots.render();
  }
  else {
    letterDots.update();
    letterDots.render();
  }
}

void keyPressed() {
  if (key == 'r' || key == 'R') {
    loadWords();
  }
}

void mousePressed() {
  if (mouseButton == LEFT) {
    if (wordMode == true){
      wordMode = false;
    }
    else {
      wordMode = true;
    }
  }
}
