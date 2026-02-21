class Proiettile {
  
  private float x, y, raggio, speed;
  public Proiettile(float x, float y) {
    this.x = x;
    this.y = y;
    this.raggio = 10;
    this.speed = 12;
   
    
  }
  
  public void display() {
    fill(0, 255, 255);
    ellipse(x, y, raggio*2, raggio*2);
  }
  
  public void move() {
    this.y -= speed;
  }
  
  public boolean isOut(){
    if(this.y< 0-raggio)
      return true;
    
    return false;
  }
  public float getX(){return this.x;}
  public float getY(){return this.y;}
  public float getRadius(){return this.raggio;}
}
