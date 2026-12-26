// ***********************************
// Project: 3D Printed Rocket
// Filename: Rocket75E.scad
// by David M. Flynn
// Created: 10/11/2026 
// Revision: 0.9.0  10/11/2026 
// Units: mm
// ***********************************
//  ***** Notes *****
//
//  Rocket with 75mm Body and 54mm motor. 
//  Stepped body.
//  Recommended Motors: I115W. I229T
//
//  ***** Parts *****
//
//
//  ***** History *****
//
// 0.9.0  10/11/2026  copied from Rocket75D 1.3.9
//
// ***********************************
//  ***** for STL output *****
//
// *** Nosecode ***
//
// BluntOgiveNoseCone(ID=UBody_ID, OD=UBody_OD*CF_Comp+Vinyl_d, L=NC_Len, Base_L=NC_Base_L, Tip_R=NC_Tip_r, Wall_T=NC_Wall_t, FillTip=true); // thinner
//
// NC_ShockcordRing75(Body_OD=UBody_OD*CF_Comp+Vinyl_d, Body_ID=UBody_ID, NC_Base_L=NC_Base_L);
//
// *** Electronics Bay ***
//
// rotate([180,0,0]) ElectronicsBay(ShowDoors=false, TopOnly=true, BottomOnly=false);
// ElectronicsBay(ShowDoors=false, TopOnly=false, BottomOnly=true);
// 
// *** Doors ***
//
// rotate([-90,0,0]) EB_AltDoor(Tube_OD=Body_OD*CF_Comp+Vinyl_d);
// rotate([-90,0,0]) EB_BattDoor(Tube_OD=Body_OD*CF_Comp+Vinyl_d, HasSwitch=true, DoubleBatt=false);
// rotate([-90,0,0]) EB_BattDoor(Tube_OD=Body_OD*CF_Comp+Vinyl_d, HasSwitch=false, DoubleBatt=false);
// rotate([-90,0,0]) EB_RocketServo2Door(Tube_OD=Body_OD*CF_Comp+Vinyl_d, HasMagSwitch=true, HasBatt=true, BlankDoor=false);
/*
difference(){
	rotate([-90,0,0]) EB_RocketServo2Door(Tube_OD=Body_OD*CF_Comp+Vinyl_d, HasMagSwitch=true, HasBatt=true, BlankDoor=true);
	translate([0,0,8.8]) cube([100,200,40], center=true);
} // difference
/**/
//
// *** Ball Lock ***
//
// STB_LockDisk(Body_ID=Body_ID, nLockBalls=nLockBalls, HasLargeInnerBearing=true, Xtra_r=0.2);
// rotate([180,0,0]) R75_BallRetainerTop(Body_OD=Body_OD*CF_Comp+Vinyl_d, Body_ID=Body_ID, nBolts=5, HasLargeInnerBearing=true, HasAlTube=false);
// R75_BallRetainerBottom(Body_ID=Body_ID, HasPD_Ring=false, HasLargeInnerBearing=true);
// Rocket75E_STB_TubeEnd();
//
// *** petal deployer ***
//
// PD_NC_PetalHub(OD=Slider_OD, nPetals=nPetals, HasReplaceableSpringHolder=false, nRopes=3, ShockCord_a=-1, HasThreadedCore=false, ST_DSpring_ID=SE_Spring_CS4323_ID(), ST_DSpring_OD=SE_Spring_CS4323_OD(), CouplerTube_ID=0, CouplerTubeLen=0,CenterHole_d=10);
// rotate([-90,0,0]) PD_PetalSpringHolder();  // Print 6
// PD_Petals(OD=Slider_OD, Len=Petal_Len, nPetals=nPetals, Wall_t=1.8, AntiClimber_h=4, HasLocks=false);
//
// SE_SlidingSpringMiddle(OD=Slider_OD, nRopes=3);
//
// LowerTubeAdaptor();
//
// *** Fin Can ***
//
// rotate([180,0,0]) Rocket75E_Fincan(LowerHalfOnly=false, UpperHalfOnly=false);
//
// Rocket75D_MotorRetainer();
//
// rotate([0,0,90]) RocketFin(HasSpiralVaseRibs=false);
//
// rotate([90,0,0]) BoltOnRailGuide(Length = RailGuideLen, BoltSpace=12.7, RoundEnds=true, ExtraBack=0);
// 
// ***********************************
//  ***** Tools *****
//
// BodyDrillingJig(Tube_OD=Body_OD*CF_Comp+Vinyl_d+0.5, Tube_ID=Body_ID, nBolts=5, BoltInset=7.8); // ebay
// BodyDrillingJig(Tube_OD=UBody_OD*CF_Comp+Vinyl_d+0.5, Tube_ID=UBody_ID, nBolts=3, BoltInset=7.8); // nosecone
//
// ***********************************
//  ***** Routines *****
//
//
// ***********************************
//  ***** for Viewing *****
//
// ShowRocket(ShowInternals=false, ShowDoors=true);
// translate([300,0,0]) ShowRocket(ShowInternals=true, ShowDoors=false);
//
// translate([0,0,800]) ShowRocket(ShowInternals=false, ShowDoors=true);
//
// ***********************************
include<TubesLib.scad>
use<RailGuide.scad>
use<Fins.scad>
use<NoseCone.scad>
use<ElectronicsBayLib.scad>
use<FinCan2Lib.scad>
use<SpringThingBooster.scad>
use<PetalDeploymentLib.scad>
use<SpringEndsLib.scad>			echo(SpringEndsLibRev());
use<R75Lib.scad>
use<AT_RMS_Lib.scad>
include<Stager75BBLib.scad>

//also included
 //include<CommonStuffSAEmm.scad>

Overlap=0.05;
IDXtra=0.2;
$fn=$preview? 24:90;
Bolt4Inset=4;

// Nosecone param's
NC_Len=140;
NC_Tip_r=8;
NC_Wall_t=1.6;
NC_WallCF_t=1.4;
NC_Base_L=15;

EBay_Len=162;
IsDualDeploy=false;

nPetals=3;
nLockBalls=5;
RailGuideLen=35;

Petal_Len=200; // Main 'chute and lots of shock cord

Vinyl_d=0.5; // added to fin can OD

// U-Line 3" Mailing Tube version
UBody_OD=LOC65Body_OD;
UBody_ID=LOC65Body_ID;
UCoupler_OD=LOC65Coupler_OD;
UCoupler_ID=LOC65Coupler_ID;
Body_OD=ULineH75Body_OD;
Body_ID=ULineH75Body_ID;
Coupler_OD=BT75Coupler_OD;
Coupler_ID=BT75Coupler_ID;
Slider_OD=UBody_ID-0.6;

// *** 54mm Motor Tube ***
MotorTube_OD=BT54Body_OD;
MotorTube_ID=BT54Body_ID;
MotorCoupler_OD=BT54Coupler_OD;
TailCone_Len=35;
TailConeExtra_OD=2;

// 5 simple trap fins
nFins=5;
Fin_Post_h=(Body_OD-MotorTube_OD)/2-1.4;
Fin_Root_L=125;
Fin_Root_W=6.0;
Fin_Tip_W=2.0;
Fin_Tip_L=70;
Fin_Span=70;
Fin_TipOffset=0;
Fin_Chamfer_L=22;
FinInset_Len=5;
FinCan_Wall_t=1.1;
FinCan_HasMidCenteringRing=false;
/**/

FinCan_Len=Fin_Root_L+FinInset_Len*2; // Calculated fin can length

MotorTubeHole_d=MotorTube_OD+IDXtra*3;

RailGuide_h=Body_OD/2+2;

// For display only, not used by parts
BodyTubeLen=12*25.4; //18.11*25.4; // 19.25*25.4;
MotorTubeLen=FinCan_Len+25;


echo(BodyTubeLen=BodyTubeLen);
echo(MotorTubeLen=MotorTubeLen);

module ShowRocket(ShowInternals=false, ShowDoors=false){
	FinCan_Z=35;
	Fin_Z=FinCan_Z+FinCan_Len/2;
	MotorTube_Z=FinCan_Z-TailCone_Len+12;
	EBay_Z=FinCan_Z+FinCan_Len;
	
	BallLock_Z=EBay_Z+EBay_Len+13+Overlap;
	
	BodyTube_Z=BallLock_Z+20+Overlap*2;
	
	NoseCone_Z=BodyTube_Z+BodyTubeLen+2+Overlap*2;
	
	echo(str("Overall Length = ",(NoseCone_Z+NC_Len)/25.4));

	translate([0,0,NoseCone_Z]){
		rotate([0,0,90]) BluntOgiveNoseCone(ID=UCoupler_OD, OD=UBody_OD*CF_Comp, L=NC_Len, Base_L=NC_Base_L, 
							Tip_R=NC_Tip_r, Wall_T=NC_Wall_t, LowerPortion=false);
		rotate([0,0,55]) color("LightGreen") translate([0,0,-Overlap])
			NC_ShockcordRing75(Body_OD=UBody_OD*CF_Comp, Body_ID=UBody_ID, NC_Base_L=NC_Base_L);
		}
	
	
	/*
	if (!ShowInternals)
		translate([0,0,BallLock_Z+10]) color("LightBlue") 
			Tube(OD=Body_OD*CF_Comp, ID=Body_ID, Len=BodyTubeLen-Overlap*2, myfn=$preview? 90:360);
	/**/
	
	// Main parachute compartment parts
	if (ShowInternals){
		translate([0,0,NoseCone_Z-60]) SE_SlidingSpringMiddle(OD=Coupler_OD, nRopes=3);
		
		translate([0,0,BallLock_Z+ForwardPetal_Len+20+9]) rotate([180,0,0]) 
			PD_NC_PetalHub(OD=Coupler_OD, nPetals=nPetals, nRopes=3);
			
		translate([0,0,BallLock_Z+ForwardPetal_Len+20]) rotate([180,0,0]) 
			PD_Petals(OD=Coupler_OD, Len=ForwardPetal_Len, nPetals=nPetals, Wall_t=1.8, AntiClimber_h=4, HasLocks=false);
	
		translate([0,0,BallLock_Z]) rotate([180,0,0]) 
			R75_BallRetainerBottom(Body_ID=Body_ID, HasPD_Ring=false);
	} // if (ShowInternals)
	
	//*
	if (!ShowInternals)
		translate([0,0,BallLock_Z]) rotate([180,0,0])
			STB_TubeEnd(Body_ID=Body_ID, nLockBalls=nLockBalls, Body_OD=Body_OD*CF_Comp, Engagement_Len=R75_STB_Engagement());
	/**/
	translate([0,0,BallLock_Z]) rotate([180,0,0]) color("Tan") R75_BallRetainerTop(Body_OD=Body_OD*CF_Comp+Vinyl_d, Body_ID=Body_ID);
	
	translate([0,0,EBay_Z]) 
			ElectronicsBay(IsDualDeploy=IsDualDeploy, ShowDoors=ShowDoors, TopOnly=false, BottomOnly=false);
	
	
	if (!ShowInternals)
	translate([0,0,BodyTube_Z]) color("LightBlue") 
		Tube(OD=UBody_OD*CF_Comp, ID=UBody_ID, Len=BodyTubeLen-Overlap*2, myfn=$preview? 90:360);
	
	if (ShowInternals)
	translate([0,0,MotorTube_Z]) color("Blue") 
		Tube(OD=MotorTube_OD, ID=MotorTube_ID, Len=MotorTubeLen-Overlap*2, myfn=$preview? 90:360);
			
	translate([0,0,FinCan_Z]) color("White") Rocket75E_Fincan(LowerHalfOnly=false, UpperHalfOnly=false);
	
	for (j=[0:nFins]) rotate([0,0,360/nFins*j+180/nFins])
		translate([0, Body_OD/2-Fin_Post_h, Fin_Z]) 
			rotate([-90,0,0]) color("Yellow") RocketFin(false);
	
	translate([0,0,FinCan_Z-0.2]) Rocket75D_MotorRetainer();
	
	
} // ShowRocket

// ShowRocket(ShowInternals=false, ShowDoors=true);
// ShowRocket(ShowInternals=true);
			
module LowerTubeAdaptor(){
	Wall_t=2.2;
	EBay_Engagement_Len=15;
	
	StopRing_Len=4;
	Len=EBay_Engagement_Len+StopRing_Len+20;
	
	nBolts=5;
	
	difference(){
		union(){
			// Stop ring
			translate([0,0,EBay_Engagement_Len])
				Tube(OD=Body_OD*CF_Comp+Vinyl_d, ID=Body_ID-Wall_t*2, Len=StopRing_Len, myfn=$preview? 90:360);
			Tube(OD=Body_ID, ID=Body_ID-Wall_t*2, Len=Len, myfn=$preview? 90:360);
		} // union
		
		for (j=[0:nBolts-1]) rotate([0,0,360/nBolts*j]) translate([0,Body_ID/2-Wall_t,EBay_Engagement_Len/2])
			rotate([90,0,]) Bolt4Hole();
	} // difference
} // LowerTubeAdaptor

// LowerTubeAdaptor();

module Rocket75E_STB_TubeEnd(){
	T_Len=20;
	
	//*
	difference(){
		rotate([180,0,0]) 
			STB_TubeEnd(Body_ID=Body_ID, nLockBalls=nLockBalls, Body_OD=Body_OD*CF_Comp, Engagement_Len=R75_STB_Engagement());
		
		translate([0,0,R75_STB_Engagement()/2]) cylinder(d=Body_OD+10, h=20);
	} // difference
	/**/
		
		// Transition
		difference(){
			union(){
				translate([0,0,R75_STB_Engagement()/2]) cylinder(d=Body_OD*CF_Comp+4, h=Overlap*2, $fn=180);
				
				hull(){
					difference(){
						translate([0,0,R75_STB_Engagement()/2+Overlap]) 
							rotate_extrude($fn=180) translate([(Body_OD*CF_Comp+4)/2-5,0,0]) circle(d=10);
							
						translate([0,0,R75_STB_Engagement()/2-5.5]) cylinder(d=Body_OD*CF_Comp+10, h=5.5);
					} // difference
					
					translate([0,0,R75_STB_Engagement()/2+T_Len]) cylinder(d=UBody_OD+2.4, h=1, $fn=180);
				} // hull
			} // union
			
			cylinder(d=UBody_OD+IDXtra*2, h=R75_STB_Engagement()/2+T_Len+2, $fn=180);
			translate([0,0,R75_STB_Engagement()/2-Overlap]) cylinder(d1=Body_OD*CF_Comp-4, d2=UBody_OD-Overlap, h=6, $fn=180);
			
			//cube([100,100,100]);
		} // difference
		
} // Rocket75E_STB_TubeEnd

// Rocket75E_STB_TubeEnd();

module ElectronicsBay(IsDualDeploy=false, ShowDoors=false, TopOnly=false, BottomOnly=false){
	DoorAngles=IsDualDeploy? [[0],[],[120,240]]:[[0],[120],[240]];
	
	EB_Electronics_BayUniversal(Tube_OD=Body_OD*CF_Comp+Vinyl_d, Tube_ID=Body_ID, DoorAngles=DoorAngles, Len=EBay_Len, 
									nBolts=5, BoltInset=7.5, ShowDoors=ShowDoors,
									HasFwdIntegratedCoupler=false, HasFwdShockMount=false,
									HasAftIntegratedCoupler=false, HasAftShockMount=false,
									HasRailGuide=true, RailGuideLen=35,
									HasFwdCenteringRing=false, HasAftCenteringRing=false, InnerTube_OD=BT38Body_OD,
									Bolted=true, ExtraBolts=[], TopOnly=TopOnly, BottomOnly=BottomOnly); 
} // ElectronicsBay

// ElectronicsBay(IsDualDeploy=false, ShowDoors=false, TopOnly=false, BottomOnly=false);



module Rocket75E_Fincan(LowerHalfOnly=false, UpperHalfOnly=false, Hollow=true){
	// for single stage version
	FC2_FinCan(Body_OD=Body_OD*CF_Comp+Vinyl_d, Body_ID=Body_ID, Can_Len=FinCan_Len,
				MotorTube_OD=MotorTube_OD, RailGuide_h=RailGuide_h, RailGuideLen=RailGuideLen,
				nFins=nFins, HasIntegratedCoupler=true, HasMidCenteringRing=FinCan_HasMidCenteringRing, 
				Coupler_Len=15, nCouplerBolts=5, HasMotorSleeve=true, HasAftIntegratedCoupler=false,
				Fin_Root_W=Fin_Root_W, Fin_Root_L=Fin_Root_L, Fin_Post_h=Fin_Post_h, Fin_Chamfer_L=Fin_Chamfer_L,
				Cone_Len=TailCone_Len, ThreadedTC=true, Extra_OD=TailConeExtra_OD,
				LowerHalfOnly=LowerHalfOnly, UpperHalfOnly=UpperHalfOnly, HasWireHoles=false, HollowTailcone=Hollow, 
				HollowFinRoots=Hollow, Wall_t=FinCan_Wall_t, UseTrapFin3=true);
} // Rocket75E_Fincan

// Rocket75E_Fincan(LowerHalfOnly=false, UpperHalfOnly=false);


module Rocket75D_MotorRetainer(){
  FC2_MotorRetainer(Body_OD=Body_OD*CF_Comp+Vinyl_d,
						MotorTube_OD=MotorTube_OD, MotorTube_ID=MotorTube_ID,
						HasWrenchCuts=false, Cone_Len=TailCone_Len, ExtraLen=0, Extra_OD=TailConeExtra_OD);
} // Rocket75D_MotorRetainer
	

module RocketFin(HasSpiralVaseRibs=true){
	
	TrapFin3(Post_h=Fin_Post_h, Root_L=Fin_Root_L, Tip_L=Fin_Tip_L, Root_W=Fin_Root_W,
				Tip_W=Fin_Tip_W, Span=Fin_Span, Chamfer_L=Fin_Chamfer_L,
				TipOffset=Fin_TipOffset,
				Bisect=false, Bisect_X=0,
				HasSpar=false, Spar_d=8, Spar_L=100, HasSpiralVaseRibs=HasSpiralVaseRibs);
				
	
} // RocketFin

// RocketFin(HasSpiralVaseRibs=false);




























