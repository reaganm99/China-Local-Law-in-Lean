import Std

/- 《舟山市城市绿化条例》
舟山市人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b751ee2364a
-/

namespace LocalLaw.«浙江省».«舟山市».«舟山市城市绿化条例»

/- 原文
第八条　城市绿化的规划建设指标应当达到以下标准：城市建成区的绿地率不低于35%，绿化覆盖率不低于40%，人均公共绿地面积不低于15平方米。
-/

/- 第八条城市建成区指标。绿地率、绿化覆盖率和人均公共绿地面积分别达到百分之三十五、百分之四十和十五平方米 -/
def article8GreeningStandards (greenSpacePercent canopyPercent areaPerPerson : Rat) : Prop :=
  35 ≤ greenSpacePercent ∧ 40 ≤ canopyPercent ∧ 15 ≤ areaPerPerson

theorem article8_areaBelowMinimumFails (greenSpacePercent canopyPercent areaPerPerson : Rat)
    (belowMinimum : areaPerPerson < 15) :
    ¬ article8GreeningStandards greenSpacePercent canopyPercent areaPerPerson :=
  fun meets => (Rat.not_lt.mpr meets.2.2) belowMinimum

example : article8GreeningStandards 35 40 15 := by
  unfold article8GreeningStandards
  decide
example : ¬ article8GreeningStandards 36 39 16 := by
  unfold article8GreeningStandards
  decide

/- 原文
第十条　国土空间总体规划、城市绿地系统专项规划、国土空间详细规划应当确定各类城市绿地控制线，经依法批准后，向社会公布，接受公众监督。
-/

/- 第十条绿地控制线规划和批准后公开。三类规划均须确定各类控制线，依法批准后须向社会公布并接受公众监督 -/
inductive GreenSpacePlan where
  | territorialMaster | specializedGreenSpace | territorialDetailed | other

def article10PlanRequirements (plan : GreenSpacePlan)
    (linesDefined lawfullyApproved published publicOversight : Bool) : Bool :=
  match plan with
  | .territorialMaster | .specializedGreenSpace | .territorialDetailed =>
      linesDefined && (!lawfullyApproved || (published && publicOversight))
  | .other => true

theorem article10_approvedPlanRequiresPublication :
    article10PlanRequirements .territorialDetailed true true false true = false := by decide

example : article10PlanRequirements .territorialMaster true true true true = true := by decide
example : article10PlanRequirements .specializedGreenSpace false false false false = false :=
  by decide

end LocalLaw.«浙江省».«舟山市».«舟山市城市绿化条例»
