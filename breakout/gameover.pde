void gameover () { 
if (lives < 1) {
  background (66);
    fill (255);
    textSize (100);
    text ("You've Lost :(", 130, height/2);
  } else if (score > n - 1) {
    background (66);
       fill (255);
       textSize (100);
    text ("You've Won :D", 130, height/2);
  }
}

void gameoverClicks () {
}
