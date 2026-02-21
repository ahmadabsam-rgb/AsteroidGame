public class Asteroide{
   private PImage astImg;
  private float xc,yc,radius, speed=15;
  
  public Asteroide(float xc, float yc, float radius){
    this.xc = xc;
    this.yc = yc;
    this.radius = radius;
    astImg=loadImage("immagini/asteroide.png");
  }
  
  public void display(){
    //fill(#05FF07);
    //ellipse(xc,yc,radius*2,radius*2);
    image(astImg,xc-radius*3,yc-radius*3,radius*6,radius*6);
  }
  
  public void move(){
    yc+=speed;
  }
  
  
  public boolean isOut(){
   if(yc> (height+radius))
     return true;
     
     return false;
  }
  
  public float getX(){return this.xc;}
  public float getY(){return this.yc;}
  public float getRadius(){return this.radius;}
  
  
  
  
  
  
}
