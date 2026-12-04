Table data;
FoodDay[] records;
PFont ui;
int selectedIndex = -1;               // -1 means nothing selected

void setup() {
  size(1000, 900);                    // Size of the screen.
  smooth(8);
  ui = createFont("Calibri", 14);     // The font.
  textFont(ui);
  data = loadTable("Food data.csv", "header"); // Load the data.
  if (data == null) {
    records = new FoodDay[0];
  } else {
    records = new FoodDay[data.getRowCount()];
    for (int i = 0; i < data.getRowCount(); i++) {
      records[i] = new FoodDay(data.getRow(i), i);
    }
  }
}

void draw() {
  background(12, 29, 59);             // Background colour.
  drawBackdrop();
  drawTitle();
  drawGrids();
  drawSidebar();
  drawLowbar();
}

void mousePressed() {                 // Select the clicked record.
  for (int i = 0; i < records.length; i++) {
    if (records[i].isHovered()) selectedIndex = i;
  }
}

void drawBackdrop() {                 // Faint equaliser stripes.
  noStroke();
  fill(29, 32, 61, 70);
  for (int i = 0; i < 18; i++) {
    rect(0, i * 50, width, 20);
  }
}

void drawTitle() {
  textAlign(LEFT, BASELINE);
  fill(255);
  textSize(40);
  text("FOOD SOUNDBOARD", 36, 52);
  fill(112, 139, 232);
  textSize(15);
  text("Each record represents the food I have eaten  •  Click on one to get further details", 38, 80);
}

void drawGrids() {
  noStroke();
  fill(27, 35, 75);
  rect(20, 100, 720, 745, 10);
  for (int i = 0; i < records.length; i++) {
    records[i].display();
  }
}

void drawSidebar() {
  noStroke();
  fill(15, 24, 80);
  rect(750, 100, 230, 745, 10);
  textAlign(LEFT, TOP);
  fill(255);
  textSize(20);
  text("Details", 770, 115);

  if (selectedIndex < 0) {            // Nothing clicked yet.
    textSize(15);
    text("Click a record.", 770, 150);
    return;
  }

  FoodDay sb = records[selectedIndex];
  sb.drawClock(865, 220, 50);         // Bigger clock for the selected record.
  fill(185, 232, 234);
  textSize(15);
  text("Day: " + sb.Day, 770, 310);
  text("Food: " + sb.Food, 770, 340, 190, 100);
  text("Time: " + sb.Time, 770, 450);
  text("Energy Levels: " + sb.EnergyLevels, 770, 480);
  fill(sb.moodColour());
  String sign = sb.moodChange() > 0 ? "+" : "";
  text("Mood Change: " + sign + sb.moodChange(), 770, 510);
}

void drawLowbar() {
  noStroke();
  fill(15, 24, 80);
  rect(0, 855, width, 45);
  textAlign(LEFT, CENTER);
  fill(255);
  textSize(18);
  text("Key", 36, 877);
  fill(185, 232, 234);
  textSize(13);
  text("Ring = day  •  Dot = time  •  Bars = energy  •  Arrow = mood  •  + - ~ = interaction", 90, 877);
}
