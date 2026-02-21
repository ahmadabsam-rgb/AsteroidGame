public static class Collisioni{
  
  
 public static boolean collisioneProiettileAsteroide(Proiettile p, Asteroide a){
   
   float px = p.getX();
   float py = p.getY();
   float pr = p.getRadius();
   
   float ax = a.getX();
   float ay = a.getY();
   float ar = a.getRadius();
   
   float d = (px-ax)*(px-ax)+(py-ay)*(py-ay);
   float rt = (ar+pr) * (ar+pr);
   
   if(d<=rt)
     return true;
     
   return false;
 }
 
public static boolean collisioneNavicellaAsteroide(Navicella n, Asteroide a){
   float navX = n.getX();
   float navY = n.getY();
   float navW = n.getW();
   float navH = n.getH();
   
   float astX = a.getX();
   float astY = a.getY();
   float astR = a.getRadius();
   
   float vicinoX, vicinoY;
   
   vicinoX = constrain(astX,navX,(navX+navW));
   vicinoY = constrain(astY,navY,(navY+navH));
   
   float d = (astX-vicinoX)*(astX - vicinoX) + (astY-vicinoY)*(astY - vicinoY);
   float r = astR*astR;
   
   if(d<=r)
     return true;
     
   return false;
}
  
  
  
  
  
  
}
