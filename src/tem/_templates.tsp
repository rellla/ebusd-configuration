import "@ebusd/ebus-typespec";
import "../_templates.tsp";
using Ebus;
using Ebus.Num;
using Ebus.Dtm;
using Ebus.Str;
using Ebus.Contrib;

namespace Tem;
alias MF = 0x10; // Ebus.Id.Values_manufacturers.TEM
// Bartl TEM

/** Data type */
@values(Values_type)
scalar type extends UCH;

/** Unit */
@values(Values_unit)
scalar unit extends UCH;

/** Maximum */
scalar maxs extends SIN;

/** Minimum */
scalar mins extends SIN;

/** Maximum (divisor 10) */
@divisor(10)
scalar maxs_10 extends SIN;

/** Minimum (divisor 10) */
@divisor(10)
scalar mins_10 extends SIN;

/** Weekday */
scalar wd extends BDY;

/** Range */
scalar range extends SCH;

/** Command */
model command {
  tem_p: TEM_P;
  type: type;
  unit: unit;
}

/** Temperature */
@unit("°C")
scalar temp1 extends SIN;

/** Temperature */
model temp1_1b {
  sch: SCH;
  @maxLength(1) ign: IGN;
}

/** Temperature (divisor 10) */
@unit("°C")
@divisor(10)
scalar temp10 extends SIN;

/** Temperature difference (divisor 10) */
@unit("K")
@divisor(10)
scalar temp10K extends SIN;

/** Temperature (divisor 2) */
@unit("°C")
@divisor(2)
scalar temp2 extends SIN;

/** Maximum */
scalar max_temp1 extends temp1;

/** Minimum */
scalar min_temp1 extends temp1;

/** Maximum */
model max_temp1_1b {
  sch: SCH;
  @maxLength(1) ign: IGN;
}

/** Minimum */
model min_temp1_1b {
  sch: SCH;
  @maxLength(1) ign: IGN;
}

/** Maximum */
scalar max_temp10 extends temp10;

/** Minimum */
scalar min_temp10 extends temp10;

/** Maximum */
scalar max_temp10K extends temp10K;

/** Minimum */
scalar min_temp10K extends temp10K;

/** Maximum */
scalar max_temp2 extends temp2;

/** Minimum */
scalar min_temp2 extends temp2;

/** Maximum */
scalar max_time extends MIN;

/** Minimum */
scalar min_time extends MIN;

/** Maximum */
model max_wd {
  wd: wd;
  @maxLength(1) ign: IGN;
}

/** Minimum */
model min_wd {
  wd: wd;
  @maxLength(1) ign: IGN;
}

/** Maximum */
model max_range {
  range: range;
  @maxLength(1) ign: IGN;
}

/** Minimum */
model min_range {
  range: range;
  @maxLength(1) ign: IGN;
}

/** Parameter */
model parameter1 {
  command: command;
  max: maxs;
  min: mins;
}

/** Parameter10 */
model parameter1_10 {
  command: command;
  max: maxs_10;
  min: mins_10;
}

/** Parameter */
model parameter2 {
  command: command;
  uch: UCH;
  uch_1: UCH;
}

/** ParameterTemp1 */
model parameter_temp1 {
  command: command;
  max: max_temp1;
  min: min_temp1;
}

/** ParameterTemp1 */
model parameter_temp1_1b {
  command: command;
  max: max_temp1_1b;
  min: min_temp1_1b;
}

/** ParameterTemp10 */
model parameter_temp10 {
  command: command;
  max: max_temp10;
  min: min_temp10;
}

/** ParameterTemp10K */
model parameter_temp10K {
  command: command;
  max: max_temp10K;
  min: min_temp10K;
}

/** ParameterTemp2 */
model parameter_temp2 {
  command: command;
  max: max_temp2;
  min: min_temp2;
}

/** ParameterTime */
model parameter_time {
  command: command;
  max: max_time;
  min: min_time;
}

/** ParameterWeekday */
model parameter_wd {
  command: command;
  max: max_wd;
  min: min_wd;
}

/** ParameterRange */
model parameter_range {
  command: command;
  max: max_range;
  max_1: min_range;
}

/** Status */
scalar status extends UIN;

/** Operating hours (divisor 100) */
@unit("h")
@divisor(100)
scalar hcd100 extends HCD;

enum Values_type {
  none: 0x00,
  on_off: 0x02,
  time: 0x04,
  selection: 0x09,
  temperature: 0x0d,
  counter: 0x1d,
  time_program: 0x1e,
  duration: 0x40,
  temperature_threshold: 0x4d,
  temperature_setpoint: 0x8d,
  range: 0xc0,
}

enum Values_unit {
  none: 0x00,
  _C: 0x02,
  K: 0x04,
  percent: 0x08,
  h: 0x0a,
  min: 0x0c,
  kW: 0x10,
  hh_mm: 0x2a,
}
