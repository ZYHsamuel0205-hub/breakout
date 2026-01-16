void intro () {
  background (255);

 //gif
 image (gif[f], 0, 0, width, height);
 f = f +1; // if the remainer of n divided by 2 = 0, aka no remainder, the frame will increase by 1
if (f == numberOfFrames) f = 0;

  strokeWeight (1);
  fill (255);
  textSize (72);
  text ("BREAKOUT", 230, height/2);

  fill (255);
  rect (300, 450, 200, 100);
}

void introClicks () {
  if (mouseX > 300 && mouseX < 500 && mouseY > 450 && mouseY < 550) {
    mode = GAME;
  }
}
