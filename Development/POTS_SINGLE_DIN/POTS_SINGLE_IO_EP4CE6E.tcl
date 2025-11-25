#------------------GLOBAL--------------------#
set_global_assignment -name RESERVE_ALL_UNUSED_PINS "AS INPUT TRI-STATED"
set_global_assignment -name ENABLE_INIT_DONE_OUTPUT OFF

#复位引脚
#set_location_assignment	PIN_M1	-to RESET

#时钟引脚
set_location_assignment	PIN_23	-to CLOCK

#set_location_assignment	PIN_25	-to CLOCK_2M


#ANALOG SLIC PINS
set_location_assignment	PIN_77	-to FXS_CS
set_location_assignment	PIN_142	-to MC
set_location_assignment	PIN_141	-to MCX
set_location_assignment	PIN_138	-to MCR



set_location_assignment	PIN_1	-to RC_CH1
set_location_assignment	PIN_2	-to SHK1_CH1
set_location_assignment	PIN_3	-to SHK2_CH1
set_location_assignment	PIN_7	-to DX_CH1
set_location_assignment	PIN_10	-to FSX_CH1
set_location_assignment	PIN_11	-to FSR_CH1
set_location_assignment	PIN_28	-to DR_CH1



#set_location_assignment	PIN_30	-to RC_CH2
#set_location_assignment	PIN_31	-to SHK1_CH2
#set_location_assignment	PIN_32	-to SHK2_CH2
#set_location_assignment	PIN_33	-to DX_CH2
#set_location_assignment	PIN_34	-to FSX_CH2
#set_location_assignment	PIN_38	-to FSR_CH2
#set_location_assignment	PIN_39	-to DR_CH2


#set_location_assignment	PIN_42	-to RC_CH3
#set_location_assignment	PIN_43	-to SHK1_CH3
#set_location_assignment	PIN_44	-to SHK2_CH3
#set_location_assignment	PIN_46	-to DX_CH3
#set_location_assignment	PIN_49	-to FSX_CH3
#set_location_assignment	PIN_50	-to FSR_CH3
#set_location_assignment	PIN_51	-to DR_CH3

#set_location_assignment	PIN_52	-to RC_CH4
#set_location_assignment	PIN_53	-to SHK1_CH4
#set_location_assignment	PIN_54	-to SHK2_CH4
#set_location_assignment	PIN_55	-to DX_CH4
#set_location_assignment	PIN_58	-to FSX_CH4
#set_location_assignment	PIN_59	-to FSR_CH4
#set_location_assignment	PIN_60	-to DR_CH4


#TX & RX
set_location_assignment	PIN_66	-to TX_END
set_location_assignment	PIN_68	-to RX_END

#LED对应的引脚
set_location_assignment	PIN_73	-to LED[0]
#set_location_assignment	PIN_74	-to LED[1]
set_location_assignment	PIN_75	-to LED_IN
set_location_assignment	PIN_76	-to LED_OUT

set_location_assignment	PIN_83	-to FIBERLED

set_location_assignment	PIN_80	-to FIBER_STATUS

#TEST
set_location_assignment	PIN_127	-to TEST0
set_location_assignment	PIN_126	-to TEST1
set_location_assignment	PIN_125	-to TEST2
set_location_assignment	PIN_124	-to TEST3
set_location_assignment	PIN_121	-to TEST4

set_location_assignment	PIN_129	-to CH1_CUT 
#set_location_assignment	PIN_132	-to CH2_CUT
#set_location_assignment	PIN_133	-to CH3_CUT
#set_location_assignment	PIN_135	-to CH4_CUT


set_location_assignment	PIN_86	-to IO_IN 
set_location_assignment	PIN_85	-to IO_OUT

set_location_assignment	PIN_84	-to ALARM


set_location_assignment	PIN_64	-to UNUSED1
set_location_assignment	PIN_65	-to UNUSED2
set_location_assignment	PIN_67	-to UNUSED3
set_location_assignment	PIN_69	-to UNUSED4
set_location_assignment	PIN_70	-to UNUSED5
set_location_assignment	PIN_71	-to UNUSED6
set_location_assignment	PIN_72	-to UNUSED7
set_location_assignment	PIN_110	-to UNUSED8
set_location_assignment	PIN_111	-to UNUSED9
set_location_assignment	PIN_115	-to UNUSED10

set_location_assignment	PIN_87	-to UNUSED11
set_location_assignment	PIN_100	-to UNUSED12
set_location_assignment	PIN_104	-to UNUSED13
set_location_assignment	PIN_105	-to UNUSED14
set_location_assignment	PIN_106	-to UNUSED15

set_location_assignment	PIN_42	-to UNUSED16
set_location_assignment	PIN_43	-to UNUSED17
set_location_assignment	PIN_44	-to UNUSED18
set_location_assignment	PIN_46	-to UNUSED19
set_location_assignment	PIN_49	-to UNUSED20
set_location_assignment	PIN_50	-to UNUSED21
set_location_assignment	PIN_51	-to UNUSED22

set_location_assignment	PIN_52	-to UNUSED23
set_location_assignment	PIN_53	-to UNUSED24
set_location_assignment	PIN_54	-to UNUSED25
set_location_assignment	PIN_55	-to UNUSED26
set_location_assignment	PIN_58	-to UNUSED27
set_location_assignment	PIN_59	-to UNUSED28
set_location_assignment	PIN_60	-to UNUSED29

set_location_assignment	PIN_114	-to UNUSED30
set_location_assignment	PIN_119	-to UNUSED31
set_location_assignment	PIN_120	-to UNUSED32
set_location_assignment	PIN_133	-to UNUSED34
set_location_assignment	PIN_135	-to UNUSED35
set_location_assignment	PIN_136	-to UNUSED36
set_location_assignment	PIN_137	-to UNUSED37
set_location_assignment	PIN_143	-to UNUSED38
set_location_assignment	PIN_144	-to UNUSED39

set_location_assignment	PIN_30	-to UNUSED40   
set_location_assignment	PIN_31	-to UNUSED41 
set_location_assignment	PIN_32	-to UNUSED42 
set_location_assignment	PIN_33	-to UNUSED43   
set_location_assignment	PIN_34	-to UNUSED44  
set_location_assignment	PIN_38	-to UNUSED45  
set_location_assignment	PIN_39	-to UNUSED46 
set_location_assignment	PIN_132	-to UNUSED47
set_location_assignment	PIN_74	-to UNUSED48   
