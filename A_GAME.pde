  
  void game() {
  fill(background);
  rect(0, 0, width, height);
  fill(255);
  textSize(30);
  text("lives " + lives, 100, 750);
  text("score " + score, 100, 770);

  noStroke();

  int b = 0;
  while (b < n) {
    if (alive[b] == true) {
      manageBricks(b);
    }
    b++;
  }

  fill(255);
  circle(paddlex, paddley, paddled);
  circle(ballx, bally, balld);

  if (akey == true && paddlex > paddled/2) paddlex = paddlex - 5;
  if (dkey == true && paddlex < width - paddled/2) paddlex = paddlex + 5;


  timer = timer - 1;

  if (timer < 0) {
    ballx = ballx + bx;
    bally = bally + by;
  }

  if (bally < balld/2) {
    by = -1 * by;
  }

  if (ballx > width - balld/2 || ballx < balld/2) bx = -1 * bx;

  if (by == 0) by = (int)random(1, 2);

  if (dist(paddlex, paddley, ballx, bally) < paddled/2 + balld/2) {
    bx = (ballx-paddlex)/6;
    by = (bally- paddley)/6;
  }

  if (bally > 1050) {
    timer = 50;
    ballx = width/2;
    bally = 700;
    balld= 20;
    paddlex = width/2;
    paddley = 1000;
    paddled = 100;
    bx = 0;
    by = 7;
    lives -=1;
  }

  if (lives <= 0) mode = GAMEOVER;

  if (score >= n) mode = WIN;

  fill(White);
  circle(70, 70, 70);
  fill(Texttext);
  textFont(chunky_playful);
  text("||", 70, 70, 10);
}

void gameClicks() {
  if (dist(mouseX, mouseY, 70, 70) < 35) {
    mode = PAUSE;
  }
}
void manageBricks(int b) {
  if (y[b] == 100) fill(PaleBlush);
  if (y[b] == 200) fill(LightRose);
  if (y[b] == 300) fill(SoftCoralPink);
  if (y[b] == 400) fill(WarmPink);
  if (y[b] == 500) fill (MutedRaspberry);
  if (y[b] == 600) fill (AntiqueRose);
  alive[b] = true;
  circle(x[b], y[b], brickd);
  if (dist(x[b], y[b], ballx, bally) < brickd/2 + balld/2) {
    bx = (ballx - x[b])/4;
    by = (bally - y[b])/4;
    alive[b] = false;
    score = score + 1;
  }
}
