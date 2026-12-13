import Std

/- 《大同市大气污染防治条例》
大同市人民代表大会常务委员会 · 索引公布日 2026-10-08，施行日 2026-10-08
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9413daf5037
-/

namespace LocalLaw.«山西省».«大同市».«大同市大气污染防治条例»

/- 原文
第十七条　任何单位和个人都有权举报、投诉污染大气环境的行为。接到举报、投诉的部门，应当为举报人保密。
-/

/- 污染大气环境举报投诉的保密。收到污染大气环境举报或投诉的部门应为举报人保密。 -/
def ConfidentialityDuty (reportReceived complaintReceived keptConfidential : Bool) : Prop :=
  (reportReceived = true ∨ complaintReceived = true) → keptConfidential = true

theorem complaint_triggers_confidentiality {keptConfidential : Bool}
    (h : ConfidentialityDuty false true keptConfidential) : keptConfidential = true :=
  h (Or.inr rfl)

example : ConfidentialityDuty true false true := by
  unfold ConfidentialityDuty
  decide

example : ¬ ConfidentialityDuty false true false := by
  unfold ConfidentialityDuty
  decide

/- 原文
第十八条　禁止新建、改建、扩建列入淘汰类名录的大气污染工业项目，淘汰相关落后产能。
推广天然气、太阳能、风能、氢能等清洁能源的利用。
-/

/- 列入淘汰类名录的大气污染工业项目。对列入淘汰类名录的大气污染工业项目，禁止新建、改建和扩建。 -/
def ProjectProhibited (listed pollutingIndustrial newBuild rebuild expansion : Bool) : Prop :=
  listed = true ∧ pollutingIndustrial = true ∧
    (newBuild = true ∨ rebuild = true ∨ expansion = true)

theorem listed_expansion_prohibited (newBuild rebuild : Bool) :
    ProjectProhibited true true newBuild rebuild true :=
  ⟨rfl, rfl, Or.inr (Or.inr rfl)⟩

example : ProjectProhibited true true false true false := by
  unfold ProjectProhibited
  decide

example : ¬ ProjectProhibited false true true false false := by
  unfold ProjectProhibited
  decide

end LocalLaw.«山西省».«大同市».«大同市大气污染防治条例»
