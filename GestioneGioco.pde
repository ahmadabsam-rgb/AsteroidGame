public class GestioneGioco{
  private int vite, punteggio;
  public GestioneGioco(){
    vite =3;
    punteggio=0;
  }
  
  public void show(){
    String messaggio="Vite: "+vite+"\n"+"Punteggio: "+punteggio;
    fill(#FFFFFF);
    textSize(30);
    textAlign(  CENTER);
    text(messaggio, 0,0,200,200);
    
    
  }
  public void danno(){
    vite--;
  }
  public void punto(){
    punteggio+=10;
  }
  public void isGameOver(){
    if(vite<=0){
      background(0);
      String messaggio="Game Over"+"\n"+"Punteggio : "+punteggio;
      textSize(50);
      text(messaggio,(width/2)-(200),(height/2)-(200),400,400);
      noLoop();
    }
  }
  
}
