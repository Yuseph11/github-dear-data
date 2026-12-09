Table data;
ArrayList<FoodDay> records = new ArrayList<FoodDay>();
int selected = 0;                      // The record shown in the sidebar.
float s = 1;                           // Scale to fit the screen.
final int COLS = 13;                   // Records per row.

void settings() {
  s = 0.65;
  s = min(1, (displayWidth - 40) / 1200.0, (displayHeight - 130) / 850.0);
  size(int(1200 * s), int(850 * s));
  smooth(8);
}

void setup() {
  textFont(createFont("Arial", 32));
  data = loadTable("Food data.csv", "header"); // Must match the file name.
  if (data == null) return;
  String lastDay = "";
  for (TableRow row : data.rows()) {
    String d = cell(row, "Day");
    if (!d.equals("")) lastDay = d;              // The day is on its own row.
    if (cell(row, "Food").equals("")) continue;  // Skip day and blank rows.
    records.add(new FoodDay(row, records.size(), lastDay));
  }
}

// Reads a cell, ignoring extra spaces in the CSV headings.
String cell(TableRow row, String name) {
  for (int i = 0; i < data.getColumnCount(); i++) {
    if (trim(data.getColumnTitle(i)).equalsIgnoreCase(name)) {
      String v = row.getString(i);
      return v == null ? "" : trim(v);
    }
  }
  return "";
}

void draw() {
  scale(s);
  background(26, 32, 62);
  drawTitle();
  drawGrid();
  drawSidebar();
  drawKey();
}

void panel(float x, float y, float w, float h) {
  noStroke();
  fill(46, 54, 98);
  rect(x, y, w, h, 18);
}

void label(String t, float x, float y, int sz, color c) {
  fill(c);
  textSize(sz);
  textAlign(LEFT, BASELINE);
  text(t, x, y);
}

void drawTitle() {
  label("MY FOOD SOUNDBOARD", 28, 55, 36, color(255)); // Title
  label("Each record represents the food i have eaten  •  click a record to explore", 30, 85, 15, color(200, 208, 240));
  label("RECORDS: " + records.size(), 1010, 65, 18, color(120, 240, 180));
}

void drawGrid() {
  panel(20, 105, 860, 590);
  for (FoodDay r : records) {
    r.display();
  }
}

void drawSidebar() {
  panel(895, 105, 285, 590);
  label("THE FOOD STORY", 915, 145, 22, color(255));
  if (records.size() == 0) {
    label("No data loaded.", 915, 185, 15, color(255));
    return;
  }
  FoodDay r = records.get(selected);
  label("#" + (selected + 1) + "  " + r.day, 915, 180, 18, color(255));
  r.drawRecord(1037, 270, 2.4);
  fill(255);
  textSize(16);
  textAlign(LEFT, TOP);
  text("Food: " + r.food, 915, 390, 250, 90);
  label("Time: " + r.time, 915, 510, 16, color(255));
  label("Energy: " + r.energy + " / 5", 915, 545, 16, color(90, 238, 152));
  label("Use LEFT / RIGHT arrows or click", 915, 665, 12, color(190, 198, 230));
}

void drawKey() {
  panel(20, 710, 1160, 125);
  label("READ THE KEY", 40, 742, 20, color(255));
  label("OUTER RING COLOUR = DAY", 40, 770, 13, color(220)); // Each day has a different colour for the outer ring of the clock.
  String[] days = {"Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday"};
  for (int i = 0; i < days.length; i++) {
    float x = 48 + i * 105;
    noStroke();
    fill(colourFor(days[i]));
    ellipse(x, 805, 14, 14);
    label(days[i], x + 12, 810, 13, color(255));
  }
  label("Clock hands = start time", 840, 770, 13, color(255));
  label("Green bars = energy level out of 5", 840, 805, 13, color(255));
}

color colourFor(String d) {
  if (d.equalsIgnoreCase("Monday")) return color(245, 40, 40); // Red
  if (d.equalsIgnoreCase("Tuesday")) return color(255, 140, 30); // Orange
  if (d.equalsIgnoreCase("Wednesday")) return color(150, 70, 245); // Purple
  if (d.equalsIgnoreCase("Thursday")) return color(0, 200, 110); // Green
  if (d.equalsIgnoreCase("Friday")) return color(10, 36, 245); // Blue
  if (d.equalsIgnoreCase("Saturday")) return color(255, 90, 170); // Pink
  if (d.equalsIgnoreCase("Sunday")) return color(60, 190, 255); // Light Blue
  return color(150); // Grey
}

void mousePressed() {
  for (FoodDay r : records) {
    if (r.isHovered(mouseX / s, mouseY / s)) selected = r.index;
  }
}

void keyPressed() {
  if (records.size() == 0) return;
  if (keyCode == RIGHT) selected = (selected + 1) % records.size();
  if (keyCode == LEFT) selected = (selected - 1 + records.size()) % records.size();
}
