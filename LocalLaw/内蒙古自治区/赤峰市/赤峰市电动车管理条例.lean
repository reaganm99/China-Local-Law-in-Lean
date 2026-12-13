import Std

/- 《赤峰市电动车管理条例》
赤峰市人民代表大会常务委员会 · 索引公布日 2023-06-09，施行日 2023-08-01
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018923b498f4324a
-/

namespace LocalLaw.«内蒙古自治区».«赤峰市».«赤峰市电动车管理条例»

/- 原文
第三条　本条例所称电动车包括电动自行车、电动摩托车和低速电动车。
电动自行车是指以车载蓄电池作为辅助能源，具有脚踏骑行能力，能实现电助动、电驱动功能的两轮自行车。
电动摩托车是指以车载蓄电池作为驱动装置的摩托车，包括轻便摩托车和普通摩托车。
低速电动车是指行驶速度低、续驶里程短，用于载客或者载货的三轮、四轮电动机动车（包括老年代步车等）。
-/

/- 低速电动车定义。低速、短续驶里程、三轮或四轮电动机动车及载客或载货用途构成适用条件 -/
def Article3LowSpeedEV
    (wheels : Nat) (electricMotorVehicle lowSpeed shortRange passengers cargo : Bool) : Prop :=
  (wheels = 3 ∨ wheels = 4) ∧ electricMotorVehicle = true ∧
    lowSpeed = true ∧ shortRange = true ∧ (passengers = true ∨ cargo = true)

theorem fourWheelCargoVehicleQualifies :
    Article3LowSpeedEV 4 true true true false true := by
  unfold Article3LowSpeedEV
  decide

example : Article3LowSpeedEV 3 true true true true false := by
  unfold Article3LowSpeedEV
  decide

example : ¬ Article3LowSpeedEV 2 true true true false true := by
  unfold Article3LowSpeedEV
  decide

/- 原文
第二十八条　违反本条例第十三条规定，驾驶逾期未登记的电动车上道路行驶的，由市、旗县区人民政府公安机关交通管理部门责令登记，处警告或者50元罚款；驾驶临时通行号牌有效期满的电动车或者驾驶本条例施行之后不予登记的电动车上道路行驶的，由市、旗县区人民政府公安机关交通管理部门处200元罚款。
-/

/- 驾驶两类特定电动车上道路行驶的二百元罚款。道路行驶条件与临时通行号牌届满或条例施行后不予登记两种情形之一必须同时成立 -/
def Article28TwoHundredYuanFine (onRoad temporaryPlateExpired refusedAfterEffective : Bool) :
    Option Nat :=
  if onRoad && (temporaryPlateExpired || refusedAfterEffective) then some 200 else none

theorem refusedRegistrationOnRoadFine (expired : Bool) :
    Article28TwoHundredYuanFine true expired true = some 200 := by
  cases expired <;> rfl

example : Article28TwoHundredYuanFine true true false = some 200 := rfl

example : Article28TwoHundredYuanFine false true true = none := rfl

example : Article28TwoHundredYuanFine true false false = none := rfl

end LocalLaw.«内蒙古自治区».«赤峰市».«赤峰市电动车管理条例»
