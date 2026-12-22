module("F100D", package.seeall)

local Module = require("Scripts.DCS-BIOS.lib.modules.Module")

--- @class F_100D: Module
local F_100D = Module:new("F-100D", 0xa800, { "F-100D" })

-- Special Args:
-- 22: Joystick visibility (Hidden > 0.5 )

local devices = {
	INSTRUMENTS = 1,
	ELECTRICAL = 2,
	TACAN = 3,
	UHF = 4,
	RADIO_COMPASS = 5,
	INTERCOM = 6,
	ADF = 7,
	COMM_AMPLIFIER = 8,
	HYDRAULICS = 9,
	ENGINE = 10,
	FUEL = 11,
	CANOPY = 12,
	AVIONICS = 13,
	J4_COMPASS = 14,
	WEAPONS = 15,
	WEAPONS2 = 16,
	DCU9A = 17,
	OXYGEN = 18,
	ECS = 19,
	FCS = 20,
	LIGHTING = 21,
	IFF = 22,
	SEEK_SILENCE = 23,
	STANDBY_COMPASS = 24,
	GUNSIGHT = 25,
	ABU11 = 26,
	DBM4C = 27,
	TYPEN9 = 28,
	KB3 = 29,
	AWRS = 30,
	PYLON_CONTROL = 31,
	TAILHOOK = 32,
	APG30 = 33,
	JET_COMPUTER = 34,
	ZLL = 35,
	RHAW = 36,
	BRAKES = 37,
	INSTRUMENT_SYSTEM = 38,
	LABS = 39,
	MACROS = 40,
	KNEEBOARD = 41,
	WEBVIEW = 42,
}

-- Instrument Panel Top
-- AN/APR-25(V) RWR

-- Status Display Lights

-- Drag Chute Handle

local DRAG_CHUTE = "Drag Chute"

F_100D:define3PosTumb("DRAG_CHUTE", devices.BRAKES, 3001, 245, DRAG_CHUTE, "Drag Chute", { positions = { "STOW", "DEPLOY", "RELEASE" } })

-- Magnetic Compass

-- A-4 Gunsight / Wingspan / Radar Lock

-- Instrument Panel
-- Radio Remote Channel Indicator

-- AC Loadmeter

-- DC Loadmeter

-- Master Caution Light

-- Gun Selector

-- VGI ERECT Button

-- Fire / Overheat Warning Lights

-- Hydraulic Pressure Selector

-- Hydraulic Pressure Gauge

-- Standby Attitude Indicator

-- Airspeed/Mach Indicator

-- Attitude Indicator

-- Vertical Velocity Indicator

-- Turn-and-Slip Indicator

-- Accelerometer

-- Oil Pressure Gauge

-- Clock

-- Master Heading Indicator

local MSTR_HDG = "Master Heading Indicator"

F_100D:defineFloat("MSTR_HDG_COMPASS_CARD", 40, { 0, 1 }, MSTR_HDG, "Compass Card")
F_100D:defineFloat("MSTR_HDG_INDICATOR_NEEDLE", 41, { 0, 1 }, MSTR_HDG, "Heading Indicator Needle")
F_100D:definePotentiometer("MSTR_HDG_CORRECTION", devices.J4_COMPASS, 3007, 42, { 0, 1 }, MSTR_HDG, "Compass Correction")

-- Radio Magnetic Indicator

local RMI = "Radio Magnetic Indicator"

F_100D:defineFloat("RMI_COMPASS_CARD", 165, { 0, 1 }, RMI, "RMI Compass Card")
F_100D:defineFloat("RMI_NEEDLE 1", 166, { 0, 1 }, RMI, "RMI Needle 1")
F_100D:defineFloat("RMI_NEEDLE_2", 167, { 0, 1 }, RMI, "RMI Needle 2")

-- Altimeter

-- LABS Dive-and-Roll Indicator

-- Exhaust Temperature Gauge

-- Tachometer

-- Sight Selector Unit

-- TACAN Range Indicator

-- Course Indicator

-- Tacan ILS Light (Inoperative)

-- Fuel Boost Pump INOP Light

-- Fuel Quantity Gauges

-- Fuel Flow Indicator

-- Engine Pressure Ratio Gauge

-- External Load Emergency Jettison Handle

-- Special Store Unlock Handle

-- Landing Gear Emergency Lowering Handle

-- Center Pedestal
-- DCU 9/A In-Flight Control Tester Panel

-- Drop Tank Panel

-- TRP Timer

-- LADD Release Timer

-- Foot Warmer

-- Seat

-- Stick

-- Rudder Pedals

-- Left Side
-- Left Circuit Breaker Panel

-- Speed Brake Emergency Dump Lever

-- Canopy Switch

-- LABS Y/R Gyro Check / Arresting Hook Panel

-- Pylon Loading Control Panel

-- Missile Control Panel

-- Anti G Suit Pressure Regulating Valve

-- Camera Control Panel

-- Spare Lamps Panel

-- Armament Control Panel

-- External Load Auxiliary Release Panel

-- Command Radio Control Panel

-- Seek Silence Control Panel

-- AWRS Control Panel

-- Throttle

-- Flaps Handle

-- Flaps Emergency Switch

-- Engine and Flight Control Panel

-- Landing Gear Control Panel


-- Right Side
-- Indicator and Caution Light Panel

--elements["PNT_IFF_CAUTION"]			= test_light_dimmer				    (_("Caution Light"),devices.IFF, IFF.CAUTION,  IFF.CAUTION_DIMMER,  580, 581)
--elements["PNT_650"]  		            = default_button			    (_("Warning Light"), 		        devices.LIGHTING, LIGHTING.GUIDE_VANE, 	       650)
--elements["PNT_651"]  		            = default_button			    (_("Warning Light"), 		        devices.LIGHTING, LIGHTING.ANTI_SKID, 	       651)
--elements["PNT_652"]  		            = default_button			    (_("Warning Light"), 		        devices.LIGHTING, LIGHTING.HEAT_VENT_OVERHEAT, 652)
--elements["PNT_653"]  		            = default_button			    (_("Warning Light"), 		        devices.LIGHTING, LIGHTING.ENG_OIL_OVERHEAT,   653)
--elements["PNT_654"]  		            = default_button			    (_("Warning Light"), 		        devices.LIGHTING, LIGHTING.EMER_FUEL_REG, 	   654)
--elements["PNT_655"]  		            = default_button			    (_("Warning Light"), 		        devices.LIGHTING, LIGHTING.FLIGHT_SYS_FAIL,    655)
--elements["PNT_656"]  		            = default_button			    (_("Warning Light"), 		        devices.LIGHTING, LIGHTING.INST_POWER_OFF, 	   656)
--elements["PNT_657"]  		            = default_button			    (_("Warning Light"), 		        devices.LIGHTING, LIGHTING.AC_GEN, 	           657)
--elements["PNT_658"]  		            = default_button			    (_("Warning Light"), 		        devices.LIGHTING, LIGHTING.DC_GEN, 	           658)
--elements["PNT_659"]  		            = default_button			    (_("Warning Light"), 		        devices.LIGHTING, LIGHTING.EQUIP_AIR_OVERHEAT, 659)
--elements["PNT_660"]  		            = default_button			    (_("Warning Light"), 		        devices.LIGHTING, LIGHTING.DROP_TANK_EMPTY,    660)
--elements["PNT_661"]  		            = default_button			    (_("Warning Light"), 		        devices.LIGHTING, LIGHTING.AAR_READY, 	       661)

-- Electrical Control Panel

-- Oxygen Regulator Control Panel

local OXY_PNL = "Oxygen Regulator Control Panel"

F_100D:defineFloat("OXY_FLOW", 561, { 0, 1 }, OXY_PNL, "Oxygen Flow Indicator")
F_100D:defineFloat("OXY_PRESSURE", 560, { 0, 1 }, OXY_PNL, "Oxygen Pessure Gauge")
F_100D:defineSpringloaded_3PosTumb("OXYGEN_TEST", devices.OXYGEN, 3005, 3005, 562, OXY_PNL, "Oxygen Emergency/Test", { positions = { "TEST/MASK", "NORMAL", "EMERGENCY" } })
F_100D:defineToggleSwitch("OXYGEN_NORM", devices.OXYGEN, 3003, 563, OXY_PNL, "Oxygen Oxygen Normal/100%", { positions = { "NORMAL", "100%" } })
F_100D:defineToggleSwitch("OXYGEN_MAIN", devices.OXYGEN, 3001, 564, OXY_PNL, "Oxygen Oxygen On/Off")

-- Liquid Oxygen Gauge

local OXY_GG = "Liquid Oxygen Gauge"

F_100D:defineFloat("OXY_LITERS", 425, { 0, 1 }, OXY_GG, "Liquid Oxygen Gauge")

-- Canopy Alternate Emergency Jettison Handle

local CAEJH = "Canopy Alternate Emergency Jettison Handle"

F_100D:defineToggleSwitch("CANOPY_JETT_PIN", devices.CANOPY, 3003, 542, CAEJH, "Canopy Jettison Handle Pin")
F_100D:defineToggleSwitch("CANOPY_JETT_LOCK", devices.CANOPY, 3005, 541, CAEJH, "Canopy Jettison Handle Lock")
F_100D:defineToggleSwitch("CANOPY_JETT_HANDLE", devices.CANOPY, 3007, 540, CAEJH, "Canopy Jettison Handle")

-- IFF/SIF Control Panel

-- Radio Compass Control Panel

local ADF_CP = "Radio Compass Control Panel"

F_100D:defineSpringloaded_3PosTumb("ADF_LOOP", devices.RADIO_COMPASS, 3009, 3009, 550, ADF_CP, "ADF Loop L-R", { positions = { "LEFT", "CENTER", "RIGHT" } })
F_100D:defineMultipositionSwitch("ADF_BAND", devices.RADIO_COMPASS, 3003, 551, 4, 0.1, ADF_CP, "ADF Band Maid", { positions = { "100-200", "200-410", "410-850", "850-1750" } })
F_100D:defineToggleSwitch("ADF_CW", devices.RADIO_COMPASS, 3010, 552, ADF_CP, "ADF Voice/CW")
F_100D:defineMultipositionSwitch("ADF_MODE", devices.RADIO_COMPASS, 3001, 553, 5, 0.1, ADF_CP, "ADF Mode Dial", { positions = { "OFF", "COMP", "ANT", "LOOP", "CONT" } })
F_100D:defineRotary("ADF_TUNE", devices.RADIO_COMPASS, 3005, 554, ADF_CP, "ADF Tune")
F_100D:definePotentiometer("ADF_VOL", devices.RADIO_COMPASS, 3012, 555, { 0, 1 }, ADF_CP, "ADF Volume")
F_100D:defineFloat("ADF_FREQ_READOUT", 556, { 0, 1 }, ADF_CP, "ADF Frequency Card")

-- TACAN Control Panel

local TACAN = "TACAN Control Panel"

F_100D:defineMultipositionSwitch("TCN_TACAN_MODE", devices.TACAN, 3001, 535, 4, 0.1, TACAN, "TACAN Function", { positions = { "OFF", "REC", "T/R", "A/A" } })
F_100D:definePotentiometer("TCN_TACAN_VOL", devices.TACAN, 3003, 536, { 0, 1 }, TACAN, "TACAN Volume Control")
F_100D:defineMultipositionSwitch("TCN_TCN_SGL", devices.TACAN, 3006, 537, 10, 0.1, TACAN, "TACAN Channel Selector Ones")
F_100D:defineMultipositionSwitch("TCN_TCN_TEN", devices.TACAN, 3008, 538, 13, 0.05, TACAN, "TACAN Channel Selector Tens")

-- J-4 Compass Control Panel

local J4_COMP = "J-4 Compass Control Panel"

F_100D:definePotentiometer("J4_LAT", devices.J4_COMPASS, 3001, 503, { 0, 1 }, J4_COMP, "J-4 Latitude")
F_100D:defineToggleSwitch("J4_FUNC", devices.J4_COMPASS, 3004, 504, J4_COMP, "J-4 Heading Mode")
F_100D:defineSpringloaded_3PosTumb("J4_SYNC", devices.J4_COMPASS, 3006, 3006, 505, J4_COMP, "J-4 Sync", { positions = { "DIM", "OFF", "BRIGHT" } })

-- Exterior Floodlight / Anticollision Light Panel

local EXT_FLOOD_BEACON = "Exterior Floodlight / Anticollision Light Panel"

F_100D:define3PosTumb("EFL_FLOODLIGHT", devices.LIGHTING, 3027, 490, EXT_FLOOD_BEACON, "Floodlight", { positions = { "DIM", "OFF", "BRIGHT" } })
F_100D:defineToggleSwitch("EFL_BEACON", devices.LIGHTING, 3025, 491, EXT_FLOOD_BEACON, "Anticollision Light")

-- Lighting Control Panel

local LIGHT_CONTROL_PANEL = "Lighting Control Panel"

F_100D:definePotentiometer("LCP_THUNDERSTORM_LIGHTS", devices.LIGHTING, 3001, 440, { 0, 1 }, LIGHT_CONTROL_PANEL, "Thunderstorm Lights")
F_100D:definePotentiometer("LCP_INST_FLOOD", devices.LIGHTING, 3007, 441, { 0, 1 }, LIGHT_CONTROL_PANEL, "Instrument Flood Lighting")
F_100D:definePotentiometer("LCP_INST_INDIRECT", devices.LIGHTING, 3004, 442, { 0, 1 }, LIGHT_CONTROL_PANEL, "Instrument Indirect Lighting")
F_100D:definePotentiometer("LCP_CONSOLE_FLOOD", devices.LIGHTING, 3013, 443, { 0, 1 }, LIGHT_CONTROL_PANEL, "Console Flood Lighting")
F_100D:definePotentiometer("LCP_CONSOLE_INDIRECT", devices.LIGHTING, 3010, 444, { 0, 1 }, LIGHT_CONTROL_PANEL, "Console Indirect Lighting")

F_100D:define3PosTumb("LCP_STBY_COMP_LIGHT", devices.LIGHTING, 3016, 445, LIGHT_CONTROL_PANEL, "Standby Compass Light", { positions = { "FUEL QTY & STBY CMP", "OFF", "STBY CMP" } })

F_100D:defineSpringloaded_3PosTumb("LCP_TEST_DIM", devices.LIGHTING, 3017, 3017, 446, LIGHT_CONTROL_PANEL, "Indicator Lights Test", { positions = { "DIM", "OFF", "BRIGHT" } })
F_100D:defineSpringloaded_3PosTumb("LCP_BRIGHT_DIM", devices.LIGHTING, 3018, 3018, 447, LIGHT_CONTROL_PANEL, "Indicator Lights Brightness", { positions = { "DIM", "OFF", "BRIGHT" } })

F_100D:define3PosTumb("LCP_POS_LIGHT_FLASH", devices.LIGHTING, 3020, 448, LIGHT_CONTROL_PANEL, "Position Light Flash/Steady", { positions = { "STEADY", "OFF", "FLASH" } })
F_100D:defineToggleSwitch("LCP_POS_BRIGHT", devices.LIGHTING, 3021, 449, LIGHT_CONTROL_PANEL, "Position Light Brightness", { positions = { "DIM", "BRIGHT" } })
F_100D:define3PosTumb("LCP_PROBE_LIGHT", devices.LIGHTING, 3019, 450, LIGHT_CONTROL_PANEL, "Probe Light", { positions = { "ALL ON", "OFF", "FUS ONLY" } })

-- Air Conditioning Control Panel

local AIRCON = "Air Condition Control Panel"

F_100D:defineMultipositionSwitch("AIRCON_PT_PRES", devices.ECS, 3001, 460, 4, 0.1, AIRCON, "ECS Pressure Control Knob", { positions = { "RAM", "OFF", "2.75", "5.00" } })
F_100D:definePotentiometer("AIRCON_CON_AIRFLOW", devices.ECS, 3008, 461, { 0, 1 }, AIRCON, "ECS Airflow Control")
F_100D:definePotentiometer("AIRCON_DEFROST", devices.ECS, 3011, 462, { 0, 1 }, AIRCON, "ECS Defrost")
F_100D:definePotentiometer("AIRCON_CPT_TEMP", devices.ECS, 3003, 464, { 0, 1 }, AIRCON, "ECS Cockpit Temperature")
F_100D:defineMultipositionSwitch("AIRCON_CPT_TEMP_MASTER", devices.ECS, 3006, 465, 4, 0.1, AIRCON, "ECS Cockpit Temperature Master", { positions = { "AUTO", "OFF", "HOT", "COLD" } })

-- Standby Instrument Inverter Switch

local STBY_INV = "Standby Instrument Inverter Switch"

F_100D:defineToggleSwitch("STBY_INV_INST_COVER", devices.ELECTRICAL, 3011, 420, STBY_INV, "Standby Instrument Inverter Cover")
F_100D:defineToggleSwitch("STBY_INV_INST_SWITCH", devices.ELECTRICAL, 3013, 421, STBY_INV, "Standby Instrument Inverter")

-- Navigation Computer

local NAV_COMP = "Navigation Computer"

F_100D:defineToggleSwitch("NAV_CMP_BATORI", devices.JET_COMPUTER, 3001, 430, NAV_COMP, "Jet Computer Show/Hide")
F_100D:defineToggleSwitch("NAV_CMP_BATORI_FLIP", devices.JET_COMPUTER, 3003, 431, NAV_COMP, "Flip Jet Computer")
F_100D:defineRotary("NAV_CMP_BATORI_NAV", devices.JET_COMPUTER, 3005, 432, NAV_COMP, "Navigation Card Adjust")
F_100D:defineRotary("NAV_CMP_BATORI_DRIFT", devices.JET_COMPUTER, 3008, 433, NAV_COMP, "Drift Card Adjust")

-- Flight Control Emergency Hydraulic Pump Lever

local FLT_EMRG_HYD_PUMP = "Flight Control Emergency Hydraulic Pump Lever"

F_100D:defineToggleSwitch("FLT_CTRL_EMERGENCY_HYD", devices.HYDRAULICS, 3023, 458, FLT_EMRG_HYD_PUMP, "Flight Control Emergency Hydraulic Pump")

-- Cockpit Pressure Altitude Indicator

local CABIN_PRES = "Cockpit Pressure Altitude Indicator"

F_100D:defineFloat("CABIN_PRESS_ALT", 484, { 0, 1 }, CABIN_PRES, "Cockpit Pressure Altitude Indicator")

-- Interphone / DC Fuel Boost Pump Test Switch

local INTERPHONE_BOOST_TEST = "Interphone / DC Fuel Boost Pump Test Switch"

F_100D:defineToggleSwitch("IP_BT_INTERPHONE", devices.INTERCOM, 3004, 802, INTERPHONE_BOOST_TEST, "Interphone")
F_100D:defineToggleSwitch("IP_BT_BOOST_PUMP_TEST", devices.FUEL, 3015, 482, INTERPHONE_BOOST_TEST, "Fuel Boost Pump Test")

-- Right Circuit Breaker Panel

local RIGHT_CBP = "Right Circuit Breaker Panel"

F_100D:defineToggleSwitch("RIGHT_CB_LABS_SIGHT", devices.ELECTRICAL, 3088, 750, RIGHT_CBP, "CB LABS & Sight")
F_100D:defineToggleSwitch("RIGHT_CB_ARN6_DC", devices.ELECTRICAL, 3089, 751, RIGHT_CBP, "CB ARN-6 DC Power")
F_100D:defineToggleSwitch("RIGHT_CB_APX_DC", devices.ELECTRICAL, 3090, 752, RIGHT_CBP, "CB APX-72 DC Power")
F_100D:defineToggleSwitch("RIGHT_CB_APX_AC", devices.ELECTRICAL, 3091, 753, RIGHT_CBP, "CB APX-72 AC Power")
F_100D:defineToggleSwitch("RIGHT_CB_LABS_AC", devices.ELECTRICAL, 3092, 754, RIGHT_CBP, "CB LABS AC Power")
F_100D:defineToggleSwitch("RIGHT_CB_ARN21_AC", devices.ELECTRICAL, 3093, 755, RIGHT_CBP, "CB ARN-21 AC Power")
F_100D:defineToggleSwitch("RIGHT_CB_ARN21_DC", devices.ELECTRICAL, 3094, 756, RIGHT_CBP, "CB ARN-21 DC Power")
F_100D:defineToggleSwitch("RIGHT_CB_ARC34_CMD", devices.ELECTRICAL, 3095, 757, RIGHT_CBP, "CB ARC-34 Command")
F_100D:defineToggleSwitch("RIGHT_CB_AIC_DC", devices.ELECTRICAL, 3096, 758, RIGHT_CBP, "CB AIC-10 DC Power")
F_100D:defineToggleSwitch("RIGHT_CB_MODE_SEL", devices.ELECTRICAL, 3097, 759, RIGHT_CBP, "CB Mode Selector")
F_100D:defineToggleSwitch("RIGHT_CB_ARA_DC", devices.ELECTRICAL, 3098, 760, RIGHT_CBP, "CB ARA-50 DC Power")
F_100D:defineToggleSwitch("RIGHT_CB_SIGHT_PWR", devices.ELECTRICAL, 3099, 761, RIGHT_CBP, "CB Sight Power")
F_100D:defineToggleSwitch("RIGHT_CB_AWE_AC", devices.ELECTRICAL, 3100, 762, RIGHT_CBP, "CB AWE-1 AC Power")
F_100D:defineToggleSwitch("RIGHT_CB_SIGHT_AC", devices.ELECTRICAL, 3101, 763, RIGHT_CBP, "CB Sight AC Power")
F_100D:defineToggleSwitch("RIGHT_CB_SIGHT_HEAT1", devices.ELECTRICAL, 3102, 764, RIGHT_CBP, "CB Sight Heater 1")
F_100D:defineToggleSwitch("RIGHT_CB_SIGHT_HEAT2", devices.ELECTRICAL, 3103, 765, RIGHT_CBP, "CB Sight Heater 2")
F_100D:defineToggleSwitch("RIGHT_CB_SST_DC", devices.ELECTRICAL, 3104, 766, RIGHT_CBP, "CB SST-181X DC Power")
F_100D:defineToggleSwitch("RIGHT_CB_AWE_DC", devices.ELECTRICAL, 3105, 767, RIGHT_CBP, "CB AWE-1 DC Power")

-- Right Aft Circuit Breaker Panel

local RIGHT_AFT_CBP = "Right Aft Circuit Breaker Panel"

F_100D:defineToggleSwitch("RIGHT_AFT_CB_ACPC", devices.ELECTRICAL, 3106, 770, RIGHT_AFT_CBP, "CB AC Power Control")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_IAPF", devices.ELECTRICAL, 3107, 771, RIGHT_AFT_CBP, "CB Instrument AC Power Failure")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_IIC", devices.ELECTRICAL, 3108, 772, RIGHT_AFT_CBP, "CB Instrument Inverter Control")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_GYRO_COMPASS", devices.ELECTRICAL, 3109, 773, RIGHT_AFT_CBP, "CB Gyro Compass")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_QRC_PWR", devices.ELECTRICAL, 3110, 774, RIGHT_AFT_CBP, "CB QRC-160 Power")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_GVAI", devices.ELECTRICAL, 3111, 775, RIGHT_AFT_CBP, "CB Guide Vane Anti-Ice")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_PHFM", devices.ELECTRICAL, 3112, 776, RIGHT_AFT_CBP, "CB Pitot & Face Mask Heat")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_SEAT_ACT", devices.ELECTRICAL, 3113, 777, RIGHT_AFT_CBP, "CB Seat Actuator")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_SPARE1", devices.ELECTRICAL, 3114, 778, RIGHT_AFT_CBP, "CB Spare 1")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_SPARE2", devices.ELECTRICAL, 3124, 768, RIGHT_AFT_CBP, "CB Spare 2")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_BEACON_LIGHTS", devices.ELECTRICAL, 3115, 779, RIGHT_AFT_CBP, "CB Beacon Lights")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_POS_FUSE", devices.ELECTRICAL, 3116, 780, RIGHT_AFT_CBP, "CB Position & Fuselage Light")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_CWILT", devices.ELECTRICAL, 3117, 781, RIGHT_AFT_CBP, "CB Caution Warning & Indicator Lights Test")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_SCCI", devices.ELECTRICAL, 3118, 782, RIGHT_AFT_CBP, "CB Standby Compass & Console Indirect Light")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_CONSOLE_FLOOD", devices.ELECTRICAL, 3119, 783, RIGHT_AFT_CBP, "CB Console Flood Light")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_INST_FLOOD", devices.ELECTRICAL, 3120, 784, RIGHT_AFT_CBP, "CB Instrument Flood Light")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_THUNDERSTORM", devices.ELECTRICAL, 3121, 785, RIGHT_AFT_CBP, "CB Thunderstorm Light")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_UASW", devices.ELECTRICAL, 3122, 786, RIGHT_AFT_CBP, "CB Utility & Anti-Skid Warning")
F_100D:defineToggleSwitch("RIGHT_AFT_CB_BAE", devices.ELECTRICAL, 3123, 787, RIGHT_AFT_CBP, "CB Bleed Air Emergency")

-- General
-- Interior Lights

-- Interior Model

-- Exterior Lights

-- Exterior Model

-- Radios

return F_100D
