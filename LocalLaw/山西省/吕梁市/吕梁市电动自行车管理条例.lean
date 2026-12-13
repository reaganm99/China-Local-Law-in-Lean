import Std

/- 《吕梁市电动自行车管理条例》
吕梁市人民代表大会常务委员会 · 索引公布日 2020-12-01，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb3d1ae0129d
-/

namespace LocalLaw.«山西省».«吕梁市».«吕梁市电动自行车管理条例»

/- 原文
第三条　本条例所称电动自行车，是指以车载蓄电池作为辅助能源，具有脚踏骑行能力，能实现电助动、电驱动功能的两轮自行车。
以车载蓄电池作为能源驱动的滑板车、独轮车、平衡车等器械不属于电动自行车，不得在道路上行驶。
-/

/- 电动自行车定义第一款。合取刻画车辆形态、辅助能源、脚踏能力及两种电动模式 -/
def electricBicycle (twoWheels batteryAssist pedals pedalAssist electricDrive : Bool) : Bool :=
  twoWheels && batteryAssist && pedals && pedalAssist && electricDrive

theorem noPedalsExcludesBicycle (twoWheels batteryAssist pedalAssist electricDrive : Bool) :
    electricBicycle twoWheels batteryAssist false pedalAssist electricDrive = false := by
  simp [electricBicycle]

example : electricBicycle true true true true true = true := by decide
example : electricBicycle true true true false true = false := by decide

/- 原文
第二十一条　有下列情形之一的，电动自行车所有人应当向公安机关交通管理部门申请注销登记：
灭失或者遗失的；
因质量问题退车的；
由于损坏不再使用的；
其他需要注销的情形。
-/

/- 所有人申请注销登记。对灭失、遗失、质量退车、损坏停用及其他需注销情形分别判断 -/
def cancellationRequired (destroyed lost qualityReturn damaged discontinued otherGround : Bool) : Bool :=
  destroyed || lost || qualityReturn || (damaged && discontinued) || otherGround

theorem damageAloneInsufficient (damaged : Bool) :
    cancellationRequired false false false damaged false false = false := by
  simp [cancellationRequired]

example : cancellationRequired false false false true true false = true := by decide
example : cancellationRequired false false false true false false = false := by decide

end LocalLaw.«山西省».«吕梁市».«吕梁市电动自行车管理条例»


/- 《吕梁市电动自行车管理条例》
吕梁市人民代表大会常务委员会 · 索引公布日 2020-12-01，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb3d1ae0129d
-/

namespace LocalLaw.«山西省».«吕梁市».«吕梁市电动自行车管理条例».Extra33

/- 原文
第三十三条　电动自行车停放、充电时，不得有下列行为：
在建筑内的首层门厅、共用走道、楼梯间、疏散通道、安全出口等公共区域停放或者充电；
在人员密集场所内为电动自行车充电；
圈占、遮挡消火栓或者占用防火间距；
违反安全用电要求乱拉电线和插座充电；
使用老化、破损的蓄电池、充电器、插座；
（六）其他违反消防安全规定的行为。
-/

/- 公共区域停放充电及人员密集场所充电禁令。条列建筑公共区域不得停车或充电，人员密集场所禁止充电 -/
def electricBicycleCommonAreaRestrictions (electricBicycle listedIndoorCommonArea parking charging crowdedVenue : Bool) : Bool :=
  electricBicycle && ((listedIndoorCommonArea && (parking || charging)) || (crowdedVenue && charging))

theorem electricBicycleCommonAreaRestrictionsBoundary :
    electricBicycleCommonAreaRestrictions true true true true true = true ∧ electricBicycleCommonAreaRestrictions false true true true true = false := by decide

example : electricBicycleCommonAreaRestrictions true true true true true = true := by decide
example : electricBicycleCommonAreaRestrictions false true true true true = false := by decide

end LocalLaw.«山西省».«吕梁市».«吕梁市电动自行车管理条例».Extra33
