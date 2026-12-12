import Std

/- 《新疆维吾尔自治区流动人口服务管理条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2023-09-28，施行日 2023-10-01
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189dd62ce330b96
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区流动人口服务管理条例»

/- 原文
第十八条　流动人口居住半年以上，符合有合法稳定就业、合法稳定住所、连续就读条件之一的，可以依照国家有关规定申领居住证。
居住证一人一证，每年签注一次。
-/

/- 流动人口居住证的申领条件。居住满半年，且有合法稳定就业、合法稳定住所或者连续就读之一的，可以依照国家有关规定申领。以月为单位表示半年门槛。 -/
def meetsApplicationConditions
    (months : Nat) (stableEmployment stableResidence continuousStudy : Bool) : Prop :=
  6 ≤ months ∧ (stableEmployment = true ∨ stableResidence = true ∨ continuousStudy = true)

theorem continuousStudyMeetsApplicationConditions
    (months : Nat) (stableEmployment stableResidence : Bool) (duration : 6 ≤ months) :
    meetsApplicationConditions months stableEmployment stableResidence true :=
  ⟨duration, Or.inr (Or.inr rfl)⟩

example : meetsApplicationConditions 6 false true false := by
  unfold meetsApplicationConditions
  decide

example : ¬ meetsApplicationConditions 5 true false false := by
  unfold meetsApplicationConditions
  decide

example : ¬ meetsApplicationConditions 6 false false false := by
  unfold meetsApplicationConditions
  decide

/- 原文
第三十条　住房和城乡建设部门应当对符合当地保障性住房申请条件的居住证持有人，依申请纳入保障性住房范围。
-/

/- 住房和城乡建设部门依申请纳入保障性住房范围。持有居住证、符合当地保障性住房申请条件且已提出申请的，应当纳入保障性住房范围。 -/
def housingInclusionDuty
    (holdsPermit meetsLocalConditions submittedApplication : Bool) : Prop :=
  holdsPermit = true ∧ meetsLocalConditions = true ∧ submittedApplication = true

theorem noApplicationDoesNotTriggerHousingDuty :
    ¬ housingInclusionDuty true true false := by
  unfold housingInclusionDuty
  decide

example : housingInclusionDuty true true true := by
  unfold housingInclusionDuty
  decide

example : ¬ housingInclusionDuty true false true := by
  unfold housingInclusionDuty
  decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区流动人口服务管理条例»
