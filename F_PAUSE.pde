void pause() {
  fill(OTHERbackground); 
  stroke(OTHERbackground);
  rect(0, 0, 800, 800);
  image(DIZZYKITTY, 200, 100, 400, 400);
  fill(Texttext); 
  textFont(cute_notes);
  text("GAME PAUSED", 400, 480);
  
  textSize(50);
  fill(White);
  circle(70, 70, 70);
  fill(Texttext);
  textFont(chunky_playful);
  text("<", 70, 65, 100);
}

void pauseClicks() {
  if (dist(mouseX, mouseY, 100, 100) < 35) {
    mode = GAME;
  }
 
  if (mouseX > 430 && mouseX < 570 && mouseY > 590 && mouseY < 650) {
    mode = INTRO;
    ballx = width/2;
    bally = 700;
    balld= 20;
    paddlex = width/2;
    paddley = 1000;
    paddled = 100;
    bx = 0;
    by = 7;
    score = 0;
    lives = 5;
  }
}
