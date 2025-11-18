import com.barneycodes.spicytext.*;


// Declare a SpicyText object
SpicyText mySpicyText;

//buttons
Button startBtn, optionsBtn, hiScoreBtn, aboutBtn, retryBtn;
PFont font, font50;//my custom font in processing

//snake attributes
int max_length = 64;// maximum length of the snake
int[] snakeX = new int[max_length];//saves the snake's X positions
int[] snakeY = new int[max_length];//saves the snake's Y positions
int size = 20;//size of the individual segments
int init_size = 4;//initial size of the snake
int velx =20;//snake's X velocity
int vely =0;//snake's Y velocity
boolean up, down, left, right;//boolean variables for controlling snake's directions
int f1 = 0;//saves the score

//food variables
int gridW = 400/ size;

float food_X = random(0, gridW);
float food_Y= random(0, gridW);

int foodX = int(food_X)*size;
int foodY = int(food_Y)*size;
//Score variable
int score_Counter = 0;

//game loop controller
boolean run;
boolean display_score;// displays the score after game is over
int f_score;// stores the value of score counter right before the game is reset
boolean display_menu =true;//game menu logic
boolean display_reset;
//title
String title = " [COLOUR=#FFFF0307][EFFECT=WAVE]S[][END_COLOUR][COLOUR=#FFF8FC08]n[END_COLOUR][COLOUR=#FF05FF4E]a[END_COLOUR][COLOUR=#FF036DFF]k[END_COLOUR][COLOUR=#FFAFF7403]e[END_COLOUR][END_EFFECT]";
// json file with score value
JSONObject savedScore;
void setup(){
  size(400, 400);
  //assign the initial snake x& y values
  for(int i =0; i< init_size; i++){
    snakeX[i] = width/4 - i*size;
    snakeY[i] = height/2;
   // print("initial coordinates:");
   // println(snakeX[i]);
  
  }
    font = loadFont("Playbill-28.vlw");
    font50 = loadFont("Playbill-50.vlw");
   //textFont(font);
  
   mySpicyText = new SpicyText(this, title, 80);

  //right = true;
  startBtn = new Button(150, 100, "Start");
  optionsBtn = new Button(150, 150, "Options");
  hiScoreBtn = new Button(150, 200, "Hi-Score");
  aboutBtn = new Button(150, 250, "About");
  //after game over screen
  retryBtn =new Button(150, 190, "Retry");
  //load the json file
  

}


void draw(){
  background(255);
   //move the snake
   //print("count 1:");
   // println(f1);
    //f1++;
    print(run);
   if(run){
  for(int i =init_size-1 ; i>0; i--){

    snakeX[i] = snakeX[i-1];
    snakeY[i] = snakeY[i - 1];
  
    //println(snakeX[i]);
  
  }


  
  //snake's directions
     ///////////////////
    ///snake goes up!!//
    ////////////////////
    
    if(up){
         snakeY[0] -= vely;
 
    
    }
      ///////////////////
    ///snake goes down!!//
    ////////////////////
    else if(down){
         snakeY[0] += vely;
    
    }
     ///////////////////
    ///snake goes left!!//
    ////////////////////
     else if(left){
         snakeX[0] -= velx;
  
    }
     ///////////////////
    ///snake goes right!!//
    ////////////////////
     else if(right){
        snakeX[0] += velx;
    }

 //render the snake
  for(int i =0; i<init_size; i++){
    if( i== 0){
      fill( 255, 0, 0);
      rect(snakeX[i], snakeY[i], size, size, 10);
    
    }
    else{
    stroke(0);
    fill(128);
    rect(snakeX[i], snakeY[i], size, size, 7);
  
  }}
  //render food
  fill(#31C139);
  rect(foodX, foodY, size, size, 15);
  
  //render score at the top right corner of the screen
  //textSize(25);
  pushStyle();
  textFont(font);
  text("Score: " +score_Counter,  width -95, 30);
  popStyle();
  
  //check for snake collision with food
  if(snakeX[0] == foodX && snakeY[0] == foodY&& init_size<max_length){
      score_Counter++;
    
      init_size++;
      print("collision detected!!");
      food_X = random(0, gridW);
      food_Y= random(0, gridW);

      foodX = int(food_X)*size;
      foodY = int(food_Y)*size;

  }
 
    print("food_X:");
  println(food_X);
   print("food_Y:");
  println(food_Y);
 
  print("foodX:");
  println(foodX);
   print("foodY:");
  println(foodY);
//wall collision 
if(snakeX[0]< 0 || snakeX[0] > width || snakeY[0] < 0|| snakeY[0]> height){
    print("collision detected" );
    reset_game();


}
//snake collision with self
for(int i =init_size-1 ; i>0; i--){
    if(snakeX[0] == snakeX[i] && snakeY[0] == snakeY[i]){
        print("collission with self detected!!");
        reset_game();
    
    
    }
 
  }
   //delay(130);//helps to slow down the refresh rate and therefore the snake's speed
  // ----------------------LAST------------------------------------------
    }
    
    if(display_score ){
      savedScore = loadJSONObject("score.json");
      int init_saved_score = savedScore.getInt("Score");
      pushStyle();
      textFont(font50);
      if(f_score > init_saved_score){
        print("The new Hi_Score is");
        println(f_score);
        savedScore.setInt("Score", f_score);
        saveJSONObject(savedScore, "data/score.json");
        
         fill(8, 17, 250);
      text("Hi- Score: "+f_score, 150, 70);
      }else{
             fill(8, 17, 250);
      text("Hi- Score: "+init_saved_score, 150, 70);
      
      
      
      }
      
     
      
      
      fill(0);
     //display final score
    //textSize(30);
    text("Your Score: "+ f_score, 150, 150);
    
    popStyle();
    

    
    }
     if(display_menu ){
     //display game menu
    game_menu();
    
    }
    if(display_reset){
    
    reset();
    
    }
  delay(130);
  
}
void keyPressed(){

  if(keyCode == UP && down!= true ){
    up = true;
    down = false;
    left= false;
    right=false;
    velx =0;
    vely =20;

}
  if(keyCode == DOWN && up!= true ){
    up = false;
    down = true;
    left= false;
    right=false;
    velx = 0;
    vely =20;
}
  if(keyCode == LEFT && right!= true){
     up = false;
    down = false;
    left= true;
    right=false;
    vely =0;
    velx =20;
}
  if(keyCode == RIGHT && left!= true ){
     up = false;
    down = false;
    left= false;
    right= true;
    vely =0;
    velx =20;

}

if(key ==' '){
   display_menu = false;
   run = true;
   right = true;
   display_score = false;
   display_reset = false;
}

}

void reset_game(){
  f_score = score_Counter;
  display_score = true;
  init_size =4;
  display_reset = true;
  
  for(int i =0; i< init_size; i++){
    snakeX[i] = width/4 - i*size;
    snakeY[i] = height/2;
 
  }
  score_Counter =0;
  run = false;
}
void game_menu(){

    mySpicyText.draw(width/2, 60, CENTER, CENTER);
    startBtn.render_btn();
    if(startBtn.click_btn()){
    
      print("The button has been pressed©");
       display_menu = false;
   run = true;
   right = true;
    
    }
    optionsBtn.render_btn();
    
     hiScoreBtn.render_btn();
     
     aboutBtn.render_btn();
     if(aboutBtn.click_btn()){
         aboutBtn.display_about();
     
     
     }

    text("ShortCircuitCompiler @  2025  ",  100, 385);
}
void reset(){

      retryBtn.render_btn();
    if(retryBtn.click_btn()){
       run = true;
       right = true;
       display_reset = false;
       display_score = false;
}}
