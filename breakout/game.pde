void game () {
  background (#08114D);
 
     //pause button
fill (160); 
stroke (20);
circle (width - 20, 20, 30);
  
  //bricks
   fill (255);
  int i = 0;
  while (i < n) {
    if (alive[i] == true) {
      manageBrick (i); //aka drawing of bricks
    }
    i++;
  }

  // draw paddle
  fill (255);
  circle (px, py, pd);

  if (px >= width - pd/2) px = width - pd/2;
  if (px <= pd/2) px = pd/2;

  //move paddle
  if (akey == true || leftkey == true) px = px - 15;
  if (dkey == true || rightkey == true) px = px + 15;

  // draw balls
  fill (255);
  noStroke ();
  circle (bx, by, bd);
  if (timer < 0) {//when timer reach -ve, ball will move
    bx = bx + bvx;
    by = by + bvy;
  }

  //timer
  timer--;

  //scoreboard
  textSize (30);
  fill (255);
  text ("score:" + score, 10, 30);
  fill (255);
  text ("lives:" + lives, 10, 60);

  //bounce off side wall
  if (bx < bd/2 || bx > width - bd/2) {
    bvx = bvx * -1;
  }

  //bounce top side wall
  if (by < bd/2) {
    bvy = bvy * -1;
  }

  //bounce off paddle
  if (dist(px, py, bx, by) <= pd/2 + bd/2) {
    bvx = (bx - px)/4;
    bvy = (by - py)/4;
  }

  //scoring
  if (by > height) {
    lives--;
    bx = width/2;
    by = 3*height/4;
    bvx = 0;
    bvy = 3;
    timer = 100;
    
  }

  if (lives < 1) mode = GAMEOVER;
 if (score > n - 1)  mode = GAMEOVER;
}


void manageBrick (int i) {//parameter i, now it knows what "i" is
  //if (y[i] = 100) fill ();
  //if (y[i] = 200) fill ();
  //if (y[i] = 300) fill ();
  //if (y[i] = 400) fill ();
  //if (y[i] = 500) fill ();
  circle (x[i], y[i], brickd);
  if (dist(bx, by, x[i], y[i]) < bd/2 + brickd/2) {//brick collision
    bvx = (bx - x[i])/4; //<>//
    bvy = (by - y[i])/4;
    alive [i] =false;
    score++;
    coin.rewind ();
    coin.play ();
  }
}

void gameClicks () {
  if (dist(mouseX, mouseY, width - 20, 20) < 15) {
  mode = PAUSE; 
  click.rewind ();
  click.play ();
  } 
}
