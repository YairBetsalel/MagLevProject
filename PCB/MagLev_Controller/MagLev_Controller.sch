<?xml version="1.0" encoding="utf-8"?>
<eagle version="9.6.2">
  <drawing>
    <grid distance="0.1" unitdist="inch" unit="inch" style="lines" multiple="1" display="no"/>
    <layers>
      <layer number="1" name="Top" color="4" fill="1" visible="yes" active="yes"/>
      <layer number="16" name="Bottom" color="1" fill="1" visible="yes" active="yes"/>
      <layer number="17" name="Pads" color="2" fill="1" visible="yes" active="yes"/>
      <layer number="18" name="Vias" color="2" fill="1" visible="yes" active="yes"/>
      <layer number="19" name="Unrouted" color="6" fill="1" visible="yes" active="yes"/>
      <layer number="20" name="Dimension" color="24" fill="1" visible="yes" active="yes"/>
      <layer number="21" name="tPlace" color="7" fill="1" visible="yes" active="yes"/>
      <layer number="25" name="tNames" color="7" fill="1" visible="yes" active="yes"/>
      <layer number="27" name="tValues" color="7" fill="1" visible="yes" active="yes"/>
      <layer number="29" name="tStop" color="7" fill="1" visible="yes" active="yes"/>
      <layer number="30" name="bStop" color="7" fill="1" visible="yes" active="yes"/>
      <layer number="45" name="Holes" color="7" fill="1" visible="yes" active="yes"/>
      <layer number="51" name="tDocu" color="7" fill="1" visible="yes" active="yes"/>
      <layer number="91" name="Nets" color="2" fill="1" visible="yes" active="yes"/>
      <layer number="92" name="Busses" color="1" fill="1" visible="yes" active="yes"/>
      <layer number="93" name="Pins" color="2" fill="1" visible="yes" active="yes"/>
      <layer number="94" name="Symbols" color="4" fill="1" visible="yes" active="yes"/>
      <layer number="95" name="Names" color="7" fill="1" visible="yes" active="yes"/>
      <layer number="96" name="Values" color="7" fill="1" visible="yes" active="yes"/>
      <layer number="97" name="Info" color="7" fill="1" visible="yes" active="yes"/>
    </layers>
    <schematic xreflabel="%F%N/%S.%C%R" xrefpart="/%S.%C%R">
      <libraries>
        <library name="maglev_rig">
          <packages>
            <package name="AXIAL_10MM">
              <pad name="1" x="-5.080" y="0.000" drill="0.900" diameter="2.000" shape="round"/>
              <pad name="2" x="5.080" y="0.000" drill="0.900" diameter="2.000" shape="round"/>
              <wire x1="-3.200" y1="-1.200" x2="3.200" y2="-1.200" width="0.150" layer="21"/>
              <wire x1="3.200" y1="-1.200" x2="3.200" y2="1.200" width="0.150" layer="21"/>
              <wire x1="3.200" y1="1.200" x2="-3.200" y2="1.200" width="0.150" layer="21"/>
              <wire x1="-3.200" y1="1.200" x2="-3.200" y2="-1.200" width="0.150" layer="21"/>
              <text x="-2.0" y="1.80" size="0.85" layer="25">&gt;NAME</text>
              <text x="-2.0" y="-2.60" size="0.85" layer="27">&gt;VALUE</text>
            </package>
            <package name="RAD_5MM">
              <pad name="1" x="-2.540" y="0.000" drill="0.900" diameter="2.000" shape="square"/>
              <pad name="2" x="2.540" y="0.000" drill="0.900" diameter="2.000" shape="round"/>
              <wire x1="-3.400" y1="-1.600" x2="3.400" y2="-1.600" width="0.150" layer="51"/>
              <wire x1="3.400" y1="-1.600" x2="3.400" y2="1.600" width="0.150" layer="51"/>
              <wire x1="3.400" y1="1.600" x2="-3.400" y2="1.600" width="0.150" layer="51"/>
              <wire x1="-3.400" y1="1.600" x2="-3.400" y2="-1.600" width="0.150" layer="51"/>
              <wire x1="-1.200" y1="1.600" x2="1.200" y2="1.600" width="0.150" layer="21"/>
              <wire x1="-1.200" y1="-1.600" x2="1.200" y2="-1.600" width="0.150" layer="21"/>
              <text x="-2.0" y="2.10" size="0.85" layer="25">&gt;NAME</text>
              <text x="-2.0" y="-3.00" size="0.85" layer="27">&gt;VALUE</text>
            </package>
            <package name="LED_TH_5MM">
              <pad name="1" x="-1.270" y="0.000" drill="0.900" diameter="1.800" shape="square"/>
              <pad name="2" x="1.270" y="0.000" drill="0.900" diameter="1.800" shape="round"/>
              <circle x="0" y="0" radius="2.6" width="0.15" layer="21"/>
              <text x="-2.0" y="3.00" size="0.85" layer="25">&gt;NAME</text>
              <text x="-2.0" y="-4.00" size="0.85" layer="27">&gt;VALUE</text>
            </package>
            <package name="TERM_508_2P">
              <pad name="1" x="-2.540" y="0.000" drill="1.400" diameter="2.800" shape="square"/>
              <pad name="2" x="2.540" y="0.000" drill="1.400" diameter="2.800" shape="round"/>
              <wire x1="-5.200" y1="-4.000" x2="5.200" y2="-4.000" width="0.150" layer="21"/>
              <wire x1="5.200" y1="-4.000" x2="5.200" y2="4.000" width="0.150" layer="21"/>
              <wire x1="5.200" y1="4.000" x2="-5.200" y2="4.000" width="0.150" layer="21"/>
              <wire x1="-5.200" y1="4.000" x2="-5.200" y2="-4.000" width="0.150" layer="21"/>
              <text x="-2.0" y="4.50" size="0.90" layer="25">&gt;NAME</text>
              <text x="-2.0" y="-5.50" size="0.90" layer="27">&gt;VALUE</text>
            </package>
            <package name="JST_XH_3P">
              <pad name="1" x="-2.540" y="0.000" drill="1.000" diameter="1.800" shape="square"/>
              <pad name="2" x="0.000" y="0.000" drill="1.000" diameter="1.800" shape="round"/>
              <pad name="3" x="2.540" y="0.000" drill="1.000" diameter="1.800" shape="round"/>
              <wire x1="-5.000" y1="-2.500" x2="5.000" y2="-2.500" width="0.150" layer="21"/>
              <wire x1="5.000" y1="-2.500" x2="5.000" y2="3.000" width="0.150" layer="21"/>
              <wire x1="5.000" y1="3.000" x2="-5.000" y2="3.000" width="0.150" layer="21"/>
              <wire x1="-5.000" y1="3.000" x2="-5.000" y2="-2.500" width="0.150" layer="21"/>
              <text x="-2.0" y="3.40" size="0.90" layer="25">&gt;NAME</text>
              <text x="-2.0" y="-3.80" size="0.90" layer="27">&gt;VALUE</text>
            </package>
            <package name="TO220_VERT">
              <pad name="1" x="-2.540" y="0.000" drill="1.100" diameter="2.100" shape="square"/>
              <pad name="2" x="0.000" y="0.000" drill="1.100" diameter="2.100" shape="round"/>
              <pad name="3" x="2.540" y="0.000" drill="1.100" diameter="2.100" shape="round"/>
              <wire x1="-5.200" y1="-2.200" x2="5.200" y2="-2.200" width="0.150" layer="21"/>
              <wire x1="5.200" y1="-2.200" x2="5.200" y2="2.400" width="0.150" layer="21"/>
              <wire x1="5.200" y1="2.400" x2="-5.200" y2="2.400" width="0.150" layer="21"/>
              <wire x1="-5.200" y1="2.400" x2="-5.200" y2="-2.200" width="0.150" layer="21"/>
              <wire x1="-5.200" y1="1.500" x2="5.200" y2="1.500" width="0.300" layer="21"/>
              <text x="-2.0" y="2.90" size="0.90" layer="25">&gt;NAME</text>
              <text x="-2.0" y="-3.50" size="0.90" layer="27">&gt;VALUE</text>
            </package>
            <package name="DO201AD">
              <pad name="A" x="-7.620" y="0.000" drill="1.300" diameter="2.600" shape="round"/>
              <pad name="K" x="7.620" y="0.000" drill="1.300" diameter="2.600" shape="square"/>
              <wire x1="-4.500" y1="-2.500" x2="4.500" y2="-2.500" width="0.150" layer="21"/>
              <wire x1="4.500" y1="-2.500" x2="4.500" y2="2.500" width="0.150" layer="21"/>
              <wire x1="4.500" y1="2.500" x2="-4.500" y2="2.500" width="0.150" layer="21"/>
              <wire x1="-4.500" y1="2.500" x2="-4.500" y2="-2.500" width="0.150" layer="21"/>
              <wire x1="3.000" y1="-2.500" x2="3.000" y2="2.500" width="0.350" layer="21"/>
              <text x="-2.0" y="2.90" size="0.90" layer="25">&gt;NAME</text>
              <text x="-2.0" y="-3.70" size="0.90" layer="27">&gt;VALUE</text>
            </package>
            <package name="CAP_RAD_8MM">
              <pad name="+" x="-1.750" y="0.000" drill="0.900" diameter="2.000" shape="square"/>
              <pad name="-" x="1.750" y="0.000" drill="0.900" diameter="2.000" shape="round"/>
              <circle x="0" y="0" radius="4.2" width="0.15" layer="21"/>
              <text x="-2.0" y="4.60" size="0.90" layer="25">&gt;NAME</text>
              <text x="-2.0" y="-5.60" size="0.90" layer="27">&gt;VALUE</text>
            </package>
            <package name="CAP_RAD_6MM">
              <pad name="+" x="-1.250" y="0.000" drill="0.800" diameter="1.700" shape="square"/>
              <pad name="-" x="1.250" y="0.000" drill="0.800" diameter="1.700" shape="round"/>
              <circle x="0" y="0" radius="3.2" width="0.15" layer="21"/>
              <text x="-2.0" y="3.60" size="0.90" layer="25">&gt;NAME</text>
              <text x="-2.0" y="-4.60" size="0.90" layer="27">&gt;VALUE</text>
            </package>
            <package name="BUCK_4PIN">
              <pad name="IN+" x="-6.350" y="3.810" drill="1.000" diameter="2.000" shape="square"/>
              <pad name="IN-" x="-6.350" y="-3.810" drill="1.000" diameter="2.000" shape="round"/>
              <pad name="OUT+" x="6.350" y="3.810" drill="1.000" diameter="2.000" shape="square"/>
              <pad name="OUT-" x="6.350" y="-3.810" drill="1.000" diameter="2.000" shape="round"/>
              <wire x1="-8.500" y1="-5.800" x2="8.500" y2="-5.800" width="0.150" layer="21"/>
              <wire x1="8.500" y1="-5.800" x2="8.500" y2="5.800" width="0.150" layer="21"/>
              <wire x1="8.500" y1="5.800" x2="-8.500" y2="5.800" width="0.150" layer="21"/>
              <wire x1="-8.500" y1="5.800" x2="-8.500" y2="-5.800" width="0.150" layer="21"/>
              <text x="-2.0" y="6.30" size="0.90" layer="25">&gt;NAME</text>
              <text x="-2.0" y="-7.20" size="0.90" layer="27">&gt;VALUE</text>
            </package>
            <package name="ESP32S3_DEVKIT">
              <pad name="3V3" x="-26.670" y="-12.700" drill="1.000" diameter="1.650" shape="square"/>
              <pad name="5V" x="-26.670" y="12.700" drill="1.000" diameter="1.650" shape="square"/>
              <pad name="T2" x="-24.130" y="-12.700" drill="1.000" diameter="1.650" shape="round"/>
              <pad name="B2" x="-24.130" y="12.700" drill="1.000" diameter="1.650" shape="round"/>
              <pad name="GPIO4" x="-21.590" y="-12.700" drill="1.000" diameter="1.650" shape="round"/>
              <pad name="B3" x="-21.590" y="12.700" drill="1.000" diameter="1.650" shape="round"/>
              <pad name="GPIO5" x="-19.050" y="-12.700" drill="1.000" diameter="1.650" shape="round"/>
              <pad name="B4" x="-19.050" y="12.700" drill="1.000" diameter="1.650" shape="round"/>
              <pad name="GPIO6" x="-16.510" y="-12.700" drill="1.000" diameter="1.650" shape="round"/>
              <pad name="B5" x="-16.510" y="12.700" drill="1.000" diameter="1.650" shape="round"/>
              <pad name="GPIO7" x="-13.970" y="-12.700" drill="1.000" diameter="1.650" shape="round"/>
              <pad name="B6" x="-13.970" y="12.700" drill="1.000" diameter="1.650" shape="round"/>
              <pad name="T7" x="-11.430" y="-12.700" drill="1.000" diameter="1.650" shape="round"/>
              <pad name="B7" x="-11.430" y="12.700" drill="1.000" diameter="1.650" shape="round"/>
              <pad name="T8" x="-8.890" y="-12.700" drill="1.000" diameter="1.650" shape="round"/>
              <pad name="B8" x="-8.890" y="12.700" drill="1.000" diameter="1.650" shape="round"/>
              <pad name="T9" x="-6.350" y="-12.700" drill="1.000" diameter="1.650" shape="round"/>
              <pad name="B9" x="-6.350" y="12.700" drill="1.000" diameter="1.650" shape="round"/>
              <pad name="T10" x="-3.810" y="-12.700" drill="1.000" diameter="1.650" shape="round"/>
              <pad name="B10" x="-3.810" y="12.700" drill="1.000" diameter="1.650" shape="round"/>
              <pad name="T11" x="-1.270" y="-12.700" drill="1.000" diameter="1.650" shape="round"/>
              <pad name="B11" x="-1.270" y="12.700" drill="1.000" diameter="1.650" shape="round"/>
              <pad name="T12" x="1.270" y="-12.700" drill="1.000" diameter="1.650" shape="round"/>
              <pad name="B12" x="1.270" y="12.700" drill="1.000" diameter="1.650" shape="round"/>
              <pad name="T13" x="3.810" y="-12.700" drill="1.000" diameter="1.650" shape="round"/>
              <pad name="B13" x="3.810" y="12.700" drill="1.000" diameter="1.650" shape="round"/>
              <pad name="T14" x="6.350" y="-12.700" drill="1.000" diameter="1.650" shape="round"/>
              <pad name="B14" x="6.350" y="12.700" drill="1.000" diameter="1.650" shape="round"/>
              <pad name="T15" x="8.890" y="-12.700" drill="1.000" diameter="1.650" shape="round"/>
              <pad name="B15" x="8.890" y="12.700" drill="1.000" diameter="1.650" shape="round"/>
              <pad name="T16" x="11.430" y="-12.700" drill="1.000" diameter="1.650" shape="round"/>
              <pad name="B16" x="11.430" y="12.700" drill="1.000" diameter="1.650" shape="round"/>
              <pad name="T17" x="13.970" y="-12.700" drill="1.000" diameter="1.650" shape="round"/>
              <pad name="B17" x="13.970" y="12.700" drill="1.000" diameter="1.650" shape="round"/>
              <pad name="T18" x="16.510" y="-12.700" drill="1.000" diameter="1.650" shape="round"/>
              <pad name="B18" x="16.510" y="12.700" drill="1.000" diameter="1.650" shape="round"/>
              <pad name="GND" x="19.050" y="-12.700" drill="1.000" diameter="1.650" shape="round"/>
              <pad name="B19" x="19.050" y="12.700" drill="1.000" diameter="1.650" shape="round"/>
              <pad name="T20" x="21.590" y="-12.700" drill="1.000" diameter="1.650" shape="round"/>
              <pad name="B20" x="21.590" y="12.700" drill="1.000" diameter="1.650" shape="round"/>
              <pad name="T21" x="24.130" y="-12.700" drill="1.000" diameter="1.650" shape="round"/>
              <pad name="B21" x="24.130" y="12.700" drill="1.000" diameter="1.650" shape="round"/>
              <pad name="T22" x="26.670" y="-12.700" drill="1.000" diameter="1.650" shape="round"/>
              <pad name="B22" x="26.670" y="12.700" drill="1.000" diameter="1.650" shape="round"/>
              <wire x1="-27.800" y1="-14.000" x2="27.800" y2="-14.000" width="0.150" layer="51"/>
              <wire x1="27.800" y1="-14.000" x2="27.800" y2="14.000" width="0.150" layer="51"/>
              <wire x1="27.800" y1="14.000" x2="-27.800" y2="14.000" width="0.150" layer="51"/>
              <wire x1="-27.800" y1="14.000" x2="-27.800" y2="-14.000" width="0.150" layer="51"/>
              <wire x1="22.000" y1="-4.500" x2="28.000" y2="-4.500" width="0.150" layer="51"/>
              <wire x1="28.000" y1="-4.500" x2="28.000" y2="4.500" width="0.150" layer="51"/>
              <wire x1="28.000" y1="4.500" x2="22.000" y2="4.500" width="0.150" layer="51"/>
              <wire x1="22.000" y1="4.500" x2="22.000" y2="-4.500" width="0.150" layer="51"/>
              <text x="-2.0" y="14.80" size="0.90" layer="25">&gt;NAME</text>
              <text x="-2.0" y="-15.80" size="0.90" layer="27">&gt;VALUE</text>
            </package>
            <package name="SW_6X6">
              <pad name="1" x="-3.250" y="0.000" drill="1.000" diameter="1.800" shape="round"/>
              <pad name="2" x="3.250" y="0.000" drill="1.000" diameter="1.800" shape="round"/>
              <wire x1="-2.000" y1="-2.800" x2="2.000" y2="-2.800" width="0.150" layer="21"/>
              <wire x1="2.000" y1="-2.800" x2="2.000" y2="2.800" width="0.150" layer="21"/>
              <wire x1="2.000" y1="2.800" x2="-2.000" y2="2.800" width="0.150" layer="21"/>
              <wire x1="-2.000" y1="2.800" x2="-2.000" y2="-2.800" width="0.150" layer="21"/>
              <text x="-2.0" y="3.20" size="0.90" layer="25">&gt;NAME</text>
              <text x="-2.0" y="-4.20" size="0.90" layer="27">&gt;VALUE</text>
            </package>
            <package name="TP_1MM">
              <pad name="1" x="0.000" y="0.000" drill="1.000" diameter="2.000" shape="round"/>
              <text x="-2.0" y="1.40" size="0.80" layer="25">&gt;NAME</text>
              <text x="-2.0" y="-2.20" size="0.80" layer="27">&gt;VALUE</text>
            </package>
          </packages>
          <symbols>
            <symbol name="SYM_2P">
              <wire x1="-2.540" y1="-1.270" x2="2.540" y2="-1.270" width="0.254" layer="94"/>
              <wire x1="2.540" y1="-1.270" x2="2.540" y2="1.270" width="0.254" layer="94"/>
              <wire x1="2.540" y1="1.270" x2="-2.540" y2="1.270" width="0.254" layer="94"/>
              <wire x1="-2.540" y1="1.270" x2="-2.540" y2="-1.270" width="0.254" layer="94"/>
              <pin name="1" x="-5.08" y="0.00" length="short" rot="R0"/>
              <pin name="2" x="5.08" y="0.00" length="short" rot="R180"/>
              <text x="-2.0" y="2.00" size="1.27" layer="95">&gt;NAME</text>
              <text x="-2.0" y="-3.50" size="1.27" layer="96">&gt;VALUE</text>
            </symbol>
            <symbol name="SYM_POL">
              <wire x1="-2.540" y1="-1.270" x2="2.540" y2="-1.270" width="0.254" layer="94"/>
              <wire x1="2.540" y1="-1.270" x2="2.540" y2="1.270" width="0.254" layer="94"/>
              <wire x1="2.540" y1="1.270" x2="-2.540" y2="1.270" width="0.254" layer="94"/>
              <wire x1="-2.540" y1="1.270" x2="-2.540" y2="-1.270" width="0.254" layer="94"/>
              <pin name="+" x="-5.08" y="0.00" length="short" rot="R0"/>
              <pin name="-" x="5.08" y="0.00" length="short" rot="R180"/>
              <text x="-2.0" y="2.00" size="1.27" layer="95">&gt;NAME</text>
              <text x="-2.0" y="-3.50" size="1.27" layer="96">&gt;VALUE</text>
            </symbol>
            <symbol name="SYM_DIODE">
              <wire x1="-2.540" y1="-1.270" x2="2.540" y2="-1.270" width="0.254" layer="94"/>
              <wire x1="2.540" y1="-1.270" x2="2.540" y2="1.270" width="0.254" layer="94"/>
              <wire x1="2.540" y1="1.270" x2="-2.540" y2="1.270" width="0.254" layer="94"/>
              <wire x1="-2.540" y1="1.270" x2="-2.540" y2="-1.270" width="0.254" layer="94"/>
              <pin name="A" x="-5.08" y="0.00" length="short" rot="R0"/>
              <pin name="K" x="5.08" y="0.00" length="short" rot="R180"/>
              <text x="-2.0" y="2.00" size="1.27" layer="95">&gt;NAME</text>
              <text x="-2.0" y="-3.50" size="1.27" layer="96">&gt;VALUE</text>
            </symbol>
            <symbol name="SYM_3P">
              <wire x1="-2.540" y1="-3.810" x2="2.540" y2="-3.810" width="0.254" layer="94"/>
              <wire x1="2.540" y1="-3.810" x2="2.540" y2="3.810" width="0.254" layer="94"/>
              <wire x1="2.540" y1="3.810" x2="-2.540" y2="3.810" width="0.254" layer="94"/>
              <wire x1="-2.540" y1="3.810" x2="-2.540" y2="-3.810" width="0.254" layer="94"/>
              <pin name="1" x="-5.08" y="2.54" length="short" rot="R0"/>
              <pin name="2" x="-5.08" y="0.00" length="short" rot="R0"/>
              <pin name="3" x="-5.08" y="-2.54" length="short" rot="R0"/>
              <text x="-2.0" y="4.50" size="1.27" layer="95">&gt;NAME</text>
              <text x="-2.0" y="-5.50" size="1.27" layer="96">&gt;VALUE</text>
            </symbol>
            <symbol name="SYM_NMOS">
              <wire x1="-2.540" y1="-3.810" x2="2.540" y2="-3.810" width="0.254" layer="94"/>
              <wire x1="2.540" y1="-3.810" x2="2.540" y2="3.810" width="0.254" layer="94"/>
              <wire x1="2.540" y1="3.810" x2="-2.540" y2="3.810" width="0.254" layer="94"/>
              <wire x1="-2.540" y1="3.810" x2="-2.540" y2="-3.810" width="0.254" layer="94"/>
              <pin name="G" x="-5.08" y="0.00" length="short" rot="R0"/>
              <pin name="D" x="0.00" y="6.35" length="short" rot="R270"/>
              <pin name="S" x="0.00" y="-6.35" length="short" rot="R90"/>
              <text x="-2.0" y="4.50" size="1.27" layer="95">&gt;NAME</text>
              <text x="-2.0" y="-6.00" size="1.27" layer="96">&gt;VALUE</text>
            </symbol>
            <symbol name="SYM_BUCK">
              <wire x1="-5.080" y1="-5.080" x2="5.080" y2="-5.080" width="0.254" layer="94"/>
              <wire x1="5.080" y1="-5.080" x2="5.080" y2="5.080" width="0.254" layer="94"/>
              <wire x1="5.080" y1="5.080" x2="-5.080" y2="5.080" width="0.254" layer="94"/>
              <wire x1="-5.080" y1="5.080" x2="-5.080" y2="-5.080" width="0.254" layer="94"/>
              <pin name="IN+" x="-7.62" y="2.54" length="short" rot="R0"/>
              <pin name="IN-" x="-7.62" y="-2.54" length="short" rot="R0"/>
              <pin name="OUT+" x="7.62" y="2.54" length="short" rot="R180"/>
              <pin name="OUT-" x="7.62" y="-2.54" length="short" rot="R180"/>
              <text x="-2.0" y="6.00" size="1.27" layer="95">&gt;NAME</text>
              <text x="-2.0" y="-7.20" size="1.27" layer="96">&gt;VALUE</text>
            </symbol>
            <symbol name="SYM_ESP32S3">
              <wire x1="-7.620" y1="-10.160" x2="7.620" y2="-10.160" width="0.254" layer="94"/>
              <wire x1="7.620" y1="-10.160" x2="7.620" y2="10.160" width="0.254" layer="94"/>
              <wire x1="7.620" y1="10.160" x2="-7.620" y2="10.160" width="0.254" layer="94"/>
              <wire x1="-7.620" y1="10.160" x2="-7.620" y2="-10.160" width="0.254" layer="94"/>
              <pin name="5V" x="-10.16" y="7.62" length="short" rot="R0"/>
              <pin name="3V3" x="-10.16" y="2.54" length="short" rot="R0"/>
              <pin name="GND" x="-10.16" y="-5.08" length="short" rot="R0"/>
              <pin name="GPIO4" x="10.16" y="7.62" length="short" rot="R180"/>
              <pin name="GPIO5" x="10.16" y="2.54" length="short" rot="R180"/>
              <pin name="GPIO6" x="10.16" y="-2.54" length="short" rot="R180"/>
              <pin name="GPIO7" x="10.16" y="-7.62" length="short" rot="R180"/>
              <text x="-2.0" y="11.20" size="1.50" layer="95">&gt;NAME</text>
              <text x="-2.0" y="-12.50" size="1.50" layer="96">&gt;VALUE</text>
            </symbol>
            <symbol name="SYM_TP">
              <circle x="0" y="0" radius="1.27" width="0.254" layer="94"/>
              <pin name="1" x="-3.81" y="0.00" length="short" rot="R0"/>
              <text x="-2.0" y="2.00" size="1.27" layer="95">&gt;NAME</text>
              <text x="-2.0" y="-3.50" size="1.27" layer="96">&gt;VALUE</text>
            </symbol>
          </symbols>
          <devicesets>
            <deviceset name="RES_AXIAL" prefix="R" uservalue="yes">
              <gates>
                <gate name="G$1" symbol="SYM_2P" x="0" y="0"/>
              </gates>
              <devices>
                <device name="" package="AXIAL_10MM">
                  <connects>
                    <connect gate="G$1" pin="1" pad="1"/>
                    <connect gate="G$1" pin="2" pad="2"/>
                  </connects>
                </device>
              </devices>
            </deviceset>
            <deviceset name="CAP_RAD" prefix="C" uservalue="yes">
              <gates>
                <gate name="G$1" symbol="SYM_2P" x="0" y="0"/>
              </gates>
              <devices>
                <device name="" package="RAD_5MM">
                  <connects>
                    <connect gate="G$1" pin="1" pad="1"/>
                    <connect gate="G$1" pin="2" pad="2"/>
                  </connects>
                </device>
              </devices>
            </deviceset>
            <deviceset name="FUSE_RAD" prefix="F" uservalue="yes">
              <gates>
                <gate name="G$1" symbol="SYM_2P" x="0" y="0"/>
              </gates>
              <devices>
                <device name="" package="RAD_5MM">
                  <connects>
                    <connect gate="G$1" pin="1" pad="1"/>
                    <connect gate="G$1" pin="2" pad="2"/>
                  </connects>
                </device>
              </devices>
            </deviceset>
            <deviceset name="LED_5MM" prefix="LED" uservalue="yes">
              <gates>
                <gate name="G$1" symbol="SYM_DIODE" x="0" y="0"/>
              </gates>
              <devices>
                <device name="" package="LED_TH_5MM">
                  <connects>
                    <connect gate="G$1" pin="A" pad="1"/>
                    <connect gate="G$1" pin="K" pad="2"/>
                  </connects>
                </device>
              </devices>
            </deviceset>
            <deviceset name="TACT_SW" prefix="SW" uservalue="yes">
              <gates>
                <gate name="G$1" symbol="SYM_2P" x="0" y="0"/>
              </gates>
              <devices>
                <device name="" package="SW_6X6">
                  <connects>
                    <connect gate="G$1" pin="1" pad="1"/>
                    <connect gate="G$1" pin="2" pad="2"/>
                  </connects>
                </device>
              </devices>
            </deviceset>
            <deviceset name="TERM_2P" prefix="J" uservalue="yes">
              <gates>
                <gate name="G$1" symbol="SYM_2P" x="0" y="0"/>
              </gates>
              <devices>
                <device name="" package="TERM_508_2P">
                  <connects>
                    <connect gate="G$1" pin="1" pad="1"/>
                    <connect gate="G$1" pin="2" pad="2"/>
                  </connects>
                </device>
              </devices>
            </deviceset>
            <deviceset name="HDR_3P" prefix="J" uservalue="yes">
              <gates>
                <gate name="G$1" symbol="SYM_3P" x="0" y="0"/>
              </gates>
              <devices>
                <device name="" package="JST_XH_3P">
                  <connects>
                    <connect gate="G$1" pin="1" pad="1"/>
                    <connect gate="G$1" pin="2" pad="2"/>
                    <connect gate="G$1" pin="3" pad="3"/>
                  </connects>
                </device>
              </devices>
            </deviceset>
            <deviceset name="CAP_POL" prefix="C" uservalue="yes">
              <gates>
                <gate name="G$1" symbol="SYM_POL" x="0" y="0"/>
              </gates>
              <devices>
                <device name="" package="CAP_RAD_8MM">
                  <connects>
                    <connect gate="G$1" pin="+" pad="+"/>
                    <connect gate="G$1" pin="-" pad="-"/>
                  </connects>
                </device>
                <device name="6MM" package="CAP_RAD_6MM">
                  <connects>
                    <connect gate="G$1" pin="+" pad="+"/>
                    <connect gate="G$1" pin="-" pad="-"/>
                  </connects>
                </device>
              </devices>
            </deviceset>
            <deviceset name="DIODE" prefix="D" uservalue="yes">
              <gates>
                <gate name="G$1" symbol="SYM_DIODE" x="0" y="0"/>
              </gates>
              <devices>
                <device name="" package="DO201AD">
                  <connects>
                    <connect gate="G$1" pin="A" pad="A"/>
                    <connect gate="G$1" pin="K" pad="K"/>
                  </connects>
                </device>
              </devices>
            </deviceset>
            <deviceset name="NMOS_TO220" prefix="Q" uservalue="yes">
              <gates>
                <gate name="G$1" symbol="SYM_NMOS" x="0" y="0"/>
              </gates>
              <devices>
                <device name="" package="TO220_VERT">
                  <connects>
                    <connect gate="G$1" pin="G" pad="1"/>
                    <connect gate="G$1" pin="D" pad="2"/>
                    <connect gate="G$1" pin="S" pad="3"/>
                  </connects>
                </device>
              </devices>
            </deviceset>
            <deviceset name="BUCK_MOD" prefix="U" uservalue="yes">
              <gates>
                <gate name="G$1" symbol="SYM_BUCK" x="0" y="0"/>
              </gates>
              <devices>
                <device name="" package="BUCK_4PIN">
                  <connects>
                    <connect gate="G$1" pin="IN+" pad="IN+"/>
                    <connect gate="G$1" pin="IN-" pad="IN-"/>
                    <connect gate="G$1" pin="OUT+" pad="OUT+"/>
                    <connect gate="G$1" pin="OUT-" pad="OUT-"/>
                  </connects>
                </device>
              </devices>
            </deviceset>
            <deviceset name="ESP32S3_KIT" prefix="U" uservalue="yes">
              <gates>
                <gate name="G$1" symbol="SYM_ESP32S3" x="0" y="0"/>
              </gates>
              <devices>
                <device name="" package="ESP32S3_DEVKIT">
                  <connects>
                    <connect gate="G$1" pin="5V" pad="5V"/>
                    <connect gate="G$1" pin="3V3" pad="3V3"/>
                    <connect gate="G$1" pin="GND" pad="GND"/>
                    <connect gate="G$1" pin="GPIO4" pad="GPIO4"/>
                    <connect gate="G$1" pin="GPIO5" pad="GPIO5"/>
                    <connect gate="G$1" pin="GPIO6" pad="GPIO6"/>
                    <connect gate="G$1" pin="GPIO7" pad="GPIO7"/>
                  </connects>
                </device>
              </devices>
            </deviceset>
            <deviceset name="TEST_PT" prefix="TP" uservalue="yes">
              <gates>
                <gate name="G$1" symbol="SYM_TP" x="0" y="0"/>
              </gates>
              <devices>
                <device name="" package="TP_1MM">
                  <connects>
                    <connect gate="G$1" pin="1" pad="1"/>
                  </connects>
                </device>
              </devices>
            </deviceset>
          </devicesets>
        </library>
      </libraries>
      <classes>
        <class number="0" name="default" width="0.4mm" drill="0.4mm">
          <clearance class="0" value="0.25mm"/>
        </class>
        <class number="1" name="POWER" width="1.5mm" drill="0.6mm">
          <clearance class="1" value="0.3mm"/>
        </class>
        <class number="2" name="SUPPLY" width="0.8mm" drill="0.5mm">
          <clearance class="2" value="0.25mm"/>
        </class>
      </classes>
      <parts>
        <part name="J1" library="maglev_rig" deviceset="TERM_2P" device="" value="12V_IN"/>
        <part name="F1" library="maglev_rig" deviceset="FUSE_RAD" device="" value="2.5A_PTC"/>
        <part name="C1" library="maglev_rig" deviceset="CAP_POL" device="" value="470uF/25V"/>
        <part name="C2" library="maglev_rig" deviceset="CAP_RAD" device="" value="100nF"/>
        <part name="J2" library="maglev_rig" deviceset="TERM_2P" device="" value="COIL"/>
        <part name="D1" library="maglev_rig" deviceset="DIODE" device="" value="1N5401"/>
        <part name="Q1" library="maglev_rig" deviceset="NMOS_TO220" device="" value="IRLZ44N"/>
        <part name="R1" library="maglev_rig" deviceset="RES_AXIAL" device="" value="100R"/>
        <part name="R2" library="maglev_rig" deviceset="RES_AXIAL" device="" value="10k"/>
        <part name="TP3" library="maglev_rig" deviceset="TEST_PT" device="" value="TP_DRAIN"/>
        <part name="R5" library="maglev_rig" deviceset="RES_AXIAL" device="" value="0R_STAR"/>
        <part name="U2" library="maglev_rig" deviceset="BUCK_MOD" device="" value="12V_TO_5V"/>
        <part name="C3" library="maglev_rig" deviceset="CAP_POL" device="6MM" value="100uF/16V"/>
        <part name="C4" library="maglev_rig" deviceset="CAP_RAD" device="" value="100nF"/>
        <part name="U1" library="maglev_rig" deviceset="ESP32S3_KIT" device="" value="ESP32-S3-N16R8"/>
        <part name="C5" library="maglev_rig" deviceset="CAP_RAD" device="" value="10uF"/>
        <part name="C6" library="maglev_rig" deviceset="CAP_RAD" device="" value="100nF"/>
        <part name="R3" library="maglev_rig" deviceset="RES_AXIAL" device="" value="1k"/>
        <part name="C8" library="maglev_rig" deviceset="CAP_RAD" device="" value="100nF_C0G"/>
        <part name="C7" library="maglev_rig" deviceset="CAP_RAD" device="" value="100nF"/>
        <part name="J3" library="maglev_rig" deviceset="HDR_3P" device="" value="SS49E_HALL"/>
        <part name="R4" library="maglev_rig" deviceset="RES_AXIAL" device="" value="330R"/>
        <part name="LED1" library="maglev_rig" deviceset="LED_5MM" device="" value="STATUS"/>
        <part name="SW1" library="maglev_rig" deviceset="TACT_SW" device="" value="CAL_BTN"/>
        <part name="TP1" library="maglev_rig" deviceset="TEST_PT" device="" value="TP_HALL"/>
        <part name="TP2" library="maglev_rig" deviceset="TEST_PT" device="" value="TP_PWM"/>
      </parts>
      <sheets>
        <sheet>
          <plain>
            <text x="10.16" y="106.68" size="2.54" layer="97">1-Axis MagLev Controller — 100% Through-Hole 2-Layer (100 x 60 mm)</text>
          </plain>
          <instances>
            <instance part="J1" gate="G$1" x="10.16" y="88.90"/>
            <instance part="F1" gate="G$1" x="27.94" y="93.98"/>
            <instance part="C1" gate="G$1" x="43.18" y="86.36"/>
            <instance part="C2" gate="G$1" x="55.88" y="86.36"/>
            <instance part="J2" gate="G$1" x="73.66" y="91.44"/>
            <instance part="D1" gate="G$1" x="88.90" y="91.44"/>
            <instance part="Q1" gate="G$1" x="88.90" y="68.58"/>
            <instance part="R1" gate="G$1" x="71.12" y="68.58"/>
            <instance part="R2" gate="G$1" x="58.42" y="60.96"/>
            <instance part="TP3" gate="G$1" x="101.60" y="81.28"/>
            <instance part="R5" gate="G$1" x="43.18" y="22.86"/>
            <instance part="U2" gate="G$1" x="43.18" y="45.72"/>
            <instance part="C3" gate="G$1" x="63.50" y="45.72"/>
            <instance part="C4" gate="G$1" x="76.20" y="45.72"/>
            <instance part="U1" gate="G$1" x="127.00" y="58.42"/>
            <instance part="C5" gate="G$1" x="104.14" y="27.94"/>
            <instance part="C6" gate="G$1" x="116.84" y="27.94"/>
            <instance part="R3" gate="G$1" x="162.56" y="55.88"/>
            <instance part="C8" gate="G$1" x="177.80" y="55.88"/>
            <instance part="C7" gate="G$1" x="177.80" y="73.66"/>
            <instance part="J3" gate="G$1" x="162.56" y="73.66"/>
            <instance part="R4" gate="G$1" x="162.56" y="38.10"/>
            <instance part="LED1" gate="G$1" x="177.80" y="38.10"/>
            <instance part="SW1" gate="G$1" x="162.56" y="22.86"/>
            <instance part="TP1" gate="G$1" x="187.96" y="55.88"/>
            <instance part="TP2" gate="G$1" x="71.12" y="78.74"/>
          </instances>
          <nets>
            <net name="+12V_RAW" class="1">
              <segment>
                <pinref part="J1" gate="G$1" pin="1"/>
                <wire x1="5.080" y1="88.900" x2="2.540" y2="88.900" width="0.152" layer="91"/>
                <label x="2.54" y="88.90" size="1.27" layer="95" xref="yes"/>
              </segment>
              <segment>
                <pinref part="F1" gate="G$1" pin="1"/>
                <wire x1="22.860" y1="93.980" x2="20.320" y2="93.980" width="0.152" layer="91"/>
                <label x="20.32" y="93.98" size="1.27" layer="95" xref="yes"/>
              </segment>
            </net>
            <net name="+12V" class="1">
              <segment>
                <pinref part="F1" gate="G$1" pin="2"/>
                <wire x1="33.020" y1="93.980" x2="35.560" y2="93.980" width="0.152" layer="91"/>
                <label x="35.56" y="93.98" size="1.27" layer="95" xref="yes"/>
              </segment>
              <segment>
                <pinref part="C1" gate="G$1" pin="+"/>
                <wire x1="38.100" y1="86.360" x2="35.560" y2="86.360" width="0.152" layer="91"/>
                <label x="35.56" y="86.36" size="1.27" layer="95" xref="yes"/>
              </segment>
              <segment>
                <pinref part="C2" gate="G$1" pin="1"/>
                <wire x1="50.800" y1="86.360" x2="48.260" y2="86.360" width="0.152" layer="91"/>
                <label x="48.26" y="86.36" size="1.27" layer="95" xref="yes"/>
              </segment>
              <segment>
                <pinref part="J2" gate="G$1" pin="1"/>
                <wire x1="68.580" y1="91.440" x2="66.040" y2="91.440" width="0.152" layer="91"/>
                <label x="66.04" y="91.44" size="1.27" layer="95" xref="yes"/>
              </segment>
              <segment>
                <pinref part="D1" gate="G$1" pin="K"/>
                <wire x1="93.980" y1="91.440" x2="96.520" y2="91.440" width="0.152" layer="91"/>
                <label x="96.52" y="91.44" size="1.27" layer="95" xref="yes"/>
              </segment>
              <segment>
                <pinref part="U2" gate="G$1" pin="IN+"/>
                <wire x1="35.560" y1="48.260" x2="33.020" y2="48.260" width="0.152" layer="91"/>
                <label x="33.02" y="48.26" size="1.27" layer="95" xref="yes"/>
              </segment>
            </net>
            <net name="PGND" class="1">
              <segment>
                <pinref part="J1" gate="G$1" pin="2"/>
                <wire x1="15.240" y1="88.900" x2="17.780" y2="88.900" width="0.152" layer="91"/>
                <label x="17.78" y="88.90" size="1.27" layer="95" xref="yes"/>
              </segment>
              <segment>
                <pinref part="C1" gate="G$1" pin="-"/>
                <wire x1="48.260" y1="86.360" x2="50.800" y2="86.360" width="0.152" layer="91"/>
                <label x="50.80" y="86.36" size="1.27" layer="95" xref="yes"/>
              </segment>
              <segment>
                <pinref part="C2" gate="G$1" pin="2"/>
                <wire x1="60.960" y1="86.360" x2="63.500" y2="86.360" width="0.152" layer="91"/>
                <label x="63.50" y="86.36" size="1.27" layer="95" xref="yes"/>
              </segment>
              <segment>
                <pinref part="Q1" gate="G$1" pin="S"/>
                <wire x1="88.900" y1="62.230" x2="88.900" y2="59.690" width="0.152" layer="91"/>
                <label x="88.90" y="59.69" size="1.27" layer="95" xref="yes"/>
              </segment>
              <segment>
                <pinref part="R2" gate="G$1" pin="2"/>
                <wire x1="63.500" y1="60.960" x2="66.040" y2="60.960" width="0.152" layer="91"/>
                <label x="66.04" y="60.96" size="1.27" layer="95" xref="yes"/>
              </segment>
              <segment>
                <pinref part="U2" gate="G$1" pin="IN-"/>
                <wire x1="35.560" y1="43.180" x2="33.020" y2="43.180" width="0.152" layer="91"/>
                <label x="33.02" y="43.18" size="1.27" layer="95" xref="yes"/>
              </segment>
              <segment>
                <pinref part="R5" gate="G$1" pin="1"/>
                <wire x1="38.100" y1="22.860" x2="35.560" y2="22.860" width="0.152" layer="91"/>
                <label x="35.56" y="22.86" size="1.27" layer="95" xref="yes"/>
              </segment>
            </net>
            <net name="COIL_DRAIN" class="1">
              <segment>
                <pinref part="J2" gate="G$1" pin="2"/>
                <wire x1="78.740" y1="91.440" x2="81.280" y2="91.440" width="0.152" layer="91"/>
                <label x="81.28" y="91.44" size="1.27" layer="95" xref="yes"/>
              </segment>
              <segment>
                <pinref part="D1" gate="G$1" pin="A"/>
                <wire x1="83.820" y1="91.440" x2="81.280" y2="91.440" width="0.152" layer="91"/>
                <label x="81.28" y="91.44" size="1.27" layer="95" xref="yes"/>
              </segment>
              <segment>
                <pinref part="Q1" gate="G$1" pin="D"/>
                <wire x1="88.900" y1="74.930" x2="88.900" y2="77.470" width="0.152" layer="91"/>
                <label x="88.90" y="77.47" size="1.27" layer="95" xref="yes"/>
              </segment>
              <segment>
                <pinref part="TP3" gate="G$1" pin="1"/>
                <wire x1="97.790" y1="81.280" x2="95.250" y2="81.280" width="0.152" layer="91"/>
                <label x="95.25" y="81.28" size="1.27" layer="95" xref="yes"/>
              </segment>
            </net>
            <net name="PWM_COIL" class="0">
              <segment>
                <pinref part="U1" gate="G$1" pin="GPIO5"/>
                <wire x1="137.160" y1="60.960" x2="139.700" y2="60.960" width="0.152" layer="91"/>
                <label x="139.70" y="60.96" size="1.27" layer="95" xref="yes"/>
              </segment>
              <segment>
                <pinref part="R1" gate="G$1" pin="1"/>
                <wire x1="66.040" y1="68.580" x2="63.500" y2="68.580" width="0.152" layer="91"/>
                <label x="63.50" y="68.58" size="1.27" layer="95" xref="yes"/>
              </segment>
              <segment>
                <pinref part="R2" gate="G$1" pin="1"/>
                <wire x1="53.340" y1="60.960" x2="50.800" y2="60.960" width="0.152" layer="91"/>
                <label x="50.80" y="60.96" size="1.27" layer="95" xref="yes"/>
              </segment>
              <segment>
                <pinref part="TP2" gate="G$1" pin="1"/>
                <wire x1="67.310" y1="78.740" x2="64.770" y2="78.740" width="0.152" layer="91"/>
                <label x="64.77" y="78.74" size="1.27" layer="95" xref="yes"/>
              </segment>
            </net>
            <net name="MOSFET_G" class="0">
              <segment>
                <pinref part="R1" gate="G$1" pin="2"/>
                <wire x1="76.200" y1="68.580" x2="78.740" y2="68.580" width="0.152" layer="91"/>
                <label x="78.74" y="68.58" size="1.27" layer="95" xref="yes"/>
              </segment>
              <segment>
                <pinref part="Q1" gate="G$1" pin="G"/>
                <wire x1="83.820" y1="68.580" x2="81.280" y2="68.580" width="0.152" layer="91"/>
                <label x="81.28" y="68.58" size="1.27" layer="95" xref="yes"/>
              </segment>
            </net>
            <net name="+5V" class="2">
              <segment>
                <pinref part="U2" gate="G$1" pin="OUT+"/>
                <wire x1="50.800" y1="48.260" x2="53.340" y2="48.260" width="0.152" layer="91"/>
                <label x="53.34" y="48.26" size="1.27" layer="95" xref="yes"/>
              </segment>
              <segment>
                <pinref part="C3" gate="G$1" pin="+"/>
                <wire x1="58.420" y1="45.720" x2="55.880" y2="45.720" width="0.152" layer="91"/>
                <label x="55.88" y="45.72" size="1.27" layer="95" xref="yes"/>
              </segment>
              <segment>
                <pinref part="C4" gate="G$1" pin="1"/>
                <wire x1="71.120" y1="45.720" x2="68.580" y2="45.720" width="0.152" layer="91"/>
                <label x="68.58" y="45.72" size="1.27" layer="95" xref="yes"/>
              </segment>
              <segment>
                <pinref part="U1" gate="G$1" pin="5V"/>
                <wire x1="116.840" y1="66.040" x2="114.300" y2="66.040" width="0.152" layer="91"/>
                <label x="114.30" y="66.04" size="1.27" layer="95" xref="yes"/>
              </segment>
            </net>
            <net name="+3V3" class="2">
              <segment>
                <pinref part="U1" gate="G$1" pin="3V3"/>
                <wire x1="116.840" y1="60.960" x2="114.300" y2="60.960" width="0.152" layer="91"/>
                <label x="114.30" y="60.96" size="1.27" layer="95" xref="yes"/>
              </segment>
              <segment>
                <pinref part="C5" gate="G$1" pin="1"/>
                <wire x1="99.060" y1="27.940" x2="96.520" y2="27.940" width="0.152" layer="91"/>
                <label x="96.52" y="27.94" size="1.27" layer="95" xref="yes"/>
              </segment>
              <segment>
                <pinref part="C6" gate="G$1" pin="1"/>
                <wire x1="111.760" y1="27.940" x2="109.220" y2="27.940" width="0.152" layer="91"/>
                <label x="109.22" y="27.94" size="1.27" layer="95" xref="yes"/>
              </segment>
              <segment>
                <pinref part="J3" gate="G$1" pin="1"/>
                <wire x1="157.480" y1="76.200" x2="154.940" y2="76.200" width="0.152" layer="91"/>
                <label x="154.94" y="76.20" size="1.27" layer="95" xref="yes"/>
              </segment>
              <segment>
                <pinref part="C7" gate="G$1" pin="1"/>
                <wire x1="172.720" y1="73.660" x2="170.180" y2="73.660" width="0.152" layer="91"/>
                <label x="170.18" y="73.66" size="1.27" layer="95" xref="yes"/>
              </segment>
            </net>
            <net name="AGND" class="2">
              <segment>
                <pinref part="R5" gate="G$1" pin="2"/>
                <wire x1="48.260" y1="22.860" x2="50.800" y2="22.860" width="0.152" layer="91"/>
                <label x="50.80" y="22.86" size="1.27" layer="95" xref="yes"/>
              </segment>
              <segment>
                <pinref part="U2" gate="G$1" pin="OUT-"/>
                <wire x1="50.800" y1="43.180" x2="53.340" y2="43.180" width="0.152" layer="91"/>
                <label x="53.34" y="43.18" size="1.27" layer="95" xref="yes"/>
              </segment>
              <segment>
                <pinref part="C3" gate="G$1" pin="-"/>
                <wire x1="68.580" y1="45.720" x2="71.120" y2="45.720" width="0.152" layer="91"/>
                <label x="71.12" y="45.72" size="1.27" layer="95" xref="yes"/>
              </segment>
              <segment>
                <pinref part="C4" gate="G$1" pin="2"/>
                <wire x1="81.280" y1="45.720" x2="83.820" y2="45.720" width="0.152" layer="91"/>
                <label x="83.82" y="45.72" size="1.27" layer="95" xref="yes"/>
              </segment>
              <segment>
                <pinref part="U1" gate="G$1" pin="GND"/>
                <wire x1="116.840" y1="53.340" x2="114.300" y2="53.340" width="0.152" layer="91"/>
                <label x="114.30" y="53.34" size="1.27" layer="95" xref="yes"/>
              </segment>
              <segment>
                <pinref part="C5" gate="G$1" pin="2"/>
                <wire x1="109.220" y1="27.940" x2="111.760" y2="27.940" width="0.152" layer="91"/>
                <label x="111.76" y="27.94" size="1.27" layer="95" xref="yes"/>
              </segment>
              <segment>
                <pinref part="C6" gate="G$1" pin="2"/>
                <wire x1="121.920" y1="27.940" x2="124.460" y2="27.940" width="0.152" layer="91"/>
                <label x="124.46" y="27.94" size="1.27" layer="95" xref="yes"/>
              </segment>
              <segment>
                <pinref part="J3" gate="G$1" pin="2"/>
                <wire x1="157.480" y1="73.660" x2="154.940" y2="73.660" width="0.152" layer="91"/>
                <label x="154.94" y="73.66" size="1.27" layer="95" xref="yes"/>
              </segment>
              <segment>
                <pinref part="C7" gate="G$1" pin="2"/>
                <wire x1="182.880" y1="73.660" x2="185.420" y2="73.660" width="0.152" layer="91"/>
                <label x="185.42" y="73.66" size="1.27" layer="95" xref="yes"/>
              </segment>
              <segment>
                <pinref part="C8" gate="G$1" pin="2"/>
                <wire x1="182.880" y1="55.880" x2="185.420" y2="55.880" width="0.152" layer="91"/>
                <label x="185.42" y="55.88" size="1.27" layer="95" xref="yes"/>
              </segment>
              <segment>
                <pinref part="LED1" gate="G$1" pin="K"/>
                <wire x1="182.880" y1="38.100" x2="185.420" y2="38.100" width="0.152" layer="91"/>
                <label x="185.42" y="38.10" size="1.27" layer="95" xref="yes"/>
              </segment>
              <segment>
                <pinref part="SW1" gate="G$1" pin="2"/>
                <wire x1="167.640" y1="22.860" x2="170.180" y2="22.860" width="0.152" layer="91"/>
                <label x="170.18" y="22.86" size="1.27" layer="95" xref="yes"/>
              </segment>
            </net>
            <net name="HALL_RAW" class="0">
              <segment>
                <pinref part="J3" gate="G$1" pin="3"/>
                <wire x1="157.480" y1="71.120" x2="154.940" y2="71.120" width="0.152" layer="91"/>
                <label x="154.94" y="71.12" size="1.27" layer="95" xref="yes"/>
              </segment>
              <segment>
                <pinref part="R3" gate="G$1" pin="1"/>
                <wire x1="157.480" y1="55.880" x2="154.940" y2="55.880" width="0.152" layer="91"/>
                <label x="154.94" y="55.88" size="1.27" layer="95" xref="yes"/>
              </segment>
            </net>
            <net name="HALL_FILT" class="0">
              <segment>
                <pinref part="R3" gate="G$1" pin="2"/>
                <wire x1="167.640" y1="55.880" x2="170.180" y2="55.880" width="0.152" layer="91"/>
                <label x="170.18" y="55.88" size="1.27" layer="95" xref="yes"/>
              </segment>
              <segment>
                <pinref part="C8" gate="G$1" pin="1"/>
                <wire x1="172.720" y1="55.880" x2="170.180" y2="55.880" width="0.152" layer="91"/>
                <label x="170.18" y="55.88" size="1.27" layer="95" xref="yes"/>
              </segment>
              <segment>
                <pinref part="U1" gate="G$1" pin="GPIO4"/>
                <wire x1="137.160" y1="66.040" x2="139.700" y2="66.040" width="0.152" layer="91"/>
                <label x="139.70" y="66.04" size="1.27" layer="95" xref="yes"/>
              </segment>
              <segment>
                <pinref part="TP1" gate="G$1" pin="1"/>
                <wire x1="184.150" y1="55.880" x2="181.610" y2="55.880" width="0.152" layer="91"/>
                <label x="181.61" y="55.88" size="1.27" layer="95" xref="yes"/>
              </segment>
            </net>
            <net name="LED_GPIO" class="0">
              <segment>
                <pinref part="U1" gate="G$1" pin="GPIO6"/>
                <wire x1="137.160" y1="55.880" x2="139.700" y2="55.880" width="0.152" layer="91"/>
                <label x="139.70" y="55.88" size="1.27" layer="95" xref="yes"/>
              </segment>
              <segment>
                <pinref part="R4" gate="G$1" pin="1"/>
                <wire x1="157.480" y1="38.100" x2="154.940" y2="38.100" width="0.152" layer="91"/>
                <label x="154.94" y="38.10" size="1.27" layer="95" xref="yes"/>
              </segment>
            </net>
            <net name="LED_A" class="0">
              <segment>
                <pinref part="R4" gate="G$1" pin="2"/>
                <wire x1="167.640" y1="38.100" x2="170.180" y2="38.100" width="0.152" layer="91"/>
                <label x="170.18" y="38.10" size="1.27" layer="95" xref="yes"/>
              </segment>
              <segment>
                <pinref part="LED1" gate="G$1" pin="A"/>
                <wire x1="172.720" y1="38.100" x2="170.180" y2="38.100" width="0.152" layer="91"/>
                <label x="170.18" y="38.10" size="1.27" layer="95" xref="yes"/>
              </segment>
            </net>
            <net name="BTN_CAL" class="0">
              <segment>
                <pinref part="U1" gate="G$1" pin="GPIO7"/>
                <wire x1="137.160" y1="50.800" x2="139.700" y2="50.800" width="0.152" layer="91"/>
                <label x="139.70" y="50.80" size="1.27" layer="95" xref="yes"/>
              </segment>
              <segment>
                <pinref part="SW1" gate="G$1" pin="1"/>
                <wire x1="157.480" y1="22.860" x2="154.940" y2="22.860" width="0.152" layer="91"/>
                <label x="154.94" y="22.86" size="1.27" layer="95" xref="yes"/>
              </segment>
            </net>
          </nets>
        </sheet>
      </sheets>
    </schematic>
  </drawing>
</eagle>
