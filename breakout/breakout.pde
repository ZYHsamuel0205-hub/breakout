import ddf.minim.*;
import ddf.minim.analysis.*;
import ddf.minim.effects.*;
import ddf.minim.signals.*;
import ddf.minim.spi.*;
import ddf.minim.ugens.*;



//mode framework
int mode;
final int INTRO = 0;
final int GAME = 1;
final int PAUSE = 2;
final int GAMEOVER = 3;

//entitiy variables
float px, py, pd; //paddle
float bx, by, bd, bvx, bvy; //ball

//scores & lives
int score;
int lives;

//keyboard variables
boolean akey, dkey, leftkey, rightkey;

int timer;

//brick variables
int [] x; //declaration
int [] y ;
boolean [] alive;
int brickd;
int n;
int tempx, tempy; // "calculation space"?

//gif
PImage [] gif;
int numberOfFrames; // number of frames
int f; //frame

//sound variables
Minim minim; 
AudioPlayer gameover, coin, scream, click;

void setup () {
  size (800, 800);
  mode = INTRO;

  //initialize paddles
  px = width/2;
  py = height;
  pd = 100;

  //initialize ball
  bx = width/2;
  by = 3*height/4;
   bd = 15;
  bvy = 3;

  //initialize stats
  timer = 100;
  lives = 3;

  // set of array bricks
  brickd = 40;
  n = 28; // 28 bricks
  x = new int[n]; //instantiation
  y = new int[n];
  alive = new boolean [n]; // DON"T FORGET THIS!
  tempx = 100;
  tempy = 100;
  int i = 0;
  while (i < n) {
    x[i] = tempx;
    y[i] = tempy;
    alive [i] = true;
    tempx = tempx + 100;
    if (tempx == width) {
      tempx = 100;
    tempy = tempy + 100;
    }
    i = i +1;
 
 //gif 
  numberOfFrames = 75;
  gif = new PImage [numberOfFrames];

  int p = 0; //page number it starts with

  while (p < numberOfFrames) {
    gif [p] = loadImage ("frame_"+p+"_delay-0.1s.gif"); // butting the "strings"

    p++;
  }
 }
 
 //minim
minim =  new Minim (this);
//theme = minim.loadFile ("");
gameover = minim.loadFile ("violin-lose-4-185125.mp3");
coin = minim.loadFile ("retro-coin-4-236671.mp3");
click = minim.loadFile ("mouse-click-290204.mp3");
scream = minim.loadFile ("80s-scream-255968.mp3");
}


void draw () {
  if (mode == INTRO) {
    intro ();
  } else if (mode == GAME) {
    game();
  } else if (mode == PAUSE) {
    pause ();
  } else if (mode ==GAMEOVER) {
    gameover ();
  } else { // to end the "else if"
    println ("Error: Mode = " + mode);
  }
}
