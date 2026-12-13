import Std

/- 《内蒙古自治区大气污染防治条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2026-07-29，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056af25df73ae
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区大气污染防治条例»

/- 原文
第十四条　加大区域产业布局调整，加快企业技术升级改造，推进工业污染源达标排放，大力发展循环经济。
推进城市建成区企业退出城区、进入工业园区。盟行政公署、设区的市人民政府应当制定计划，对位于城市建成区范围内的钢铁、石油、化工、有色金属、冶金、水泥、制药等高耗能、高排放企业限期完成搬迁或者改造。
-/

/- 城市建成区高耗能高排放企业的限期计划。盟行政公署或设区的市人民政府制定计划，覆盖建成区范围内高耗能、高排放企业，要求限期完成搬迁或改造 -/
def subjectToDeadline (inBuiltUpArea highEnergyUse highEmissions : Bool) : Bool :=
  inBuiltUpArea && highEnergyUse && highEmissions

def meetsApplicableDeadline (inBuiltUpArea highEnergyUse highEmissions inTime relocated converted : Bool) : Bool :=
  !subjectToDeadline inBuiltUpArea highEnergyUse highEmissions || (inTime && (relocated || converted))

theorem conversion_meets_plan (relocated : Bool) :
    meetsApplicableDeadline true true true true relocated true = true := by
  cases relocated <;> decide

example : meetsApplicableDeadline true true true false true false = false := by decide
example : meetsApplicableDeadline true true true true true false = true := by decide

/- 原文
第二十三条　露天煤矿应当硬化运输道路，采掘作业应当采取雾炮洒水等防尘措施，对坑上、坑下传送皮带应当加设防尘罩，采取封闭措施破碎煤炭。
-/

/- 露天煤矿防尘要求。运输道路硬化、采掘防尘、坑上及坑下传送皮带加防尘罩、封闭破碎分别适用 -/
def openPitDustMeasures (roadsHardened extractionSuppression upperCover lowerCover enclosedCrushing : Bool) : Bool :=
  roadsHardened && extractionSuppression && upperCover && lowerCover && enclosedCrushing

theorem both_belt_covers_required (crushing : Bool) :
    openPitDustMeasures true true true false crushing = false := by
  cases crushing <;> decide

example : openPitDustMeasures true true true true true = true := by decide
example : openPitDustMeasures true true false true true = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区大气污染防治条例»
