void keyPressed () { 
if (key == 'a' || key == 'D') akey = true; 
if (key == 'd' || key == 'A') dkey = true;
if (keyCode == LEFT) leftkey = true; 
if (keyCode == RIGHT) rightkey = true; 
}

void keyReleased () { 
if (key == 'a' || key == 'D') akey = false; 
if (key == 'd' || key == 'A') dkey = false;
if (keyCode == LEFT) leftkey = false; 
if (keyCode == RIGHT) rightkey = false; 
}
