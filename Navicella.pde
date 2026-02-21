public class Navicella{
 public float xtl,ytl;
 public int larghezza,lunghezza;
 public int velocita = 10;
 private double ultimoSparo = 0;
 private double tempoSparo = 100;
 private PImage navImg;
 
 public Navicella(float _xtl, float _ytl, int lar , int lung){
    xtl = _xtl;
    ytl = _ytl;
    larghezza = lar;
    lunghezza = lung;
    navImg=loadImage("immagini/navicella2.png");
 }
 
 public void display(){
  //fill(255,0,0);
  //rect(xtl,ytl,larghezza,lunghezza);
  image(navImg,xtl,ytl,larghezza,lunghezza);
 }
 
 public void moveUp(){
   ytl-=velocita;
 }
 public void moveDown(){
   ytl+=velocita;
 }
 public void moveRight(){
   xtl+=velocita;
 }
 public void moveLeft(){
   xtl-=velocita;
 }
 
 public void sparo(ArrayList<Proiettile> proiettili){
   double t = millis();
   if(t> (tempoSparo+ultimoSparo)){
   Proiettile p = new Proiettile((xtl+larghezza/2), ytl-30);
   proiettili.add(p);
   ultimoSparo = millis();
   sparo.play();
   
   }
   
   
   
 }
 
 public float getX(){return xtl;}
 public float getY(){return ytl;}
 public float getW(){return larghezza;}
 public float getH(){return lunghezza;}
  
  
  
  
  
  
  
}
