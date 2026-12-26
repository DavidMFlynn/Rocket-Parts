// ***********************************
// Project: 3D Printed Rocket
// Filename: Rocket75F.scad
// by David M. Flynn
// Created: 10/23/2026
// Revision: 0.9.0  10/23/2026 
// Units: mm
// ***********************************
//  ***** Notes *****
//
//  Test bed for 3 stage Rocket 
//   Booster 1 75mm Body and 54mm motor. J550ST, J800T, K1100T
//   Booster 2 75mm Body and 38mm motor. I300T, I435T, J350W
//   Sustainer 75mm body and 38mm motor. H123W, I161W, I180W
//
//  Dual deploy:
//   Mission Control V3 / RocketServo2
//
//  ***** Parts *****
//
//  ***** Hardware *****
//
//  ***** History *****
//
// 0.9.0  10/23/2026 Copied from Rocket75D 1.3.9
//
// ***********************************
//  ***** for STL output *****
//
// *** Nosecode ***
//
// BluntOgiveNoseCone(ID=Body_ID, OD=Body_OD*CF_Comp+Vinyl_d, L=NC_Len, Base_L=NC_Base_L, Tip_R=NC_Tip_r, Wall_T=NC_Wall_t, FillTip=true);
// BluntOgiveNoseCone(ID=Body_ID, OD=Body_OD*CF_Comp+Vinyl_d, L=NC_Len, Base_L=NC_Base_L, Tip_R=NC_Tip_r, Wall_T=NC_WallCF_t, FillTip=true); // thinner
//
// NC_ShockcordRing75(Body_OD=Body_OD*CF_Comp+Vinyl_d, Body_ID=Body_ID, NC_Base_L=NC_Base_L);
//
// *** Single/Dual Deploy Electronics Bay ***
//
DualDeploy=true;
nEBayBolts=5;
// rotate([180,0,0]) ElectronicsBay(IsDualDeploy=DualDeploy, ShowDoors=false, TopOnly=true, BottomOnly=false);
// ElectronicsBay(IsDualDeploy=DualDeploy, ShowDoors=false, TopOnly=false, BottomOnly=true);
// rotate([180,0,0]) ElectronicsBay(IsDualDeploy=false, ShowDoors=false, TopOnly=true, BottomOnly=false);
// ElectronicsBay(IsDualDeploy=false, ShowDoors=false, TopOnly=false, BottomOnly=true);
// 
// *** Doors ***
//
// rotate([-90,0,0]) EB_AltDoor(Tube_OD=Body_OD*CF_Comp+Vinyl_d);
// rotate([-90,0,0]) EB_BattDoor(Tube_OD=Body_OD*CF_Comp+Vinyl_d, HasSwitch=true, DoubleBatt=false);
// rotate([-90,0,0]) EB_BattDoor(Tube_OD=Body_OD*CF_Comp+Vinyl_d, HasSwitch=false, DoubleBatt=false);
// rotate([-90,0,0]) EB_BattDoor(Tube_OD=Body_OD*CF_Comp+Vinyl_d, HasSwitch=false, DoubleBatt=true);
// rotate([-90,0,0]) EB_RocketServo2Door(Tube_OD=Body_OD*CF_Comp+Vinyl_d, HasMagSwitch=false, HasBatt=false, BlankDoor=false, EndFlat_t=0.4);
// rotate([-90,0,0]) EB_DoubleRocketServo2Door(Tube_OD=Body_OD*CF_Comp+Vinyl_d, HasMagSwitch=false, HasBatt=false, BlankDoor=false, EndFlat_t=0.5, ForceLongDoor=true);
// rotate([-90,0,0]) EB_DoubleRocketServo2Door(Tube_OD=Body_OD*CF_Comp+Vinyl_d, HasMagSwitch=false, HasBatt=false, BlankDoor=false, EndFlat_t=0.5, ForceLongDoor=false);
// rotate([-90,0,0]) EB_Batt_DoorMagSW(Tube_OD=Body_OD*CF_Comp+Vinyl_d, HasMagSwitch=false, BlankDoor=false, TwoBatteries=true, EndFlat_t=0.5, ForceLongDoor=true);
// rotate([-90,0,0]) EB_Batt_DoorMagSW(Tube_OD=Body_OD*CF_Comp+Vinyl_d, HasMagSwitch=true, BlankDoor=false, TwoBatteries=true, EndFlat_t=0.5, ForceLongDoor=false);
//
// *** Ball Lock ***
//
// STB_LockDisk(Body_ID=Body_ID, nLockBalls=nLockBalls, HasLargeInnerBearing=true, Xtra_r=0.2); // Print 2
// rotate([180,0,0]) R75_BallRetainerTop(Body_OD=Body_OD*CF_Comp+Vinyl_d, Body_ID=Body_ID, nBolts=nEBayBolts, HasLargeInnerBearing=true, HasSecondServo=true);
// R75_BallRetainerBottom(Body_ID=Body_ID, HasPD_Ring=false, HasLargeInnerBearing=true); // Forward
// R75_BallRetainerBottom(Body_ID=Body_ID, HasPD_Ring=true, HasLargeInnerBearing=true); // Aft
// rotate([180,0,0]) STB_TubeEnd(Body_ID=Body_ID, nLockBalls=nLockBalls, Body_OD=Body_OD*CF_Comp, Engagement_Len=R75_STB_Engagement()); // Print 2
//
// *** petal deployer ***
//
// PD_NC_PetalHub(OD=Slider_OD, nPetals=nPetals, HasReplaceableSpringHolder=false, nRopes=3, ShockCord_a=-1, HasThreadedCore=false, ST_DSpring_ID=SE_Spring_CS4323_ID(), ST_DSpring_OD=SE_Spring_CS4323_OD(), CouplerTube_ID=0, CouplerTubeLen=0, CenterHole_d=21); // for dual deploy only
// R75_PetalHub(OD=Slider_OD, nPetals=nPetals, nBolts=nPetals*2, Skirt_h=0, HasCenterHole=true); // for bottom of ebay
// rotate([-90,0,0]) PD_PetalSpringHolder();  // Print 6
// PD_Petals(OD=Slider_OD, Len=ForwardPetal_Len, nPetals=nPetals, Wall_t=1.8, AntiClimber_h=4, HasLocks=false);
// PD_Petals(OD=Slider_OD, Len=AftPetal_Len, nPetals=nPetals, Wall_t=1.8, AntiClimber_h=4, HasLocks=false);
// PD_Petals(OD=Slider_OD, Len=B2_Petal_Len, nPetals=nPetals, Wall_t=1.8, AntiClimber_h=4, HasLocks=false);
// PD_Petals(OD=Slider_OD, Len=B1_Petal_Len, nPetals=nPetals, Wall_t=1.8, AntiClimber_h=4, HasLocks=false);
//
// rotate([180,0,0]) SE_SpringEndTop(OD=Slider_OD, Tube_ID=Coupler_OD-4.4, nRopeHoles=6, CutOutCenter=true, Len=28);
// SE_SlidingSpringMiddle(OD=Slider_OD, nRopes=3);
//
// SE_SpringEndBottom(OD=Coupler_OD, Tube_ID=Coupler_OD-3.6, Len=15, nRopeHoles=3, CutOutCenter=true);
// SE_SpringSpacer(OD=Coupler_OD, Tube_ID=Coupler_OD-2.4, Len=85); // only needed if body tube is longer than minimum, can also use coupler tube
// 
// Tube(OD=Slider_OD, ID=Slider_OD-2.7, Len=100, myfn=$preview? 36:360);
//
// rotate([180,0,0]) R75_UpperRailGuideMount(Body_ID=Body_ID, MotorTube_OD=S_MotorTube_OD, Len=25, HasSpokes=true, Extended=0, HasTube=false, HasStopAtTop=true);
//
// rotate([180,0,0]) S_LowerElectronicsBay(IsDualDeploy=false, ShowDoors=false, TopOnly=true, BottomOnly=false);
// S_LowerElectronicsBay(IsDualDeploy=false, ShowDoors=false, TopOnly=false, BottomOnly=true);
//
// *** Fin Can ***
//
// Rocket75D_SFincan(LowerHalfOnly=false, UpperHalfOnly=false);
//
// rotate([0,0,90]) RocketFin(HasSpiralVaseRibs=false);
//
// rotate([90,0,0]) BoltOnRailGuide(Length = RailGuideLen, BoltSpace=12.7, RoundEnds=true, ExtraBack=0);
// rotate([-90,0,0]) RailGuideSpacer(OD=Body_OD*CF_Comp, H=RailGuide_h, Length = RailGuideLen, BoltSpace=12.7);
// 
// ***********************************
//  ***** Booster Parts *****
//
//  *** Stager ***
// rotate([180,0,0]) Stager_Sustainer_Cup(Tube_OD=Body_OD*CF_Comp+Vinyl_d, nLocks=nLocks, MotorTube_OD=S_MotorTube_OD, Motor_Len=10, nFins=5, StagerCollarLen=17.7);
// rotate([180,0,0]) Stager_Sustainer_Cup(Tube_OD=Body_OD*CF_Comp+Vinyl_d, nLocks=nLocks, MotorTube_OD=B2_MotorTube_OD, Motor_Len=10, nFins=5, StagerCollarLen=17.7);
// 
// Stager_Sustainer_Tailcone(Tube_OD=Body_OD*CF_Comp+Vinyl_d, nLocks=nLocks, MotorTube_OD=S_MotorTube_OD, Motor_Len=10, TailConeLen=15);
// Stager_Sustainer_Tailcone(Tube_OD=Body_OD*CF_Comp+Vinyl_d, nLocks=nLocks, MotorTube_OD=S_MotorTube_OD, Motor_Len=35, TailConeLen=40); // Requires 25mm spacer
//
// rotate([-90,0,0]) Stager_LockRod(Adj=0.0);
// rotate([-90,0,0]) Stager_LockRod(Adj=-0.5);
// rotate([-90,0,0]) Stager_LockRod(Adj=-1.0);
// Stager_Saucer(Tube_OD=Body_OD*CF_Comp+Vinyl_d, nLocks=nLocks);
// Stager_Mech(Tube_OD=Body_OD*CF_Comp+Vinyl_d, nLocks=nLocks, Skirt_ID=Body_ID, Skirt_Len=Stager_SkirtLen, nSkirtBolts=6, ShowLocked=true);
// rotate([180,0,0]) Stager_OuterBearingCover(Tube_OD=Body_OD*CF_Comp+Vinyl_d, nLocks=nLocks); // Secures Outer Race of Main Bearing
// Stager_LockRing(Tube_OD=Body_OD*CF_Comp+Vinyl_d, nLocks=nLocks); 
// rotate([180,0,0]) Stager_Indexer(Tube_OD=Body_OD*CF_Comp+Vinyl_d, nLocks=nLocks);
// Stager_ServoPlate(Tube_OD=Body_OD*CF_Comp+Vinyl_d, Skirt_ID=Body_ID, nLocks=nLocks, OverCenter=IDXtra, Servo_ID=ServoHD0411MG_ID,ServoRotation_a=70);
// rotate([180,0,0]) Stager_ServoMount(Servo_ID=ServoHD0411MG_ID);
//
// rotate([180,0,0]) B_ElectronicsBay(IsDualDeploy=false, ShowDoors=false, TopOnly=true, BottomOnly=false);
// B_ElectronicsBay(IsDualDeploy=false, ShowDoors=false, TopOnly=false, BottomOnly=true);
//
// rotate([180,0,0]) PD_Petals(OD=Coupler_OD, Len=B_Petal_Len, nPetals=nPetals, Wall_t=1.8, AntiClimber_h=4, HasLocks=false);
//
// rotate([180,0,0]) SE_SpringEndTypeA2(Coupler_OD=Slider_OD, Coupler_ID=Coupler_ID, nRopes=6, Spring_OD=SE_Spring_CS11890_OD());
// Tube(OD=Slider_OD, ID=Coupler_ID+IDXtra, Len=25, myfn=$preview? 36:360);
// rotate([180,0,0]) SE_SpringEndTypeA2(Coupler_OD=Slider_OD, Coupler_ID=Coupler_ID, Inner_ID=55, nRopes=6, IsBase=true, Spring_OD=SE_Spring_CS11890_OD(), Spring_ID=SE_Spring_CS11890_ID());
// SE_MtrTubeSpringEnd(Body_ID=Body_ID, MtrTubeOD=B1_MotorTube_OD, Spring_OD=SE_Spring_CS11890_OD());
// Tube(OD=Slider_OD, ID=Slider_OD-2.4, Len=12, myfn=$preview? 36:360); // Spacer
//
// rotate([180,0,0]) R75_UpperRailGuideMount(Body_ID=Body_ID, MotorTube_OD=B2_MotorTube_OD, Len=25, HasSpokes=true, Extended=0, HasTube=false, HasStopAtTop=true);
// rotate([180,0,0]) R75_UpperRailGuideMount(Body_ID=Body_ID, MotorTube_OD=B1_MotorTube_OD, Len=25, HasSpokes=true, Extended=0, HasTube=false, HasStopAtTop=true);
//
// B2_Fincan(LowerHalfOnly=false, UpperHalfOnly=true);
// rotate([180,0,0]) B2_Fincan(LowerHalfOnly=true, UpperHalfOnly=false);
//
// B1_Fincan(LowerHalfOnly=false, UpperHalfOnly=true);
// rotate([180,0,0]) B1_Fincan(LowerHalfOnly=true, UpperHalfOnly=false);
//
// rotate([0,0,90]) RocketB2Fin();
// rotate([0,0,90]) RocketB1Fin();
// 
// Rocket75D_MotorRetainer();
//
// ***********************************
//  ***** Tools *****
//
// BodyDrillingJig(Tube_OD=Body_OD*CF_Comp+Vinyl_d+0.5, Tube_ID=Body_ID, nBolts=3, BoltInset=7.8); // nosecone
// BodyDrillingJig(Tube_OD=Body_OD*CF_Comp+Vinyl_d+0.5, Tube_ID=Body_ID, nBolts=5, BoltInset=5.3); // fincan
//
// ***********************************
//  ***** Routines *****
//
//
// ***********************************
//  ***** for Viewing *****
//
// ShowRocket(ShowInternals=false, ShowDoors=true);
// ShowRocket(ShowInternals=true, ShowDoors=false);
//
/* // Show whole rocket
	translate([0,0,1786.6]) ShowRocket(IsDualDeploy=true, ShowInternals=false, ShowDoors=true);
	translate([0,0,982.5]) ShowBooster2(ShowInternals=false, ShowDoors=true);
	ShowBooster1(ShowInternals=false, ShowDoors=true);
/**/
// 
// ShowBooster2(ShowInternals=false, ShowDoors=true);
// ShowBooster2(ShowInternals=true, ShowDoors=false);
//
// ShowBooster1(ShowInternals=false, ShowDoors=true);
// ShowBooster1(ShowInternals=true, ShowDoors=false);
//
// ***********************************
include<TubesLib.scad>
use<BatteryHolderLib.scad>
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
NC_Len=212;
NC_Tip_r=4; // was 6
NC_Wall_t=1.8;
NC_WallCF_t=1.4;
NC_Base_L=15;

EBay_Len=162;
S_EBay_Len=158;
S_LowerEBayLen=156;
IsDualDeploy=true;

nPetals=3;
nLockBalls=5;
RailGuideLen=35;

ForwardPetal_Len=200; // Main 'chute and lots of shock cord
AftPetal_Len=150; // Drogue
B2_Petal_Len=180;
B1_Petal_Len=180;

Vinyl_d=0.5; // added to fin can OD


// U-Line 3" Mailing Tube version
Body_OD=ULineH75Body_OD;
Body_ID=ULineH75Body_ID;
Coupler_OD=BT75Coupler_OD;
Coupler_ID=BT75Coupler_ID;
Slider_OD=Body_ID-0.6;

// *** Sustainer, 38mm Motor Tube ***
S_MotorTube_OD=ULine38Body_OD;
S_MotorTube_ID=ULine38Body_ID;
S_MotorCoupler_OD=BT38Coupler_OD;

// *** Booster 2, 38mm Motor Tube ***
B2_MotorTube_OD=ULine38Body_OD;
B2_MotorTube_ID=ULine38Body_ID;
B2_MotorCoupler_OD=BT38Coupler_OD;

// Booster 1 Motor Tube
B1_MotorTube_OD=LOC54Body_OD;
B1_MotorTube_ID=LOC54Body_ID;
B1_MotorCoupler_OD=LOC54Coupler_OD;
B1_TailCone_Len=40;
B1_TailConeExtra_OD=2;


// constants for 75mm stager
nLocks=3;
DefaultBody_OD=ULineH75Body_OD;
DefaultBody_ID=ULineH75Body_ID;
DefaultMotorTube_OD=LOC54Body_OD;
DefaultServo=ServoMG90S_ID; //ServoMS75_ID;
MainBearing_OD=Bearing6807_OD;
MainBearing_ID=Bearing6807_ID;
MainBearing_T=Bearing6807_T;

Stager_SkirtLen=24;


// 5 simple trap fins
nFins=5;
S_Fin_Post_h=Body_OD/2-S_MotorTube_OD/2-1.2;
S_Fin_Root_L=150;
S_Fin_Root_W=8.0;
S_Fin_Tip_W=2.0;
S_Fin_Tip_L=90;
S_Fin_Span=90;
S_Fin_TipOffset=0;
S_Fin_Chamfer_L=22;
S_FinInset_Len=5;
S_FinCan_Wall_t=1.1;
FinCan_HasMidCenteringRing=false;

// Booster2 fin
B2_FinScale=1.25;
B2_Fin_Post_h=Body_OD/2-B2_MotorTube_OD/2-1.2;
B2_Fin_Root_L=S_Fin_Root_L*B2_FinScale;
B2_Fin_Root_W=S_Fin_Root_W*B2_FinScale;
B2_Fin_Tip_W=2.0;
B2_Fin_Tip_L=S_Fin_Tip_L*B2_FinScale;
B2_Fin_Span=S_Fin_Span*B2_FinScale;
B2_Fin_TipOffset=S_Fin_TipOffset*B2_FinScale;
B2_Fin_Chamfer_L=S_Fin_Chamfer_L*B2_FinScale;
B2_FinInset_Len=5;
B2_FinCan_Wall_t=1.1;

/*
echo(B2_Fin_Root_L=B2_Fin_Root_L);
echo(B2_Fin_Root_W=B2_Fin_Root_W);
echo(B2_Fin_Tip_L=B2_Fin_Tip_L);
echo(B2_Fin_Span=B2_Fin_Span);
/**/

// Booster fin
B1_FinScale=1.5625;
B1_Fin_Post_h=Body_OD/2-B1_MotorTube_OD/2-1.2;
B1_Fin_Root_L=S_Fin_Root_L*B1_FinScale;
B1_Fin_Root_W=S_Fin_Root_W*B1_FinScale;
B1_Fin_Tip_W=2.0;
B1_Fin_Tip_L=S_Fin_Tip_L*B1_FinScale;
B1_Fin_Span=S_Fin_Span*B1_FinScale;
B1_Fin_TipOffset=S_Fin_TipOffset*B1_FinScale;
B1_Fin_Chamfer_L=S_Fin_Chamfer_L*B1_FinScale;
B1_FinInset_Len=5;
B1_FinCan_Wall_t=1.1;

/*
echo(B1_Fin_Root_L=B1_Fin_Root_L);
echo(B1_Fin_Root_W=B1_Fin_Root_W);
echo(B1_Fin_Tip_L=B1_Fin_Tip_L);
echo(B1_Fin_Span=B1_Fin_Span);
/**/

S_FinCan_Len=S_Fin_Root_L+S_FinInset_Len*2; // Calculated fin can length
B2_FinCan_Len=B2_Fin_Root_L+B2_FinInset_Len*2; // Calculated fin can length
B1_FinCan_Len=B1_Fin_Root_L+B1_FinInset_Len*2; // Calculated fin can length

echo(S_FinCan_Len=S_FinCan_Len);
echo(B2_FinCan_Len=B2_FinCan_Len);
echo(B1_FinCan_Len=B1_FinCan_Len);

S_MotorTubeHole_d=S_MotorTube_OD+IDXtra*3;
B2_MotorTubeHole_d=B2_MotorTube_OD+IDXtra*3;
B1_MotorTubeHole_d=B1_MotorTube_OD+IDXtra*3;

RailGuide_h=Body_OD/2+2;

// For display only, not used by parts
SustainerStretch=284
;
S_MainBay_Len=300;
S_BodyTubeLen=340+SustainerStretch;
S_MotorTubeLen=S_FinCan_Len+98+SustainerStretch;

B2_BodyLen=430;
B2_MotorTubeLen=350; // min. B2_FinCan_Len+68;

B1_BodyLen=480;
B1_MotorTubeLen=473; // fits 54/1706 case, min. B1_FinCan_Len+100;

echo(S_MainBay_Len=S_MainBay_Len);
echo(S_BodyTubeLen=S_BodyTubeLen);
echo(S_MotorTubeLen=S_MotorTubeLen);
echo(B2_BodyLen=B2_BodyLen);
echo(B2_MotorTubeLen=B2_MotorTubeLen);
echo(B1_BodyLen=B1_BodyLen);
echo(B1_MotorTubeLen=B1_MotorTubeLen);

module ShowRocket(IsDualDeploy=true, ShowInternals=false, ShowDoors=false){
	FinCan_Z=3;
	Fin_Z=FinCan_Z+S_FinCan_Len/2;
	MotorTube_Z=FinCan_Z-3;
	BodyTube_Z=FinCan_Z+S_FinCan_Len+Overlap*2;
	BallLock_Z=BodyTube_Z+S_BodyTubeLen+10;
	EBay_Z=BallLock_Z+13.0;
	UpperBallLock_Z=EBay_Z+EBay_Len+13;
	NoseCone_Z=IsDualDeploy? UpperBallLock_Z+S_MainBay_Len+12+Overlap*2:EBay_Z+EBay_Len+3;
	
	echo(str("Overall Length = ",(NoseCone_Z+NC_Len)/25.4));

	translate([0,0,NoseCone_Z]){
		rotate([0,0,90]) BluntOgiveNoseCone(ID=Coupler_OD, OD=Body_OD*CF_Comp, L=NC_Len, Base_L=13, 
							Tip_R=NC_Tip_r, Wall_T=NC_Wall_t, LowerPortion=false);
		rotate([0,0,-30]) color("LightGreen")
			NC_ShockcordRing75(Body_OD=Body_OD*CF_Comp, Body_ID=Body_ID, NC_Base_L=NC_Base_L);}
	
	
	
	if (!ShowInternals && IsDualDeploy)
		translate([0,0,UpperBallLock_Z+10]) color("LightBlue") 
			Tube(OD=Body_OD*CF_Comp, ID=Body_ID, Len=S_MainBay_Len-Overlap*2, myfn=$preview? 90:360);
				
	// Main parachute compartment parts
	if (ShowInternals && IsDualDeploy){
		translate([0,0,NoseCone_Z-60]) SE_SlidingSpringMiddle(OD=Coupler_OD, nRopes=3);
		
		translate([0,0,UpperBallLock_Z+ForwardPetal_Len+20+9]) rotate([180,0,0]) 
			PD_NC_PetalHub(OD=Slider_OD, nPetals=nPetals, HasReplaceableSpringHolder=false, nRopes=3, ShockCord_a=-1, 
					HasThreadedCore=false, ST_DSpring_ID=SE_Spring_CS4323_ID(), ST_DSpring_OD=SE_Spring_CS4323_OD(), 
					CouplerTube_ID=0, CouplerTubeLen=0, CenterHole_d=10);
			
		translate([0,0,UpperBallLock_Z+ForwardPetal_Len+20]) rotate([180,0,0]) 
			PD_Petals(OD=Coupler_OD, Len=ForwardPetal_Len, nPetals=nPetals, Wall_t=1.8, AntiClimber_h=4, HasLocks=false);
	
		translate([0,0,UpperBallLock_Z]) rotate([180,0,0]) 
			R75_BallRetainerBottom(Body_ID=Body_ID, HasPD_Ring=false);
	} // if (ShowInternals)
	
	//*
	if (!ShowInternals && IsDualDeploy)
		translate([0,0,UpperBallLock_Z]) rotate([180,0,0])
			STB_TubeEnd(Body_ID=Body_ID, nLockBalls=nLockBalls, Body_OD=Body_OD*CF_Comp, Engagement_Len=R75_STB_Engagement());
	/**/
	if (IsDualDeploy)
		translate([0,0,UpperBallLock_Z]) rotate([180,0,0]) color("Tan") R75_BallRetainerTop(Body_OD=Body_OD*CF_Comp+Vinyl_d, Body_ID=Body_ID);
	
	translate([0,0,EBay_Z]) 
			ElectronicsBay(IsDualDeploy=IsDualDeploy, ShowDoors=ShowDoors, TopOnly=false, BottomOnly=false);
	
	translate([0,0,BallLock_Z])
		color("Tan") R75_BallRetainerTop(Body_OD=Body_OD*CF_Comp+Vinyl_d, Body_ID=Body_ID);
	
	// Drogue compartment parts
	if (ShowInternals){
		translate([0,0,BallLock_Z]) 
			R75_BallRetainerBottom(Body_ID=Body_ID, HasPD_Ring=true);
			
		translate([0,0,BallLock_Z-19.5]) rotate([0,0,200]) rotate([180,0,0]) 
			R75_PetalHub(OD=Coupler_OD*CF_Comp, nPetals=nPetals, nBolts=nPetals*2, Skirt_h=1, HasCenterHole=true);
			
		translate([0,0,BallLock_Z-29]) 
			rotate([0,0,200]) rotate([180,0,0]) 
				PD_Petals(OD=Coupler_OD, Len=AftPetal_Len, nPetals=nPetals, Wall_t=1.8, AntiClimber_h=4, HasLocks=false);
			
		//translate([0,0,MotorTube_Z+S_MotorTubeLen+17+45])
		//	SE_SpringEndTop(OD=Coupler_OD, Tube_ID=Coupler_OD-4.4, nRopeHoles=3, CutOutCenter=true);
			
		//translate([0,0,MotorTube_Z+S_MotorTubeLen+17]) SE_SlidingSpringMiddle(OD=Coupler_OD, nRopes=3);
		//translate([0,0,MotorTube_Z+S_MotorTubeLen])
		//	R75_MotorTubeTopper(Body_ID=Body_ID, MotorTube_OD=S_MotorTube_OD, MotorTube_ID=S_MotorTube_ID);
	} // if (ShowInternals)
	
	if (ShowInternals==false)
	translate([0,0,BallLock_Z])
		STB_TubeEnd(Body_ID=Body_ID, nLockBalls=nLockBalls, Body_OD=Body_OD*CF_Comp, Engagement_Len=R75_STB_Engagement());
	
	if (ShowInternals==false)
	translate([0,0,BodyTube_Z]) color("LightBlue") 
		Tube(OD=Body_OD*CF_Comp, ID=Body_ID, Len=S_BodyTubeLen-Overlap*2, myfn=$preview? 90:360);
	
	//*
	if (ShowInternals){
		translate([0,0,MotorTube_Z+S_MotorTubeLen+31]){
		translate([0,0,12.2]) color("LightBlue") 
			Tube(OD=Coupler_OD, ID=Coupler_ID, Len=25, myfn=$preview? 90:360);
		color("Tan") 
			SE_SpringEndTypeA2(Coupler_OD=Coupler_OD, Coupler_ID=Coupler_ID, nRopes=6, Spring_OD=SE_Spring_CS11890_OD());
		translate([0,0,-5])
		rotate([180,0,0]) SE_SpringEndTypeA2(Coupler_OD=Slider_OD, Coupler_ID=Coupler_ID, Inner_ID=55, 
				nRopes=6, IsBase=true, Spring_OD=SE_Spring_CS11890_OD(), Spring_ID=SE_Spring_CS11890_ID());
		}
	}
	/**/
	
	//*
	if (ShowInternals) translate([0,0,MotorTube_Z]){
		color("Blue") 
			Tube(OD=S_MotorTube_OD, ID=S_MotorTube_ID, Len=S_MotorTubeLen-Overlap*2, myfn=$preview? 90:360);
		translate([0,0,S_MotorTubeLen-22])
			R75_UpperRailGuideMount(Body_ID=Body_ID, MotorTube_OD=B2_MotorTube_OD, Len=25, 
				HasSpokes=true, Extended=0, HasTube=false, HasStopAtTop=true);	
	}
	/**/
			
	translate([0,0,FinCan_Z]) color("White") Rocket75D_SFincan(LowerHalfOnly=false, UpperHalfOnly=false);
	
	for (j=[0:nFins]) rotate([0,0,360/nFins*j+180/nFins])
		translate([0, Body_OD/2-S_Fin_Post_h, Fin_Z]) 
			rotate([-90,0,0]) color("Yellow") RocketFin(false);

	translate([0,0,FinCan_Z-3]) ATRMS_38_480_Motor(HasEyeBolt=true);
	//translate([0,0,FinCan_Z-3]) ATRMS_38_600_Motor(HasEyeBolt=true);
	
} // ShowRocket

// ShowRocket(IsDualDeploy=false, ShowDoors=true);
// ShowRocket(IsDualDeploy=true, ShowDoors=true);
// ShowRocket(IsDualDeploy=false, ShowInternals=true);


module ShowBooster2(ShowInternals=false, ShowDoors=false){
	FinCan_Z=3;
	Fin_Z=FinCan_Z+B2_FinCan_Len/2;
	MotorTube_Z=FinCan_Z-3;
	MTCR_Z=MotorTube_Z+B2_MotorTubeLen-10;
	BodyTube_Z=FinCan_Z+B2_FinCan_Len;
	BallLock_Z=BodyTube_Z+B2_BodyLen+10;
	EBay_Z=BallLock_Z+13.0;
	Stager_Z=EBay_Z+EBay_Len+Stager_SkirtLen+33;
	
	translate([0,0,Stager_Z]) {
		Stager_Sustainer_Cup(Tube_OD=Body_OD*CF_Comp+Vinyl_d, nLocks=nLocks, MotorTube_OD=DefaultMotorTube_OD, Motor_Len=10, nFins=5, StagerCollarLen=18);
		color("Blue") Stager_Saucer(Tube_OD=Body_OD*CF_Comp+Vinyl_d, nLocks=nLocks);
		Stager_Mech(Tube_OD=Body_OD*CF_Comp+Vinyl_d, nLocks=nLocks, Skirt_ID=Body_ID, Skirt_Len=Stager_SkirtLen, nSkirtBolts=3, ShowLocked=true);
	}
	
	translate([0,0,EBay_Z]) 
			B_ElectronicsBay(IsDualDeploy=false, ShowDoors=ShowDoors, TopOnly=false, BottomOnly=false);
			
	translate([0,0,BallLock_Z])
		color("Tan") R75_BallRetainerTop(Body_OD=Body_OD*CF_Comp+Vinyl_d, Body_ID=Body_ID);
		
	if (!ShowInternals)
		translate([0,0,BallLock_Z]) //rotate([180,0,0])
			STB_TubeEnd(Body_ID=Body_ID, nLockBalls=nLockBalls, Body_OD=Body_OD*CF_Comp+Vinyl_d, Engagement_Len=R75_STB_Engagement());
			
	if (ShowInternals){
		translate([0,0,BallLock_Z]) 
			R75_BallRetainerBottom(Body_ID=Body_ID, HasPD_Ring=true);
			
		translate([0,0,BallLock_Z-19.5]) rotate([0,0,200]) rotate([180,0,0]) 
			R75_PetalHub(OD=Slider_OD, nPetals=nPetals, nBolts=nPetals*2, Skirt_h=1, HasCenterHole=true);
			
		translate([0,0,BallLock_Z-29]) 
			rotate([0,0,200]) rotate([180,0,0]) 
				PD_Petals(OD=Coupler_OD, Len=B2_Petal_Len, nPetals=nPetals, Wall_t=1.8, AntiClimber_h=4, HasLocks=false);
	} // if (ShowInternals)
	
	if (!ShowInternals)
		translate([0,0,BodyTube_Z-Overlap]) color("LightGreen")
			Tube(OD=Body_OD+Vinyl_d, ID=Body_ID, Len=B2_BodyLen-Overlap*2, myfn=$preview? 90:360);
	
	//*
	if (ShowInternals){
		translate([0,0,MotorTube_Z+B2_MotorTubeLen+31]){
		translate([0,0,12.2]) color("LightBlue") 
			Tube(OD=Coupler_OD, ID=Coupler_ID, Len=25, myfn=$preview? 90:360);
		color("Tan") 
			SE_SpringEndTypeA2(Coupler_OD=Coupler_OD, Coupler_ID=Coupler_ID, nRopes=6, Spring_OD=SE_Spring_CS11890_OD());
		translate([0,0,-5])
		rotate([180,0,0]) SE_SpringEndTypeA2(Coupler_OD=Slider_OD, Coupler_ID=Coupler_ID, Inner_ID=55, 
				nRopes=6, IsBase=true, Spring_OD=SE_Spring_CS11890_OD(), Spring_ID=SE_Spring_CS11890_ID());
		}
	}
	/**/
	
	//*
	if (ShowInternals)
	translate([0,0,MotorTube_Z]){
		color("Blue") 
			Tube(OD=B2_MotorTube_OD, ID=B2_MotorTube_ID, Len=B2_MotorTubeLen-Overlap*2, myfn=$preview? 90:360);
		translate([0,0,B2_MotorTubeLen-22])
			R75_UpperRailGuideMount(Body_ID=Body_ID, MotorTube_OD=B2_MotorTube_OD, Len=25, 
				HasSpokes=true, Extended=0, HasTube=false, HasStopAtTop=true);	
	}
	/**/
	
	translate([0,0,FinCan_Z]) color("White") B2_Fincan(LowerHalfOnly=false, UpperHalfOnly=false);
	
	for (j=[0:nFins]) rotate([0,0,360/nFins*j+180/nFins])
		translate([0, Body_OD/2-B2_Fin_Post_h, Fin_Z]) 
			rotate([-90,0,0]) color("Yellow") RocketB2Fin();
			
	//translate([0,0,FinCan_Z-0.2]) Rocket75D_MotorRetainer();
	translate([0,0,FinCan_Z-3]) ATRMS_38_480_Motor(HasEyeBolt=true);
	//translate([0,0,FinCan_Z-3]) ATRMS_38_600_Motor(HasEyeBolt=true);
	//translate([0,0,FinCan_Z-3]) ATRMS_38_720_Motor(HasEyeBolt=true);
	//translate([0,0,FinCan_Z-28]) ATRMS_54_852_Motor(HasEyeBolt=true);
} // ShowBooster2

// ShowBooster2(ShowInternals=true);
// ShowBooster2(ShowInternals=false);

module ShowBooster1(ShowInternals=false, ShowDoors=false){
	FinCan_Z=35;
	Fin_Z=FinCan_Z+B1_FinCan_Len/2;
	MotorTube_Z=FinCan_Z-38;
	MTCR_Z=MotorTube_Z+B1_MotorTubeLen-10;
	BodyTube_Z=FinCan_Z+B1_FinCan_Len;
	BallLock_Z=BodyTube_Z+B1_BodyLen+10;
	EBay_Z=BallLock_Z+13.0;
	Stager_Z=EBay_Z+EBay_Len+Stager_SkirtLen+33;
	
	translate([0,0,Stager_Z]) {
		Stager_Sustainer_Cup(Tube_OD=Body_OD*CF_Comp+Vinyl_d, nLocks=nLocks, MotorTube_OD=DefaultMotorTube_OD, Motor_Len=10, nFins=5, StagerCollarLen=18);
		color("Blue") Stager_Saucer(Tube_OD=Body_OD*CF_Comp+Vinyl_d, nLocks=nLocks);
		Stager_Mech(Tube_OD=Body_OD*CF_Comp+Vinyl_d, nLocks=nLocks, Skirt_ID=Body_ID, Skirt_Len=Stager_SkirtLen, nSkirtBolts=3, ShowLocked=true);
	}
	
	translate([0,0,EBay_Z]) 
			B_ElectronicsBay(IsDualDeploy=false, ShowDoors=ShowDoors, TopOnly=false, BottomOnly=false);
			
	translate([0,0,BallLock_Z])
		color("Tan") R75_BallRetainerTop(Body_OD=Body_OD*CF_Comp+Vinyl_d, Body_ID=Body_ID);
		
	if (!ShowInternals)
		translate([0,0,BallLock_Z]) //rotate([180,0,0])
			STB_TubeEnd(Body_ID=Body_ID, nLockBalls=nLockBalls, Body_OD=Body_OD*CF_Comp+Vinyl_d, Engagement_Len=R75_STB_Engagement());
			
	if (ShowInternals){
		translate([0,0,BallLock_Z]) 
			R75_BallRetainerBottom(Body_ID=Body_ID, HasPD_Ring=true);
			
		translate([0,0,BallLock_Z-19.5]) rotate([0,0,200]) rotate([180,0,0]) 
			R75_PetalHub(OD=Slider_OD, nPetals=nPetals, nBolts=nPetals*2, Skirt_h=1, HasCenterHole=true);
			
		translate([0,0,BallLock_Z-29]) 
			rotate([0,0,200]) rotate([180,0,0]) 
				PD_Petals(OD=Coupler_OD, Len=B1_Petal_Len, nPetals=nPetals, Wall_t=1.8, AntiClimber_h=4, HasLocks=false);
	} // if (ShowInternals)
	
	if (!ShowInternals)
		translate([0,0,BodyTube_Z-Overlap]) color("LightGreen")
			Tube(OD=Body_OD+Vinyl_d, ID=Body_ID, Len=B1_BodyLen-Overlap*2, myfn=$preview? 90:360);
	
	//*
	if (ShowInternals){
		translate([0,0,MotorTube_Z+B1_MotorTubeLen+31]){
		translate([0,0,12.2]) color("LightBlue") 
			Tube(OD=Coupler_OD, ID=Coupler_ID, Len=25, myfn=$preview? 90:360);
		color("Tan") 
			SE_SpringEndTypeA2(Coupler_OD=Coupler_OD, Coupler_ID=Coupler_ID, nRopes=6, Spring_OD=SE_Spring_CS11890_OD());
		translate([0,0,-5])
		rotate([180,0,0]) SE_SpringEndTypeA2(Coupler_OD=Slider_OD, Coupler_ID=Coupler_ID, Inner_ID=55, 
				nRopes=6, IsBase=true, Spring_OD=SE_Spring_CS11890_OD(), Spring_ID=SE_Spring_CS11890_ID());
		}
	}
	/**/
	
	//*
	if (ShowInternals)
	translate([0,0,MotorTube_Z]) color("Blue") 
		Tube(OD=B1_MotorTube_OD, ID=B1_MotorTube_ID, Len=B1_MotorTubeLen-Overlap*2, myfn=$preview? 90:360);
		translate([0,0,B1_MotorTubeLen-25])
			R75_UpperRailGuideMount(Body_ID=Body_ID, MotorTube_OD=B1_MotorTube_OD, Len=25, 
				HasSpokes=true, Extended=0, HasTube=false, HasStopAtTop=true);
	/**/
	
	translate([0,0,FinCan_Z]) color("White") B1_Fincan(LowerHalfOnly=false, UpperHalfOnly=false);
	
	for (j=[0:nFins]) rotate([0,0,360/nFins*j+180/nFins])
		translate([0, Body_OD/2-B1_Fin_Post_h, Fin_Z]) 
			rotate([-90,0,0]) color("Yellow") RocketB1Fin();
			
	translate([0,0,FinCan_Z-0.2]) Rocket75D_MotorRetainer();
	//translate([0,0,-3]) ATRMS_38_720_Motor(HasEyeBolt=true);
	translate([0,0,FinCan_Z-28]) ATRMS_54_852_Motor(HasEyeBolt=true);
} // ShowBooster1

// ShowBooster1(ShowInternals=true);
// ShowBooster1(ShowInternals=false);
			

module ElectronicsBay(IsDualDeploy=true, ShowDoors=false, TopOnly=false, BottomOnly=false){
	DoorAngles=IsDualDeploy? [[0],[],[120,240]]:[[0],[120],[240]];
	
	EB_Electronics_BayUniversal(Tube_OD=Body_OD*CF_Comp+Vinyl_d, Tube_ID=Body_ID, DoorAngles=DoorAngles, Len=S_EBay_Len, 
									nBolts=nEBayBolts, BoltInset=7.5, ShowDoors=ShowDoors,
									HasFwdIntegratedCoupler=false, HasFwdShockMount=false,
									HasAftIntegratedCoupler=false, HasAftShockMount=false,
									HasRailGuide=false, RailGuideLen=35,
									HasFwdCenteringRing=false, HasAftCenteringRing=false, InnerTube_OD=BT38Body_OD,
									Bolted=true, ExtraBolts=[], TopOnly=TopOnly, BottomOnly=BottomOnly); 
} // ElectronicsBay

// ElectronicsBay(IsDualDeploy=true, ShowDoors=false, TopOnly=false, BottomOnly=false);


module S_LowerElectronicsBay(IsDualDeploy=false, ShowDoors=false, TopOnly=false, BottomOnly=false){
	DoorAngles=[[90],[270],[]];
	
	EB_Electronics_BayUniversal(Tube_OD=Body_OD*CF_Comp+Vinyl_d, Tube_ID=Body_ID, DoorAngles=DoorAngles, Len=S_LowerEBayLen, 
									nBolts=0, BoltInset=7.5, ShowDoors=ShowDoors,
									HasFwdIntegratedCoupler=true, HasFwdShockMount=false,
									HasAftIntegratedCoupler=true, HasAftShockMount=false,
									HasRailGuide=false, RailGuideLen=35,
									HasFwdCenteringRing=true, HasAftCenteringRing=true, InnerTube_OD=MotorTube_OD,
									Bolted=true, ExtraBolts=[90], TopOnly=TopOnly, BottomOnly=BottomOnly); 
} // S_LowerElectronicsBay

// S_LowerElectronicsBay(IsDualDeploy=false, ShowDoors=false, TopOnly=false, BottomOnly=false);

module Rocket75D_SFincan(LowerHalfOnly=false, UpperHalfOnly=false){
	// for 2 stage version
	
	TailPlate_t=7;
	WireTube_d=5/16*25.4+IDXtra*2;

	difference(){
		union(){

			FC2_FinCan(Body_OD=Body_OD*CF_Comp+Vinyl_d, Body_ID=Body_ID, Can_Len=S_FinCan_Len,
				MotorTube_OD=S_MotorTube_OD, RailGuide_h=RailGuide_h, RailGuideLen=RailGuideLen,
				nFins=nFins, HasIntegratedCoupler=true, HasMidCenteringRing=FinCan_HasMidCenteringRing, HasMotorSleeve=true, HasAftIntegratedCoupler=false,
				Fin_Root_W=S_Fin_Root_W, Fin_Root_L=S_Fin_Root_L, Fin_Post_h=S_Fin_Post_h, Fin_Chamfer_L=S_Fin_Chamfer_L,
				Cone_Len=0, ThreadedTC=false, Extra_OD=0,
				LowerHalfOnly=LowerHalfOnly, UpperHalfOnly=UpperHalfOnly, HasWireHoles=false, HollowTailcone=true, 
				HollowFinRoots=true, Wall_t=S_FinCan_Wall_t, UseTrapFin3=true);
				
		
			if (UpperHalfOnly==false) translate([0,0,S_FinInset_Len-1-TailPlate_t])
				CenteringRing(OD=Body_OD*CF_Comp+Vinyl_d, ID=S_MotorTube_OD+IDXtra*3, Thickness=TailPlate_t, nHoles=0, Offset=0, myfn=$preview? 90:360);
		} // union
				
		// Wire Path
		rotate([0,0,360/nFins]) translate([0, S_MotorTube_OD/2+6, S_FinInset_Len-1-TailPlate_t-Overlap]) 
			cylinder(d=WireTube_d, h=S_FinCan_Len+10+TailPlate_t);
		
		// Stager Bolt Holes
		if (UpperHalfOnly==false) translate([0,0,S_FinInset_Len-1-TailPlate_t])
			Stager_CupBoltHoles(Tube_OD=Body_OD*CF_Comp, nLocks=nLocks) Bolt4Hole(depth=TailPlate_t);
		
	} // difference
				
} // Rocket75D_SFincan

//Rocket75D_SFincan(LowerHalfOnly=false, UpperHalfOnly=false);

module Rocket75D_MotorRetainer(){
  FC2_MotorRetainer(Body_OD=Body_OD*CF_Comp+Vinyl_d,
						MotorTube_OD=B1_MotorTube_OD, MotorTube_ID=B1_MotorTube_ID,
						HasWrenchCuts=false, Cone_Len=B1_TailCone_Len, ExtraLen=0, Extra_OD=B1_TailConeExtra_OD);
} // Rocket75D_MotorRetainer
	
module RocketFinOld(HasSpiralVaseRibs=true){
	
	TrapFin2(Post_h=Fin_Post_h, Root_L=Fin_Root_L, Tip_L=Fin_Tip_L, Root_W=Fin_Root_W,
				Tip_W=Fin_Tip_W, Span=Fin_Span, Chamfer_L=Fin_Chamfer_L,
				TipOffset=Fin_TipOffset,
				Bisect=false, Bisect_X=0,
				HasSpar=false, Spar_d=8, Spar_L=100, HasSpiralVaseRibs=HasSpiralVaseRibs);
				
	
} // RocketFinOld

// RocketFinOld(HasSpiralVaseRibs=false);

module RocketFin(HasSpiralVaseRibs=true){
	
	TrapFin3(Post_h=S_Fin_Post_h, Root_L=S_Fin_Root_L, Tip_L=S_Fin_Tip_L, Root_W=S_Fin_Root_W,
				Tip_W=S_Fin_Tip_W, Span=S_Fin_Span, Chamfer_L=S_Fin_Chamfer_L,
				TipOffset=S_Fin_TipOffset,
				Bisect=false, Bisect_X=0,
				HasSpar=false, Spar_d=8, Spar_L=100, HasSpiralVaseRibs=HasSpiralVaseRibs);
				
	
} // RocketFin

// RocketFin(HasSpiralVaseRibs=false);

//  **************************************************************************************************************
//   ***** Booster Parts *****
//  **************************************************************************************************************

module RocketB2Fin(HasSpiralVaseRibs=false){
	
	TrapFin3(Post_h=B2_Fin_Post_h, Root_L=B2_Fin_Root_L, Tip_L=B2_Fin_Tip_L, Root_W=B2_Fin_Root_W,
				Tip_W=B2_Fin_Tip_W, Span=B2_Fin_Span, Chamfer_L=B2_Fin_Chamfer_L,
				TipOffset=B2_Fin_TipOffset,
				Bisect=false, Bisect_X=0,
				HasSpar=false, Spar_d=8, Spar_L=100, HasSpiralVaseRibs=HasSpiralVaseRibs);
				
	
} // RocketB2Fin

//RocketB2Fin();


module B2_Fincan(LowerHalfOnly=false, UpperHalfOnly=false){
	// for 2 stage version
	
	TailPlate_t=7;
	WireTube_d=5/16*25.4+IDXtra*2;

	difference(){
		union(){

			FC2_FinCan(Body_OD=Body_OD*CF_Comp+Vinyl_d, Body_ID=Body_ID, Can_Len=B2_FinCan_Len,
				MotorTube_OD=B2_MotorTube_OD, RailGuide_h=RailGuide_h, RailGuideLen=RailGuideLen,
				nFins=nFins, HasIntegratedCoupler=true, HasMidCenteringRing=true, HasMotorSleeve=true, HasAftIntegratedCoupler=false,
				Fin_Root_W=B2_Fin_Root_W, Fin_Root_L=B2_Fin_Root_L, Fin_Post_h=B2_Fin_Post_h, Fin_Chamfer_L=B2_Fin_Chamfer_L,
				Cone_Len=0, ThreadedTC=false, Extra_OD=0,
				LowerHalfOnly=LowerHalfOnly, UpperHalfOnly=UpperHalfOnly, HasWireHoles=false, HollowTailcone=true, 
				HollowFinRoots=true, Wall_t=B2_FinCan_Wall_t, UseTrapFin3=true);
				
		
			if (UpperHalfOnly==false) translate([0,0,B2_FinInset_Len-1-TailPlate_t])
				CenteringRing(OD=Body_OD*CF_Comp+Vinyl_d, ID=B2_MotorTube_OD+IDXtra*3, Thickness=TailPlate_t, nHoles=0, Offset=0, myfn=$preview? 90:360);
		} // union
				
		// Wire Path
		rotate([0,0,360/nFins]) translate([0, B2_MotorTube_OD/2+6, B2_FinInset_Len-1-TailPlate_t-Overlap]) 
			cylinder(d=WireTube_d, h=B2_FinCan_Len+10+TailPlate_t);
		
		// Stager Bolt Holes
		if (UpperHalfOnly==false) translate([0,0,B2_FinInset_Len-1-TailPlate_t])
			Stager_CupBoltHoles(Tube_OD=Body_OD*CF_Comp, nLocks=nLocks) Bolt4Hole(depth=TailPlate_t);
		
	} // difference
				
} // B2_Fincan

//B2_Fincan(LowerHalfOnly=true, UpperHalfOnly=false);

module B_ElectronicsBay(IsDualDeploy=false, ShowDoors=false, TopOnly=false, BottomOnly=false){
	DoorAngles=IsDualDeploy? [[0],[],[120,240]]:[[0],[120],[240]];
	nBolts=TopOnly? 6:6;
	Bolt_a=TopOnly? 15:0;
	
	EB_Electronics_BayUniversal(Tube_OD=Body_OD*CF_Comp+Vinyl_d, Tube_ID=Body_ID, DoorAngles=DoorAngles, Len=EBay_Len, 
									nBolts=nBolts, BoltInset=7.5, Bolt_a=Bolt_a, ShowDoors=ShowDoors,
									HasFwdIntegratedCoupler=true, HasFwdShockMount=true,
									HasAftIntegratedCoupler=false, HasAftShockMount=false,
									HasRailGuide=false, RailGuideLen=35,
									HasFwdCenteringRing=false, HasAftCenteringRing=false, InnerTube_OD=BT38Body_OD,
									Bolted=true, ExtraBolts=[], TopOnly=TopOnly, BottomOnly=BottomOnly); 
} // B_ElectronicsBay

// B_ElectronicsBay(IsDualDeploy=false, ShowDoors=false, TopOnly=true, BottomOnly=false);
// B_ElectronicsBay(IsDualDeploy=false, ShowDoors=false, TopOnly=false, BottomOnly=true);

module RocketB1Fin(HasSpiralVaseRibs=false){
	
	TrapFin3(Post_h=B1_Fin_Post_h, Root_L=B1_Fin_Root_L, Tip_L=B1_Fin_Tip_L, Root_W=B1_Fin_Root_W,
				Tip_W=B1_Fin_Tip_W, Span=B1_Fin_Span, Chamfer_L=B1_Fin_Chamfer_L,
				TipOffset=B1_Fin_TipOffset,
				Bisect=false, Bisect_X=0,
				HasSpar=false, Spar_d=8, Spar_L=100, HasSpiralVaseRibs=HasSpiralVaseRibs);
				
	
} // RocketB1Fin

//RocketB1Fin();

module B1_Fincan(LowerHalfOnly=false, UpperHalfOnly=false, Hollow=true){
	FC2_FinCan(Body_OD=Body_OD*CF_Comp+Vinyl_d, Body_ID=Body_ID, Can_Len=B1_FinCan_Len,
				MotorTube_OD=B1_MotorTube_OD, RailGuide_h=RailGuide_h, RailGuideLen=RailGuideLen,
				nFins=nFins, HasIntegratedCoupler=true, HasMotorSleeve=true, HasAftIntegratedCoupler=false,
				Fin_Root_W=B1_Fin_Root_W, Fin_Root_L=B1_Fin_Root_L, Fin_Post_h=B1_Fin_Post_h, Fin_Chamfer_L=B1_Fin_Chamfer_L,
				Cone_Len=B1_TailCone_Len, ThreadedTC=true, Extra_OD=B1_TailConeExtra_OD,
				LowerHalfOnly=LowerHalfOnly, UpperHalfOnly=UpperHalfOnly, HasWireHoles=false, HollowTailcone=Hollow, 
				HollowFinRoots=Hollow, Wall_t=B1_FinCan_Wall_t, UseTrapFin3=true);
} // B1_Fincan

//B1_Fincan();






























