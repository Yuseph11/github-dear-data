class FoodDay {
  String day, food, time;
  int energy, index;
  float x, y, tileW, tileH;            // Position and size in the grid.

  FoodDay(TableRow row, int position, String dayName) {
    index = position;
    day = dayName;
    food = cell(row, "Food");
    time = cell(row, "Time");
    energy = constrain(int(cell(row, "Energy level(1-5)")), 0, 5);
  }

  // Returns the start time in minutes after midnight, or -1 if missing.
  int startMinutes() {
    String[] found = match(time, "(\\d{1,2}):(\\d{2})"); 
    if (found == null) return -1;
    return int(found[1]) * 60 + int(found[2]);
  }

  void display() {
    int rows = max(1, ceil(records.size() / float(COLS)));
    tileW = 845.0 / COLS;
    tileH = min(95, 574.0 / rows);
    x = 27 + (index % COLS) * tileW + tileW / 2;
    y = 113 + (index / COLS) * tileH + tileH / 2;
    noStroke();
    fill(index == selected ? color(115, 135, 200) : color(50, 62, 96));
    rect(x - tileW / 2 + 2, y - tileH / 2 + 2, tileW - 4, tileH - 4, 8);
    drawRecord(x, y, min(1, tileH / 66));
  }

  void drawRecord(float cx, float cy, float k) {
    pushMatrix();
    translate(cx, cy - 7 * k);         // Centres clock and bars.
    scale(k);
    drawClock(0, 0);
    drawEnergyBars();
    popMatrix();
  }

  void drawClock(float cx, float cy) {
    stroke(0);
    strokeWeight(0.3);
    fill(colourFor(day));              // Outer ring = day.
    ellipse(cx, cy, 40, 40);
    fill(55, 45, 62);                  // Dark inner ring.
    ellipse(cx, cy, 27, 27);
    fill(255, 198, 37);                // Yellow face.
    ellipse(cx, cy, 23.5, 23.5);

    int minutes = startMinutes();
    if (minutes >= 0) {
      float minuteAngle = TWO_PI * (minutes % 60) / 60.0 - HALF_PI;
      float hourAngle = TWO_PI * (minutes % 720) / 720.0 - HALF_PI;
      stroke(105, 80, 45);             // Brown hands.
      strokeWeight(1.3);
      strokeCap(ROUND);
      line(cx, cy, cx + cos(hourAngle) * 7, cy + sin(hourAngle) * 7);
      line(cx, cy, cx + cos(minuteAngle) * 9.5, cy + sin(minuteAngle) * 9.5);
    }
    noStroke();
  }

  void drawEnergyBars() {
    noStroke();
    for (int i = 0; i < 5; i++) {
      fill(i < energy ? color(90, 238, 152) : color(105, 120, 155));
      float h = (i == energy - 1) ? 8 : 5;   // Current level is taller.
      rect(-23.5 + i * 10.5, 31 - h / 2, 6.4, h, 1.2);
    }
  }

  boolean isHovered(float mx, float my) {
    return abs(mx - x) <= tileW / 2 && abs(my - y) <= tileH / 2;
  }
}