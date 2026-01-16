void pause () {
 fill (0);
  textSize (72);
  text ("PAUSE", 300, height/2);
  textSize (36);
 text ("press anywhere to continue", 200, height/2 + 50);

}

void pauseClicks () {
 if (dist(mouseX, mouseY, width - 20, 20) < 15) 
    click.play ();
    click.rewind ();
    mode = GAME;
}
