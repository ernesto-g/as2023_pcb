$fn=50;



module exterior(){
    cylinder(r1=17/2,r2=16/2,h=11+1.5);
    translate([0,0,-1.6])
    cylinder(r1=20/2,r2=17/2,h=1.6);
    translate([0,0,-4.1])
    cylinder(r=20/2,h=2.5);
    
    
    difference(){
        translate([0,0,11+1.5])
        cylinder(r=16/2,h=1.1);
        
        translate([0,0,11+1.5])
        cylinder(r=(13.5+0.3)/2,h=1.1);
        
    }
}

module tapa(w,demas,demasRadio){
    color("#FFF")
    translate([0,0,11+1.5])
    cylinder(r=13.5/2 + demasRadio,h=1.1);

    color("#FFF")
    translate([-w/2,-8.7,0])
    cube([w,2.05+demas,11+1.5+1.1]);
    
}


module cuerpo(){
    color("#888")
    difference(){
        exterior();
        
        translate([0,0,-4.1])
        cylinder(r=12.3/2,h=3.5);
        
        translate([0,0,-4.1])
        cylinder(r=7/2,h=5.9);
        
        translate([0,0,-4.1])
        cylinder(r=6/2,h=16+1);  
      
        translate([0,0,0.9])
        tapa(2.7,0.25,0.3);  
    }
}

//________________________________________________________




//cuerpo();


difference(){
    tapa(2.5,0,0.0);
    
    translate([-5,-10,-10+1.1]) //resto 1.1 de abajo
    cube([10,10,10]);
}