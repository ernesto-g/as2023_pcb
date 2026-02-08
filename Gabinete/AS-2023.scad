$fn=50;

// ******************** Bajo nivel ******************************************************
module encastreMacho(p1,l,h)
{
    
    a=[[0,0],[p1,0],[p1,p1],[2*p1,0],[2*p1,-1*l], [p1,-1*l -p1], [p1,-1*l], [0,-1*l]   ];
    linear_extrude(height = h, center = false)
    translate([0.0,l+p1,0]) 
    polygon(a);
}
module encastreMachoParaHembra(p1,p2,l,h)
{
    
    a=[ [0,0],[p2,0],[p2,p1], [p1,p1]  ,[2*p1,0],[2*p1,-1*l], [p1,-1*l -p1], 
        [p2,-1*l -p1] , [p2,-1*l], [0,-1*l]   ];
    linear_extrude(height = h, center = false)
    translate([0.0,l+p1,0]) 
    polygon(a);
}

module encastreHembra(p,l,h)
{
    margin = 1;
    sc = 1.05;
    difference()
    {
        translate([0,-(margin),0])
        cube([2*p + margin, l+2*p + 2*margin, h]);
                
        translate([0,0,-1])                
        encastreMachoParaHembra(p+0.15,p-0.3,l+0.25,h+2);
    }
}

module costadoExt()
{
     a=[[0,0],[0,10],[40.5,80], [73+7,75],     [73+7,00]];
     linear_extrude(height = 10, center = false)
     polygon(a);
            
}

module costadoInt()
{
     a=[[2,2],[2,10],[40.5,80-2], [73+7-2,75-2],     [73+7-2,2]];
     linear_extrude(height = 10, center = false)
     polygon(a);
    
}
//*****************************************************************************************


module placa()
{
    difference(){
        cube([132,55,1.7]); 
        
        translate([0+3,55-3,-5])
        cylinder(h=10,r=1.76);
        
        translate([0+3,3,-5])
        cylinder(h=10,r=1.76);

        translate([132-3,55-3,-5])
        cylinder(h=10,r=1.76);        

        translate([132-3,3,-5])
        cylinder(h=10,r=1.76);        
    }
}


module base()
{
    difference(){
        cube([132+7,73+7,10]);
        
        translate([3,2,2])
        cube([132+1,73+3,10]);
        
        // calados para conectores de arriba
        translate([3.5+ 22.77,75,7.5+2])
        #cube([7,10,3]);

        translate([3.5+ 37,75,7.5+2])
        #cube([7,10,3]);

        translate([3.5+ 81.28,75,7.5+2])
        #cube([7,10,3]);

        translate([3.5+ 104.17,75,7.5+2])
        #cube([7,10,3]);

        translate([3.5+ 116.38,75,7.5+2])
        cube([10,10,3]);
        
        translate([63.5,75,4])
        cube([10,10,6]);        
        //___________________________________
        
        translate([3.5+ 68.5,22.5 + 43,-5])
        cylinder(h=18,r=2.5/2);
        
    }
    
    // patas para apoyar la placa
    difference(){
        translate([6.5,55+3.5+19-3,0])
        cylinder(h=10-2,r=1.76+1.5);

        translate([6.5,55+3.5+19-3,2])
        cylinder(h=10-2,r=1.5);       
    }
    difference(){
        translate([132.5,55+3.5+19-3,0])
        cylinder(h=10-2,r=1.76+1.5);

        translate([132.5,55+3.5+19-3,2])
        cylinder(h=10-2,r=1.5);       
    }    
    difference(){
        translate([6.5,25.5,0])
        cylinder(h=10-2,r=1.76+1.5);

        translate([6.5,25.5,2])
        cylinder(h=10-2,r=1.5);       
    }    
    difference(){
        translate([132.5,25.5,0])
        cylinder(h=10-2,r=1.76+1.5);

        translate([132.5,25.5,2])
        cylinder(h=10-2,r=1.5);       
    }    
    
    
    // encastres de la izquierda
    rotate([0,0,180])
    translate([0,-25,5])
    encastreMacho(2.5,5,5);
    
    rotate([0,0,180])
    translate([0,-70,5])
    encastreMacho(2.5,5,5);    
    
    // encastres de la derecha
    rotate([0,0,0])
    translate([139,15,5])
    encastreMacho(2.5,5,5);
    
    rotate([0,0,0])
    translate([139,60,5])
    encastreMacho(2.5,5,5);        
}




module costadoDerecho()
{
    
    difference(){
        costadoExt();
        translate([0,0,-2])
        costadoInt();                
    }
    
    // encastres contra la base
    translate([14.8+10.5,10,0])
    rotate([90,-90,0])
    encastreHembra(2.5,5,8);
    
    translate([14.8+55.5,10,0])
    rotate([90,-90,0])
    encastreHembra(2.5,5,8);  

    // encastre techo
    translate([43,75,-0.5])
    rotate([0,0,-7.5])
    cube([9,2.58,10.1]);
  
    translate([67,72,-0.5])
    rotate([0,0,-7.5])
    cube([9,2.58,10.1]); 
    
    
    // para tornillo al frente (abajo)
    difference(){
        rotate([0,0,60])
        translate([30,-3.3-1,-7])
        cube([10,6.45,17]); 

        rotate([90,0,60])
        translate([35,-3,-10])    
        cylinder(r=1.5,h=20); // agujero para tornillo
    }
    
    
    // para tornillo al frente (arriba)
    difference(){    
        rotate([0,0,60])
        translate([76,-3.3-1,-7])
        cube([10,6.45,17]);     
        
        rotate([90,0,60])
        translate([81,-3,-10])    
        cylinder(r=1.5,h=20); // agujero para tornillo
        
    } 
 
     // topes para espalda
    difference(){
        translate([72,16,-7])
        cube([5.8,8,16]);
        
        translate([70,20,-3.5])
        rotate([90,0,90])
        cylinder(r=1.5,h=20); // agujero para tornillo
    }
    
    difference(){
        translate([72,61,-7])
        cube([5.8,8,16]);
        
        translate([70,65,-3.5])
        rotate([90,0,90])
        cylinder(r=1.5,h=20); // agujero para tornillo
    } 
    //______________________    
}

module costadoIzq()
{
   
    difference(){
        costadoExt();
        translate([0,0,+2])
        costadoInt();                
    }
    
    // encastres contra la base
    translate([14.8,10,10])
    rotate([90,90,0])
    encastreHembra(2.5,5,8);
    
    translate([14.8+45,10,10])
    rotate([90,90,0])
    encastreHembra(2.5,5,8);   
    
    // encastre techo
    translate([43,75,0])
    rotate([0,0,-7.5])
    cube([9,2.58,10.1]);
  
    translate([67,72,0])
    rotate([0,0,-7.5])
    cube([9,2.58,10.1]);    
   
    // para tornillo al frente (abajo)
    difference(){
        rotate([0,0,60])
        translate([30,-3.3-1,0])
        cube([10,6.45,17]); 

        rotate([90,0,60])
        translate([35,13,-10])    
        cylinder(r=1.5,h=20); // agujero para tornillo
    }
    
    // para tornillo al frente (arriba)
    difference(){    
        rotate([0,0,60])
        translate([76,-3.3-1,0])
        cube([10,6.45,17]);     
        
        rotate([90,0,60])
        translate([81,13,-10])    
        cylinder(r=1.5,h=20); // agujero para tornillo
        
    }
    
    // topes para espalda
    difference(){
        translate([72,16,1])
        cube([5.8,8,16]);
        
        translate([70,20,13.5])
        rotate([90,0,90])
        cylinder(r=1.5,h=20); // agujero para tornillo
    }
    
    difference(){
        translate([72,61,1])
        cube([5.8,8,16]);
        
        translate([70,65,13.5])
        rotate([90,0,90])
        cylinder(r=1.5,h=20); // agujero para tornillo
    } 
    //______________________   
    
}

module frente()
{
    difference(){
        cube([132+7,78,3]);

        // Fila 1
        for(i =[0:5]){
            translate([21.4*i + 16,65,-3])
            cylinder(h=10,r=7.4/2);
            //translate([21.4*i + 16,65,-3])
            //#cylinder(h=10,r=16/2); //sacar
            translate([21.4*i + 16 - 7.25,65,0.0])
            cylinder(h=1.75,r=3/2);
        };
        //________
    
        // Fila 2
        for(i =[0:5]){
            translate([21.4*i + 16,65-24,-3])
            cylinder(h=10,r=7.4/2);
            //translate([21.4*i + 16,65-24,-3])
            //#cylinder(h=10,r=16/2); //sacar
            translate([21.4*i + 16 - 7.25,65-24,0])
            cylinder(h=1.75,r=3/2);
        };
        //_________
        
        // Fila 3
        for(i =[0:2]){
            translate([21.4*i + 16,65-24-24,-3])
            cylinder(h=10,r=7.4/2);
            //translate([21.4*i + 16,65-24-24,-3])
            //#cylinder(h=10,r=16/2); //sacar
            translate([21.4*i + 16 - 7.25,65-24-24,0])
            cylinder(h=1.75,r=3/2);
        };
        
        translate([21.4*5 + 16,65-24-24,-3]) // encoder
        cylinder(h=10,r=7.4/2);
        
        translate([21.4*5 + 16 - 7.25 +1.5,65-24-24,0])
        cylinder(h=1.75,r=3/2); // encoder
        //_________
        
        // Hueco display
        translate([21.4*3 + 16-2.5 +1,65-55,-3])
        cube([26.5-2,14.5,10]);
        
        translate([21.4*3 + 16-2.5 -2,65-55-8.8,0])
        cube([26.5 + 4,28.3,2]);
        
        // agujeros para fijar display
        translate([21.4*3 + 16-2.5 + 2,1.2+2,-5])
        cylinder(h=10,r=2.2/2);
        
        translate([21.4*3 + 16-2.5 + 2,29.5-2,-5])
        cylinder(h=10,r=2.2/2);
        
        translate([21.4*3 + 16-2.5 + 26.5-2,1.2+2,-5])
        cylinder(h=10,r=2.2/2);
        
        translate([21.4*3 + 16-2.5 + 26.5-2,29.5-2,-5])
        cylinder(h=10,r=2.2/2);        
        //______________
        
        // agujeros fijacion frente
        translate([3,24.7,-1])
        cylinder(h=10,r=1.5);        
        
        translate([3,70.7,-1])
        cylinder(h=10,r=1.5);     
     
        translate([136,24.7,-1])
        cylinder(h=10,r=1.5); 
        
        translate([136,70.7,-1])
        cylinder(h=10,r=1.5);         
        //______________

        // textos de perillas
        translate([12.5,52,2.6])    
        #linear_extrude(1)
        text("VOL",size=3);  

        translate([29.5,52,2.6])    
        #linear_extrude(1)
        text("CUTOFF",size=3);  

        translate([55,52,2.6])    
        #linear_extrude(1)
        text("RES",size=3);  

        translate([73,52,2.6])    
        #linear_extrude(1)
        text("EG AMT",size=3);  

        translate([93.5,52,2.6])    
        #linear_extrude(1)
        text("LFO VCF",size=3);  
        
        translate([114,52,2.6])    
        #linear_extrude(1)
        text("LFO RATE",size=3);  
        //____________________
 
        // textos linea 2
        translate([114.5,27,2.6])    
        #linear_extrude(1)
        text("DETUNE",size=3);  
        
        translate([9.5,27,2.6])    
        #linear_extrude(1)
        text("NOISE",size=3);          
        //____________________       
 
        // textos linea 3
        translate([12.5,4,2.6])    
        #linear_extrude(1)
        text("ATT",size=3); 

        translate([29,4,2.6])    
        #linear_extrude(1)
        text("DEC/REL",size=3); 
 
        translate([55,4,2.6])    
        #linear_extrude(1)
        text("SUS",size=3);  
        //____________________
        
        // calado led de PK
        translate([26.5,50,-1])
        cylinder(h=10,r=1.6);
        //____________________
        
        // iconos vcos
        translate([35,27,2.6])
        #linear_extrude(1)            
        import("saw.svg"); 
        
        translate([88,30,2.6])
        #linear_extrude(1)            
        import("square.svg");     
    
        translate([55.5,27,2.6])
        #linear_extrude(1)            
        import("triangle.svg");  
        //____________________
        
        
        // borrar
        /*
        #cube([74,100,10]);
        
        translate([108,0,0])
        #cube([75,100,10]);
        
        translate([70,32,0])
        #cube([75,100,10]);
        */
        //____________________
        
        
      
        
    } 
  
   
    
    
}

module techo(demas)
{   
    difference(){
        cube([132+7,40,2]);
        
        translate([18,19,1])
        cylinder(r=13.9,h=5) ;
        
        //translate([5,5.7,1])
        //logoTortoise();
        
        //translate([14,14.7,-4])
        //#cube([8,8,7]);
        
        translate([17.9,18.545,-6])
        cylinder(r=9/2,h=7);
        translate([17.1,13.1,-8])
        cube([1,1.5,9]);


        translate([37,13,1])
        scale(1.75)
        linear_extrude(2)            
        import("logo_asbass.svg"); 
        
    }
    
    translate([18,19,1])
    cylinder(r=13.9,h=0.2) ;    
    
    // trabitas contra las paredes laterales
    translate([-2-demas,5 - demas/2,0])
    cube([3,5+demas,1+demas]);
  
    translate([-2-demas,30 - demas/2,0])
    cube([3,5+demas,1+demas]);    
    
    translate([132+7,5 - demas/2,0])
    cube([2+demas,5+demas,1+demas]);
  
    translate([132+7,30 - demas/2,0])
    cube([2+demas,5+demas,1+demas]);        
    //______________________________________
    
    
    // tope para tornillo contra espalda
    rotate([4,0,0])
    translate([139/2-3.5,31.5,-9])
    difference(){
        cube([7,7,7]);
        
        translate([3.5,14,3.5])
        rotate([90,0,0])
        cylinder(h=15,r=1.5); 
    }
    //____________________________________
}

module espalda()
{
    difference(){
        cube([132+7,2,62.8]);
        
        // agujero tornillo abajo derecha
        translate([1.5+2,5,10])
        rotate([90,0,0])
        cylinder(h=10,r=1.5);
        
        // agujero tornillo arriba derecha
        translate([1.5+2,5,55])
        rotate([90,0,0])
        cylinder(h=10,r=1.5);        
        
        // agujero tornillo abajo izq
        translate([1.5+136-2,5,10])
        rotate([90,0,0])
        cylinder(h=10,r=1.5);
        
        // agujero tornillo arriba izq
        translate([1.5+136-2,5,55])
        rotate([90,0,0])
        cylinder(h=10,r=1.5);   
        
        // agujero centro arriba
        translate([139/2,5,60])
        rotate([90,0,0])
        cylinder(h=10,r=1.5);          

        // calado dc jack
        translate([120,-5,0])
        cube([10,10,12]);
        
        // calado midi in 
        translate([111.2,5,3.45])
        rotate([90,0,0])
        cylinder(h=10,r=7.5/2);
        
        // calado sync in 
        translate([88.3,5,3.45])
        rotate([90,0,0])
        cylinder(h=10,r=7.5/2);        
        
        // calado sync out
        translate([44.1,5,3.45])
        rotate([90,0,0])
        cylinder(h=10,r=7.5/2);        
        
        // calado audio input
        translate([29.75,5,3.45])
        rotate([90,0,0])
        cylinder(h=10,r=7.5/2);        
        
        // calado audio out
        translate([125.5,5,32])
        rotate([90,0,0])
        cylinder(h=10,r=9.1/2);    
 
        // calado logo tortoise
        /*
        translate([175/2,-1,18]) 
        rotate([90,0,180])
        scale(2)
        linear_extrude(5)            
        import("logo_tortoise_26mm.svg");    
        */
        
        for( i = [0 : 12]){
            translate([i*6+15,-5,20])
            cube([3,10,35]);
        }
        //__________
        
        
        translate([115.5,1.5,10])
        rotate([90,0,180])
        linear_extrude(1)
        text("MIDI",size=3);
     
        translate([90.5,1.5,10])
        rotate([90,0,180])
        linear_extrude(1)
        text("IN",size=3);  
        
        translate([85.5,1.5,10])
        rotate([90,0,180])
        linear_extrude(1)
        text("---------SYNC---------",size=3);     
      
        translate([48.5,1.5,10])
        rotate([90,0,180])
        linear_extrude(1)
        text("OUT",size=3);  

        translate([38,1.5,10])
        rotate([90,0,180])
        linear_extrude(1)
        text("AUDIO IN",size=3);          
        
    }
    
    translate([130,1.5,13])
    rotate([90,0,180])
    linear_extrude(1)
    text("12V",size=4);
    
    translate([131,1.5,40])
    rotate([90,0,180])
    linear_extrude(1)
    text("OUT",size=4);

  
    
}

module clavos_display()
{
    difference(){

        union() {
            cylinder(r=3/2,h=1); // base    
            cylinder(r=1.9/2,h=8); // cuerpo
        };
                
        translate([0,5,7])
        rotate([90,0,0])
        cylinder(r=1/2,h=8); // cuerpo             
    }        
}

module logoTortoise()
{
    difference(){ 
        
        union(){ 
            scale(1.2)
            linear_extrude(1.2)            
            import("logo_tortoise_26mm.svg"); 
            
            translate([9+0.1,9+0.1,-7])
            difference(){

                union(){
                    //#cube([7.8,7.8,7]);
                
                    translate([3.8,3.5,-2])
                    cylinder(r=9/2,h=9);
                    
                    translate([3,-2.0,-1])
                    cube([1,1.5,9]);
                }
                
                translate([3.8,3.5,-3])
                cylinder(r=5.2/2,h=10);                
            }
        }

        translate([8.8,10.3,1.2-1])
        scale(1.0)
        linear_extrude(2)            
        import("logo_tortoise_senoidal_26mm.svg"); 

    }    

}


color("#888")
base();


/*
color("#0000FF")
translate([3.5,3.5+19,8])
placa();
*/

/*
difference(){

    color("#888")
    translate([-10,0,0])
    rotate([90,0,90])
    costadoIzq();

    translate([0,40,78])
    rotate([-7.5,0,0])
    techo(0.3);
}



difference(){
    color("#888")
    translate([132+7,0,0])
    rotate([90,0,90])
    costadoDerecho();

    translate([0,40,78])
    rotate([-7.5,0,0])
    techo(0.3);
}
*/

/*
color("#405f80")
translate([0,3.3,10])
rotate([60,0,0])
frente();
*/


/*
for(i =[0:3]){
    translate([i*10,0,0])
    clavos_display();
}
*/

/*
translate([0,40,78])
rotate([-7.5,0,0])
techo(0.0);
*/


color("#888")
translate([0,78,10])
espalda();


/*
translate([5,46,78])
rotate([-7.5,0,0])
logoTortoise();
*/






// *****************************************************************
// ******************** Pruebas ************************************
/*
translate([0,0.3,0])
#encastreMacho(2.5,5,10);
encastreHembra(2.5,5,8);
*/

