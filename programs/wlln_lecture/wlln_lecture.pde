
int ypos;
int oldypos;
int incr;
float xscaler;
float yscaler;
int counter;
int cycler;
int nosteps;
int dicefaces;
int showaverage;

void setup() {
  size(1200, 900);
  background(255);  
    
  nosteps = 1000;
  dicefaces = 6;
  showaverage = 1;
  textSize(16);
  fill(200);
  
  ypos=0;
  counter = 0;
  
  xscaler = (width-200)/(float)(nosteps+7);
  yscaler = (height-100)/(float)(dicefaces+1);
  
  strokeWeight(2);
  stroke(200);
  line(50,height-50,width-50,height-50);
  line(width-50,height-50,width-56,height-50-4);
  line(width-50,height-50,width-56,height-50+4);
  line(50,50,50,height-50);
  line(50,50,54,56);
  line(50,50,46,56);
  for(int i=1 ; i<=dicefaces ; i++ ) {
    line(50,height-50-i*yscaler,50-4,height-50-i*yscaler);
    text(""+i, 30, height-45-i*yscaler);
  }
  if(showaverage==1) { 
    stroke(200,255,200);
    strokeWeight(1);
    line(50,height-50-(dicefaces+1)*yscaler/2,width-50,height-50-(dicefaces+1)*yscaler/2);
  }
  strokeWeight(2);
  stroke(0);
  
  cycler = 1;
  
}

void keyReleased() {
  if (cycler == 1) {
    cycler = 0;
    noLoop();
  } else {
    cycler=1;
    loop();
  }
}

void draw()
{

  counter++;
  
  delay(10);
  
  incr = floor(random(dicefaces))+1;
  oldypos = ypos;
  ypos=ypos+incr;
  println(" " + incr);
  strokeWeight(4);
  point(50+counter*xscaler, height-50-yscaler*ypos / (float)counter);
  if( counter > 1 ) { 
    strokeWeight(2);
    line(50+xscaler*(counter-1), height-50-yscaler*oldypos / (float)(counter-1), 50+xscaler*counter, height-50-yscaler*ypos / (float)counter);
  }
  
  // if( counter < 10 ) { cycler = 0; noLoop(); }
  
}
