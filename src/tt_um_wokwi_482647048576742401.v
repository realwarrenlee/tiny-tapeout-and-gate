/* Automatically generated from https://wokwi.com/projects/482647048576742401 */

`default_nettype none

// verilator lint_off UNUSEDSIGNAL
// verilator lint_off PINCONNECTEMPTY

module tt_um_wokwi_482647048576742401(
  input  wire [7:0] ui_in,    // Dedicated inputs
  output wire [7:0] uo_out,    // Dedicated outputs
  input  wire [7:0] uio_in,    // IOs: Input path
  output wire [7:0] uio_out,    // IOs: Output path
  output wire [7:0] uio_oe,    // IOs: Enable path (active high: 0=input, 1=output)
  input ena,
  input clk,
  input rst_n
);
  wire net1 = clk;
  wire net2 = rst_n;
  wire net3 = ui_in[0];
  wire net4 = ui_in[1];
  wire net5 = ui_in[2];
  wire net6;
  wire net7;
  wire net8;
  wire net9;
  wire net10;
  wire net11;
  wire net12;
  wire net13 = 1'b0;
  wire net14 = 1'b1;
  wire net15 = 1'b1;
  wire net16 = 1'b0;
  wire net17 = 1'b1;
  wire net18;
  wire net19;
  wire net20;
  wire net21;
  wire net22;
  wire net23;
  wire net24;
  wire net25;
  wire net26;
  wire net27;
  wire net28;
  wire net29;
  wire net30;
  wire net31;
  wire net32;
  wire net33;
  wire net34;
  wire net35;
  wire net36;
  wire net37;
  wire net38;
  wire net39;
  wire net40;
  wire net41;
  wire net42;
  wire net43;
  wire net44;
  wire net45;
  wire net46;
  wire net47;
  wire net48;
  wire net49;
  wire net50;
  wire net51;
  wire net52;
  wire net53;
  wire net54;
  wire net55;
  wire net56;
  wire net57;
  wire net58;
  wire net59;
  wire net60;
  wire net61;
  wire net62;
  wire net63;
  wire net64;
  wire net65;
  wire net66;
  wire net67;
  wire net68;
  wire net69;
  wire net70;
  wire net71;
  wire net72;
  wire net73;
  wire net74;
  wire net75;
  wire net76;
  wire net77;
  wire net78;
  wire net79;
  wire net80;
  wire net81;
  wire net82;
  wire net83;
  wire net84;
  wire net85;
  wire net86;
  wire net87;
  wire net88;
  wire net89;
  wire net90;
  wire net91;
  wire net92;
  wire net93;
  wire net94;
  wire net95;
  wire net96;
  wire net97;
  wire net98;
  wire net99;
  wire net100;
  wire net101;
  wire net102;
  wire net103;
  wire net104;
  wire net105;
  wire net106;
  wire net107;
  wire net108;
  wire net109;
  wire net110;
  wire net111;
  wire net112;
  wire net113;
  wire net114;
  wire net115;
  wire net116;
  wire net117;
  wire net118;
  wire net119;
  wire net120;
  wire net121;
  wire net122;
  wire net123;
  wire net124;
  wire net125;
  wire net126;
  wire net127;
  wire net128;
  wire net129;
  wire net130;
  wire net131;
  wire net132;
  wire net133;
  wire net134;
  wire net135;
  wire net136;
  wire net137;
  wire net138;
  wire net139;
  wire net140;
  wire net141;
  wire net142;
  wire net143;
  wire net144;
  wire net145;

  assign uo_out[0] = net6;
  assign uo_out[1] = net7;
  assign uo_out[2] = net8;
  assign uo_out[3] = net9;
  assign uo_out[4] = net10;
  assign uo_out[5] = net11;
  assign uo_out[6] = net12;
  assign uo_out[7] = net13;
  assign uio_out[0] = 0;
  assign uio_oe[0] = 0;
  assign uio_out[1] = 0;
  assign uio_oe[1] = 0;
  assign uio_out[2] = 0;
  assign uio_oe[2] = 0;
  assign uio_out[3] = 0;
  assign uio_oe[3] = 0;
  assign uio_out[4] = 0;
  assign uio_oe[4] = 0;
  assign uio_out[5] = 0;
  assign uio_oe[5] = 0;
  assign uio_out[6] = 0;
  assign uio_oe[6] = 0;
  assign uio_out[7] = 0;
  assign uio_oe[7] = 0;

  or_cell gate0 (
    .a (net18),
    .b (net19),
    .out (net20)
  );
  and_cell gate1 (
    .a (net21),
    .b (net22),
    .out (net23)
  );
  and_cell gate2 (
    .a (net20),
    .b (net23),
    .out (net24)
  );
  or_cell gate3 (
    .a (net25),
    .b (net26),
    .out (net27)
  );
  and_cell gate4 (
    .a (net28),
    .b (net29),
    .out (net30)
  );
  or_cell gate5 (
    .a (net31),
    .b (net32),
    .out (net33)
  );
  xor_cell gate6 (
    .a (net25),
    .b (net30),
    .out (net34)
  );
  or_cell gate7 (
    .a (net33),
    .b (net34),
    .out (net35)
  );
  and_cell gate8 (
    .a (net36),
    .b (net35),
    .out (net37)
  );
  or_cell gate9 (
    .a (net20),
    .b (net37),
    .out (net38)
  );
  or_cell gate10 (
    .a (net25),
    .b (net39),
    .out (net40)
  );
  and_cell gate11 (
    .a (net21),
    .b (net40),
    .out (net41)
  );
  and_cell gate12 (
    .a (net38),
    .b (net41),
    .out (net42)
  );
  and_cell gate13 (
    .a (net32),
    .b (net38),
    .out (net43)
  );
  and_cell gate14 (
    .a (net44),
    .b (net25),
    .out (net45)
  );
  not_cell gate15 (
    .in (net45),
    .out (net46)
  );
  and_cell gate16 (
    .a (net39),
    .b (net35),
    .out (net47)
  );
  and_cell gate17 (
    .a (net45),
    .b (net47),
    .out (net48)
  );
  or_cell gate18 (
    .a (net43),
    .b (net48),
    .out (net49)
  );
  and_cell gate19 (
    .a (net21),
    .b (net49),
    .out (net50)
  );
  and_cell gate20 (
    .a (net51),
    .b (net20),
    .out (net52)
  );
  or_cell gate21 (
    .a (net44),
    .b (net36),
    .out (net53)
  );
  xor_cell gate22 (
    .a (net31),
    .b (net53),
    .out (net54)
  );
  and_cell gate23 (
    .a (net47),
    .b (net54),
    .out (net55)
  );
  or_cell gate24 (
    .a (net52),
    .b (net55),
    .out (net56)
  );
  and_cell gate25 (
    .a (net21),
    .b (net56),
    .out (net57)
  );
  and_cell gate26 (
    .a (net18),
    .b (net21),
    .out (net58)
  );
  and_cell gate27 (
    .a (net59),
    .b (net58),
    .out (net60)
  );
  xor_cell gate28 (
    .a (net61),
    .b (net62),
    .out (net63)
  );
  and_cell gate29 (
    .a (net58),
    .b (net63),
    .out (net64)
  );
  xor_cell gate30 (
    .a (net65),
    .b (net66),
    .out (net67)
  );
  and_cell gate31 (
    .a (net21),
    .b (net67),
    .out (net68)
  );
  xor_cell gate32 (
    .a (net69),
    .b (net70),
    .out (net71)
  );
  and_cell gate33 (
    .a (net21),
    .b (net71),
    .out (net72)
  );
  xor_cell gate34 (
    .a (net73),
    .b (net74),
    .out (net75)
  );
  and_cell gate35 (
    .a (net58),
    .b (net75),
    .out (net76)
  );
  and_cell gate36 (
    .a (net2),
    .b (net3),
    .out (net77)
  );
  and_cell gate37 (
    .a (net2),
    .b (net4),
    .out (net78)
  );
  and_cell gate38 (
    .a (net2),
    .b (net5),
    .out (net79)
  );
  and_cell gate39 (
    .a (net2),
    .b (net19),
    .out (net80)
  );
  and_cell gate40 (
    .a (net26),
    .b (net81),
    .out (net82)
  );
  not_cell gate41 (
    .in (net82),
    .out (net83)
  );
  or_cell gate42 (
    .a (net32),
    .b (net25),
    .out (net84)
  );
  not_cell gate43 (
    .in (net84),
    .out (net85)
  );
  and_cell gate44 (
    .a (net31),
    .b (net44),
    .out (net86)
  );
  and_cell gate45 (
    .a (net82),
    .b (net86),
    .out (net87)
  );
  mux_cell gate46 (
    .a (net45),
    .b (net85),
    .sel (net51),
    .out (net88)
  );
  and_cell gate47 (
    .a (net30),
    .b (net88),
    .out (net89)
  );
  and_cell gate48 (
    .a (net28),
    .b (net81),
    .out (net90)
  );
  and_cell gate49 (
    .a (net31),
    .b (net84),
    .out (net91)
  );
  and_cell gate50 (
    .a (net31),
    .b (net90),
    .out (net92)
  );
  and_cell gate51 (
    .a (net90),
    .b (net91),
    .out (net93)
  );
  or_cell gate52 (
    .a (net51),
    .b (net81),
    .out (net94)
  );
  not_cell gate53 (
    .in (net94),
    .out (net95)
  );
  and_cell gate54 (
    .a (net26),
    .b (net53),
    .out (net96)
  );
  and_cell gate55 (
    .a (net95),
    .b (net96),
    .out (net97)
  );
  or_cell gate56 (
    .a (net87),
    .b (net97),
    .out (net98)
  );
  or_cell gate57 (
    .a (net89),
    .b (net98),
    .out (net99)
  );
  or_cell gate58 (
    .a (net93),
    .b (net99),
    .out (net100)
  );
  and_cell gate59 (
    .a (net80),
    .b (net100),
    .out (net6)
  );
  and_cell gate60 (
    .a (net53),
    .b (net92),
    .out (net101)
  );
  and_cell gate61 (
    .a (net30),
    .b (net85),
    .out (net102)
  );
  and_cell gate62 (
    .a (net91),
    .b (net96),
    .out (net103)
  );
  or_cell gate63 (
    .a (net102),
    .b (net103),
    .out (net104)
  );
  or_cell gate64 (
    .a (net101),
    .b (net104),
    .out (net105)
  );
  and_cell gate65 (
    .a (net80),
    .b (net105),
    .out (net7)
  );
  and_cell gate66 (
    .a (net82),
    .b (net85),
    .out (net106)
  );
  or_cell gate67 (
    .a (net83),
    .b (net84),
    .out (net107)
  );
  and_cell gate68 (
    .a (net31),
    .b (net106),
    .out (net108)
  );
  and_cell gate69 (
    .a (net44),
    .b (net92),
    .out (net109)
  );
  or_cell gate70 (
    .a (net108),
    .b (net109),
    .out (net110)
  );
  or_cell gate71 (
    .a (net104),
    .b (net110),
    .out (net111)
  );
  and_cell gate72 (
    .a (net80),
    .b (net111),
    .out (net8)
  );
  xor_cell gate73 (
    .a (net51),
    .b (net84),
    .out (net112)
  );
  and_cell gate74 (
    .a (net31),
    .b (net27),
    .out (net113)
  );
  mux_cell gate75 (
    .a (net113),
    .b (net112),
    .sel (net30),
    .out (net114)
  );
  and_cell gate76 (
    .a (net80),
    .b (net114),
    .out (net9)
  );
  or_cell gate77 (
    .a (net31),
    .b (net102),
    .out (net115)
  );
  and_cell gate78 (
    .a (net80),
    .b (net115),
    .out (net11)
  );
  and_cell gate79 (
    .a (net107),
    .b (net11),
    .out (net10)
  );
  and_cell gate80 (
    .a (net30),
    .b (net86),
    .out (net116)
  );
  and_cell gate81 (
    .a (net46),
    .b (net92),
    .out (net117)
  );
  or_cell gate82 (
    .a (net108),
    .b (net117),
    .out (net118)
  );
  or_cell gate83 (
    .a (net116),
    .b (net118),
    .out (net119)
  );
  and_cell gate84 (
    .a (net80),
    .b (net119),
    .out (net12)
  );
  not_cell gate85 (
    .in (net51),
    .out (net31)
  );
  not_cell gate86 (
    .in (net32),
    .out (net44)
  );
  not_cell gate87 (
    .in (net25),
    .out (net36)
  );
  not_cell gate88 (
    .in (net120),
    .out (net121)
  );
  not_cell gate89 (
    .in (net122),
    .out (net123)
  );
  not_cell gate90 (
    .in (net26),
    .out (net28)
  );
  not_cell gate91 (
    .in (net81),
    .out (net29)
  );
  not_cell gate92 (
    .in (net61),
    .out (net59)
  );
  and_cell gate93 (
    .a (net124),
    .b (net2),
    .out (net125)
  );
  and_cell gate94 (
    .a (net2),
    .b (net126),
    .out (net127)
  );
  and_cell gate95 (
    .a (net2),
    .b (net128),
    .out (net129)
  );
  and_cell gate96 (
    .a (net130),
    .b (net2),
    .out (net131)
  );
  and_cell gate97 (
    .a (net132),
    .b (net2),
    .out (net133)
  );
  and_cell gate98 (
    .a (net61),
    .b (net62),
    .out (net66)
  );
  and_cell gate99 (
    .a (net65),
    .b (net66),
    .out (net70)
  );
  and_cell gate100 (
    .a (net69),
    .b (net70),
    .out (net74)
  );
  or_cell gate101 (
    .a (net73),
    .b (net134),
    .out (net135)
  );
  and_cell gate102 (
    .a (net74),
    .b (net135),
    .out (net136)
  );
  not_cell gate103 (
    .in (net136),
    .out (net18)
  );
  and_cell gate104 (
    .a (net122),
    .b (net136),
    .out (net137)
  );
  not_cell gate105 (
    .in (net137),
    .out (net138)
  );
  or_cell gate106 (
    .a (net122),
    .b (net136),
    .out (net139)
  );
  xor_cell gate107 (
    .a (net29),
    .b (net130),
    .out (net140)
  );
  xor_cell gate108 (
    .a (net28),
    .b (net132),
    .out (net141)
  );
  and_cell gate109 (
    .a (net2),
    .b (net140),
    .out (net142)
  );
  and_cell gate110 (
    .a (net141),
    .b (net142),
    .out (net21)
  );
  and_cell gate111 (
    .a (net139),
    .b (net21),
    .out (net143)
  );
  and_cell gate112 (
    .a (net138),
    .b (net143),
    .out (net144)
  );
  or_cell gate113 (
    .a (net120),
    .b (net137),
    .out (net22)
  );
  and_cell gate114 (
    .a (net120),
    .b (net122),
    .out (net145)
  );
  or_cell gate115 (
    .a (net121),
    .b (net123),
    .out (net19)
  );
  and_cell gate116 (
    .a (net136),
    .b (net145),
    .out (net39)
  );
  dff_cell gate117 (
    .d (net125),
    .clk (net1),
    .q (net130),
    .notq ()
  );
  dff_cell gate118 (
    .d (net127),
    .clk (net1),
    .q (net132),
    .notq ()
  );
  dff_cell gate119 (
    .d (net129),
    .clk (net1),
    .q (net134),
    .notq ()
  );
  dff_cell gate120 (
    .d (net131),
    .clk (net1),
    .q (net81),
    .notq ()
  );
  dff_cell gate121 (
    .d (net133),
    .clk (net1),
    .q (net26),
    .notq ()
  );
  dff_cell gate122 (
    .d (net144),
    .clk (net1),
    .q (net122),
    .notq ()
  );
  dff_cell gate123 (
    .d (net24),
    .clk (net1),
    .q (net120),
    .notq ()
  );
  dff_cell gate124 (
    .d (net42),
    .clk (net1),
    .q (net25),
    .notq ()
  );
  dff_cell gate125 (
    .d (net50),
    .clk (net1),
    .q (net32),
    .notq ()
  );
  dff_cell gate126 (
    .d (net57),
    .clk (net1),
    .q (net51),
    .notq ()
  );
  dff_cell gate127 (
    .d (net60),
    .clk (net1),
    .q (net61),
    .notq ()
  );
  dff_cell gate128 (
    .d (net64),
    .clk (net1),
    .q (net62),
    .notq ()
  );
  dff_cell gate129 (
    .d (net68),
    .clk (net1),
    .q (net65),
    .notq ()
  );
  dff_cell gate130 (
    .d (net72),
    .clk (net1),
    .q (net69),
    .notq ()
  );
  dff_cell gate131 (
    .d (net76),
    .clk (net1),
    .q (net73),
    .notq ()
  );
  dff_cell gate132 (
    .d (net77),
    .clk (net1),
    .q (net124),
    .notq ()
  );
  dff_cell gate133 (
    .d (net78),
    .clk (net1),
    .q (net126),
    .notq ()
  );
  dff_cell gate134 (
    .d (net79),
    .clk (net1),
    .q (net128),
    .notq ()
  );
endmodule
