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

/** Temperature (divisor 2) in one signed byte */
@unit("°C")
@divisor(2)
scalar temp2_sch extends SCH;

/** Temperature (divisor 2) in the low byte, the high byte is not used */
model temp2_1b {
  sch: temp2_sch;
  @maxLength(1) ign: IGN;
}

/** ParameterTemp2 with one byte values */
model parameter_temp2_1b {
  command: command;
  max: temp2_1b;
  min: temp2_1b;
}

/** One byte value in the low byte, the high byte is not used */
model b1<T> {
  value: T;
  @maxLength(1) ign: IGN;
}

/** Parameter with one byte limits (the high byte of min holds the step) */
model parameter_b1<T> {
  command: command;
  max: b1<T>;
  min: b1<T>;
}

/** Temperature in one signed byte */
@unit("°C")
scalar temp1_sch extends SCH;

/** Temperature difference (divisor 10) in one signed byte */
@unit("K")
@divisor(10)
scalar temp10K_sch extends SCH;

/** Temperature (divisor 2) in one unsigned byte */
@unit("°C")
@divisor(2)
scalar temp2_uch extends UCH;

/** Temperature difference (divisor 2) in one unsigned byte */
@unit("K")
@divisor(2)
scalar temp2K_uch extends UCH;

/** Temperature difference (divisor 10) in one unsigned byte */
@unit("K")
@divisor(10)
scalar temp10K_uch extends UCH;

/** Minutes (divisor 10) in one unsigned byte */
@unit("min")
@divisor(10)
scalar mins10_uch extends UCH;

/** Hours (divisor 2) in one unsigned byte */
@unit("h")
@divisor(2)
scalar hours2_uch extends UCH;

/** Hours (divisor 10) in one unsigned byte */
@unit("h")
@divisor(10)
scalar hours10_uch extends UCH;

/** Flow rate (divisor 10) in one unsigned byte */
@unit("l/min")
@divisor(10)
scalar flow10_uch extends UCH;

/** Gradient (divisor 10) in one unsigned byte */
@unit("K/min")
@divisor(10)
scalar gradient10_uch extends UCH;

/** Days (divisor 10) in one unsigned byte */
@unit("d")
@divisor(10)
scalar days10_uch extends UCH;

/** Minutes (divisor 2) in one unsigned byte */
@unit("min")
@divisor(2)
scalar mins2_uch extends UCH;

/** Minutes (divisor 2) in the low byte, the high byte is not used */
model mins2_1b {
  uch: mins2_uch;
  @maxLength(1) ign: IGN;
}

/** ParameterMins2 with one byte values */
model parameter_mins2_1b {
  command: command;
  max: mins2_1b;
  min: mins2_1b;
}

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

/** Minutes of an operating hours counter (one HCD byte, 0 - 59) */
@unit("min")
scalar hcd_minutes extends UCH;

/** Operating hours */
@unit("h")
scalar hcd_hours extends HCD3;

/** Operating hours counter: hours and minutes */
model hours_minutes {
  /** Minutes */
  minutes: hcd_minutes;

  /** Operating hours */
  hours: hcd_hours;
}

enum Values_type {
  none: 0x00,
  signed: 0x01,
  on_off: 0x02,
  number: 0x04,
  selection: 0x09,
  temperature: 0x0d,
  decimal_2: 0x0e,
  counter: 0x1d,
  time_program: 0x1e,
  duration: 0x40,
  temperature_threshold: 0x4d,
  setpoint: 0x80,
  temperature_setpoint: 0x8d,
  range: 0xc0,
  range_signed: 0xc1,
}

enum Values_unit {
  none: 0x00,
  °C: 0x02,
  K: 0x04,
  V: 0x06,
  `%`: 0x08,
  h: 0x0a,
  min: 0x0c,
  kW: 0x10,
  kWh: 0x12,
  `K/min`: 0x1c,
  code: 0x22,
  d: 0x26,
  date: 0x28,
  `hh:mm`: 0x2a,
  `l/min`: 0x34,
  `K/d`: 0x38,
  MWh: 0x3c,
  per_pulse: 0x44,
}
