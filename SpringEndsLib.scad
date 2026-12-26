// ***********************************
// Project: 3D Printed Rocket
// Filename: SpringEndsLib.scad
// by David M. Flynn
// Created: 11/24/2023 
// Revision: 1.0.17  11/17/2026
// Units: mm
// ***********************************
//  ***** Notes *****
// This is a collection of spring ends used for non-pyro deployment.
//
//  ***** History *****
function SpringEndsLibRev()="SpringEndsLib Rev. 1.0.17";
echo(SpringEndsLibRev());
// 1.0.17 11/17/2026  Added SE_MidSpringSlider();
// 1.0.16  8/21/2025  Added SE_R38SpingTop, SE_R38SpringBottom, SE_R38SlidingSmallSpringMiddle
// 1.0.15  11/1/2024  Added SE_SpringEndTypeA2()
// 1.0.14  9/18/2024  Refinement of SE_SpringEndTypeA() for 65mm rockets
// 1.0.13  9/9/2024   Changed SE_SpringEndTop() to work with 65mm tube
// 1.0.12  8/31/2024  Added SE_SpringEndTypeC()
// 1.0.11  8/3/2024   Changes to SE_SpringEndTypeB()
// 1.0.10  8/2/2024   Added param UseSmallSpring to SE_SlidingSpringMiddle when false CS11890 is used
// 1.0.9  5/7/2024    Moved here from "STB_", SE_SpringEnd, SE_SpringGuide, SE_SpringMiddle, SE_SpringCupTOMT, SE_SpringSeat
// 1.0.8  4/30/2024   Added Spring_OD parameter to SE_SpringEndTypeA()
// 1.0.7  4/21/2024   Removed MotorCoupler_OD param from SE_SpringEndTypeA
// 1.0.6  3/31/2024   Added SE_SpringTop()
// 1.0.5  3/28/2024   Added SE_SlidingBigSpringMiddle()
// 1.0.4  1/28/2024	  Added parameter Al_Tube_Z to SE_EBaySpringStop
// 1.0.3  12/30/2023  Added params to SE_SlidingSpringMiddle()
// 1.0.2  12/24/2023  Added SE_SpringEndTop,SE_SpringEndBottom from Rocket75C
// 1.0.1  12/13/2023  added SE_SlidingSpringMiddle,SE_SpringSpacer
// 1.0.0  11/24/2023  Moved parts here from varius rockets
//
// ***********************************
//  ***** for STL output *****
//
// SE_R38SpingTop();
// SE_R38SpringBottom(OD=ULine38Coupler_OD);
// SE_R38SlidingSmallSpringMiddle(OD=ULine38Coupler_OD);
//
// SE_SpringSeat(Body_OD=BT54Coupler_ID, Base_H=14);
// SE_SpringEnd(OD=BT75Coupler_OD, CouplerTube_ID=BT75Coupler_ID, SleeveLen=0, nSprings=1, nRopeHoles=6, CenterHole_d=SE_Spring_CS4323_ID());
// SE_SpringGuide(OD=BT54Coupler_OD);
// SE_SpringMiddle(OD=BT54Coupler_OD);
// rotate([180,0,0]) SE_SpringCupTOMT(OD=BT98Coupler_OD, nRopeHoles=6);
//
// SE_EBaySpringStop(OD=BT54Body_ID, Al_Tube_Z=20);
//
// SE_SpringEndTypeA(Coupler_OD=BT75Coupler_OD, Coupler_ID=BT75Coupler_ID, nRopes=3, Spring_OD=Spring_CS4323_OD);
//		An end for Spring_CS4323.
// 		Requires a short piece of coupler tube.
//
// SE_SpringEndTypeA2(Coupler_OD=BT75Coupler_OD, Coupler_ID=BT75Coupler_ID, nRopes=6, Spring_OD=SE_Spring_CS11890_OD());
//      Ropes are inside spring
//		Requires a short piece of coupler tube.
//
// SE_MidSpringSlider(OD=ULineH75Body_ID-0.6, Coupler_ID=BT75Coupler_ID, BigSpring_OD=SE_Spring_CS11890_OD(), BigSpring_ID=SE_Spring_CS11890_ID(), SmallSpring_OD=SE_Spring_CS4323_OD(), SmallSping_ID=SE_Spring_CS4323_ID(), nRopes=6); 
// A slider that goes between an 11890 and a 4323
//
// SE_SpringEndTypeB(Coupler_OD=BT75Coupler_OD, MotorCoupler_OD=BT54Coupler_OD, nRopes=3, UseSmallSpring=true);
// SE_SpringEndTypeC(Coupler_OD=BT137Coupler_OD, Coupler_ID=BT137Coupler_ID, Len=25, nRopes=6, UseSmallSpring=false, HasVentHoles=false);
//
// SE_SlidingBigSpringMiddle(OD=BT137Coupler_OD, SliderLen=50, Extension=0)
// SE_SlidingSpringMiddle(OD=BT98Coupler_OD, nRopes=6, SliderLen=40, SpLen=40, SpringStop_Z=20, UseSmallSpring=true);
// SE_SlidingSpringMiddle(OD=BT98Coupler_OD, nRopes=6, SliderLen=40, SpLen=40, SpringStop_Z=20, UseSmallSpring=true);
// SE_SlidingSpringMiddle(OD=BT75Coupler_OD, nRopes=3, UseSmallSpring=true);
//
// SE_SpringSpacer(OD=BT75Coupler_OD, Tube_ID=BT75Coupler_ID, Len=70);
//
// SE_SpringTop(OD=BT98Coupler_OD, Piston_Len=50, nRopes=6);
// SE_SpringEndTop(OD=BT75Coupler_OD, Tube_ID=BT75Coupler_OD-2.4, nRopeHoles=3, CutOutCenter=false);
// SE_SpringEndBottom(OD=BT75Coupler_OD, Tube_ID=BT75Coupler_OD-2.4, Len=30, nRopeHoles=5, CutOutCenter=false);
// SE_SpringEndBottom(OD=BT75Coupler_OD, Tube_ID=BT75Coupler_OD-2.4, Len=30, nRopeHoles=5, CutOutCenter=true);
//
// CR + Spring holder
// SE_MtrTubeSpringEnd(Body_ID=ULine75Body_ID, MtrTubeOD=ULine38Body_OD, Spring_OD=SE_Spring_CS11890_OD());
//
// ***********************************
//  ***** Routines *****
//
// A spring for 38mm rockets
function SE_Spring3670_OD()=29.7;
function SE_Spring3670_ID()=27.2;
function SE_Spring3670_FL()=104;
function SE_Spring3670_CBL()=13;
//
function SE_Spring_CS4009_OD()=Spring_CS4009_OD;
function SE_Spring_CS4009_ID()=Spring_CS4009_ID;
function SE_Spring_CS4323_OD()=Spring_CS4323_OD;
function SE_Spring_CS4323_ID()=Spring_CS4323_ID;
function SE_Spring_CS4323_CBL()=Spring_CS4323_CBL;
function SE_Spring_CS4323_FL()=Spring_CS4323_FL;
function SE_Spring_CS11890_OD()=Spring_CS11890_OD;
function SE_Spring_CS11890_ID()=Spring_CS11890_ID;
function SE_Spring_CS11890_CL()=Spring_CS11890_CL;
//
// ***********************************
//  ***** for Viewing *****
//
//
// ***********************************
include<TubesLib.scad>

// Also included
//include<CommonStuffSAEmm.scad>

Overlap=0.05;
IDXtra=0.2;
$fn=$preview? 24:90;

// Bigger Spring
Spring_CS11890_OD=70.5;
Spring_CS11890_ID=64.7;
Spring_CS11890_FL=225;
Spring_CS11890_CL=33;

// Big Spring
Spring_CS4009_OD=2.328*25.4;
Spring_CS4009_ID=2.094*25.4;
Spring_CS4009_FL=18.5*25.4;
Spring_CS4009_CL=1.64*25.4;
// Small Spring
Spring_CS4323_OD=44.30;
Spring_CS4323_ID=40.50;
Spring_CS4323_CBL=22; // coil bound length
Spring_CS4323_FL=200; // free length

module SE_R38SpingTop(){
	nSpokes=4;
	Spring_OD=SE_Spring3670_OD();
	Spring_ID=SE_Spring3670_ID();
	
	Len=1.5+2.5;
	AlTube_ID=6.8;
	
	difference(){
		union(){
			cylinder(d=Spring_OD, h=1.5);
			cylinder(d=Spring_ID, h=Len);
		} // union
		
		translate([0,0,-Overlap]) cylinder(d=Spring_ID-3.6, h=Len+Overlap*2);
	} // difference
	
	// Threaded rod
	difference(){
		union(){
			cylinder(d=10,h=Len);
			cylinder(d=AlTube_ID,h=Len+2);
			
			for (j=[0:nSpokes-1]) rotate([0,0,360/nSpokes*j+180/nSpokes]) hull(){
				cylinder(d=2.2, h=Len);
				translate([0,Spring_ID/2-1.1,0]) cylinder(d=2.2, h=Len);
			} // hull
		} // union
		
		translate([0,0,Len+2]) Bolt10Hole();
	} // difference
} // SpingTop

// SE_R38SpingTop();

module SE_R38SpringBottom(OD=ULine38Coupler_OD){
	Spring_ID=SE_Spring3670_ID();
	
	difference(){
		union(){
			cylinder(d=OD, h=1.5);
			cylinder(d=Spring_ID, h=1.5+2.5);
		} // union
		
		translate([0,0,-Overlap]) cylinder(d=Spring_ID-3.6, h=6);
	} // difference
} // SpringBottom

// SpringBottom();

module SE_R38SlidingSmallSpringMiddle(OD=ULine38Coupler_OD, Len=30, nRopes=0){
	Wall_t=1.2;
	Base_t=2.4;
	Rope_d=3;
	
	Spring_OD=SE_Spring3670_OD();
	Spring_ID=SE_Spring3670_ID();
	SpringHole_H=SE_Spring3670_CBL();
	
	difference(){
		cylinder(d=OD, h=Len);
		
		if (OD>40) difference(){
			translate([0,0,Base_t]) cylinder(d=OD-Wall_t*2, h=Len-Base_t+Overlap*2);
			
			translate([0,0,Base_t-Overlap]) cylinder(d=Spring_OD+1+Wall_t*2, h=Len-Base_t+Overlap*4);
		} // difference
		
		// center hole
		translate([0,0,-Overlap]) cylinder(d=Spring_ID, h=Len+Overlap*2);
		
		// bottom spring hole
		translate([0,0,-Overlap]) cylinder(d=Spring_OD, h=Len/2-1+Overlap);
		translate([0,0,-Overlap]) cylinder(d1=Spring_OD+1, d2=Spring_OD, h=Len/2-3.5);
		
		// top spring hole
		translate([0,0,Len/2+1]) cylinder(d=Spring_OD, h=Len/2-1+Overlap);
		translate([0,0,Len/2+3.5]) cylinder(d2=Spring_OD+1, d1=Spring_OD, h=Len/2-3.5+Overlap);
		
		// Rope holes
		if (nRopes>0) for (j=[0:nRopes-1]) rotate([0,0,360/nRopes*j]) 
			translate([0,OD/2-Wall_t-Rope_d/2-1,-Overlap]) cylinder(d=Rope_d, h=Base_t+Overlap*2);
		
	} // difference
} // SE_R38SlidingSmallSpringMiddle

// SE_R38SlidingSmallSpringMiddle(OD=LOC54Coupler_OD, Len=25, nRopes=3);
// SE_R38SlidingSmallSpringMiddle(OD=LOC54Coupler_OD, Len=30);

module SE_SpringSeat(Body_OD=BT54Coupler_ID, Base_H=14){
	ST_DSpring_CBL=Spring_CS4323_CBL;
	ST_DSpring_ID=Spring_CS4323_ID;
	
	echo("Spring Seat = ",Base_H+ST_DSpring_CBL);
	
	difference(){
		union(){
			translate([0,0,-Overlap]) cylinder(d=ST_DSpring_ID, h=ST_DSpring_CBL);
			translate([0,0,-Base_H]) cylinder(d=Body_OD, h=Base_H);
		} // union
		
		translate([0,0,-Base_H-Overlap]) cylinder(d=ST_DSpring_ID-4.4, h=Base_H+ST_DSpring_CBL+Overlap*2);
	} // difference
} // SE_SpringSeat

//SE_SpringSeat();

module SE_MtrTubeSpringEnd(Body_ID=ULine75Body_ID, MtrTubeOD=ULine38Body_OD, Spring_OD=SE_Spring_CS11890_OD()){
	Depth=20;
	CR_t=5;
	
	nRopes=6;
	Rope_d=4;
	
	MtrTubeHole_d=MtrTubeOD+IDXtra*2;
	
	difference(){
		union(){
			// Motor tube sleeve
			translate([0,0,-Depth+2]) Tube(OD=MtrTubeHole_d+2.4, ID=MtrTubeHole_d, Len=Depth, myfn=$preview? 90:360);
		
			CenteringRing(OD=Body_ID, ID=MtrTubeHole_d, Thickness=CR_t, nHoles=0, Offset=0, myfn=$preview? 90:360);
			
			// Spring well
			translate([0,0,-Depth+2]) 
				CenteringRing(OD=Body_ID-IDXtra, ID=Spring_OD-14, Thickness=Depth-2+Overlap, nHoles=0, Offset=0, myfn=$preview? 90:360);
		} // union
		
		difference(){
			union(){
				translate([0,0,-Depth+CR_t]) cylinder(d=Spring_OD, h=5, $fn=$preview? 90:360);
				translate([0,0,-Depth+CR_t+5-Overlap]) cylinder(d1=Spring_OD, d2=Spring_OD+2, h=Depth, $fn=$preview? 90:360);
				
			} // union
			
			translate([0,0,-Depth+CR_t-Overlap]) cylinder(d=Spring_OD-10, h=Depth+Overlap*2, $fn=$preview? 90:360);
			
		} // difference
	
		for (j=[0:nRopes-1]) rotate([0,0,360/nRopes*j]) translate([0,MtrTubeOD/2+Rope_d/2+2,-Overlap])
			cylinder(d=Rope_d, h=CR_t+Overlap*2);
			
		if ($preview) translate([0,0,-50]) cube([100,100,100]);
	} // difference
} // SE_MtrTubeSpringEnd

//SE_MtrTubeSpringEnd(Body_ID=ULine75Body_ID, MtrTubeOD=ULine38Body_OD, Spring_OD=SE_Spring_CS11890_OD());

module SE_SpringEnd(OD=BT75Coupler_OD, CouplerTube_ID=BT75Coupler_ID, SleeveLen=0, 
		nSprings=1, nRopeHoles=6, CenterHole_d=SE_Spring_CS4323_ID()){

	ST_DSpring_OD=Spring_CS4323_OD;
	ST_DSpring_ID=Spring_CS4323_ID;
	
	Rope_d=4;
	
	Slider_h=16;
	
	Spring_Y=(nSprings>1)? STB_SpringOffset(N=nSprings, D=PML54Body_OD):0;
	Lashing_Y=(nSprings>1)? 4:10;
	
	difference(){
		cylinder(d=OD, h=Slider_h, $fn=$preview? 90:360);
		
		// Slider tube glues here
		if (SleeveLen==0)
			translate([0,0,5]) Tube(OD=OD+1, ID=CouplerTube_ID-IDXtra, Len=20, myfn=$preview? 90:360);
		
		// Tube face
		translate([0,0,6]) cylinder(d1=ST_DSpring_ID, d2=OD-4.4+Overlap, h=10+Overlap);
		
		// Spring holes
		for (j=[0:nSprings-1]) rotate([0,0,360/nSprings*j]) translate([0,Spring_Y,0]){
			translate([0,0,-Overlap]) cylinder(d=CenterHole_d, h=Slider_h+Overlap*2);
			translate([0,0,-Overlap]) cylinder(d=ST_DSpring_OD, h=3);
			}
		
		if (nRopeHoles>1)
		for (j=[0:nRopeHoles-1]) rotate([0,0,360/nRopeHoles*j+30])
			translate([0,Spring_Y+ST_DSpring_OD/2+Lashing_Y,-Overlap])
				cylinder(d=Rope_d, h=Slider_h+Overlap*2);
	} // difference
	
	if (SleeveLen>0)
		Tube(OD=OD, ID=CouplerTube_ID-IDXtra-Overlap, Len=SleeveLen, myfn=$preview? 90:360);
} // SE_SpringEnd

//SE_SpringEnd();
//SE_SpringEnd(OD=BT75Coupler_OD, CouplerTube_ID=BT75Coupler_ID, SleeveLen=0, nSprings=1, nRopeHoles=6, CenterHole_d=SE_Spring_CS11890_OD());


module SE_SpringGuide(OD=BT54Coupler_OD){
	// Sits on top of Aerotech 54mm motor w/ plugged threaded forward closure and eye bolt
	ST_DSpring_ID=Spring_CS4323_ID;
	ST_DSpring_CBL=Spring_CS4323_CBL;
	
	Tail_Len=22;
	MotorTopDepth=Tail_Len-7;
	
	difference(){
		union(){
			cylinder(d=ST_DSpring_ID-1, h=ST_DSpring_CBL-6); // -6 to mate with ST_SpringMiddle
			translate([0,0,-Tail_Len+Overlap]) cylinder(d=OD, h=Tail_Len);
		} // union
		
		translate([0,0,-Tail_Len]) cylinder(d=39, h=MotorTopDepth);
		translate([0,0,-Tail_Len]) cylinder(d=35, h=Tail_Len+ST_DSpring_CBL+Overlap*2);
	} // difference
} // SE_SpringGuide

// SE_SpringGuide();

module SE_SpringMiddle(OD=BT54Coupler_OD, Wall_t=2.2){
	ST_DSpring_ID=Spring_CS4323_ID;
	ST_DSpring_CBL=Spring_CS4323_CBL;
	
	difference(){
		translate([0,0,-ST_DSpring_CBL-2]) cylinder(d=OD, h=ST_DSpring_CBL*2+4);
		
		// center hole
		translate([0,0,-ST_DSpring_CBL-2-Overlap]) cylinder(d=OD-Wall_t*2, h=ST_DSpring_CBL*2+4+Overlap*2);
	} // difference
	
	difference(){
		union(){
			translate([0,0,-6]) cylinder(d=ST_DSpring_ID-1, h=ST_DSpring_CBL+6);
			translate([0,0,-2]) cylinder(d=OD, h=2);
		} // union
		
		// center hole
		translate([0,0,-ST_DSpring_CBL-Overlap]) cylinder(d=35, h=ST_DSpring_CBL*2+Overlap*2);
		
	} // difference
} // SE_SpringMiddle

// SE_SpringMiddle(OD=BT54Coupler_OD, Wall_t=2.2);

module SE_SpringCupTOMT(OD=BT98Coupler_OD, nRopeHoles=6){
   // Top Of Motor Tube Spring Holder
	Slider_h=6;
	ST_DSpring_OD=Spring_CS4323_OD;
	ST_DSpring_ID=Spring_CS4323_ID;
	ST_DSpring_CBL=Spring_CS4323_CBL;
	
	difference(){
		union(){
			cylinder(d=OD, h=Slider_h);
			translate([0,0,-ST_DSpring_CBL+3]) 
				Tube(OD=ST_DSpring_OD+1+4.4, ID=ST_DSpring_OD+1, Len=20, myfn=$preview? 36:360);
		} // union
		
		//translate([0,0,5]) Tube(OD=OD, ID=CouplerTube_ID-IDXtra, Len=20, myfn=$preview? 36:360);
		
		if (nRopeHoles>0)
			for (j=[0:nRopeHoles-1]) rotate([0,0,360/nRopeHoles*j])
				translate([0,ST_DSpring_OD/2+10,-Overlap]) cylinder(d=5, h=Slider_h+Overlap*2);
		
		//translate([0,0,6]) cylinder(d1=ST_DSpring_ID, d2=OD-4.4+Overlap, h=10+Overlap);
		translate([0,0,-Overlap]) cylinder(d=ST_DSpring_ID, h=Slider_h+Overlap*2);
		translate([0,0,-Overlap]) cylinder(d=ST_DSpring_OD, h=3);
	} // difference
} // SE_SpringCupTOMT

// SE_SpringCupTOMT();

module SE_SpringTop(OD=BT98Coupler_OD, Piston_Len=50, nRopes=6){
	ST_DSpring_OD=Spring_CS4323_OD;

	translate([0,0,-10]) Tube(OD=OD, ID=OD-4.4, Len=Piston_Len, myfn=$preview? 90:360);
	
	difference(){
		union(){
			cylinder(d=ST_DSpring_OD+10, h=10+Overlap);
			translate([0,0,10]) cylinder(d=OD, h=5+Overlap);
		} // union
		
		translate([0,0,-Overlap]) cylinder(d1= ST_DSpring_OD+5, d2=ST_DSpring_OD, h=10);
		cylinder(d= ST_DSpring_OD, h=13);
		cylinder(d= ST_DSpring_OD-6, h=20);
		for (j=[0:nRopes-1]) rotate([0,0,360/nRopes*j]) translate([0,OD/2-7,-Overlap])
			cylinder(d=4,h=Piston_Len+Overlap*2);
	} // difference
} // SE_SpringTop

// SE_SpringTop();

module SE_BigSpringReceiver(OD=BT137Coupler_ID, Len=75, Spring_Z=10){
	Wall_t=4;
	Base_t=4;
	nRopes=6;
	Rope_d=4;
	RopeInset=5;
	Sping_OD=Spring_CS11890_OD;
	Sping_ID=Spring_CS11890_ID;
	
	difference(){
		union(){
			cylinder(d=Sping_OD+Wall_t*2, h=Len);
			cylinder(d=OD, h=Base_t);
		} // union
		
		// Rope holes
		for (j=[0:nRopes-1]) rotate([0,0,360/nRopes*j])
			translate([0,OD/2-RopeInset,-Overlap]) cylinder(d=Rope_d, h=Base_t+Overlap*2);
			
		//Pass Thru
		translate([0,0,-Overlap]) cylinder(d=Sping_ID-1, h=Len+Overlap*2);
		
		translate([0,0,Spring_Z]) cylinder(d=Sping_OD, h=10);
		translate([0,0,Spring_Z+4-Overlap]) cylinder(d=Sping_OD+1, h=Len);
		translate([0,0,Len-10]) cylinder(d1=Sping_OD+1, d2=Sping_OD+4, h=10+Overlap);
	} // difference
} // SE_BigSpringReceiver

// SE_BigSpringReceiver(OD=BT137Coupler_ID, Len=40, Spring_Z=20);
// SE_BigSpringReceiver(OD=BT75Coupler_ID, Len=40, Spring_Z=20);

module SE_EBaySpringStop(OD=BT54Body_ID, Al_Tube_Z=20){
	Al_Tube_d=12.7;
	Len=40;
	Spring_OD=SE_Spring_CS4323_OD();
	
	difference(){
		union(){
			Tube(OD=OD, ID=SE_Spring_CS4323_ID(), Len=Len, myfn=$preview? 36:360);
			
			
			translate([0,0,Al_Tube_Z]) rotate([90,0,0]) 
				cylinder(d=Al_Tube_d+7, h=OD-6+Overlap, center=true);
		} // union
		
		translate([0,0,Al_Tube_Z]) rotate([90,0,0]) {
			cylinder(d=Al_Tube_d+IDXtra, h=OD+1, center=true);
			cylinder(d=Al_Tube_d+8, h=20, center=true);
		}
		
		translate([0,0,Al_Tube_Z+Al_Tube_d/2+4]) {
			cylinder(d=Spring_OD, h=5);
			translate([0,0,4]) cylinder(d1=Spring_OD, d2=Spring_OD+2, h=6);
			translate([0,0,4+6-Overlap]) cylinder(d=Spring_OD+2,h=Len);
			}
	} // difference
	
} // SE_EBaySpringStop

// SE_EBaySpringStop(OD=BT54Body_ID, Al_Tube_Z=10);

module SE_SpringEndTypeA(Coupler_OD=BT75Coupler_OD, Coupler_ID=BT75Coupler_ID, nRopes=3, Spring_OD=SE_Spring_CS4323_OD()){
// Glues to a short section of coupler tube
// Requires a short piece of coupler tube

	Rope_Inset=(Coupler_ID>70)? 3:1.5;
	Rope_d=4;
	
	difference(){
		union(){
			cylinder(d=Spring_OD+8, h=10+Overlap);
			
			translate([0,0,10]) cylinder(d=Coupler_OD, h=2+Overlap, $fn=$preview? 90:360);
			translate([0,0,10]) cylinder(d=Coupler_ID, h=7+Overlap, $fn=$preview? 90:360);
		} // union
		
		translate([0,0,-Overlap]) cylinder(d1= Spring_OD+4, d2=Spring_OD, h=10);
		cylinder(d= Spring_OD, h=13);
		cylinder(d= Spring_OD-6, h=20);
		
		// Retention cord
		if (nRopes>0) 
			for (j=[0:nRopes-1]) rotate([0,0,360/nRopes*j]) 
				translate([Coupler_ID/2-Rope_d/2-Rope_Inset,0,-Overlap]) cylinder(d=Rope_d, h=30);
	} // difference
} // SE_SpringEndTypeA

//rotate([180,0,0]) 
//SE_SpringEndTypeA(Coupler_OD=BT75Coupler_OD, Coupler_ID=BT75Coupler_ID, nRopes=3, Spring_OD=SE_Spring_CS11890_OD());

 
//SE_SpringEndTypeA(Coupler_OD=BT65Coupler_OD, Coupler_ID=BT65Coupler_ID, nRopes=3, Spring_OD=SE_Spring_CS4323_OD());

module SE_SpringEndTypeA2(Coupler_OD=BT75Coupler_OD, Coupler_ID=BT75Coupler_ID, Inner_ID=38, nRopes=3, IsBase=false, Spring_OD=SE_Spring_CS11890_OD(), Spring_ID=SE_Spring_CS11890_ID()){
// Glues to a short section of coupler tube
// Requires a short piece of coupler tube

	
	SpringEnd_d=min(Spring_OD+8,Coupler_OD);
	Rope_Inset=3;
	Rope_d=4;
	
	difference(){
		union(){
			cylinder(d=SpringEnd_d, h=10+Overlap, $fn=$preview? 90:360);
			
			if (IsBase){
				difference(){
					translate([0,0,10]) cylinder(d=Coupler_OD, h=12, $fn=$preview? 90:360);
					translate([0,0,12]) cylinder(d=Coupler_ID, h=10+Overlap, $fn=$preview? 90:360);
				}
			}else{
				translate([0,0,10]) cylinder(d=Coupler_OD, h=2+Overlap, $fn=$preview? 90:360);
			}
			
			translate([0,0,10]) cylinder(d=Coupler_ID, h=7+Overlap, $fn=$preview? 90:360);
		} // union
		
		translate([0,0,-Overlap]) cylinder(d1= Spring_OD+4, d2=Spring_OD, h=10, $fn=$preview? 90:360);
		cylinder(d= Spring_OD, h=13, $fn=$preview? 90:360);
		cylinder(d= Inner_ID, h=20, $fn=$preview? 90:360);
		
		// Retention cord
		if (nRopes>0) 
			for (j=[0:nRopes-1]) rotate([0,0,360/nRopes*j]) 
				translate([Spring_ID/2-Rope_d/2,0,-Overlap]) cylinder(d=Rope_d, h=30);
	} // difference
} // SE_SpringEndTypeA2

// SE_SpringEndTypeA2(Coupler_OD=BT75Coupler_OD, Coupler_ID=BT75Coupler_ID, Inner_ID=55, nRopes=6, IsBase=true, Spring_OD=SE_Spring_CS11890_OD(), Spring_ID=SE_Spring_CS11890_ID());
// SE_SpringEndTypeA2(Coupler_OD=ULine157Coupler_OD, Coupler_ID=ULine157Coupler_ID, nRopes=6, Spring_OD=SE_Spring_CS11890_OD());

//SE_SpringEndTypeA2(Coupler_OD=ULineH75Body_ID-0.6, Coupler_ID=BT75Coupler_ID, Inner_ID=55, nRopes=6, IsBase=true, Spring_OD=SE_Spring_CS11890_OD(), Spring_ID=SE_Spring_CS11890_ID());

				
module SE_MidSpringSlider(OD=ULineH75Body_ID-0.6, Coupler_ID=BT75Coupler_ID, 
				BigSpring_OD=SE_Spring_CS11890_OD(), BigSpring_ID=SE_Spring_CS11890_ID(),
				SmallSpring_OD=SE_Spring_CS4323_OD(), SmallSping_ID=SE_Spring_CS4323_ID(), nRopes=6){
				
	// A slider that goes between an 11890 and a 4323
	
	Rope_d=5;
	Skirt_Len=20;
	OAL=Skirt_Len+3;
	SmallSpring_Z=OAL-10;
	
	difference(){
		cylinder(d=OD, h=OAL);
		
		translate([0,0,-Overlap]) cylinder(d=SmallSping_ID, h=OAL+Overlap*2);
		
		translate([0,0,-Overlap])
		difference(){
			union(){
				cylinder(d=BigSpring_OD, h=Skirt_Len);
				cylinder(d1=BigSpring_OD+2, d2=BigSpring_OD, h=Skirt_Len-5);
			} // union
			
			translate([0,0,-Overlap]) cylinder(d=SmallSpring_OD+6, h=Skirt_Len+Overlap*2);
		} // difference
		
		translate([0,0,SmallSpring_Z]) cylinder(d=SmallSpring_OD, h=20);
		translate([0,0,SmallSpring_Z+4]) cylinder(d1=SmallSpring_OD,d2=SmallSpring_OD+1, h=6+Overlap);
		translate([0,0,-Overlap]) cylinder(d=SmallSpring_OD+10, h=SmallSpring_Z-4);
		
		// Retention cord
		if (nRopes>0) 
			for (j=[0:nRopes-1]) rotate([0,0,360/nRopes*j]) 
				translate([BigSpring_ID/2-Rope_d/2,0,-Overlap]) cylinder(d=Rope_d, h=30);
	} // difference
	
} // SE_MidSpringSlider

// rotate([180,0,0]) SE_MidSpringSlider();


module SE_SpringEndTypeB(Coupler_OD=BT75Coupler_OD, MotorCoupler_OD=BT54Coupler_OD,
				nRopes=3, UseSmallSpring=true){
				
	Len=12;
// Sits in the top of the motor tube


	Spring_OD=UseSmallSpring? Spring_CS4323_OD:Spring_CS11890_OD;
	Spring_ID=UseSmallSpring? Spring_CS4323_ID:Spring_CS11890_ID;
	Rope_BC_r=Spring_OD/2+11;
	
	difference(){
		union(){
			cylinder(d=MotorCoupler_OD, h=Len, $fn=$preview? 90:360);
			
			cylinder(d=Coupler_OD, h=3, $fn=$preview? 90:360);
			cylinder(d=MotorCoupler_OD+6, h=7, $fn=$preview? 90:360);
		} // union
		
		translate([0,0,-Overlap]) cylinder(d1= MotorCoupler_OD-4.4, d2=Spring_OD, h=Len-6, $fn=$preview? 90:360);
		cylinder(d= Spring_OD, h=Len-2, $fn=$preview? 90:360);
		cylinder(d= Spring_ID, h=Len+1, $fn=$preview? 90:360);
		
		// Retention cord
		if (nRopes>0) 
			for (j=[0:nRopes-1]) rotate([0,0,360/nRopes*j]) 
				translate([Rope_BC_r,0,-Overlap]) cylinder(d=4, h=Len);
	} // difference
} // SE_SpringEndTypeB

//SE_SpringEndTypeB();
//SE_SpringEndTypeB(Coupler_OD=BT137Coupler_OD, MotorCoupler_OD=BT75Coupler_OD, nRopes=6, UseSmallSpring=false);
//SE_SpringEndTypeB(Coupler_OD=ULine157Coupler_OD, MotorCoupler_OD=BT75Coupler_OD, nRopes=6, UseSmallSpring=false);

module SE_SpringEndTypeC(Coupler_OD=BT137Coupler_OD, Coupler_ID=BT137Coupler_ID, Len=25, nRopes=5, UseSmallSpring=false, HasVentHoles=false){
	Spring_OD=UseSmallSpring? Spring_CS4323_OD:Spring_CS11890_OD;
	Spring_ID=UseSmallSpring? Spring_CS4323_ID:Spring_CS11890_ID;
	// engagement length = 7
	
	Rope_BC_r=Spring_OD/2+11;
	nVentHoles=(nRopes>0)? nRopes:6;
	VentHole_d=Coupler_ID/2-10-Spring_OD/2-5;
	VentHole_Y=Coupler_ID/2-5-VentHole_d/2;
	Plate_t=3;
	
	difference(){
		union(){
			cylinder(d1=Spring_OD+12, d2=Spring_OD+8, h=Len, $fn=$preview? 90:360);
			
			cylinder(d=Coupler_OD, h=Plate_t, $fn=$preview? 90:360);
			Tube(OD=Coupler_ID, ID=Coupler_ID-4.4, Len=10, myfn=$preview? 90:360);
		} // union
		
		translate([0,0,-Overlap]) cylinder(d1= Spring_OD+5, d2=Spring_OD, h=Len-7, $fn=$preview? 90:360);
		
		
		cylinder(d= Spring_OD, h=Len-3, $fn=$preview? 90:360);
		cylinder(d= Spring_ID, h=Len+1, $fn=$preview? 90:360);
		
		if (HasVentHoles)
			for (j=[0:nVentHoles]) rotate([0,0,360/nVentHoles*j+180/nVentHoles])
				translate([0,VentHole_Y,-Overlap]) cylinder(d=VentHole_d, h=Plate_t+Overlap*2);
		
		// Retention cord
		if (nRopes>0) 
			for (j=[0:nRopes-1]) rotate([0,0,360/nRopes*j]) 
				translate([0,Rope_BC_r,-Overlap]) cylinder(d=4, h=Len);
	} // difference

} // SE_SpringEndTypeC

//SE_SpringEndTypeC(HasVentHoles=true);
//SE_SpringEndTypeC(Coupler_OD=ULine157Coupler_OD, Coupler_ID=ULine157Coupler_ID, Len=10, nRopes=6, UseSmallSpring=false);

module SE_SlidingBigSpringMiddle(OD=BT137Coupler_OD, SliderLen=50, Extension=0){
	Wall_t=1.8;
	Spring_OD=Spring_CS11890_OD;
	Hub_OD=Spring_OD+8;
	nRibs=6;
	SpringSocket_H=15;
	SpringSocketFlange_H=2;
	ThreePartSlide=(SliderLen>50)? true:false;
	
	// Outside tube
	if (ThreePartSlide){
		Tube(OD=OD, ID=OD-Wall_t*2, 
			Len=20, myfn=$preview? 90:360);
			
		// lower chamfer
		translate([0,0,20-Overlap]) difference(){
			hull(){
				cylinder(d=OD, h=Overlap, $fn=$preview? 90:360);
				translate([0,0,1+Overlap]) cylinder(d=OD-1, h=Overlap, $fn=$preview? 90:360);
			} // hull
			
			hull(){
				translate([0,0,-Overlap]) 
					cylinder(d=OD-Wall_t*2, h=Overlap, $fn=$preview? 90:360);
				translate([0,0,1+Overlap])
					cylinder(d=OD-Wall_t*2-1-Overlap*2, h=Overlap*2, $fn=$preview? 90:360);
			} // hull
			
			translate([0,0,1-Overlap])
					cylinder(d=OD-Wall_t*2-1, h=1, $fn=$preview? 90:360);
		}
		
		//*
		// middle
		translate([0,0,21])
			Tube(OD=OD-1, ID=OD-Wall_t*2-1, 
				Len=SliderLen-42, myfn=$preview? 90:360);
		/**/
		
		// upper chamfer
		translate([0,0,SliderLen-21-Overlap]) difference(){
			hull(){
				cylinder(d=OD-1, h=Overlap, $fn=$preview? 90:360);
				translate([0,0,1+Overlap]) cylinder(d=OD, h=Overlap, $fn=$preview? 90:360);
			} // hull
			
			hull(){
				translate([0,0,-Overlap]) 
					cylinder(d=OD-Wall_t*2-1, h=Overlap, $fn=$preview? 90:360);
				translate([0,0,1-Overlap])
					cylinder(d=OD-Wall_t*2, h=Overlap*4, $fn=$preview? 90:360);
			} // hull
			
			translate([0,0,-1-Overlap])
					cylinder(d=OD-Wall_t*2-1, h=2, $fn=$preview? 90:360);
		}
		
		translate([0,0,SliderLen-20])	
		Tube(OD=OD, ID=OD-Wall_t*2, 
			Len=20, myfn=$preview? 90:360);
	}else{
		Tube(OD=OD, ID=OD-Wall_t*2, 
			Len=SliderLen, myfn=$preview? 90:360);
	}
			
	// Outside spring tube
	Tube(OD=Hub_OD, ID=Hub_OD-Wall_t*2, 
			Len=SliderLen+Extension, myfn=$preview? 90:360);
			
	// Ribs
	for (j=[0:nRibs-1]) rotate([0,0,360/nRibs*j]) hull(){
		translate([-Wall_t/2, Hub_OD/2-Wall_t+Overlap, 0]) cube([Wall_t,Overlap,SliderLen]);
		translate([-Wall_t/2, OD/2-Wall_t/2, 0]) cube([Wall_t,Overlap,SliderLen]);
	} // hull
	
	module SpringSocket(){
		Flange_d=8;
		difference(){
			cylinder(d=Hub_OD, h=SpringSocket_H+SpringSocketFlange_H+Flange_d);
		
			translate([0,0,SpringSocket_H+SpringSocketFlange_H-Overlap])
				cylinder(d1=Spring_OD-Flange_d, d2=Hub_OD-Wall_t*2, h=Flange_d+Overlap*2);
				
			translate([0,0,-Overlap]) 
				cylinder(d=Spring_OD-Flange_d, h=SpringSocket_H+SpringSocketFlange_H+Overlap*2);
				
			translate([0,0,-Overlap]) cylinder(d=Spring_OD, h=SpringSocket_H);
			translate([0,0,-Overlap]) cylinder(d1=Hub_OD-Wall_t*2, d2=Spring_OD, h=SpringSocket_H-6);
		} // difference
	} // SpringSocket
	
	SpringSocket();
	translate([0,0,SliderLen+Extension]) rotate([180,0,0]) SpringSocket();
} // SE_SlidingBigSpringMiddle

// SE_SlidingBigSpringMiddle(SliderLen=60);
// SE_SlidingBigSpringMiddle(OD=ULine157Coupler_OD, SliderLen=50, Extension=0);


module SE_SlidingSpringMiddle(OD=BT98Coupler_OD, Wall_t=2.2, nRopes=6, SliderLen=40, SpLen=40, SpringStop_Z=20, UseSmallSpring=true, nSpokes=0, HasInnerTube=true){
// costom version of ST_SpringMiddle()

	Spring_OD=UseSmallSpring? Spring_CS4323_OD:Spring_CS11890_OD;
	Spring_ID=UseSmallSpring? Spring_CS4323_ID:Spring_CS11890_ID;
	
	// Outside spring tube
	Tube(OD=Spring_OD+IDXtra*3+Wall_t*2, ID=Spring_OD+IDXtra*3, 
			Len=SpLen, myfn=$preview? 90:360);
			
	// Inside spring tube
	if (HasInnerTube)
	Tube(OD=Spring_ID-0.5, ID=Spring_ID-0.5-Wall_t*2, 
			Len=SpLen, myfn=$preview? 90:360);
			
	// Spring stop
	translate([0,0,SpringStop_Z-1.5]) Tube(OD=Spring_OD+1, ID=Spring_ID-1, 
			Len=3, myfn=$preview? 90:360);
		
	// Sliding tube
	Tube(OD=OD, ID=OD-Wall_t*2, Len=SliderLen, myfn=$preview? 90:360);
	
	if (nSpokes<1){
	ConeLen=OD/3;
	difference(){
		cylinder(d1=OD-1, d2=Spring_OD+1, h=ConeLen);
		
		translate([0,0,-3]) cylinder(d1=OD-1, d2=Spring_OD+1, h=ConeLen);
		translate([0,0,-Overlap]) cylinder(d=Spring_OD+1, h=ConeLen+Overlap*2);
		
		if (nRopes>0)
		for (j=[0:nRopes-1]) rotate([0,0,360/nRopes*j]) translate([0,OD/2-7,-Overlap])
			cylinder(d=10,h=SliderLen);
	} // difference
	}else{
		Spoke_t=1.2;
		for (j=[0:nSpokes-1]) rotate([0,0,360/nSpokes*j]) 
			hull(){
				translate([0, OD/2-Spoke_t, 0]) cylinder(d=Spoke_t, h=SliderLen);
				translate([0, Spring_OD/2+Wall_t, 0]) cylinder(d=Spoke_t, h=SliderLen);
			} // hull
	}

} // SE_SlidingSpringMiddle

//SE_SlidingSpringMiddle(OD=BT137Coupler_OD, nRopes=6, SliderLen=50, SpLen=50, SpringStop_Z=20, UseSmallSpring=false, nSpokes=6, HasInnerTube=false);

//SE_SlidingSpringMiddle(OD=BT98Coupler_OD, nRopes=6, SliderLen=40, SpLen=40, SpringStop_Z=20);
//SE_SlidingSpringMiddle(OD=BT75Coupler_OD, nRopes=3);

module SE_SpringSpacer(OD=BT75Coupler_OD, Tube_ID=BT75Coupler_ID, Len=70){
	Tube(OD=OD, ID=Tube_ID, Len=Len, myfn=$preview? 36:360);
} // SE_SpringSpacer

//SE_SpringSpacer();


module SE_SpringEndTop(OD=BT75Coupler_OD, Tube_ID=BT75Coupler_OD-2.4, nRopeHoles=3, CutOutCenter=false, Len=30){
	Spring_OD=Spring_CS4323_OD;
	Spring_ID=Spring_CS4323_ID;
	Piston_h=15;
	Plate_t=3;
	
	Rope_d=4;
	Rope_Y=min(Spring_OD/2+Rope_d/2+6,Tube_ID/2-Rope_d/2-1);
	
	//echo(OD=OD);
	
	module SCH(){
		hull(){
			translate([-6,0,-Overlap]) cylinder(d=3, h=Plate_t+Overlap*2);
			translate([6,0,-Overlap]) cylinder(d=3, h=Plate_t+Overlap*2);
		} // hull
	} // SCH
	
	difference(){
		union(){
			Tube(OD=OD, ID=Tube_ID, Len=Len, myfn=$preview? 36:360);
			
			translate([0,0,Len-Piston_h]) cylinder(d=OD-1, h=Piston_h);
			
			// Spring
			translate([0,0,8]) Tube(OD=Spring_OD+10, ID=Spring_OD, Len=12, myfn=$preview? 36:360);
		} // union
		
		if (CutOutCenter) cylinder(d=Spring_ID, h=Len);
		
		// Rope Holes
		for (j=[0:nRopeHoles-1]) rotate([0,0,360/nRopeHoles*j]) translate([0,Rope_Y,0])
			cylinder(d=Rope_d, h=Len+Overlap);
		
		// Top dish
		translate([0,0,Len-Piston_h+3+Plate_t]) 
			cylinder(d1=Tube_ID-20, d2=Tube_ID-2, h=Piston_h-3-Plate_t+Overlap);
	
		// Spring
		cylinder(d=Spring_OD, h=Len-Piston_h+3);
		cylinder(d1=Spring_OD+5, d2=Spring_OD, h=Len-Piston_h);
		
		// Shock Cord
		translate([0,0,Len-Piston_h+3]) SCH();
		//translate([0,0,-Overlap]) cylinder(d=5, h=Len);
		
		// Air Vents
		nVents=8;
		Vent_d=9;
		for (j=[0:nVents-1]) rotate([0,0,360/nVents*j]) translate([0,Spring_OD/2-Vent_d/2-2,0])
			cylinder(d=Vent_d, h=Len);
	} // difference
	

} // SE_SpringEndTop

//SE_SpringEndTop(OD=BT65Coupler_OD, Tube_ID=BT65Coupler_OD-2.4, nRopeHoles=3, CutOutCenter=true);

module SE_SpringEndBottom(OD=BT75Coupler_OD, Tube_ID=BT75Coupler_OD-2.4, Len=30, nRopeHoles=3, CutOutCenter=false){
	Spring_OD=Spring_CS4323_OD;
	Spring_ID=Spring_CS4323_ID;
	Piston_h=15;
	Plate_t=3;
	Rope_d=4;
	Rope_Y=CutOutCenter? OD/2-7:Spring_OD/2+Rope_d/2+2;
	
	module SCH(){
		hull(){
			translate([-6,0,-Overlap]) cylinder(d=3, h=Plate_t+4);
			translate([6,0,-Overlap]) cylinder(d=3, h=Plate_t+4);
		} // hull
	} // SCH
	
	difference(){
		union(){
			Tube(OD=OD, ID=Tube_ID, Len=Len, myfn=$preview? 36:360);
			
			cylinder(d=OD-1, h=Piston_h);
		} // union
		
		if (CutOutCenter) cylinder(d=Spring_ID, h=Len);
		
		// Rope Holes
		
		for (j=[0:nRopeHoles-1]) rotate([0,0,360/nRopeHoles*j]) translate([0,Rope_Y,-Overlap])
			cylinder(d=Rope_d, h=Len);
		
		// Top dish
		translate([0,0,3+Plate_t]) 
			cylinder(d1=Tube_ID-20, d2=Tube_ID, h=Piston_h-3-Plate_t+Overlap);
	
		// Spring
		translate([0,0,-Overlap]) cylinder(d=Spring_OD, h=3);
		
		// Shock Cord
		SCH();
		//translate([0,0,-Overlap]) cylinder(d=5, h=10);
		
		// Air Vents
		nVents=8;
		Vent_d=9;
		for (j=[0:nVents-1]) rotate([0,0,360/nVents*j]) translate([0,Spring_OD/2-Vent_d/2-2,0])
			cylinder(d=Vent_d, h=Len);
	} // difference
	
} // SE_SpringEndBottom

//SE_SpringEndBottom(OD=BT75Coupler_OD, Tube_ID=BT75Coupler_OD-2.4, nRopeHoles=5, CutOutCenter=true);





















