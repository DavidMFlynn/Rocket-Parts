// ***********************************
// Project: 3D Printed Rocket
// Filename: Rocket75C.scad
// by David M. Flynn
// Created: 8/6/2023 
// Revision: 1.4.4  12/31/2026 
// Units: mm
// ***********************************
//  ***** Notes *****
//
//  Rocket with 75mm Body and 54mm motor. 
//  Target motor is L1000W
//
//  12/30/2026 Orange Go Fast, PCTG and ULine 3" heavy mailing tube.
//
//  Dual Deploy:
//   Mission Control V3 / Rocket Servo 2
//   Blue Raven / Rocket Servo 2
//
//  ***** Parts *****
//
// BlueTube 2.0 3" Body Tube by 315mm (for dual deploy)
// BlueTube 2.0 3" Body Tube by 720mm
// Blue Tube 2.1" Body Tube by 690mm
// 14" Drogue Parachute
// 45" Main Parachute
// 1/2" Braided Nylon Shock Cord (40 feet)
//
//  ***** Hardware *****
//    Note: Qty for Single Deploy/Qty for Dual Deploy
// 5/32" x 1/8" Plastic Rivets (3 req) Nosecone
// #6-32 x 3/4" Button Head Cap Screw (4 req) Rail Guides
// #4-40 x 1/2" Socket Head Cap Screw (10 req) Ball Lock
// #4-40 x 3/8" Button Head Cap Screw (10 req) Doors
// #4-40 x 3/8" Socket Head Cap Screw (6 req) PetalHub
// #4-40 x 1/4" Button Head Cap Screw (12 req) Petals
// #4-40 x 1/4" Button Head Cap Screw (10 req) Couplers
// #4-40 x 1/4" Button Head Cap Screw (4 req) Altimeter
// #2-56 x 1/4" Socket Head Cap Screw (8 req) Servo
// MR84-2RS Bearing (10 req) Ball Lock
// 6704 Bearing (2 reg) Ball Lock
// 3/8"(10mm) Delrin Ball (10 req) Ball Lock
// 4mm Dia. x 10mm Undersize Steel Dowel (10 req) Ball Lock
// 4mm Dia. x 20mm Undersize Steel Dowel (4 req) Ball Lock
// 3/16" Dia x 1/8" Disc Magnet N42 (4 req) Ball Lock
// MG90S Micro Servo (4 req) Ball Lock
// Mag Switch Switch (2 req) Battery Door
// Mission Control V3 Altimeter PCBA
// Rocket Servo 2 PCBA (2 req)
// FeatherWeight GPS
// 1010 x 35mm Rail Guide (2 req)
// CS4323 Spring (3 req)
// 5/16" Dia x 1-1/4" Spring (6 req) PetalHub
// 1/2" Dia x 0.035" Wall x 74mm Long Aluminum Tube (2 req) UpperRailGuideMount,NC_ShockcordRing75
// 1/2" Dia x 0.035" Wall x 74mm Long Aluminum Tube (2 req) R75_BallRetainerTop
//
//  ***** History *****
//
// 1.4.4  12/31/2026 Updated parts list.
// 1.4.3  12/30/2026 New variant: ULine Heavy 3" using PCTG. Dual deploy only.
// 1.4.2  12/29/2026 Rebuilt ebay for dual altimeters.
// 1.4.1  6/22/2025  Updated tube lengths.
// 1.4.0  6/15/2025  Updated for L1000W race at XPRS 2025
// 1.3.1  2/11/2025  Updated to current libs.
// 1.3.0  7/18/2024  Changed to 5 Lock Balls and Dual Deploy
// 1.2.3  4/21/2024  Added screw holes to R75_BallRetainerTop()
// 1.2.2  4/18/2024  Standardized some parts
// 1.2.1  3/31/2024  Now uses ElectronicsBayLib.scad
// 1.2.0  12/3/2023  Updated ebay and deployment parts, removed obsolete parts
// 1.1.1  10/22/2023  Now uses PetalDeploymentLib.scad
// 1.1.0  8/9/2023   Got Dual Deploy?
// 1.0.1  8/8/2023   Fin can improvments
// 1.0.0  8/6/2023   Copied from Rocket65 Rev 1.0.8
//
// ***********************************
//  ***** for STL output *****
//
// *** Nosecode ***
//
// BluntOgiveNoseCone(ID=Coupler_OD, OD=Body_OD, L=NC_Len, Base_L=NC_Base_L, nRivets=3, RivertInset=0, Tip_R=NC_Tip_r, Wall_T=NC_Wall_t, LowerPortion=false, FillTip=true);
//
// NC_ShockcordRing75(Body_OD=Body_OD, Body_ID=Body_ID, NC_Base_L=NC_Base_L);
//
// *** Dual Deploy Electronics Bay ***
//
// rotate([180,0,0]) EBay(DualDeploy=true, TopOnly=true, BottomOnly=false, ShowDoors=false);
// EBay(DualDeploy=true, TopOnly=false, BottomOnly=true, ShowDoors=false);
// 
// BlueRavenMount(); // Backup altimeter mount
// FW_MagSw_Mount(HasMountingEars=false, Reversed=false); // optional: for GPS in nosecone
//
// *** Doors ***
// Mission Control V3 + Blue Raven
// 2 X Rocket Servo 2
// 2 X 2S1P 320mAh LiPo Battery + 2 X Featherweight Magnetic Switch
//
// rotate([-90,0,0]) EB_AltDoor(Tube_OD=Body_OD, BlankDoor=false, IsLoProfile=true, EndFlat_t=0.5);
// rotate([-90,0,0]) EB_DoubleRocketServo2Door(Tube_OD=Body_OD, HasMagSwitch=false, HasBatt=false, BlankDoor=false, EndFlat_t=0.5, ForceLongDoor=true);
// rotate([-90,0,0]) EB_Batt_DoorMagSW(Tube_OD=Body_OD, HasMagSwitch=true, BlankDoor=false, TwoBatteries=true, EndFlat_t=0.5, ForceLongDoor=false);
//
// *** Ball Lock ***
//
// STB_LockDisk(Body_ID=Body_ID, nLockBalls=nLockBalls, HasLargeInnerBearing=true, Xtra_r=0.2);
// rotate([180,0,0]) R75_BallRetainerTop(Body_OD=Body_OD, Body_ID=Body_ID, nBolts=nEBayBolts, HasLargeInnerBearing=true, HasAlTube=true, HasSecondServo=true);
// R75_BallRetainerBottom(Body_ID=Body_ID, HasPD_Ring=false, HasLargeInnerBearing=true); // for top of ebay
// R75_BallRetainerBottom(Body_ID=Body_ID, HasPD_Ring=true, HasLargeInnerBearing=true); // for bottom of ebay
// rotate([180,0,0]) STB_TubeEnd(Body_ID=Body_ID, nLockBalls=nLockBalls, Body_OD=Body_OD, Engagement_Len=Engagement_Len);
//
// *** petal deployer ***
//
MainPetal_Len=200;
DroguePetal_Len=110;
// PD_NC_PetalHub(OD=Slider_OD, nPetals=nPetals, HasReplaceableSpringHolder=false, nRopes=3, ShockCord_a=-1, HasThreadedCore=false, ST_DSpring_ID=SE_Spring_CS4323_ID(), ST_DSpring_OD=SE_Spring_CS4323_OD(), CouplerTube_ID=0, CouplerTubeLen=0, CenterHole_d=21); 
// R75_PetalHub(OD=Slider_OD, nPetals=nPetals, nBolts=nPetals*2, Skirt_h=1, HasCenterHole=true);
// rotate([-90,0,0]) PD_PetalSpringHolder();
// PD_Petals(OD=Slider_OD, Len=MainPetal_Len, nPetals=nPetals, Wall_t=1.8, AntiClimber_h=4, HasLocks=false);
// PD_Petals(OD=Slider_OD, Len=DroguePetal_Len, nPetals=nPetals, Wall_t=1.8, AntiClimber_h=4, HasLocks=false);
//
//  *** Spring Handling ***
// 
// SE_SlidingSpringMiddle(OD=Coupler_OD, nRopes=3, SliderLen=40, SpLen=40, SpringStop_Z=20, UseSmallSpring=true);
// SE_SpringEndTop(OD=Coupler_OD-IDXtra, Tube_ID=BT75Coupler_OD-IDXtra-3.6, nRopeHoles=3, CutOutCenter=true); // easier option
// rotate([180,0,0]) SE_SpringEndTypeA(Coupler_OD=Coupler_OD, Coupler_ID=Coupler_ID, nRopes=3); // preferred option
// rotate([180,0,0]) SE_SpringEndBottom(OD=Coupler_OD, Tube_ID=Coupler_OD-2.4, Len=20, nRopeHoles=3, CutOutCenter=true);

// SE_SpringSpacer(OD=Coupler_OD, Tube_ID=Coupler_ID-1, Len=15); // optional adjust length as needed
//
// rotate([180,0,0]) R75_UpperRailGuideMount(Body_ID=Body_ID, MotorTube_OD=MotorTube_OD, Len=30, HasSpokes=true, Extended=0, HasTube=true, HasStopAtTop=true);
//
//
// *** Fin Can ***
//
// FinCan(LowerHalfOnly=false, UpperHalfOnly=true);
// rotate([180,0,0]) FinCan(LowerHalfOnly=true, UpperHalfOnly=false);
// 
// MotorRetainer();
//
// RocketFin(HasSpiralVaseRibs=false);
//
// rotate([90,0,0]) BoltOnRailGuide(Length = RailGuideLen, BoltSpace=12.7, RoundEnds=true);
// rotate([-90,0,0]) RailGuideSpacer(OD=Body_OD, H=RailGuide_h, Length = RailGuideLen, BoltSpace=12.7);
//
// *** Tools ***
//
// BodyDrillingJig(Tube_OD=Body_OD, Tube_ID=Body_ID, nBolts=3, BoltInset=7.5);
//
// ***********************************
//  ***** Routines *****
//
//
// ***********************************
//  ***** for Viewing *****
//
// ShowRocket(ShowInternals=false, DualDeploy=true, ShowDoors=true);
// translate([300,0,0]) ShowRocket(ShowInternals=true);
//
// ***********************************
include<TubesLib.scad>
use<RailGuide.scad>
use<BatteryHolderLib.scad>
use<Fins.scad>
use<NoseCone.scad>
use<ElectronicsBayLib.scad>
use<FinCan2Lib.scad>
use<SpringThingBooster.scad>
use<PetalDeploymentLib.scad>
use<ThreadLib.scad>
use<SpringEndsLib.scad>
use<R75Lib.scad>

//also included
 //include<CommonStuffSAEmm.scad>

Overlap=0.05;
IDXtra=0.2;
$fn=$preview? 24:90;

nLockBalls=5;
Engagement_Len=20;
nPetals=3;


/*
// BlueTube II
Body_OD=BT75Body_OD;
Body_ID=BT75Body_ID;
Coupler_OD=BT75Coupler_OD;
Coupler_ID=BT75Coupler_ID;
Slider_OD=BT75Body_ID-0.5;
/**/

//*
// ULine 75 Heavy
Body_OD=ULineH75Body_OD;
Body_ID=ULineH75Body_ID;
Coupler_OD=BT75Coupler_OD;
Coupler_ID=BT75Coupler_ID;
Slider_OD=ULineH75Body_ID-0.5;
/**/


MotorTube_OD=BT54Body_OD;
MotorTube_ID=BT54Body_ID;
MotorCoupler_OD=BT54Coupler_OD;

MotorTubeHole_d=MotorTube_OD+IDXtra*3;

NC_Len=210;
NC_Tip_r=3.5;
NC_Wall_t=2.2;
NC_Base_L=15;

MainBay_Len=315;
EBay_Len=158; // was 162
nEBayBolts=5;
BodyTubeLen=720;
MotorTubeLen=690;


nFins=5;
Fin_Post_h=Body_OD/2-MotorTube_OD/2-1.2;
Fin_Root_L=200;
Fin_Root_W=8.6;
Fin_Tip_W=1; // not used
Fin_Tip_L=82;
Fin_Span=82;
Fin_TipOffset=30;
Fin_Chamfer_L=38;

FinInset_Len=5;
Can_Len=Fin_Root_L+FinInset_Len*2;
TailCone_Len=35;
Bolt4Inset=4;
RailGuideLen=35;
RailGuide_h=Body_OD/2+2;

module ShowRocket(ShowInternals=false, DualDeploy=false, ShowDoors=false){
	FinCan_Z=35;
	Fin_Z=FinCan_Z+Fin_Root_L/2+FinInset_Len;
	BodyTube_Z=FinCan_Z+Can_Len+Overlap*2;
	EBay_Z=BodyTube_Z+BodyTubeLen+33.5;
	UpperBallLock_Z=EBay_Z+EBay_Len+18.5;
	NoseCone_Z=DualDeploy? EBay_Z+EBay_Len+MainBay_Len+29+Overlap*2:EBay_Z+EBay_Len+2+Overlap*2;

	
	//*
	translate([0,0,NoseCone_Z]){
		BluntOgiveNoseCone(ID=Coupler_OD, OD=Body_OD, L=NC_Len, Base_L=13, 
							Tip_R=NC_Tip_r, Wall_T=NC_Wall_t, Cut_d=0, LowerPortion=false);
		rotate([0,0,-30]) color("LightGreen")
			NC_ShockcordRing75(Body_OD=Body_OD, Body_ID=Body_ID, NC_Base_L=NC_Base_L);}
	
	if (DualDeploy){
	
		if (ShowInternals==false)
			translate([0,0,UpperBallLock_Z+10]) color("LightBlue") Tube(OD=Body_OD, ID=Body_ID, 
				Len=MainBay_Len-Overlap*2, myfn=$preview? 90:360);
		//*
		if (ShowInternals==false)
			translate([0,0,UpperBallLock_Z]) rotate([180,0,0])
				STB_TubeEnd(nLockBalls=nLockBalls, Body_OD=Body_OD, 
								Body_ID=Body_ID, Engagement_Len=20);
		/**/
		translate([0,0,UpperBallLock_Z]) rotate([180,0,0]) color("Tan") R75_BallRetainerTop(Body_OD=Body_OD, Body_ID=Body_ID);

	
	}
	translate([0,0,EBay_Z]) EBay(DualDeploy=DualDeploy, ShowDoors=ShowDoors);
	
	translate([0,0,BodyTube_Z+BodyTubeLen+15+Overlap*2])
		color("Tan") R75_BallRetainerTop(Body_OD=Body_OD, Body_ID=Body_ID);

	/**/
	
	if (ShowInternals){
		translate([0,0,BodyTube_Z+BodyTubeLen+15+Overlap*2-0.2]) R75_BallRetainerBottom(Body_ID=Body_ID, HasPD_Ring=false);
		translate([0,0,BodyTube_Z+BodyTubeLen+15+Overlap*2-9.2]) rotate([0,0,200]) rotate([180,0,0]) 
			R75_PetalHub(Body_OD=Body_OD, Body_ID=Body_ID, Coupler_OD=Coupler_OD);
		translate([0,0,BodyTube_Z+BodyTubeLen+15+Overlap*2-19]) 
			rotate([0,0,200]) rotate([180,0,0]) PD_Petals(OD=Coupler_OD, Len=150, nPetals=nPetals);
	}
	
	if (ShowInternals==false)
	translate([0,0,BodyTube_Z+BodyTubeLen+15])
		STB_TubeEnd(nLockBalls=nLockBalls, Body_OD=Body_OD, Body_ID=Body_ID, Engagement_Len=20);
	
	if (ShowInternals==false)
	translate([0,0,BodyTube_Z]) color("LightBlue") Tube(OD=Body_OD, ID=Body_ID, 
			Len=BodyTubeLen-Overlap*2, myfn=$preview? 90:360);
	
	if (ShowInternals){
		translate([0,0,FinCan_Z-23+MotorTubeLen-10]) 
			R75_UpperRailGuideMount(Body_ID=Body_ID, MotorTube_OD=MotorTube_OD, HasSpokes=true, Extended=15);
			
		translate([0,0,FinCan_Z-23]) color("Blue") Tube(OD=MotorTube_OD, ID=MotorTube_ID, 
			Len=MotorTubeLen-Overlap*2, myfn=$preview? 90:360);
	}
			
	translate([0,0,FinCan_Z]) color("White") FinCan(LowerHalfOnly=false, UpperHalfOnly=false);
	
	//*
	for (j=[0:nFins]) rotate([0,0,360/nFins*j+180/nFins])
		translate([0,Body_OD/2-Fin_Post_h, Fin_Z]) 
			rotate([-90,0,0]) color("Yellow") RocketFin();
	/**/
	
	translate([0,0,FinCan_Z-0.2]) MotorRetainer();
} // ShowRocket

//ShowRocket(DualDeploy=true, ShowDoors=true, ShowInternals=true);
//ShowRocket(ShowInternals=true);

module EBay(DualDeploy=false, TopOnly=false, BottomOnly=false, ShowDoors=false){
	SimpleOneBattSWBay=[[0],[],[180]];
	SimpleTwoBattSWBay=[[0],[],[120,240]];

	Doors=DualDeploy? SimpleTwoBattSWBay:SimpleOneBattSWBay;
	ExtraBolts=DualDeploy? []:[90];
	
	EB_Electronics_BayUniversal(Tube_OD=Body_OD, Tube_ID=Body_ID, DoorAngles=Doors, Len=EBay_Len, 
									nBolts=nEBayBolts, BoltInset=7.5, ShowDoors=ShowDoors,
									HasFwdIntegratedCoupler=false, HasFwdShockMount=false,
									HasAftIntegratedCoupler=false, HasAftShockMount=false,
									HasRailGuide=false, RailGuideLen=35,
									HasFwdCenteringRing=false, HasAftCenteringRing=false, InnerTube_OD=0,
									Bolted=true, ExtraBolts=ExtraBolts, TopOnly=TopOnly, BottomOnly=BottomOnly); 
} // EBay

// EBay(DualDeploy=false, TopOnly=false, BottomOnly=false, ShowDoors=false);
// EBay(DualDeploy=true, TopOnly=false, BottomOnly=false, ShowDoors=false);


module UpperRailBtnMount(){
	Len=15;
	
	difference(){
		cylinder(d=Body_ID, h=Len);
		
		// remove extra
		translate([0,0,-Overlap]) {
		 translate([10,-Body_ID/2,0]) cube([Body_ID,Body_ID,Len+Overlap*2]);
		 mirror([1,0,0]) translate([10,-Body_ID/2,0]) cube([Body_ID,Body_ID,Len+Overlap*2]);
		}
		
		// Motor tube
		translate([0,0,-Overlap]) cylinder(d=MotorTubeHole_d, h=Len+Overlap*2);
		
		// Rail button bolt hole
		translate([0,-Body_OD/2,Len/2]) rotate([90,0,0]) Bolt8Hole();
		
		// Shock cord
		translate([0,MotorTube_OD/2+5,-1]) rotate([20,0,0]) cylinder(d=5, h=Len+5);
	} // difference

	difference(){
		rotate([0,0,90/5]) CenteringRing(OD=Body_ID, ID=MotorTubeHole_d, Thickness=3, nHoles=5, Offset=0);
		
		// Shock cord
		translate([0,MotorTube_OD/2+5,-1]) rotate([20,0,0]) cylinder(d=5, h=Len+5);
	} // difference	
	
} // UpperRailBtnMount

//UpperRailBtnMount();

module UpperRailBtnMount75(){
	Len=20;
	AlTube_d=12.7;
	
	difference(){
		union(){
			$fn=$preview? 90:360;
			CenteringRing(OD=Body_ID, ID=MotorTubeHole_d, Thickness=Len, nHoles=0, Offset=0);
			
			// Tube stop
			translate([0,0,Len-2]) 
				CenteringRing(OD=Body_ID, ID=MotorTube_ID, Thickness=2, nHoles=0, Offset=0);
		} // union
		
		// Shock cord mount
		translate([0,0,AlTube_d/2+2]) rotate([0,90,0]) cylinder(d=AlTube_d+IDXtra, h=Body_OD, center=true);
		
		// Rail button bolt hole
		translate([0,-Body_OD/2,Len-6]) rotate([90,0,0]) Bolt8Hole();
		
	} // difference
} // UpperRailBtnMount75

//UpperRailBtnMount75();

module FinCan(LowerHalfOnly=false, UpperHalfOnly=false){
	RailGuide_z=RailGuideLen/2+15;
	
	FC2_FinCan(Body_OD=Body_OD, Body_ID=Body_ID, Can_Len=Can_Len,
				MotorTube_OD=MotorTube_OD, RailGuide_h=RailGuide_h, RailGuide_z=RailGuide_z, RailGuideLen=RailGuideLen,
				nFins=nFins, HasIntegratedCoupler=true, Coupler_Len=15, nCouplerBolts=nFins,
				HasMotorSleeve=true, HasAftIntegratedCoupler=false,
				Fin_Root_W=Fin_Root_W, Fin_Root_L=Fin_Root_L, Fin_Post_h=Fin_Post_h, Fin_Chamfer_L=Fin_Chamfer_L,
				Cone_Len=TailCone_Len, LowerHalfOnly=LowerHalfOnly, UpperHalfOnly=UpperHalfOnly, HasWireHoles=false, UseTrapFin3=true);
} // FinCan

// rotate([180,0,0]) FinCan();

module MotorRetainer(){
  FC2_MotorRetainer(Body_OD=Body_OD,
						MotorTube_OD=MotorTube_OD, MotorTube_ID=MotorTube_ID,
						HasWrenchCuts=false, Cone_Len=35, ExtraLen=0);
} // MotorRetainer
				
module RocketFin(HasSpiralVaseRibs=false){
	
	TrapFin3(Post_h=Fin_Post_h, Root_L=Fin_Root_L, Tip_L=Fin_Tip_L, Root_W=Fin_Root_W,
				Tip_W=Fin_Tip_W, Span=Fin_Span, Chamfer_L=Fin_Chamfer_L,
				TipOffset=Fin_TipOffset,
				Bisect=false, Bisect_X=0,
				HasSpar=false, Spar_d=8, Spar_L=100, PrinterBrim_H=0.8, HasSpiralVaseRibs=HasSpiralVaseRibs);
	
} // RocketFin

//RocketFin();




































