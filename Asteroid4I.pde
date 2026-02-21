import processing.sound.*;

import java.util.ArrayList;
SoundFile sparo;
SoundFile esplosione;
SoundFile musica;
int larghezza = 50;
int altezza = 100;
int scostamento = 30;
int velocita = 10;
boolean[] comandi = new boolean[5];
//UP 0 - DOWN 1 - RIGHT 2 - LEFT 3 - SPACE 4

ArrayList<Proiettile> proiettili;
ArrayList<Asteroide> asteroidi;

Navicella nav;
GestioneGioco gg;
void setup(){
  size(800,800);
  float xtl = (width/2) - (larghezza/2);
  float ytl = height - (altezza + scostamento);
  nav = new Navicella(xtl,ytl,larghezza,altezza);
  proiettili = new ArrayList<>();
  asteroidi = new ArrayList<>();
  gg=new GestioneGioco();
  sparo=new SoundFile(this, "suoni/sparo.mp3");
  musica=new SoundFile(this,"suoni/musica.mp3");
  esplosione=new SoundFile(this,"suoni/esplosione.mp3");
  musica.loop();
}

void draw(){
  background(0);
  gg.show();
  if(frameCount%20==0 && random(4,10)>5){
      Asteroide a = new Asteroide( random( 50, width-50),-30,20);
      asteroidi.add(a);
     
  }
  
  
  
  nav.display();  
  
  
  //GESTIONE PROIETTILI
   for(int i = (proiettili.size()-1); i>=0; i--)
   {
      proiettili.get(i).display();
      proiettili.get(i).move();
      if(proiettili.get(i).isOut()){
        proiettili.remove(i);
      }
   }
   
   //GESTIONE ASTEROIDI
   
    for(int i = (asteroidi.size()-1); i>=0; i--)
   {
      asteroidi.get(i).display();
      asteroidi.get(i).move();
      if(asteroidi.get(i).isOut()){
        asteroidi.remove(i);
      }
   }
   
   for (int i = (proiettili.size()-1) ; i>=0 ; i--){
         for(int j = (asteroidi.size()-1); j>=0; j--){
           Proiettile p = proiettili.get(i);
           Asteroide a = asteroidi.get(j);
           if(Collisioni.collisioneProiettileAsteroide(p,a)){
             proiettili.remove(i);
             asteroidi.remove(j);
             esplosione.play();
             gg.punto();
             break;
           }
         }
     
     
     
   }
   
   for(int i = (asteroidi.size()-1); i>=0; i--){
      if(Collisioni.collisioneNavicellaAsteroide(nav,asteroidi.get(i))){
       asteroidi.remove(i); 
       gg.danno();
       esplosione.play();
      
      }
     
   }
  
  //MOVIMENTO NAVICELLA
  if(comandi[0] && nav.ytl > 0)
    nav.moveUp();
  if(comandi[1] && (nav.ytl + nav.lunghezza) < height)
    nav.moveDown();
  if(comandi[2] && (nav.xtl + nav.larghezza) < width)
    nav.moveRight();
  if(comandi[3] && nav.xtl > 0)
    nav.moveLeft();
  if(comandi[4])
    nav.sparo(proiettili);
    
     gg.isGameOver();
  
}


void keyPressed(){
  if(keyCode==UP)
    comandi[0]=true;
  if(keyCode==DOWN)
    comandi[1]=true;
  if(keyCode==RIGHT)
    comandi[2]=true;
  if(keyCode==LEFT)
    comandi[3]=true;
  if (keyCode==' ')
    comandi[4]=true;
}

void keyReleased(){
  if(keyCode==UP)
    comandi[0]=false;
  if(keyCode==DOWN)
    comandi[1]=false;
  if(keyCode==RIGHT)
    comandi[2]=false;
  if(keyCode==LEFT)
    comandi[3]=false;
  if (keyCode==' ')
    comandi[4]=false;
}
