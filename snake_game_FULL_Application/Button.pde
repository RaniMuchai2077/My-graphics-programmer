
class Button{
//PFont font;//my custom font in processing
//font = loadFont("Playbill-28.vlw");
int btnX, btnY;
int btnW, btnH;
String btn_text;
int edges = 5;
//boolean clicked;
Button(int x, int y, String text){

btnX =x;
btnY =y;
btn_text = text;
btnW = 100;
btnH  = 30;
}




void render_btn(){
  fill(#D6D4D4);
  rect(btnX, btnY, btnW, btnH, edges);
  
  pushStyle();
  textFont(font);
  fill(#F71616);
  //textSize(15);
  text(btn_text, btnX+20, btnY+25);
  
  popStyle();

}
boolean click_btn(){
   if(mousePressed && overBtn(btnX, btnY, btnW, btnH) ){
   
    return true;
  }
   else{
   
     return false;
   }
   
   }
   
   void display_about(){
   
   pushStyle();
   textFont(font);
   rect(90, 90, 270, 200, 5);
   
   fill(0);
   text(" This is a simple Snake Game", 125, 115);
   text(" that's meant to tickle your brain ", 125, 155);
   text(" and make you sweat your ass off ;)!!", 125, 195);
   
   popStyle();

   }

}

boolean overBtn(int x, int y, int w, int H){ 
  if(mouseX>x && mouseX< x+w&& mouseY>y && mouseY< y+H){
      return true;
  }
  else{
    return false;
  }
}
