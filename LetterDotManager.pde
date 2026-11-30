// Creates one LetterDot per visible character of the text and runs them.
class LetterDotManager {
  ArrayList<LetterDot> dots = new ArrayList<LetterDot>();

  LetterDotManager(String[] lines) {
    String text = join(lines, " ");      // all lines become one string
    for (int i = 0; i < text.length(); i++) {
      char c = text.charAt(i);
      if (c != ' ' && c != '\t') {       // skip whitespace, it has no visible shape
        dots.add(new LetterDot(c));
      }
    }
  }

  
  void update() {
    for (LetterDot d : dots) d.update();
  }

  void render() {
    textSize(TEXT_SIZE);
    textAlign(LEFT, TOP);                // x/y = top-left, matches the bounds maths
    for (LetterDot d : dots) d.render();
  }
}
