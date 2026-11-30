// A copy of DotManager, but it builds its dots from the words of a text.
class WordDotManager {

  ArrayList<WordDot> dot = new ArrayList<WordDot>();   // grows with the text

  WordDotManager(String[] lines) {
    String text = join(lines, " ");                // all lines -> one string
    String[] parts = splitTokens(text, " \t");     // one string -> words

    for (String part : parts) {
      WordDot candidate = new WordDot(part);

      // like the original: avoid creating overlapping dots.
      // Try a new random position a number of times; if the canvas
      // is too full, accept the last try anyway.
      int tries = 0;
      while (overlapsAny(candidate) && tries < 200) {
        candidate = new WordDot(part);
        tries++;
      }
      dot.add(candidate);
    }
  }

  void update() {
    // collision detection (every pair once, like the original)
    for (int k = 0; k < dot.size() - 1; k++) {
      for (int l = k + 1; l < dot.size(); l++) {
        collide(dot.get(k), dot.get(l));
      }
    }
    // movement
    for (WordDot d : dot) {
      d.update();
    }
  }

  void render() {
    textSize(TEXT_SIZE);
    textAlign(CENTER, CENTER);      // x/y is the centre of the word
    for (WordDot d : dot) {
      d.render();
    }
  }

  // true if the two word boxes overlap
  boolean overlaps(WordDot a, WordDot b) {
    return abs(b.xPos - a.xPos) < a.halfW + b.halfW
        && abs(b.yPos - a.yPos) < a.halfH + b.halfH;
  }

  boolean overlapsAny(WordDot candidate) {
    for (WordDot d : dot) {
      if (overlaps(d, candidate)) return true;
    }
    return false;
  }

  // collision of two words: they are boxes, so bounce along the axis
  // where they overlap the least (the side they actually hit)
  void collide(WordDot a, WordDot b) {
    float dx = b.xPos - a.xPos;
    float dy = b.yPos - a.yPos;
    float overlapX = a.halfW + b.halfW - abs(dx);
    float overlapY = a.halfH + b.halfH - abs(dy);

    if (overlapX > 0 && overlapY > 0) {          // they overlap
      if (overlapX < overlapY) {
        // hit from the side: push apart in x and exchange x-speeds
        float dir = (dx >= 0) ? 1 : -1;
        a.xPos -= dir * overlapX / 2;
        b.xPos += dir * overlapX / 2;
        float temp = a.xSpeed;
        a.xSpeed = b.xSpeed;
        b.xSpeed = temp;
      } else {
        // hit from above/below: push apart in y and exchange y-speeds
        float dir = (dy >= 0) ? 1 : -1;
        a.yPos -= dir * overlapY / 2;
        b.yPos += dir * overlapY / 2;
        float temp = a.ySpeed;
        a.ySpeed = b.ySpeed;
        b.ySpeed = temp;
      }
    }
  }
}
