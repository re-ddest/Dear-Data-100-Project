
class Grass {

  float x;
  float y;
  float bladeHeight;
  float angle;
  color grassColour;

  // Constructor
  Grass() {

    // Random position within the green ground
    x = random(width);
    y = random(height/1.4, height);

    // Random appearance
    bladeHeight = random(10, 35);
    angle = random(-0.3, 0.3);

    grassColour = color(
      random(0, 30),
      random(130, 220),
      random(0, 30)
    );
  }

  // Display the grass blade
  void make() {

    stroke(grassColour);
    strokeWeight(2);

    line(
      x,
      y,
      x + angle * bladeHeight,
      y - bladeHeight
    );
  }
}
