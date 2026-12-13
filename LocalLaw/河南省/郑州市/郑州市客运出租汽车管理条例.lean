import Std

/- 《郑州市客运出租汽车管理条例》
郑州市人民代表大会常务委员会 · 索引公布日 2024-10-16，施行日 2024-10-16
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193094e14ee1fe7
-/

namespace LocalLaw.«河南省».«郑州市».«郑州市客运出租汽车管理条例»

/- 原文
第二十八条　客运出租汽车驾驶员在营运中遇有里程计价器、标志灯发生故障、车牌号码污损或不全等情形时，应停止营运，及时修复。
-/

/- 营运中设备和号牌异常的停运。出租汽车计价器标志灯故障或牌号污损不全时停运并及时修复 -/
def taxiOperationsSuspendedForDefect (taxiInService meterFault lampFault plateDamagedOrIncomplete : Bool) : Bool :=
  taxiInService && (meterFault || lampFault || plateDamagedOrIncomplete)

theorem taxiOperationsSuspendedForDefectBoundary :
    taxiOperationsSuspendedForDefect true true true true = true ∧ taxiOperationsSuspendedForDefect false true true true = false := by decide

example : taxiOperationsSuspendedForDefect true true true true = true := by decide
example : taxiOperationsSuspendedForDefect false true true true = false := by decide

/- 原文
第三十六条　客运出租汽车在载客途中，经过依法收费的桥涵、路段所支付的车辆通行费，由乘客负担。
-/

/- 载客途中法定通行费由乘客负担。出租汽车载客经过依法收费桥涵路段实际支付的通行费由乘客承担 -/
def taxiPassengerLawfulTollLiability (hiredTaxiCarryingPassenger legallyTolledSection vehicleTollPaid : Bool) : Bool :=
  hiredTaxiCarryingPassenger && legallyTolledSection && vehicleTollPaid

theorem taxiPassengerLawfulTollLiabilityBoundary :
    taxiPassengerLawfulTollLiability true true true = true ∧ taxiPassengerLawfulTollLiability true true false = false := by decide

example : taxiPassengerLawfulTollLiability true true true = true := by decide
example : taxiPassengerLawfulTollLiability true true false = false := by decide

end LocalLaw.«河南省».«郑州市».«郑州市客运出租汽车管理条例»
