// My food soundboard
// Visual story: each observation is a record of the food i have eaten in a day and how it effects my energy levels  
// A record's colour identifies the ; its centre shows the round result.
// The music bars show energy; arrows shows mood change.
// The main icon will have a clock in the middle showing rough timings
// The outer ring has colours corresponding with the day

Table data;
FoodDay [] records;
int currentDayIndex = 0;

void setup() {
  size(1000, 900); // size of the screen
  smooth(7);
  ui = createFont("Calibri", 14); // the font
  textFont(ui);
  data = loadTable("Food/data.csv", "header"); // loads the data
  if (data == null) {
    records = new FoodDay[0];
  } else {
    records = new FoodDay[data.getRowCount()];
    for (int i = 0; i < data.getRowCount(); i++)    
  }
 
  void draw() {
    background(12, 29, 59); // background colour
      drawBackdrop();                         // Decorative music/stage stripes.
  drawTitle();                            // Title and short explanation.
  drawGrid();                             // All 100 rounds visible simultaneously.
  drawSidebar();                          // Full explanation of selected round.
  drawLegend();                           // A permanent decoder for the symbols.
}

void drawBackdrop() {                     // Draw subtle stripes inspired by an equaliser.
  noStroke();                            
  for (int i = 0; i < 18; i++) {          // Repeat a faint horizontal stripe.
    fill(29, 32, 61, 70);                 
  }
}

void drawTitle() {                        // Title and short explanation.
  fill(255);
  textSize(40);
  textAlign(LEFT, BASELINE);
  text("FOOD SOUNDBOARD", 36, 58);
  fill(112, 139, 232);
  textSize(15);
  textAlign(LEFT, BASELINE);
  text("Each record represents the food i have eaten  •  Click on one to get further details", 38, 85);
}

void drawGrid() {   
    noStroke();      
    fill(27, 35, 75)                      
    rect(30,100, 940, 780,10);
  for (int i = 0; i < records.length; i++) {
    records[i].display();
  }
}
