import Std

/- 《无锡市知识产权促进和保护条例》
无锡市人民代表大会 · 索引公布日 2026-04-10，施行日 2026-04-26
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db8534e95485e
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市知识产权促进和保护条例»

/- 原文
第十八条　鼓励单位和个人进行集成电路布图设计专有权、计算机软件著作权登记，支持集成电路企业和软件企业加强知识产权运用。对完成集成电路布图设计专有权、计算机软件著作权登记的单位和个人，可以按照规定给予奖励。
-/

/- 知识产权登记奖励。单位或个人完成集成电路布图设计专有权登记或软件著作权登记后，可以依规定获奖励。 -/
def registrationRewardEligible (layout software applicableRules : Bool) : Bool :=
  (layout || software) && applicableRules

theorem registrationRewardCriteria (layout software applicableRules : Bool) :
    registrationRewardEligible layout software applicableRules = true ↔
      (layout = true ∨ software = true) ∧ applicableRules = true := by
  simp [registrationRewardEligible, Bool.and_eq_true, Bool.or_eq_true]

example : registrationRewardEligible false true true = true := by decide
example : registrationRewardEligible true false false = false := by decide

/- 原文
第四十一条　负有知识产权管理职责的部门依当事人申请，依照法律、法规规定对知识产权纠纷作出行政裁决。
优化行政裁决模式，对举证充分、事实清楚、权利义务关系明确的案件，可以依法简化处理程序，提升行政裁决案件办理效率。
-/

/- 知识产权行政裁决简化处理。举证充分、事实清楚、权利义务关系明确时，可以依法简化处理程序。 -/
def simplifiedHandlingConditions (evidenceSufficient factsClear relationsClear : Bool) : Bool :=
  evidenceSufficient && factsClear && relationsClear

theorem simplificationRequiresClearRecord (evidenceSufficient factsClear relationsClear : Bool)
    (h : simplifiedHandlingConditions evidenceSufficient factsClear relationsClear = true) :
    factsClear = true ∧ relationsClear = true := by
  simp [simplifiedHandlingConditions, Bool.and_eq_true] at h
  exact ⟨h.1.2, h.2⟩

example : simplifiedHandlingConditions true true true = true := by decide
example : simplifiedHandlingConditions true false true = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市知识产权促进和保护条例»
