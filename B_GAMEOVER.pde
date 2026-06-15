void gameover() {
  background(OTHERbackground);
  image(YOULOSEKITTY, 200, 100, 400, 400);
  fill(Texttext); 
  textFont(cute_notes);
  text("YOU LOSE!", 400, 460);
  exit(620, 670);
}


void gameoverClicks() {
  if(mouseX > 620 && mouseX < 740 && mouseY > 670 && mouseY < 730);
  mode = INTRO;
  }

void exit(int x, int y) {
  if(mouseX > x && mouseX < x + 100 && mouseY > y && mouseY < y + 70) {
    stroke(White);
  } else { 
    stroke(LightRose);
  } 
  fill(PaleBlush);
  rect(x, y, 120, 60);
  textFont(chunky_playful);
  fill(Texttext);
  textSize(50);
  text("EXIT", x + 60, y + 30);
  
  
 if (mouseX > 340 && mouseX < 640 && mouseY > 580 && mouseY < 620) {
    mode = GAME;
    brickd = 50;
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
    int b = 0;
    while (b < n) {
      alive[b] = true;
      b++;
    }
  }

  if (mouseX > 435 && mouseX < 550 && mouseY > 650 && mouseY < 700) {
    mode = INTRO;
    brickd = 50;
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
    int b = 0;
    while (b < n) {
      alive[b] = true;
      b++;
    }
  }
}
