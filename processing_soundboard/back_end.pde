class FoodDay {
  String Day, Food, Time, EnergyLevels, interaction;
  int moodBefore, moodAfter;
  int index;                // Position in the grid.
  float x, y;               // Centre of the tile.

  FoodDay(TableRow row, int position) {
    index = position;
    Day = row.getString("Day");
    Food = row.getString("Food");
    Time = row.getString("Time");
    EnergyLevels = row.getString("EnergyLevels");
    moodBefore = row.getInt("MoodBefore");
    moodAfter = row.getInt("MoodAfter");
    interaction = row.getString("Interaction");
  }

  int moodChange() {        // Method that returns a value.
    return moodAfter - moodBefore;
  }

  color dayColor() {
    if ("Monday".equals(Day)) return color(245, 2, 2);
    if ("Tuesday".equals(Day)) return color(255, 210, 102);
    if ("Wednesday".equals(Day)) return color(72, 0, 245);
    if ("Thursday".equals(Day)) return color(0, 245, 136);
    if ("Friday".equals(Day)) return color(3, 12, 255);
    if ("Saturday".equals(Day)) return color(255, 100, 150);
    if ("Sunday".equals(Day)) return color(3, 147, 255);
    return color(150);
  }

  color moodColour() {
    if (moodChange() > 0) return color(18, 222, 70);
    if (moodChange() < 0) return color(255, 15, 35);
    return color(165, 170, 169);
  }

  color socialColour() {
    if ("Positive".equals(interaction)) return color(29, 203, 120);
    if ("Negative".equals(interaction)) return color(234, 33, 40);
    return color(120, 128, 150);
  }

  String socialSymbol() {
    if ("Positive".equals(interaction)) return "+";
    if ("Negative".equals(interaction)) return "-";
    return "~";
  }

  void display() {
    x = (index % 7) * 100 + 80;
    y = (index / 7) * 100 + 160;
    noStroke();
    fill(index == selectedIndex ? color(40, 70, 113) : color(21, 39, 85));
    rect(x - 50, y - 48, 100, 92, 10);
    drawClock(x, y - 15, 22);

    pushMatrix();
    translate(x, y);
    drawEnergyBars();
    textAlign(CENTER, CENTER);
    fill(moodColour());
    textSize(20);
    String arrow = moodChange() > 0 ? "↑" : (moodChange() < 0 ? "↓" : "=");
    text(arrow, 39, -15);
    fill(socialColour());
    textSize(16);
    text(socialSymbol(), -39, -15);
    textAlign(LEFT, BASELINE);
    popMatrix();
  }

  void drawClock(float cx, float cy, float radius) {
    noStroke();
    fill(34, 40, 74);
    ellipse(cx, cy, radius * 2, radius * 2);
    noFill();
    stroke(dayColor());
    strokeWeight(6);
    ellipse(cx, cy, (radius + 3) * 2, (radius + 3) * 2);
    noStroke();
    drawTimeDot(cx, cy, radius * 0.75);
  }

  int startMinutes() {
    String[] found = match(Time, "\\d{1,2}:\\d{2}");
    if (found == null) return -1;
    String[] parts = split(found[0], ':');
    return int(parts[0]) * 60 + int(parts[1]);
  }

  void drawTimeDot(float cx, float cy, float radius) {
    int minutes = startMinutes();
    if (minutes < 0) return;
    float angle = TWO_PI * minutes / 1440.0 - HALF_PI;
    fill(255);
    ellipse(cx + cos(angle) * radius, cy + sin(angle) * radius, 8, 8);
  }

  void drawEnergyBars() {
    int energy = int(EnergyLevels);
    for (int bar = 0; bar < 5; bar++) {
      boolean active = bar < energy;
      fill(active ? color(54, 186, 255) : color(120, 128, 150));
      float barHeight = active ? 6 + bar * 5 : 6;
      rect(-21 + bar * 9, 14, 6, barHeight, 1);
    }
  }

  boolean isHovered() {
    return mouseX >= x - 50 && mouseX <= x + 50 && mouseY >= y - 48 && mouseY <= y + 44;
  }
}
