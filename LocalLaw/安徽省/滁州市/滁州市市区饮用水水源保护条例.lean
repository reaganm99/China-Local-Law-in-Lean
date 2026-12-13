import Std

/- 《滁州市市区饮用水水源保护条例》
滁州市人民代表大会常务委员会 · 施行日 2017-01-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eaf7552a81
-/

namespace LocalLaw.«安徽省».«滁州市».«滁州市市区饮用水水源保护条例»

/- 原文
第八条　市人民政府每年向市人大常委会报告饮用水水源保护工作方案和任务完成情况。
县、区人民政府每年年初向市人民政府报告饮用水水源保护工作计划，每半年报告一次饮用水水源保护工作开展情况。
-/

/- 市和县区政府报告。市政府向市人大常委会按年报告方案和任务完成情况，县区政府向市政府在年初报告工作计划并每半年报告开展情况 -/
def cityReportingComplete (annualPlan annualCompletion : Bool) : Bool :=
  annualPlan && annualCompletion

def districtReportingComplete (startOfYearPlan firstHalfProgress secondHalfProgress : Bool) : Prop :=
  startOfYearPlan = true ∧ firstHalfProgress = true ∧ secondHalfProgress = true

theorem districtReportsCoverBothHalfYears (plan firstHalf secondHalf : Bool)
    (complete : districtReportingComplete plan firstHalf secondHalf) :
    firstHalf = true ∧ secondHalf = true :=
  complete.2

example : districtReportingComplete true true true := ⟨rfl, rfl, rfl⟩
example : ¬ districtReportingComplete true true false := fun h => Bool.noConfusion h.2.2

/- 原文
第十条　饮用水水源一级保护区内的水质，适用国家《地表水环境质量标准》Ⅱ类标准；二级保护区内的水质，适用国家《地表水环境质量标准》Ⅲ类标准。
-/

/- 两级保护区水质标准。一级保护区适用Ⅱ类标准，二级保护区适用Ⅲ类标准 -/
inductive WaterZone where
  | primary | secondary
  deriving DecidableEq

inductive StandardClass where
  | classII | classIII
  deriving DecidableEq

def requiredStandard : WaterZone → StandardClass
  | .primary => .classII
  | .secondary => .classIII

theorem classThreeIdentifiesSecondaryZone (zone : WaterZone)
    (standard : requiredStandard zone = .classIII) :
    zone = .secondary := by
  cases zone <;> simp [requiredStandard] at standard ⊢

example : requiredStandard .primary = .classII := rfl
example : requiredStandard .secondary ≠ .classII := by decide

end LocalLaw.«安徽省».«滁州市».«滁州市市区饮用水水源保护条例»
