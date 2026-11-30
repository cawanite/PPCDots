int MAX_DOTS = 30;
int MAX_CONFETTI = 30;

//  this class is tha manager of the objects of class Dot
class DotManager {

  //this makes an array of 30 dots
  Dot[] dot = new Dot[MAX_DOTS]; 
  // number of dots that is created already
  int generated;

  DotManager() {
    // for this example the constructor is indeed empty,
    // as all DotManager are created dynamically...
  }

  void update() {
    // collision detection
    for (int k=0; k<generated-1; k++) {   
      for (int l=k+1; l<generated; l++) { 
        collide( dot[k], dot[l]);
      }
    }
    
    // movement
    for (int k=0; k<generated; k++) {         
      dot[k].update();
    }
  }

  void render() {
    for (int k=0; k<generated; k++) {           
      dot[k].render();
    }
  }

  void collide(Dot dot1, Dot dot2) {
    // compare each dot with all dots having a higher index
    // where the actual highest index is i

    float xDist = dot2.xPos+dot2.xSpeed - dot1.xPos-dot1.xSpeed;
    float yDist = dot2.yPos+dot2.ySpeed - dot1.yPos-dot1.ySpeed;
    float distance = sqrt(xDist*xDist + yDist*yDist);
    float minDist = dot1.radius + dot2.radius;

    if (distance < minDist) {    // physics of collission
      xDist = dot2.xPos - dot1.xPos;
      yDist = dot2.yPos - dot1.yPos;
      float distLength = sqrt(xDist * xDist + yDist * yDist);
      xDist = xDist / distLength;  // normalizing
      yDist = yDist / distLength;  // normalizing
      float speed1 = sqrt ( dot1.xSpeed * dot1.xSpeed + dot1.ySpeed * dot1.ySpeed);
      float speed2 = sqrt ( dot2.xSpeed * dot2.xSpeed + dot2.ySpeed * dot2.ySpeed);
     
      float angle = atan2(yDist, xDist);
      float angle1 = angle - atan2(dot1.ySpeed, dot1.xSpeed);
      float angle2 = angle - atan2(dot2.ySpeed, dot2.xSpeed);
       
      float cosine1 = cos(angle1) * speed1 ;
      float cosine2 = cos(angle2) * speed2;

      float xA1 = cosine1 * xDist ;  // goes to dot 2
      float yA1 = cosine1 * yDist ;  // idem
      float xB1 = dot1.xSpeed - xA1;// stays at dot1
      float yB1 = dot1.ySpeed - yA1; //idem
      
      float xA2 = cosine2 * xDist ;  // goes to dot 1
      float yA2 = cosine2 * yDist ;  // idem
      float xB2 = dot2.xSpeed - xA2;  // stays at dot2
      float yB2 = dot2.ySpeed - yA2;  //idem
       
      // visualizing the vectors for debugging
      // stroke(200);
      //printVector(dot1.xPos, dot1.yPos, dot1.xSpeed, dot1.ySpeed);
      //printVector(dot1.xPos, dot1.yPos, xA1, yA1);
      //printVector(dot1.xPos, dot1.yPos, xB1, yB1);
      
      //printVector(dot2.xPos, dot2.yPos, dot2.xSpeed, dot2.ySpeed);
      //printVector(dot2.xPos, dot2.yPos, xA2, yA2);
      //printVector(dot2.xPos, dot2.yPos, xB2, yB2);
           
      dot1.setSpeed(xB1+xA2, yB1+yA2);  
      dot2.setSpeed(xB2+xA1, yB2+yA1);  
      
      //stroke(0,0,100);
      //printVector(dot1.xPos, dot1.yPos, dot1.xSpeed, dot1.ySpeed);
      //printVector(dot2.xPos, dot2.yPos, dot2.xSpeed, dot2.ySpeed);     
    }
  }
 
  // printVector method used for debugging only
  void printVector(float x, float y, float dx, float dy){
    line(x,y,x+ 20* dx, y+ 20 *dy);
    circle(x+ 20 *dx, y+20 *dy,2);
  }
  
  void  mousePressedEvent() {
     // a new dot is only created here!
    if ( generated < MAX_CONFETTI) {
      Dot newCandidate = new Dot();
      // I do not want to create overlapping dots, does not look nice
      boolean addThisDot = true;
      for (int i = 0; i<generated; i++) {
        if (dist(dot[i].xPos, dot[i].yPos, newCandidate.xPos, newCandidate.yPos) < (dot[i].radius + newCandidate.radius)) {
          addThisDot = false;
        };
      };
      if (addThisDot) {
        dot[generated] = newCandidate;
        generated++;
      }
    };
  }
}
