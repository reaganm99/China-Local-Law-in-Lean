import Std

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
辽宁省人民代表大会常务委员会 · 索引公布日 2010-01-08
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国城乡规划法》办法»

/- 原文
第十一条　有关管理部门会同城乡规划主管部门组织编制的交通、水利、电力、电信、邮政、气象、能源、生态环境保护、人民防空、防灾减灾、消防、地名命名等涉及空间资源利用的专项规划，应当符合省域城镇体系规划、跨行政区域的城镇体系规划、城市总体规划、镇总体规划。
-/

/- 空间资源专项规划。会同编制的专项规划须符合所列四类规划 -/
structure PlanningAlignment where
  provincialUrbanSystem : Bool
  crossRegionalUrbanSystem : Bool
  cityMasterPlan : Bool
  townMasterPlan : Bool

def satisfiesAlignment (alignment : PlanningAlignment) : Prop :=
  alignment.provincialUrbanSystem = true ∧
  alignment.crossRegionalUrbanSystem = true ∧
  alignment.cityMasterPlan = true ∧ alignment.townMasterPlan = true

theorem inconsistentParentPlanFails (alignment : PlanningAlignment)
    (mismatch : alignment.provincialUrbanSystem = false ∨
      alignment.crossRegionalUrbanSystem = false ∨
      alignment.cityMasterPlan = false ∨ alignment.townMasterPlan = false) :
    ¬ satisfiesAlignment alignment := by
  intro compliant
  rcases compliant with ⟨provincial, regional, city, town⟩
  rcases mismatch with h | h | h | h
  · simp [h] at provincial
  · simp [h] at regional
  · simp [h] at city
  · simp [h] at town

example : satisfiesAlignment ⟨true, true, true, true⟩ := by
  unfold satisfiesAlignment
  decide
example : ¬ satisfiesAlignment ⟨true, false, true, true⟩ := by
  unfold satisfiesAlignment
  decide

/- 原文
第二十二条　不符合法定条件或者未经法定程序，任何组织、单位和个人不得擅自改变城乡规划。
-/

/- 城乡规划变更。不符合法定条件或未经法定程序时不得擅自变更 -/
def changeBarred (statutoryConditions procedureFollowed : Bool) : Prop :=
  statutoryConditions = false ∨ procedureFollowed = false

theorem conditionsDoNotReplaceProcedure : changeBarred true false := by
  exact Or.inr rfl

example : changeBarred false true := by
  unfold changeBarred
  decide
example : ¬ changeBarred true true := by
  unfold changeBarred
  decide

end LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国城乡规划法》办法»
