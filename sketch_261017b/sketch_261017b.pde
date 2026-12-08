
Table data;
int monthCount = -1;
String monthIndex;

ArrayList<String> dates = new ArrayList<String>();
ArrayList<Flower> flowers = new ArrayList<Flower>();
ArrayList<Grass> grass = new ArrayList<Grass>();

void setup() {
  size(800, 800);

  // load the CSV file
  data = loadTable("DearData.csv", "header");

  // loop through every row in the CSV and add months to the array list
  for (TableRow row : data.rows()) {

    String date = row.getString("Date");

    // extract the year and month from the date
    String month = date.substring(0, 7);

    // give this arraylist all unique months
    if (dates.contains(month)) {
      println("Already found this month: " + month);
    } else {
      dates.add(month);
    }

    String person = row.getString("Person");
    int amount = row.getInt("Amount");

    println("Date: " + date);
    println("Person: " + person);
    println("Amount: " + amount);
  }

  // create the grass objects
  for (int i = 0; i < 250; i++) {
    Grass blade = new Grass();
    grass.add(blade);
  }
}

void keyPressed() {

  if (key == CODED) {

    if (keyCode == RIGHT && monthCount < dates.size() - 1) {

      // clear the previous array of flowers
      flowers.clear();

      // index to the next month
      monthCount++;
      monthIndex = dates.get(monthCount);
      println(monthIndex);

      // find rows belonging to this month
      for (TableRow row : data.rows()) {

        String date = row.getString("Date");

        if (date.startsWith(monthIndex)) {

          Flower DatedFlower = new Flower(
            row.getInt("Amount"),
            row.getString("Person")
          );

          println("LOOK HERE: " + row.getString("Person"));
          flowers.add(DatedFlower);
        }
      }
    }

    else if (keyCode == LEFT && monthCount > 0) {

      // clear the previous array of flowers
      flowers.clear();

      // index to the previous month
      monthCount--;
      monthIndex = dates.get(monthCount);
      println(monthIndex);

      // find rows belonging to this month
      for (TableRow row : data.rows()) {

        String date = row.getString("Date");

        if (date.startsWith(monthIndex)) {

          Flower DatedFlower = new Flower(
            row.getInt("Amount"),
            row.getString("Person")
          );

          println("LOOK HERE: " + row.getString("Person"));
          flowers.add(DatedFlower);
        }
      }
    }
  }
}

void draw() {
  background(0, 170, 255);
  noStroke();

  // create the grass ground
  fill(0, 193, 0);
  rect(0, height/1.4, width, height/2);

  // display the grass blades
  for (int i = 0; i < grass.size(); i++) {

    Grass placeholder = grass.get(i);
    placeholder.make();
  }

  noStroke();

  // display flowers
  for (int i = 0; i < flowers.size(); i++) {

    Flower placeholder = flowers.get(i);
    placeholder.make();
  }
}
